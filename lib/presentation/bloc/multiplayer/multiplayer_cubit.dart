import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:snake_classic/debug/autopilot.dart';
import 'package:snake_classic/debug/versus_autopilot.dart';
import 'package:snake_classic/game/multiplayer/local_snake_predictor.dart';
import 'package:snake_classic/models/match_snapshot.dart';
import 'package:snake_classic/models/multiplayer_game.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/analytics/versus_events.dart';
import 'package:snake_classic/services/audio_service.dart';
import 'package:snake_classic/services/game_end_pipeline.dart';
import 'package:snake_classic/services/multiplayer/multiplayer_settlement.dart';
import 'package:snake_classic/services/multiplayer/multiplayer_settlement_service.dart';
import 'package:snake_classic/services/haptic_service.dart';
import 'package:snake_classic/services/multiplayer/queue_resolution.dart';
import 'package:snake_classic/services/multiplayer_service.dart';
import 'package:snake_classic/services/unified_user_service.dart';
import 'package:snake_classic/models/input_result.dart';
import 'package:snake_classic/utils/direction.dart';
import 'package:snake_classic/utils/logger.dart';

import 'multiplayer_input_feedback.dart';
import 'multiplayer_recovery.dart';
import 'multiplayer_steering.dart';
import 'multiplayer_state.dart';

import 'package:snake_classic/services/connectivity_service.dart';
import 'package:snake_classic/services/multiplayer/matchmaking_watch.dart';

export 'multiplayer_state.dart';

/// Cubit for managing multiplayer game state.
///
/// The match itself is server-authoritative: this cubit forwards
/// direction inputs ([changeDirection] → SendInput) and holds the latest
/// engine snapshot in [MultiplayerState.snapshot] for the board to
/// render. It detects no collisions and never self-awards score — the
/// only local judgement calls are cosmetic: the crash sound derived from
/// snapshot diffs, the eat chirp when the board shows a bite
/// ([playLocalEatFeedback]), and [MultiplayerState.localPrediction], which
/// draws the local snake predicted ahead of the snapshot so a turn shows
/// without waiting a round trip (see [LocalSnakePredictor]).
/// The prediction never feeds back into score, food or outcome.
class MultiplayerCubit extends Cubit<MultiplayerState> {
  final MultiplayerService _multiplayerService;
  final UnifiedUserService _userService;
  final AudioService _audioService;
  final HapticService _hapticService;
  final AnalyticsFacade _analytics;

  /// Read once a second while searching, so a dropped link is noticed in
  /// seconds rather than after five failed polls. Optional so the cubit
  /// still constructs in tests and anywhere the service is not wired.
  final ConnectivityService? _connectivity;

  /// Versus achievements at match end. Optional so tests construct the
  /// cubit without the whole rewards pipeline.
  final GameEndPipeline? _endPipeline;

  /// The match Versus achievements were last recorded for, so a repeated
  /// GameEnded for the same match counts a win once.
  String? _achievementsGameId;

  /// Shared end-of-game rewards/stats pipeline (same instance the
  /// single-player GameCubit uses) — keeps reward rules in one place.
  final MultiplayerSettlementService _settlementService;
  StreamSubscription<MultiplayerSettlement>? _settlementSubscription;

  /// The game whose settlement the result screen is waiting on. Captured at
  /// match end because a settlement being repaired in the background belongs
  /// to a different match and must not relabel this one.
  String? _settlingGameId;

  // The match multiplayer_game_started was last logged for, so the stream of
  // `playing` updates during a match counts it once.
  String? _startTrackedGameId;

  // Stream subscriptions
  StreamSubscription? _gameSubscription;
  StreamSubscription? _actionsSubscription;
  StreamSubscription? _matchmakingSubscription;
  StreamSubscription? _errorSubscription;
  StreamSubscription? _snapshotSubscription;
  StreamSubscription? _matchEndSubscription;

  // Matchmaking timer
  Timer? _matchmakingTimer;

  /// How long the refused-input flash lives before it clears itself.
  static const Duration rejectedInputCueDuration = Duration(milliseconds: 250);

  /// Clears the refused-input cue. Restarted by each refusal.
  Timer? _rejectedInputClearTimer;

  /// Draws the local snake one step ahead of the server. Reset whenever a
  /// match starts or ends.
  final LocalSnakePredictor _predictor = LocalSnakePredictor();

  /// Monotonic time base for the predictor: when snapshots arrived and when
  /// inputs left. Only differences are ever used.
  final Stopwatch _predictionClock = Stopwatch()..start();

  /// The only place a steering input produces a haptic.
  late final MultiplayerInputFeedback _feedback = MultiplayerInputFeedback(
    _hapticService,
    audio: _audioService,
  );

  /// Reads each poll answer. Recreated per search so a previous search's
  /// failures cannot leak into this one.
  QueueResolution _queueResolution = QueueResolution();

  /// The client-side safety net: hard deadline, offline grace, re-queue
  /// budget. Recreated per search alongside [_queueResolution].
  MatchmakingWatch _watch = MatchmakingWatch();

  /// Wall-clock time for the WHOLE search. A re-queue restarts the
  /// visible counter (the server's clock restarted too) but not this one,
  /// so repeated re-queues cannot push the hard deadline out forever.
  final Stopwatch _searchClock = Stopwatch();

  /// What the ring shows. Restarts on re-queue.
  int _elapsedSeconds = 0;

  bool _requeueInFlight = false;

  /// Guards against a slow poll overlapping the next tick.
  bool _pollInFlight = false;

  /// How often the client asks the server where the queue stands.
  ///
  /// There is no client-side deadline any more. The server promises to
  /// resolve every queued player (with a house opponent if nobody human turns
  /// up) and reports the deadline it is working to; the client's only job is
  /// to keep asking until it does, or until the player presses Cancel.
  static const Duration queuePollInterval = Duration(seconds: 2);

  /// Consecutive failed polls before the player is told the service is
  /// unreachable. Deliberately several: one failed request is a blip, and
  /// showing an error for it would be the old "gave up too early" bug in a
  /// new costume.
  static const int queuePollFailuresBeforeError = 5;

  // Start game timeout
  Timer? _startGameTimeoutTimer;

  // Reconnect settle timeout (see _startReconnectTimeout)
  Timer? _reconnectTimeoutTimer;

  /// Ticks the matchmade lobby's two deadlines (see [_onLobbyDeadlineTick]).
  Timer? _readyDeadlineTimer;

  /// Seconds left on the READY check. Only counts down while someone seated
  /// is not ready.
  int _readyRemaining = 0;

  /// Seconds left for the host to press START. Only counts down while every
  /// seated player is ready.
  int _hostStartRemaining = 0;

  /// Watches the gap between GameStarting and GameStarted.
  Timer? _countdownWatchdog;

  /// Catches a match that finished without its result (see
  /// [_armMatchEndWatchdog]).
  Timer? _matchEndWatchdog;

  /// How long `finished` may sit without a [MatchEndResult] before the
  /// cubit stops waiting for one.
  static const Duration matchEndWatchdogDelay = Duration(seconds: 3);

  /// How long two matched strangers get to both confirm READY.
  static const int readyDeadlineSeconds = 30;

  /// How long the host gets to press START once everyone is ready.
  static const int hostStartDeadlineSeconds = 40;

  /// Bumped by every MatchFound. quickMatch compares it across its awaited
  /// join to tell that the match arrived while the join was in flight.
  int _matchFoundCount = 0;

  /// The game whose end this client has already seen (GameEnded, a finished
  /// game update, or "ended while you were away"). Snapshots for it are late
  /// and must not reopen it.
  String? _endedGameId;

  /// Whether the current/last session came from quick match — drives the
  /// "Play Again" re-queue action on the result screen.
  bool _quickMatchSession = false;
  bool get lastMatchWasQuickMatch => _quickMatchSession;

  // Per-match bookkeeping. Everything here is reset by the first
  // snapshot of a match and consumed exactly once by GameEnded — the
  // guards make stats + rewards idempotent even if the hub replays the
  // end event.
  final Stopwatch _matchTimer = Stopwatch();
  bool _matchActive = false;
  bool _myAliveLastTick = true;

  MultiplayerCubit({
    required this._multiplayerService,
    required this._userService,
    required this._audioService,
    required this._hapticService,
    required this._analytics,
    required this._settlementService,
    this._connectivity,
    this._endPipeline,
  }) : super(MultiplayerState.initial()) {
    // Start listening to matchmaking stream
    _startMatchmakingListener();
    // Start listening to error stream
    _startErrorListener();
    // Match streams are hub-wide, not per-lobby — subscribe for the
    // cubit's whole lifetime so a resumed match is never missed.
    _startMatchListeners();
    // Settlements can land long after the match — a retry, a reconnect, the
    // next launch — so this listens for the cubit's whole lifetime too.
    _startSettlementListener();
  }

  /// Reflect an applied settlement into the result screen, replacing
  /// "processing" with what the server actually awarded.
  void _startSettlementListener() {
    _settlementSubscription = _settlementService.appliedStream.listen((
      settlement,
    ) {
      // Only the settlement for the match currently on screen. An older one
      // being repaired in the background must not relabel this result.
      if (!_isSettlementForShownMatch(settlement)) return;
      emit(
        state.copyWith(
          settlementStatus: SettlementStatus.applied,
          settlement: settlement,
        ),
      );
    });
  }

  /// Rewards carry the match's short code. A quick match is known here by
  /// that same code, but a private room by the server's row id (a GUID), so
  /// for a room the two can't be compared: before 9.5.4 the card waited for a
  /// match that never came and said "processing" for good. For a room, the
  /// latest reward wins while the card is still waiting (rows come oldest
  /// first, so this match's own is the last one).
  bool _isSettlementForShownMatch(MultiplayerSettlement settlement) {
    final shown = _settlingGameId;
    if (shown == null || settlement.gameId == shown) return true;
    final isRoom = shown.contains('-');
    return isRoom && state.status == MultiplayerStatus.finished;
  }

  void _startErrorListener() {
    _errorSubscription = _multiplayerService.errorStream.listen((error) {
      _hapticService.heavyImpact();
      _startGameTimeoutTimer?.cancel();
      emit(state.copyWith(errorCode: error, isLoading: false));
    });
  }

  void _startMatchmakingListener() {
    _matchmakingSubscription = _multiplayerService.matchmakingStream.listen(
      (status) {
        if (status.matchFound && status.gameId != null) {
          // Match found! Stop timer and transition to lobby
          _matchFoundCount++;
          _stopMatchmakingTimer();
          _startReadyDeadline();
          _audioService.playSound('match_found');
          _hapticService.mediumImpact();

          // First emit the status change with clear matchmaking
          // Don't set currentGame here - let the stream listener handle it
          emit(
            state.copyWith(
              status: MultiplayerStatus.inLobby,
              isMatchmadeLobby: true,
              readyDeadlineSeconds: _readyRemaining,
              clearHostStartDeadline: true,
              clearMatchmaking: true,
              clearMatch: true,
            ),
          );

          // Start listening to game updates
          _startListening();
        } else if (status.error != null) {
          _stopMatchmakingTimer();
          _audioService.playSound('game_over');
          emit(
            state.copyWith(
              status: MultiplayerStatus.error,
              errorCode: status.error,
              clearMatchmaking: true,
            ),
          );
        } else if (status.isSearching) {
          // A "searching" report can trail the match it was searching for:
          // the server pushes MatchFound before the JoinMatchmaking
          // invocation returns, and the join's own report lands after. It
          // used to drag the lobby back to the search ring (inLobby ->
          // inMatchmaking ~2 ms after the match), and once left a seated
          // player stuck there, unable to ready up.
          if (!_mayShowSearching(state.status)) return;
          emit(
            state.copyWith(
              status: MultiplayerStatus.inMatchmaking,
              isMatchmaking: true,
              matchmakingQueuePosition: status.queuePosition,
              matchmakingEstimatedWait: status.estimatedWaitSeconds,
              matchmakingMode: status.mode,
              matchmakingPlayerCount: status.playerCount,
            ),
          );
        }
      },
      onError: (error) {
        _stopMatchmakingTimer();
        AppLogger.error('Matchmaking stream error', error);
        emit(
          state.copyWith(
            errorCode: MultiplayerError.matchmaking,
            clearMatchmaking: true,
          ),
        );
      },
    );
  }

  /// Whether a queue report may move the cubit to [MultiplayerStatus.
  /// inMatchmaking]. Never backwards out of a match that has been found.
  static bool _mayShowSearching(MultiplayerStatus status) => switch (status) {
    MultiplayerStatus.inLobby ||
    MultiplayerStatus.playing ||
    MultiplayerStatus.reconnecting ||
    MultiplayerStatus.finished => false,
    _ => true,
  };

  /// Subscribe to the authoritative match streams (tick snapshots +
  /// the GameEnded result).
  void _startMatchListeners() {
    _snapshotSubscription = _multiplayerService.snapshotStream.listen(
      _handleSnapshot,
      onError: (error) {
        if (kDebugMode) {
          print('Snapshot stream error: $error');
        }
      },
    );

    _matchEndSubscription = _multiplayerService.matchEndStream.listen(
      _handleMatchEnd,
      onError: (error) {
        if (kDebugMode) {
          print('Match end stream error: $error');
        }
      },
    );
  }

  /// The signed-in player's id: THE identity every multiplayer decision
  /// uses (which snake is mine, who won, whether I am host). Screens should
  /// read this rather than a second source such as AuthCubit, so the cubit
  /// and the screen can never disagree about who "me" is.
  String? get currentUserId => _userService.currentUser?.uid;

  /// The current match's id, from the service or, once the service has
  /// dropped it (ReconnectFailed clears it), from the last game update.
  String? get _matchGameId =>
      _multiplayerService.currentGameId ?? state.currentGame?.id;

  /// Get current player from the game
  MultiplayerPlayer? get currentPlayer {
    if (state.currentGame == null) return null;
    final currentUserId = this.currentUserId;
    if (currentUserId == null) return null;

    return state.currentGame!.getPlayer(currentUserId);
  }

  /// My side of the latest server snapshot (null outside a live match).
  MatchPlayerState? get mySnapshotPlayer {
    final snapshot = state.snapshot;
    final currentUserId = this.currentUserId;
    if (snapshot == null || currentUserId == null) return null;
    return snapshot.playerByUserId(currentUserId);
  }

  /// The opponent's side of the latest server snapshot.
  MatchPlayerState? get opponentSnapshotPlayer {
    final snapshot = state.snapshot;
    final currentUserId = this.currentUserId;
    if (snapshot == null || currentUserId == null) return null;
    for (final p in snapshot.players) {
      if (p.userId != currentUserId) return p;
    }
    return null;
  }

  /// Check if current player is host
  /// Host is determined by playerIndex (rank) == 0, not by list order
  bool get isHost {
    if (state.currentGame == null) return false;
    final currentUserId = this.currentUserId;
    if (currentUserId == null) return false;

    final currentPlayer = state.currentGame!.getPlayer(currentUserId);
    return currentPlayer?.rank == 0;
  }

  /// Get opponent player
  MultiplayerPlayer? getOpponent() {
    if (state.currentGame == null) return null;
    final currentUserId = this.currentUserId;
    if (currentUserId == null) return null;

    final opponents = state.currentGame!.players
        .where((player) => player.userId != currentUserId)
        .toList();

    return opponents.isNotEmpty ? opponents.first : null;
  }

  /// Create a new multiplayer game (1v1 classic room).
  Future<bool> createGame({
    MultiplayerGameMode mode = MultiplayerGameMode.classic,
    int maxPlayers = 2,
  }) async {
    // A new session starts with no trace of the last match: a stale result
    // would also make the late-snapshot guard refuse the new match's ticks.
    emit(state.copyWith(isLoading: true, clearError: true, clearMatch: true));

    try {
      _quickMatchSession = false;
      _audioService.playSound('button_click');
      _hapticService.lightImpact();

      final gameId = await _multiplayerService.createGame(
        mode: mode,
        maxPlayers: maxPlayers,
      );

      if (gameId != null) {
        await _startListening();

        _audioService.playSound('high_score');
        _hapticService.mediumImpact();

        emit(
          state.copyWith(status: MultiplayerStatus.inLobby, isLoading: false),
        );
        return true;
      } else {
        _audioService.playSound('game_over');
        _hapticService.heavyImpact();
        emit(
          state.copyWith(
            isLoading: false,
            errorCode: MultiplayerError.createFailed,
          ),
        );
        return false;
      }
    } catch (e) {
      _audioService.playSound('game_over');
      _hapticService.heavyImpact();
      AppLogger.error('Error creating game', e);
      emit(
        state.copyWith(
          isLoading: false,
          errorCode: MultiplayerError.createFailed,
        ),
      );
      return false;
    }
  }

  /// Join a game by room code
  Future<bool> joinGame(String roomCode) async {
    // A new session starts with no trace of the last match: a stale result
    // would also make the late-snapshot guard refuse the new match's ticks.
    emit(state.copyWith(isLoading: true, clearError: true, clearMatch: true));

    try {
      _quickMatchSession = false;
      _audioService.playSound('button_click');
      _hapticService.lightImpact();

      final success = await _multiplayerService.joinGame(roomCode);

      if (success) {
        await _startListening();

        _audioService.playSound('high_score');
        _hapticService.mediumImpact();

        emit(
          state.copyWith(status: MultiplayerStatus.inLobby, isLoading: false),
        );
        return true;
      } else {
        _audioService.playSound('game_over');
        _hapticService.heavyImpact();
        emit(
          state.copyWith(
            isLoading: false,
            errorCode: MultiplayerError.joinFailed,
          ),
        );
        return false;
      }
    } catch (e) {
      _audioService.playSound('game_over');
      _hapticService.heavyImpact();
      AppLogger.error('Error joining game', e);
      emit(
        state.copyWith(
          isLoading: false,
          errorCode: MultiplayerError.joinFailed,
        ),
      );
      return false;
    }
  }

  /// Leave current game
  ///
  /// The local half always happens, even when the server call throws. The
  /// failure path used to emit only an error code and leave status
  /// `finished` with the old `matchEnd` in place, which then leaked into the
  /// next match (Play Again goes straight from here into quickMatch).
  Future<void> leaveGame() async {
    // Stop the lobby timers before the room goes away — otherwise the
    // ready deadline keeps ticking against a game that no longer exists
    // and eventually tries to abandon it a second time.
    _stopReadyDeadline();
    _stopCountdownWatchdog();
    _stopMatchEndWatchdog();
    _cancelReconnectTimeout();
    _startGameTimeoutTimer?.cancel();
    var failed = false;
    try {
      await _multiplayerService.leaveGame();
    } catch (e) {
      AppLogger.error('Error leaving game', e);
      failed = true;
    }
    _stopListening();
    _matchActive = false;
    _predictor.reset();
    _matchTimer.stop();
    emit(
      state.copyWith(
        status: MultiplayerStatus.idle,
        isLoading: false,
        clearGame: true,
        clearMatch: true,
        clearReadyDeadline: true,
        clearHostStartDeadline: true,
        clearSettlement: true,
        clearError: !failed,
        errorCode: failed ? MultiplayerError.generic : null,
      ),
    );
  }

  /// Set the current player's ready flag. Toggling back to not-ready is
  /// allowed while the room is still waiting (SetReady carries the bool).
  Future<bool> markPlayerReady({bool isReady = true}) async {
    try {
      _audioService.playSound('button_click');
      _hapticService.lightImpact();

      final success = await _multiplayerService.markPlayerReady(
        isReady: isReady,
      );
      if (success) {
        if (isReady) {
          _audioService.playSound('high_score');
          _hapticService.mediumImpact();
        }
      } else {
        _audioService.playSound('game_over');
        emit(state.copyWith(errorCode: MultiplayerError.readyFailed));
      }
      return success;
    } catch (e) {
      _audioService.playSound('game_over');
      AppLogger.error('Error updating ready status', e);
      emit(state.copyWith(errorCode: MultiplayerError.readyFailed));
      return false;
    }
  }

  /// Send a direction input to the server engine. Fire-and-forget — the
  /// input takes effect on the next tick snapshot; [MultiplayerState.
  /// intentDirection] echoes it locally for immediate input feedback.
  /// Whether the local player is in a position to steer at all.
  ///
  /// One named predicate rather than a chain of guards buried in
  /// changeDirection, because the D-pad needs the same answer to decide
  /// whether to render itself as usable. It looked interactive to a dead or
  /// reconnecting player while every press was silently refused — the control
  /// said "press me" and meant nothing by it.
  bool get canSteer => MultiplayerSteering.canSteer(
    status: state.status,
    snapshot: state.snapshot,
    errorCode: state.errorCode,
    currentUserId: currentUserId,
  );

  /// Steer, and say what became of the input.
  ///
  /// Returns [InputResult.ignored] when the player was never in a position to
  /// steer, [InputResult.rejected] when they were and the input was refused on
  /// its merits, and [InputResult.accepted] when it was sent.
  ///
  /// This owns the haptics. The screen used to add a selectionClick of its own
  /// on top of the lightImpact here, so an accepted turn buzzed twice — and it
  /// did so unconditionally, so a refused or ignored one buzzed once and
  /// animated a success cue.
  ///
  /// Accepted means accepted LOCALLY. The input passed the client's rules and
  /// went to the server; waiting for acknowledgement before acknowledging the
  /// player would make the controls feel broken on any real connection.
  /// Where a relative turn would send my snake. Measured from the newest
  /// input still in flight when there is one, else from the heading the
  /// server last showed — so two quick presses compose into a corner
  /// here too. Null when there is nothing to steer.
  Direction? relativeTarget(RelativeTurn turn) {
    final snapshot = state.snapshot;
    if (snapshot == null) return null;
    final uid = currentUserId;
    final me = uid == null ? null : snapshot.playerByUserId(uid);
    final heading = state.intentDirection ?? me?.direction;
    if (heading == null) return null;
    return turn.applyTo(heading);
  }

  /// The board on screen says where it is drawing the local snake, so a turn
  /// can be sent for the very cell the player sees it at.
  void attachBoard(double Function() drawnTick) =>
      _predictor.drawnTick = drawnTick;

  void detachBoard(double Function() drawnTick) {
    if (_predictor.drawnTick == drawnTick) _predictor.drawnTick = null;
  }

  InputResult changeDirection(Direction direction) {
    final steerable = canSteer;
    final me = steerable
        ? state.snapshot!.playerByUserId(currentUserId!)!
        : null;

    final result = MultiplayerSteering.resolve(
      canSteerNow: steerable,
      requested: direction,
      intent: _predictor.lastPendingDirection,
      committed: me?.direction ?? Direction.right,
      moved: me == null ? null : MultiplayerSteering.movedDirection(me.body),
    );
    switch (result) {
      case InputResult.ignored:
        // Nothing to say. The match was never in a position to receive it.
        return result;
      case InputResult.rejected:
        _feedback.play(result);
        _flashRejectedInput(direction);
        return result;
      case InputResult.accepted:
        _feedback.play(result);
        final scheduled = _predictor.scheduled;
        final input = _predictor.recordInput(
          direction,
          sentAt: _predictionClock.elapsed,
        );
        final sent = scheduled && input != null
            ? _multiplayerService.sendTurn(
                direction,
                tick: input.etaTick,
                seq: input.seq,
              )
            : _multiplayerService.sendInput(direction);
        unawaited(
          sent.then((roundTrip) {
            if (roundTrip != null) {
              _predictor.recordRoundTrip(roundTrip);
            } else if (scheduled && input != null) {
              _predictor.forget(input);
            }
          }),
        );
        // The predicted snake answers on this frame: its head looks the new
        // way at once, and the body bends now if the input can reach the
        // server's next tick, or from the next snapshot if it cannot.
        emit(
          state.copyWith(
            intentDirection: direction,
            localPrediction: _predictor.prediction,
            clearLocalPrediction: _predictor.prediction == null,
            clearRejectedInput: true,
          ),
        );
        return result;
    }
  }

  /// Stamp the refusal so the indicator can flash it.
  ///
  /// The haptic half lives in [MultiplayerInputFeedback]; this is the visual
  /// half. Both are local and immediate — there is no round trip to wait for,
  /// because the input was refused by the client's own rules and never sent.
  void _flashRejectedInput(Direction direction) {
    final stamp = DateTime.now();
    emit(
      state.copyWith(
        lastRejectedInputAt: stamp,
        lastRejectedDirection: direction,
      ),
    );
    _rejectedInputClearTimer?.cancel();
    _rejectedInputClearTimer = Timer(rejectedInputCueDuration, () {
      if (isClosed) return;
      // Only clear the stamp we set; a newer refusal owns the cue now.
      if (state.lastRejectedInputAt == stamp) {
        emit(state.copyWith(clearRejectedInput: true));
      }
    });
  }

  /// Quick match using matchmaking system
  Future<bool> quickMatch(
    MultiplayerGameMode mode, {
    int playerCount = 2,
  }) async {
    emit(
      state.copyWith(
        isLoading: true,
        clearError: true,
        clearMatchmaking: true,
        clearMatch: true,
      ),
    );

    try {
      _quickMatchSession = true;
      _audioService.playSound('button_click');
      _hapticService.lightImpact();

      // The service's answer is now load-bearing. It used to be discarded,
      // so a hub that was never connected still put the UI into "searching"
      // — a queue the server had no idea about, counting down to a timeout
      // that could never have been anything else.
      final matchesBefore = _matchFoundCount;
      final outcome = await _multiplayerService.joinMatchmaking(
        mode: mode,
        playerCount: playerCount,
      );

      // The match can arrive before the join returns: the server pushes
      // MatchFound from inside JoinMatchmaking when an opponent is already
      // waiting. The lobby has been entered by then, so this "queued"
      // answer is stale — emitting inMatchmaking here dragged the lobby back
      // to the search ring, and starting the watch would poll for a match
      // that already exists.
      if (outcome == JoinQueueOutcome.matched ||
          _matchFoundCount != matchesBefore) {
        emit(state.copyWith(isLoading: false));
        _analytics.trackMultiplayerQueueJoined();
        return true;
      }

      if (outcome != JoinQueueOutcome.joined) {
        // Say which thing broke. "Matchmaking failed" for a socket that
        // never opened sends the player to look at the wrong thing — the
        // matchmaker was never asked anything.
        emit(
          state.copyWith(
            isLoading: false,
            errorCode: outcome == JoinQueueOutcome.unreachable
                ? MultiplayerError.checkInternet
                : MultiplayerError.matchmaking,
          ),
        );
        return false;
      }

      emit(
        state.copyWith(
          status: MultiplayerStatus.inMatchmaking,
          isLoading: false,
          isMatchmaking: true,
          matchmakingMode: mode,
          matchmakingPlayerCount: playerCount,
          matchmakingElapsedSeconds: 0,
          matchmakingOffline: false,
          clearMatchmakingFailure: true,
        ),
      );

      _analytics.trackMultiplayerQueueJoined();

      _startMatchmakingWatch();

      return true;
    } catch (e) {
      AppLogger.error('Error starting matchmaking', e);
      emit(
        state.copyWith(
          isLoading: false,
          errorCode: MultiplayerError.matchmaking,
        ),
      );
      return false;
    }
  }

  /// Tick the elapsed display, and ask the server where the queue stands.
  ///
  /// This replaced a 60-second client deadline that ended in "NO PLAYERS
  /// FOUND". Both halves of that were wrong. An empty queue is not a failure
  /// — after 30 seconds the server seats a house opponent, so a queued player
  /// always gets a match. And the client deciding it was over could not be
  /// right, because it did not know: a match created 34 seconds after
  /// queueing was observed sitting in the database, matched and waiting,
  /// while the app counted down to its own timeout and abandoned it. MatchFound
  /// is a push to one connection, from whichever backend process ran the pass,
  /// with no backplane behind it — asking is the only thing that cannot miss.
  ///
  /// So the client waits. The only two ways out are the server resolving the
  /// queue and the player pressing Cancel — plus the genuine third case of
  /// not being able to reach the server at all, which is reported as what it
  /// is rather than as "nobody wanted to play with you".
  ///
  /// What the client DOES judge — see [MatchmakingWatch] — is when waiting
  /// has stopped being useful: the device has been offline past a grace
  /// window (the server dropped our row the moment the socket went), or the
  /// search has run far past the server's own quoted deadline. Both end in a
  /// card with a Try Again button instead of a ring that spins forever.
  void _startMatchmakingWatch() {
    _stopMatchmakingTimer();
    _queueResolution = QueueResolution(
      failuresBeforeUnreachable: queuePollFailuresBeforeError,
    );
    _watch = MatchmakingWatch();
    _elapsedSeconds = 0;
    _searchClock
      ..reset()
      ..start();

    _matchmakingTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!state.isMatchmaking) {
        _stopMatchmakingTimer();
        return;
      }
      _elapsedSeconds++;
      final online = _connectivity?.hasInternetAccess ?? true;
      final verdict = _watch.onTick(
        _searchClock.elapsed.inSeconds,
        online: online,
      );
      emit(
        state.copyWith(
          matchmakingElapsedSeconds: _elapsedSeconds,
          matchmakingOffline: !online,
        ),
      );

      switch (verdict) {
        case MatchmakingWatchVerdict.timedOut:
          unawaited(_onMatchmakingFailed(MatchmakingFailure.timedOut));
          return;
        case MatchmakingWatchVerdict.connectionLost:
          unawaited(_onMatchmakingFailed(MatchmakingFailure.connectionLost));
          return;
        case MatchmakingWatchVerdict.keepWaiting:
          break;
      }

      // No point asking the server with no link: those failures would only
      // count toward "unreachable", which is the wrong diagnosis. The
      // grace window above is what ends an outage.
      if (online && _elapsedSeconds % queuePollInterval.inSeconds == 0) {
        unawaited(_pollQueueStatus());
      }
    });
  }

  /// One round of "am I still waiting?". The reading of the answer lives in
  /// [QueueResolution] so it can be tested without any of this machinery.
  Future<void> _pollQueueStatus() async {
    if (_pollInFlight || !state.isMatchmaking) return;
    _pollInFlight = true;
    try {
      Map<String, dynamic>? status;
      try {
        status = await _multiplayerService.fetchQueueStatus();
      } catch (e) {
        AppLogger.error('Error polling matchmaking queue status', e);
        status = null; // a throw is a failed request like any other
      }

      final deadline = QueueResolution.deadlineFrom(status);
      if (deadline != null && deadline != state.matchmakingDeadlineSeconds) {
        emit(state.copyWith(matchmakingDeadlineSeconds: deadline));
      }

      switch (_queueResolution.apply(status)) {
        case QueueOutcome.keepWaiting:
          break;

        case QueueOutcome.resolved:
          // applyPolledQueueStatus feeds the same stream a pushed MatchFound
          // does, so the lobby transition is untouched — and it ignores a
          // match the push already handled.
          if (_multiplayerService.applyPolledQueueStatus(status!)) {
            _stopMatchmakingTimer();
          }

        case QueueOutcome.notQueued:
          // The server has no entry for us while we are still searching.
          // The usual cause is a socket blip: the hub deletes the queue
          // row on disconnect, and the transport reconnects without
          // telling the matchmaker. A server restart wipes the queue the
          // same way. Silently rejoin, a bounded number of times — the
          // player pressed one button and is still looking at the ring.
          await _requeue(reason: 'server reports no queue entry');

        case QueueOutcome.unreachable:
          await _onMatchmakingFailed(MatchmakingFailure.unreachable);
      }
    } finally {
      _pollInFlight = false;
    }
  }

  /// Stop matchmaking timer
  void _stopMatchmakingTimer() {
    _matchmakingTimer?.cancel();
    _matchmakingTimer = null;
    _searchClock.stop();
  }

  /// Re-enter the queue mid-search without disturbing the UI. Used when
  /// the hub connection was lost and rebuilt, or the server says it no
  /// longer has us. Budgeted by [MatchmakingWatch.takeRequeue]; when the
  /// budget is spent, or the join itself fails, the search is reported as
  /// lost rather than looping.
  Future<void> _requeue({required String reason}) async {
    if (_requeueInFlight || !state.isMatchmaking) return;
    _requeueInFlight = true;
    try {
      if (!_watch.takeRequeue()) {
        AppLogger.warning('Matchmaking re-queue budget spent ($reason)');
        await _onMatchmakingFailed(MatchmakingFailure.connectionLost);
        return;
      }
      AppLogger.warning(
        'Re-entering matchmaking ($reason), attempt '
        '${_watch.requeuesUsed}/${_watch.maxRequeues}',
      );
      final outcome = await _multiplayerService.joinMatchmaking(
        mode: state.matchmakingMode ?? MultiplayerGameMode.classic,
        playerCount: state.matchmakingPlayerCount ?? 2,
      );
      // Cancelled (or matched) while the join was in flight — nothing to
      // restore.
      if (!state.isMatchmaking || outcome == JoinQueueOutcome.matched) return;
      if (outcome != JoinQueueOutcome.joined) {
        await _onMatchmakingFailed(MatchmakingFailure.connectionLost);
        return;
      }
      // The server's clock restarted with the new row, so the ring
      // restarts with it. The hard deadline keeps counting the whole search.
      _elapsedSeconds = 0;
      emit(state.copyWith(matchmakingElapsedSeconds: 0));
    } finally {
      _requeueInFlight = false;
    }
  }

  /// The search ended without a match, for a reason the player needs to
  /// hear. [MatchmakingFailure] picks the card; all three share the exit.
  Future<void> _onMatchmakingFailed(MatchmakingFailure failure) async {
    if (!state.isMatchmaking) return;
    _stopMatchmakingTimer();
    AppLogger.warning('Matchmaking ended without a match: ${failure.name}');

    _audioService.playSound('game_over');
    _hapticService.mediumImpact();

    // Best effort: if the server is genuinely down this fails too, and the
    // entry is swept server-side anyway.
    try {
      await _multiplayerService.leaveMatchmaking();
    } catch (e) {
      if (kDebugMode) {
        print('Error leaving matchmaking after losing the server: $e');
      }
    }

    emit(
      state.copyWith(
        status: MultiplayerStatus.idle,
        isMatchmaking: false,
        matchmakingOffline: false,
        matchmakingFailure: failure,
      ),
    );
  }

  /// Cancel matchmaking
  Future<void> cancelMatchmaking() async {
    _stopMatchmakingTimer();

    try {
      _audioService.playSound('button_click');
      await _multiplayerService.leaveMatchmaking();

      emit(
        state.copyWith(status: MultiplayerStatus.idle, clearMatchmaking: true),
      );
    } catch (e) {
      AppLogger.error('Error canceling matchmaking', e);
      emit(state.copyWith(errorCode: MultiplayerError.generic));
    }
  }

  /// From the result screen: dump the finished room and immediately
  /// re-queue for another quick match.
  Future<void> queueAgain() async {
    await leaveGame();
    await quickMatch(MultiplayerGameMode.classic);
  }

  /// Clear matchmaking timeout state (to dismiss the timeout message)
  void clearMatchmakingTimeout() {
    emit(
      state.copyWith(clearMatchmakingFailure: true, clearMatchmaking: true),
    );
  }

  /// Attempt to reconnect to a game after disconnect. Stays in
  /// [MultiplayerStatus.reconnecting] until the server settles it: a
  /// MatchResumed/Tick snapshot or a lobby game update flips us back,
  /// ReconnectFailed (or the local timeout below) gives up.
  Future<bool> attemptReconnect() async {
    emit(
      state.copyWith(status: MultiplayerStatus.reconnecting, isLoading: true),
    );

    try {
      final success = await _multiplayerService.attemptReconnect();

      if (success) {
        await _startListening();
        _startReconnectTimeout();
        return true;
      } else {
        _audioService.playSound('game_over');
        _giveUpOnMatch(MultiplayerError.reconnectFailed);
        return false;
      }
    } catch (e) {
      AppLogger.error('Error attempting reconnect', e);
      _giveUpOnMatch(MultiplayerError.reconnectFailed);
      return false;
    }
  }

  /// If nothing settles a pending reconnect (no snapshot, no game
  /// update, no ReconnectFailed), stop waiting instead of leaving the
  /// player on a frozen board forever.
  void _startReconnectTimeout() {
    _reconnectTimeoutTimer?.cancel();
    _reconnectTimeoutTimer = Timer(const Duration(seconds: 12), () {
      if (state.status == MultiplayerStatus.reconnecting) {
        _giveUpOnMatch(MultiplayerError.connectionLost);
      }
    });
  }

  void _cancelReconnectTimeout() {
    _reconnectTimeoutTimer?.cancel();
    _reconnectTimeoutTimer = null;
  }

  /// Terminal exit from a match we can no longer reach: clear the match
  /// state and surface an error code. The game screen reacts to the
  /// status change by returning to the lobby.
  void _giveUpOnMatch(MultiplayerError code) {
    _cancelReconnectTimeout();
    _stopMatchEndWatchdog();
    if (code == MultiplayerError.matchEndedAway) {
      // The match is over, not merely out of reach: anything still in
      // flight for it is late. Its rewards come from the settlement, which
      // is worth asking for now rather than at the next trigger.
      _endedGameId = _matchGameId ?? _endedGameId;
      unawaited(_settlementService.syncPending());
    }
    _matchActive = false;
    _predictor.reset();
    if (_matchTimer.isRunning) _matchTimer.stop();
    emit(
      state.copyWith(
        status: MultiplayerStatus.idle,
        isLoading: false,
        clearGame: true,
        errorCode: code,
      ),
    );
  }

  /// Utility methods for UI
  String getPlayerDisplayName(String userId) {
    final player = state.currentGame?.players
        .where((p) => p.userId == userId)
        .toList()
        .firstOrNull;
    return player?.publicLabel ?? 'Unknown Player';
  }

  /// Winner display name
  String? get winner {
    if (state.currentGame?.winnerId == null) return null;
    return getPlayerDisplayName(state.currentGame!.winnerId!);
  }

  /// Check if game is ready to start (all players ready)
  bool get isReadyToStart => state.currentGame?.canStart ?? false;

  /// Check if game is actively playing
  bool get isGameActive =>
      state.currentGame?.status == MultiplayerGameStatus.playing;

  /// Check if game is finished
  bool get isGameFinished => state.currentGame?.isFinished ?? false;

  /// Get formatted room code for display (XXX-XXX format)
  String? get formattedRoomCode {
    final code = _multiplayerService.currentRoomCode;
    if (code == null) return null;

    // Format as XXX-XXX
    if (code.length == 6) {
      return '${code.substring(0, 3)}-${code.substring(3)}';
    }
    return code;
  }

  /// Get raw room code
  String? get roomCode => _multiplayerService.currentRoomCode;

  /// Get game duration since start
  Duration? get gameDuration {
    if (state.currentGame?.startedAt == null) return null;
    return DateTime.now().difference(state.currentGame!.startedAt!);
  }

  /// Start the game (host only)
  Future<bool> startGame() async {
    if (!isHost) return false;

    // Show loading state
    emit(state.copyWith(isLoading: true));

    try {
      _audioService.playSound('game_start');
      _hapticService.mediumImpact();

      final success = await _multiplayerService.startGame();
      if (!success) {
        emit(
          state.copyWith(
            errorCode: MultiplayerError.startFailed,
            isLoading: false,
          ),
        );
        return false;
      }

      // Set timeout - if no GameStarting received in 5 seconds, show error
      _startGameTimeoutTimer?.cancel();
      _startGameTimeoutTimer = Timer(const Duration(seconds: 5), () {
        if (state.isLoading && state.status != MultiplayerStatus.playing) {
          emit(
            state.copyWith(
              errorCode: MultiplayerError.startTimeout,
              isLoading: false,
            ),
          );
        }
      });

      return success;
    } catch (e) {
      AppLogger.error('Error starting game', e);
      emit(
        state.copyWith(
          errorCode: MultiplayerError.startFailed,
          isLoading: false,
        ),
      );
      return false;
    }
  }

  /// Clear error message
  void clearError() {
    emit(state.copyWith(clearError: true));
  }

  /// Private helper methods
  Future<void> _startListening() async {
    _stopListening();

    // Listen to game updates
    _gameSubscription = _multiplayerService.gameStream.listen(
      (game) {
        if (game == null) return;
        _applyGameUpdate(game);
      },
      onError: (error) {
        AppLogger.error('Game stream error', error);
        emit(state.copyWith(errorCode: MultiplayerError.generic));
      },
    );

    // Listen to game actions
    _actionsSubscription = _multiplayerService.gameActionsStream.listen(
      (action) {
        _handleGameAction(action);
      },
      onError: (error) {
        if (kDebugMode) {
          print('Game actions stream error: $error');
        }
      },
    );

    // Immediately emit the current game state (since broadcast streams don't replay)
    final currentGame = _multiplayerService.currentGame;
    if (currentGame != null) {
      _applyGameUpdate(currentGame);
    }
  }

  /// Fold a lobby-level game update into the cubit state.
  void _applyGameUpdate(MultiplayerGame game) {
    // Any game update means the connection is alive again (e.g. the
    // ReconnectSuccess state replay) — a pending reconnect has settled.
    _cancelReconnectTimeout();
    MultiplayerStatus newStatus = state.status;
    bool shouldClearLoading = false;
    bool clearStaleError = false;

    if (game.status == MultiplayerGameStatus.starting) {
      // Game is starting (countdown) - clear loading state
      shouldClearLoading = true;
      _startGameTimeoutTimer?.cancel();
      _stopReadyDeadline();
      _startCountdownWatchdog();
    } else if (game.status == MultiplayerGameStatus.playing) {
      newStatus = MultiplayerStatus.playing;
      shouldClearLoading = true;
      // Counted here, once per match, for every player. It used to fire only
      // from the host's startGame(), so matchmade games (which no client
      // starts) never logged it: 71 users "started" against 407 who finished.
      if (_startTrackedGameId != game.id) {
        _startTrackedGameId = game.id;
        _analytics.trackMultiplayerGameStarted();
      }
      // Same reasoning as a fresh snapshot: the server says this match is
      // live, which settles any error from before it was.
      clearStaleError = MultiplayerRecovery.provesMatchLive(game.status);
      _startGameTimeoutTimer?.cancel();
      _stopReadyDeadline();
      _stopCountdownWatchdog();
    } else if (game.isFinished) {
      // Stats + rewards ride on the GameEnded payload (matchEndStream),
      // not on this status flip.
      newStatus = MultiplayerStatus.finished;
      shouldClearLoading = true;
      _endedGameId = game.id.isNotEmpty ? game.id : _matchGameId;
      _stopReadyDeadline();
      _stopCountdownWatchdog();
      if (state.matchEnd == null) _armMatchEndWatchdog();
    } else if (game.status == MultiplayerGameStatus.waiting) {
      newStatus = MultiplayerStatus.inLobby;
    }

    // Keep the visible lobby deadline in step with readiness the moment it
    // changes, rather than up to a second later on the next tick.
    final lobbyDeadlineRunning =
        _readyDeadlineTimer != null &&
        game.status == MultiplayerGameStatus.waiting;
    final everyoneReady = lobbyDeadlineRunning && _everyoneReady(game);

    emit(
      state.copyWith(
        status: newStatus,
        currentGame: game,
        isLoading: shouldClearLoading ? false : null,
        clearError: clearStaleError,
        readyDeadlineSeconds: lobbyDeadlineRunning && !everyoneReady
            ? _readyRemaining
            : null,
        clearReadyDeadline: lobbyDeadlineRunning && everyoneReady,
        hostStartDeadlineSeconds: everyoneReady ? _hostStartRemaining : null,
        clearHostStartDeadline: !everyoneReady,
      ),
    );

    // The lobby no longer starts itself. Both players press READY and the
    // host presses START — see _startReadyDeadline for why a matchmade
    // lobby still cannot sit here forever.
  }

  /// Arm the matchmade READY deadline.
  ///
  /// A matchmade lobby used to skip the ready check entirely: the server
  /// created both player rows pre-ready and the host auto-started, so a
  /// player was dropped into a live match having pressed nothing. Both
  /// halves of that are gone, which restores consent but reintroduces the
  /// problem auto-ready existed to dodge — two strangers, either of whom
  /// may simply walk away, with no way to talk to each other.
  ///
  /// So the check is bounded. Thirty seconds, counted down visibly, and if
  /// both sides have not confirmed by then the room is abandoned and
  /// whoever is still here goes back to the queue to find someone else.
  /// Nobody is stranded, and nobody is force-started into a match.
  ///
  /// The READY clock only runs while someone seated is not ready. It used to
  /// keep running after both players had confirmed, and with no START from
  /// the host inside the remaining seconds both were kicked for "not being
  /// ready" (seen in production: both ready 23 s in, abandoned at 30 s). Once
  /// everyone is ready a second, longer clock bounds the wait for START, so
  /// a host who walks away cannot strand the guest either.
  ///
  /// One ticker drives both, and each clock keeps what it has left when the
  /// other takes over. An un-ready resumes the READY clock with its remaining
  /// seconds rather than a fresh thirty: refilling it would let a READY
  /// toggle hold the lobby open forever, and the lobby's whole life stays
  /// bounded by the two budgets added together.
  void _startReadyDeadline() {
    _readyDeadlineTimer?.cancel();
    _readyRemaining = readyDeadlineSeconds;
    _hostStartRemaining = hostStartDeadlineSeconds;
    _readyDeadlineTimer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => _onLobbyDeadlineTick(),
    );
  }

  /// Every seated seat is filled and every seated player has confirmed.
  static bool _everyoneReady(MultiplayerGame? game) =>
      game != null &&
      game.status == MultiplayerGameStatus.waiting &&
      game.players.length >= game.maxPlayers &&
      game.canStart;

  void _onLobbyDeadlineTick() {
    if (isClosed) {
      _stopReadyDeadline();
      return;
    }
    if (_everyoneReady(state.currentGame)) {
      _hostStartRemaining--;
      if (_hostStartRemaining > 0) {
        emit(
          state.copyWith(
            hostStartDeadlineSeconds: _hostStartRemaining,
            clearReadyDeadline: true,
          ),
        );
        return;
      }
      _stopReadyDeadline();
      unawaited(_abandonLobby(MultiplayerError.hostDidNotStart));
      return;
    }

    _readyRemaining--;
    if (_readyRemaining > 0) {
      emit(
        state.copyWith(
          readyDeadlineSeconds: _readyRemaining,
          clearHostStartDeadline: true,
        ),
      );
      return;
    }
    _stopReadyDeadline();
    unawaited(_abandonLobby(MultiplayerError.readyTimeout));
  }

  void _stopReadyDeadline() {
    _readyDeadlineTimer?.cancel();
    _readyDeadlineTimer = null;
  }

  /// Watch the gap between GameStarting and GameStarted.
  ///
  /// The server runs its 3s countdown inside a fire-and-forget `Task.Run`
  /// and only then flips the match to Playing. If that task dies — process
  /// recycle, an unhandled throw — no GameStarted is ever broadcast and
  /// both clients sit on the countdown overlay forever, because the
  /// existing start timeout was already cancelled the moment GameStarting
  /// arrived. This covers the second half of that handoff.
  ///
  /// Generous on purpose: the countdown the server announced, plus seven
  /// seconds for the engine to spin the room up and the snapshot to land.
  /// It is a last resort against a hang, not a latency budget.
  void _startCountdownWatchdog() {
    _countdownWatchdog?.cancel();
    _countdownWatchdog = Timer(
      Duration(seconds: state.countdownSeconds + 7),
      () {
        if (state.status == MultiplayerStatus.playing) return;
        emit(
          state.copyWith(
            errorCode: MultiplayerError.startTimeout,
            isLoading: false,
          ),
        );
      },
    );
  }

  void _stopCountdownWatchdog() {
    _countdownWatchdog?.cancel();
    _countdownWatchdog = null;
  }

  /// Deadline expired with someone still unready: leave the room and stop.
  ///
  /// This used to requeue automatically, on the reasoning that from the
  /// player's side nothing had gone wrong — they asked for a match and were
  /// still waiting. That reasoning holds only when requeueing has a chance of
  /// working. With an opponent that could never become ready it produced an
  /// unbreakable cycle of thirty-second lobbies, and the player had no way to
  /// tell that anything was wrong, because each requeue also cleared the
  /// error that would have explained it.
  ///
  /// So it surfaces the reason and stops. Searching again is one tap, and it
  /// is the player's tap — which also means an idle app cannot sit there
  /// queueing against the server indefinitely.
  ///
  /// [reason] says which clock ran out: [MultiplayerError.readyTimeout] when
  /// somebody never confirmed, [MultiplayerError.hostDidNotStart] when
  /// everyone had and the host never pressed START.
  Future<void> _abandonLobby(MultiplayerError reason) async {
    try {
      unawaited(
        _analytics.trackVersusLobbyClosed(
          reason: reason == MultiplayerError.hostDidNotStart
              ? 'host_did_not_start'
              : 'ready_timeout',
        ),
      );
    } catch (e) {
      AppLogger.error('Versus analytics failed', e);
    }
    try {
      await leaveGame();
    } catch (_) {
      // Leaving is best-effort: the room is being abandoned either way,
      // and the server drops an unready Waiting room on disconnect.
    }
    if (isClosed) return;

    emit(
      state.copyWith(
        status: MultiplayerStatus.idle,
        errorCode: reason,
        clearGame: true,
        clearReadyDeadline: true,
        clearHostStartDeadline: true,
        isMatchmaking: false,
      ),
    );
  }

  /// A match flipped to finished without its [MatchEndResult]. Normally the
  /// result follows within milliseconds (the service now sends it first);
  /// if it never comes, `finished` with no result is a dead end — the result
  /// screen has nothing to show and nothing moves it on. After a short wait
  /// this gives up the way a match that ended out of reach does: idle plus
  /// [MultiplayerError.matchEndedAway], which the screen already treats as a
  /// stranded exit. The rewards are not lost — they come from the
  /// settlement, which [_giveUpOnMatch] asks for.
  void _armMatchEndWatchdog() {
    _matchEndWatchdog?.cancel();
    _matchEndWatchdog = Timer(matchEndWatchdogDelay, () {
      _matchEndWatchdog = null;
      if (isClosed) return;
      if (state.status == MultiplayerStatus.finished &&
          state.matchEnd == null) {
        AppLogger.warning('Match finished without a result; leaving it');
        _giveUpOnMatch(MultiplayerError.matchEndedAway);
      }
    });
  }

  void _stopMatchEndWatchdog() {
    _matchEndWatchdog?.cancel();
    _matchEndWatchdog = null;
  }

  /// Fold an authoritative snapshot into the state. The first snapshot
  /// of a match resets the per-match bookkeeping and starts the
  /// fallback duration stopwatch.
  /// Snapshot arrival stats for the per-match summary: a snake that sits
  /// still for seconds is the stream stalling, not the board.
  Duration? _lastSnapshotAt;
  int _snapshotCount = 0;
  int _lateSnapshots = 0;
  Duration _maxSnapshotGap = Duration.zero;

  void _handleSnapshot(MatchSnapshot snapshot) {
    // A Tick that trails GameEnded belongs to a match that is over. Folding
    // it in flipped finished back to playing, restarted the per-match
    // bookkeeping below and made the D-pad steerable again.
    if (!MultiplayerRecovery.acceptsSnapshot(
      status: state.status,
      hasMatchEnd: state.matchEnd != null,
      currentGameId: _multiplayerService.currentGameId,
      endedGameId: _endedGameId,
    )) {
      return;
    }
    if (!_matchActive) {
      _matchActive = true;
      _myAliveLastTick = true;
      _predictor.reset();
      _predictor.localClock = _multiplayerService.isLocalMatch;
      final rookieArm = _multiplayerService.rookieArm;
      if (rookieArm != null) unawaited(_analytics.setVersusRookieArm(rookieArm));
      _matchTimer
        ..reset()
        ..start();
      _lastSnapshotAt = null;
      _snapshotCount = 0;
      _lateSnapshots = 0;
      _maxSnapshotGap = Duration.zero;
      if (Autopilot.enabled) {
        FrameStatsLogger.instance.start();
        vsLog(
          'match started: game=${_multiplayerService.currentGameId} '
          'tick=${snapshot.tick} tickMs=${snapshot.tickMs} '
          'board=${_multiplayerService.boardSize} '
          'players=${snapshot.players.map((p) => p.username).join(" vs ")}',
        );
      }
    }
    final arrived = _predictionClock.elapsed;
    final last = _lastSnapshotAt;
    if (last != null) {
      final gap = arrived - last;
      if (gap > _maxSnapshotGap) _maxSnapshotGap = gap;
      if (gap > const Duration(milliseconds: 400)) {
        _lateSnapshots++;
        // Profiling (LB_AUTOPILOT): the tick number lets two devices'
        // logs be lined up — the same late ticks on both means the delay is
        // upstream of the Wi-Fi.
        if (Autopilot.enabled) {
          vsLog('late snapshot: tick ${snapshot.tick} after ${gap.inMilliseconds}ms');
        }
      }
    }
    _lastSnapshotAt = arrived;
    _snapshotCount++;

    final currentUserId = this.currentUserId;

    // Reconcile the local prediction first. An OLDER tick than the one
    // already shown (a reply racing the broadcast) is dropped outright:
    // drawing it would run both snakes backwards for a frame, and folding
    // its lower score in would replay the eat chirp on the next tick.
    final fit = _predictor.onSnapshot(
      snapshot,
      userId: currentUserId ?? '',
      boardSize: _multiplayerService.boardSize,
      receivedAt: _predictionClock.elapsed,
    );
    if (fit == SnapshotFit.stale) return;

    // Cosmetic snapshot-diff feedback: crash feedback the tick my snake
    // dies. Purely presentational — the server already settled the
    // outcome. The eat chirp is NOT here: it plays when the board shows the
    // bite (playLocalEatFeedback), which is not when the snapshot lands.
    final me = currentUserId != null
        ? snapshot.playerByUserId(currentUserId)
        : null;
    if (me != null) {
      if (_myAliveLastTick && !me.alive) {
        _audioService.playSound('game_over');
        _hapticService.heavyImpact();
      }
      _myAliveLastTick = me.alive;
    }

    // A snapshot settles any pending reconnect and swaps the local input
    // echo for whatever the predictor still has in flight after this tick.
    _cancelReconnectTimeout();
    emit(
      MultiplayerRecovery.afterSnapshot(
        state,
        snapshot: snapshot,
        boardSize: _multiplayerService.boardSize,
        intentDirection: _predictor.lastPendingDirection,
        localPrediction: _predictor.prediction,
      ),
    );

    if (Autopilot.enabled) _autopilotStep(snapshot, me);
  }

  /// Profiling only (LB_AUTOPILOT): steer through [changeDirection], the
  /// D-pad's path, and log the link every 50 snapshots.
  void _autopilotStep(MatchSnapshot snapshot, MatchPlayerState? me) {
    if (_snapshotCount % 50 == 0) {
      vsLog(
        'link @tick ${snapshot.tick}: snapshots $_snapshotCount, round trip '
        '~${_predictor.roundTrip.inMilliseconds}ms, longest gap '
        '${_maxSnapshotGap.inMilliseconds}ms, $_lateSnapshots gaps >400ms, '
        'corrections ${_predictor.mispredictions}/${_predictor.predictionsChecked}',
      );
    }
    final userId = _userService.currentUser?.uid;
    if (me == null || userId == null || !canSteer) return;
    final heading = _predictor.lastPendingDirection ?? me.direction;
    final next = versusAutopilotDirection(
      snapshot: snapshot,
      userId: userId,
      boardSize: _multiplayerService.boardSize,
      heading: heading,
      lookAhead: !_predictor.localClock,
    );
    if (next != null && next != heading) changeDirection(next);
  }

  @override
  void onChange(Change<MultiplayerState> change) {
    super.onChange(change);
    _trackVersusTransition(change.currentState, change.nextState);
    if (Autopilot.enabled &&
        change.currentState.status != change.nextState.status) {
      vsLog(
        'status ${change.currentState.status.name} -> '
        '${change.nextState.status.name}'
        '${change.nextState.errorCode != null ? ' (error ${change.nextState.errorCode!.name})' : ''}',
      );
    }
  }

  /// Versus diagnostics (see VersusEvents), derived from state transitions so
  /// every path into these states is counted exactly once.
  void _trackVersusTransition(MultiplayerState from, MultiplayerState to) {
    if (from.status == to.status) return;
    final wasLive = from.status == MultiplayerStatus.playing ||
        from.status == MultiplayerStatus.reconnecting;
    try {
      if (from.status == MultiplayerStatus.playing &&
          to.status == MultiplayerStatus.reconnecting) {
        unawaited(_analytics.trackVersusConnection(stage: 'reconnecting'));
      } else if (from.status == MultiplayerStatus.reconnecting &&
          to.status == MultiplayerStatus.playing) {
        unawaited(_analytics.trackVersusConnection(stage: 'recovered'));
      } else if (wasLive && to.status == MultiplayerStatus.idle) {
        final stage = switch (to.errorCode) {
          MultiplayerError.matchEndedAway => 'ended_away',
          MultiplayerError.connectionLost => 'lost',
          _ => null,
        };
        if (stage != null) {
          unawaited(_analytics.trackVersusConnection(stage: stage));
        }
      }
      // versus_lobby_closed is tracked in _abandonLobby: leaveGame() takes
      // the lobby to idle before the reason is attached, so it is not a
      // single transition here.
    } catch (e) {
      AppLogger.error('Versus analytics failed', e);
    }
  }

  /// The eat chirp for one of my bites, played when the board SHOWS it —
  /// my snake reaching the food on screen (see
  /// `MultiplayerFlameGame.onLocalFoodEaten`). Playing it when the snapshot
  /// arrived put it ahead of or behind the picture by however far the
  /// render clock was from the arrival.
  void playLocalEatFeedback() {
    _audioService.playSound('eat');
    _hapticService.lightImpact();
  }

  /// One line per match on how often the predicted step matched the
  /// server's. Mispredictions are expected now and then (an input that
  /// reached the server a tick later or earlier than estimated); a high
  /// rate means the arrival estimate is off for this connection.
  void _logPredictionAccuracy() {
    final checked = _predictor.predictionsChecked;
    if (checked == 0) return;
    AppLogger.game(
      'Local prediction: ${_predictor.mispredictions}/$checked steps '
      'corrected, round trip ~${_predictor.roundTrip.inMilliseconds}ms; '
      'snapshots $_snapshotCount, longest gap '
      '${_maxSnapshotGap.inMilliseconds}ms, $_lateSnapshots gaps over 400ms',
    );
  }

  /// Handle the server's GameEnded verdict: record stats, credit
  /// rewards (both guarded to fire once per match), and surface the
  /// result to the screen.
  ///
  /// Everything before the emit is side effects (sound, analytics, the
  /// settlement fetch); each is guarded so none of them can stop the result
  /// reaching the screen. A throw there used to leave the client on
  /// `finished` with no result — a screen with nothing to show and no way on.
  void _handleMatchEnd(MatchEndResult result) {
    if (isClosed) return;
    _startGameTimeoutTimer?.cancel();
    _stopCountdownWatchdog();
    _stopReadyDeadline();
    _cancelReconnectTimeout();
    _stopMatchEndWatchdog();
    if (_matchTimer.isRunning) _matchTimer.stop();
    _endedGameId = _matchGameId ?? _endedGameId;

    void guarded(String what, void Function() action) {
      try {
        action();
      } catch (e) {
        AppLogger.error('Match end: $what failed', e);
      }
    }

    final currentUserId = this.currentUserId;
    final won = currentUserId != null && result.isWinner(currentUserId);

    guarded('feedback', () {
      if (won) {
        _audioService.playSound('victory');
        _hapticService.heavyImpact();
      } else {
        _audioService.playSound('defeat');
        _hapticService.mediumImpact();
      }
    });
    guarded('analytics', () {
      final myResult = currentUserId != null
          ? result.playerByUserId(currentUserId)
          : null;
      _analytics.trackMultiplayerGameEnded(
        score: myResult?.score ?? 0,
        result: won ? 'win' : (result.isDraw ? 'draw' : 'loss'),
      );
    });

    // Rewards and statistics are NOT applied from this broadcast any more.
    // They come from the server's settlement for this match, fetched here and
    // repaired on the next launch if this fetch fails — which is the whole
    // point: a socket that died a second earlier used to lose them outright,
    // with nothing anywhere recording that anything was owed.
    // Rewards are shown as processing until the settlement lands. The fetch
    // retries on its own (backoff, connectivity, next launch), so a failure
    // here is a delay rather than a loss.
    guarded('settlement fetch', () {
      unawaited(_settlementService.syncPending());
    });
    guarded('versus achievements', () {
      final pipeline = _endPipeline;
      final gameId = _matchGameId;
      if (pipeline == null || currentUserId == null) return;
      if (gameId != null && gameId == _achievementsGameId) return;
      _achievementsGameId = gameId;
      final me = result.playerByUserId(currentUserId);
      final bestOther = result.players
          .where((p) => p.userId != currentUserId)
          .fold<int?>(null, (m, p) => m == null || p.score > m ? p.score : m);
      unawaited(pipeline.recordVersusAchievements(
        won: won,
        botSkill: _multiplayerService.botSkill,
        winMargin: (me?.score ?? 0) - (bestOther ?? 0),
      ));
    });

    if (Autopilot.enabled) {
      guarded('autopilot log', () {
        vsLog(
          'match ended: ${won ? 'WIN' : (result.isDraw ? 'DRAW' : 'LOSS')} '
          'reason=${result.reason} after ${_matchTimer.elapsed.inSeconds}s; '
          '${result.players.map((p) => '${p.username} ${p.score}pts ${p.alive ? 'alive' : 'dead(${p.deathReason})'}').join(', ')}; '
          'snapshots $_snapshotCount, round trip ~${_predictor.roundTrip.inMilliseconds}ms, '
          'longest gap ${_maxSnapshotGap.inMilliseconds}ms, $_lateSnapshots gaps >400ms, '
          'corrections ${_predictor.mispredictions}/${_predictor.predictionsChecked}',
        );
      });
    }
    guarded('prediction log', _logPredictionAccuracy);
    guarded('match quality', () {
      final checked = _predictor.predictionsChecked;
      unawaited(
        _analytics.trackVersusMatchQuality(
          roundTripMs: _predictor.roundTrip.inMilliseconds,
          lateSnapshots: _lateSnapshots,
          maxGapMs: _maxSnapshotGap.inMilliseconds,
          correctionPct:
              checked == 0 ? 0 : (_predictor.mispredictions * 100 ~/ checked),
          result: won ? 'win' : (result.isDraw ? 'draw' : 'loss'),
          local: _predictor.localClock,
          botSkill: _multiplayerService.botSkill,
        ),
      );
    });
    _matchActive = false;
    _predictor.reset();
    _settlingGameId = _matchGameId;
    emit(
      state.copyWith(
        status: MultiplayerStatus.finished,
        matchEnd: result,
        isLoading: false,
        settlementStatus: SettlementStatus.processing,
      ),
    );
  }

  void _stopListening() {
    _gameSubscription?.cancel();
    _actionsSubscription?.cancel();
    _gameSubscription = null;
    _actionsSubscription = null;
  }

  void _stopMatchmakingListener() {
    _matchmakingSubscription?.cancel();
    _matchmakingSubscription = null;
  }

  void _handleGameAction(MultiplayerGameAction action) {
    if (kDebugMode) {
      print('Received action: ${action.actionType} from ${action.playerId}');
    }

    switch (action.actionType) {
      // Server announces the countdown length in GameStarting; feed it
      // to the lobby overlay so a server-side tuning change can't drift.
      case 'game_starting':
        final seconds =
            (action.data['countdown_seconds'] as num?)?.toInt() ?? 3;
        emit(state.copyWith(countdownSeconds: seconds));
        unawaited(
          _multiplayerService.measureLink(_predictor.recordRoundTrip),
        );
        break;

      // The socket dropped and the transport is retrying on its own. The
      // board froze with nothing saying why: status stayed `playing` for the
      // whole outage. Say so now. No local timeout here — the transport's
      // retry schedule is bounded and ends in connection_restored or
      // connection_lost, both of which settle this.
      case 'connection_reconnecting':
        if (state.status == MultiplayerStatus.playing) {
          emit(state.copyWith(status: MultiplayerStatus.reconnecting));
        }
        break;

      // The transport is back and the service has asked the server to
      // re-seat us (Reconnect). The answer settles it: ReconnectSuccess /
      // MatchResumed back to playing, ReconnectFailed (a match that ended
      // while we were offline) straight to matchEndedAway. The timeout only
      // covers an answer that never comes.
      case 'connection_restored':
        if (state.status == MultiplayerStatus.reconnecting) {
          _startReconnectTimeout();
        }
        break;

      // The transport gave up (auto-reconnect exhausted or hard drop).
      // Only mid-match does this need active recovery — the lobby
      // reconnects lazily on the next user action.
      case 'connection_lost':
        if (state.status == MultiplayerStatus.playing ||
            state.status == MultiplayerStatus.reconnecting) {
          unawaited(attemptReconnect());
        } else if (state.isMatchmaking) {
          // The hub gave up mid-search. The server deleted our queue row
          // when the socket went, so re-enter — joinMatchmaking rebuilds
          // the socket on the way. With no link at all there is nothing to
          // rebuild yet; the watch's grace window handles that case.
          if (_connectivity?.hasInternetAccess ?? true) {
            unawaited(_requeue(reason: 'hub connection lost'));
          }
        }
        break;

      // The server revalidated the room when the countdown expired and
      // refused to start it — someone left, dropped, or un-readied in those
      // three seconds. Before the server had this check the match started
      // anyway and the client sat on a countdown overlay that never resolved.
      case 'countdown_cancelled':
        _stopCountdownWatchdog();
        _stopReadyDeadline();
        emit(
          state.copyWith(
            status: MultiplayerStatus.idle,
            errorCode: MultiplayerError.startFailed,
            isLoading: false,
            clearGame: true,
            clearReadyDeadline: true,
          ),
        );
        break;

      // The server refused the reconnect (match ended, window expired,
      // or the room is gone). Without this, the player stayed on a
      // frozen board forever.
      case 'reconnect_failed':
        if (state.status == MultiplayerStatus.playing ||
            state.status == MultiplayerStatus.reconnecting) {
          _giveUpOnMatch(MultiplayerError.matchEndedAway);
        }
        break;

      // Opponent presence changes render from the per-player `connected`
      // flag in each snapshot; reconnect_success is followed by the
      // game-state replay which _applyGameUpdate folds in.
      default:
        break;
    }
  }

  @override
  Future<void> close() {
    _stopListening();
    _stopMatchmakingListener();
    _stopMatchmakingTimer();
    _startGameTimeoutTimer?.cancel();
    _stopReadyDeadline();
    _stopCountdownWatchdog();
    _stopMatchEndWatchdog();
    _reconnectTimeoutTimer?.cancel();
    _rejectedInputClearTimer?.cancel();
    _errorSubscription?.cancel();
    _snapshotSubscription?.cancel();
    _matchEndSubscription?.cancel();
    _settlementSubscription?.cancel();
    _multiplayerService.dispose();
    return super.close();
  }
}
