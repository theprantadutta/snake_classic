import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:snake_classic/design/lb_motion.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/models/input_result.dart';
import 'package:snake_classic/models/match_snapshot.dart';
import 'package:snake_classic/presentation/bloc/auth/auth_cubit.dart';
import 'package:snake_classic/presentation/bloc/game/game_settings_cubit.dart';
import 'package:snake_classic/presentation/bloc/multiplayer/multiplayer_cubit.dart';
import 'package:snake_classic/presentation/bloc/theme/theme_cubit.dart';
import 'package:snake_classic/router/routes.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/utils/direction.dart';
import 'package:snake_classic/utils/game_animations.dart';
import 'package:snake_classic/widgets/game_bottom_bar.dart';
import 'package:snake_classic/widgets/board_frame.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/widgets/lb_screens/versus/versus_match_widgets.dart';
import 'package:snake_classic/widgets/lb_screens/versus/versus_widgets.dart';
import 'package:snake_classic/widgets/multiplayer_flame_board.dart';
import 'package:snake_classic/widgets/swipe_control_zone.dart';
import 'package:snake_classic/widgets/swipe_detector.dart';
import 'package:snake_classic/widgets/screen_shake.dart';
import 'package:snake_classic/widgets/arcade_snackbar.dart';
import 'package:snake_classic/utils/upper_case.dart';

/// The live 1v1 match screen (Living Board renders 19 and 20).
/// Server-authoritative: everything on screen (both snakes, food, scores,
/// deaths, the final result) renders from the engine snapshots in
/// [MultiplayerState.snapshot] — the only thing this screen sends is
/// direction inputs via [MultiplayerCubit.changeDirection].
class MultiplayerGameScreen extends StatefulWidget {
  const MultiplayerGameScreen({super.key});

  @override
  State<MultiplayerGameScreen> createState() => _MultiplayerGameScreenState();
}

class _MultiplayerGameScreenState extends State<MultiplayerGameScreen>
    with WidgetsBindingObserver, TickerProviderStateMixin {
  late FocusNode _keyboardFocusNode;

  // Juice effects controller (like single-player)
  late GameJuiceController _juiceController;

  // Animation controllers for UI polish
  late AnimationController _gestureIndicatorController;
  Direction? _lastSwipeDirection;

  /// What the swipe pad's compass shows: the last turn, accepted or refused.
  final ValueNotifier<LBSwipeCue?> _swipeCue = ValueNotifier(null);

  // The verdict is derived from the cubit's state, not from one listener
  // event. It used to be a single shot (listener sees matchEnd go
  // null -> set, waits, shows), so a State built after matchEnd was set (a
  // remount, or a duplicate game route from the lobby) never showed it, and
  // the winner sat on a frozen LIVE board. [_syncWithMatch] re-reads the
  // state from the listener AND once after the first frame.

  /// The verdict has been shown at least once (it can be shown again from
  /// Back). Only set once the dialog is actually on its way up.
  bool _resultDialogShown = false;

  /// The result dialog is on screen right now.
  bool _resultDialogOpen = false;

  /// The death-shake beat before the verdict; non-null while one is pending.
  Timer? _resultTimer;

  /// Armed when the server says the match finished but no result came with
  /// it; if none arrives in [_noResultGrace] the screen goes to the lobby.
  Timer? _noResultTimer;
  static const _noResultGrace = Duration(seconds: 3);

  /// Snapshots arrive several times a second; this long without one means
  /// the link is gone even if the transport has not said so yet (a short
  /// Wi-Fi drop showed nothing at all).
  Timer? _stallTimer;
  bool _stalled = false;
  MatchSnapshot? _lastSeenSnapshot;
  static const _stallAfter = Duration(seconds: 2);

  bool _exiting = false;
  bool _juiceAliveLastTick = true;

  /// Match clock at the snapshot where my snake was first seen dead — the
  /// SURVIVED row on the result. Null while alive (survived = the match).
  int? _mySurvivedMs;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    // Note: the status bar is hidden app-wide via WindowInsetsController in
    // MainActivity.kt — no per-screen tweak needed. The nav bar stays
    // visible for back-gesture access.

    _keyboardFocusNode = FocusNode();

    // Initialize juice controller for screen shake and effects
    _juiceController = GameJuiceController();

    // Gesture indicator animation
    _gestureIndicatorController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _keyboardFocusNode.requestFocus();
      // BlocListener never fires for the state it starts with, so a screen
      // built after the match already ended would otherwise wait forever.
      final state = context.read<MultiplayerCubit>().state;
      _watchForStall(state);
      _syncWithMatch(state);
    });
  }

  @override
  void dispose() {
    _resultTimer?.cancel();
    _noResultTimer?.cancel();
    _stallTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    _keyboardFocusNode.dispose();
    _juiceController.dispose();
    _gestureIndicatorController.dispose();
    _swipeCue.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // The match kept ticking on the server while we were backgrounded;
      // if the transport dropped, this rejoins and pulls a MatchResumed
      // snapshot. No-op when still connected.
      final cubit = context.read<MultiplayerCubit>();
      if (cubit.state.status == MultiplayerStatus.playing ||
          cubit.state.status == MultiplayerStatus.reconnecting) {
        cubit.attemptReconnect();
      }
    }
  }

  /// Who "me" is on this screen: the ONE place it is decided, used for the
  /// board, the HUD and the winner check alike.
  ///
  /// It reads the multiplayer cubit's own id, the same one the cubit uses to
  /// decide the winner, so screen and cubit can never disagree about who won
  /// (this used to read AuthCubit while the cubit read UnifiedUserService).
  String? get _currentUserId => context.read<MultiplayerCubit>().currentUserId;

  /// A press on the two-button layout, resolved off my snake's heading
  /// and then handled exactly like a swipe.
  void _handleRelativeTurn(RelativeTurn turn) {
    final target = context.read<MultiplayerCubit>().relativeTarget(turn);
    if (target != null) _handleSwipe(target);
  }

  void _handleSwipe(Direction direction) {
    // A drag still in flight when the match screen is replaced keeps
    // delivering moves; reading context then throws (same class as Sentry
    // SNAKE-CLASSIC-FLUTTER-2C, fixed for solo in c58b2e9).
    if (!mounted) return;

    // One result, one owner of the feedback.
    //
    // This used to call the cubit and then unconditionally add its own
    // selectionClick and success animation. The cubit already emits a
    // lightImpact for an accepted input, so an accepted turn buzzed TWICE —
    // and a refused or ignored one (dead, reconnecting, a reversal) still got
    // a positive click and the accepted cue, which is the game telling the
    // player it did something it did not do.
    final result = context.read<MultiplayerCubit>().changeDirection(direction);
    if (result.isAccepted || result.isRejected) {
      _swipeCue.value = LBSwipeCue(direction, rejected: result.isRejected);
    }
    if (!result.isAccepted) return;

    _lastSwipeDirection = direction;
    _gestureIndicatorController.forward().then((_) {
      _gestureIndicatorController.reverse();
    });
  }

  void _handleKeyPress(KeyEvent event) {
    if (event is KeyDownEvent) {
      Direction? direction;

      switch (event.logicalKey) {
        case LogicalKeyboardKey.arrowUp:
        case LogicalKeyboardKey.keyW:
          direction = Direction.up;
          break;
        case LogicalKeyboardKey.arrowDown:
        case LogicalKeyboardKey.keyS:
          direction = Direction.down;
          break;
        case LogicalKeyboardKey.arrowLeft:
        case LogicalKeyboardKey.keyA:
          direction = Direction.left;
          break;
        case LogicalKeyboardKey.arrowRight:
        case LogicalKeyboardKey.keyD:
          direction = Direction.right;
          break;
        case LogicalKeyboardKey.escape:
          _handleBack();
          break;
      }

      if (direction != null) {
        _handleSwipe(direction);
      }
    }
  }

  /// Snapshot-diff juice: the death shake. The cubit owns sounds/haptics;
  /// this only drives the screen-shake widget. The score-up burst is not
  /// here: it fires when the board shows the bite ([_onLocalFoodShown]).
  void _applySnapshotJuice(MatchSnapshot snapshot) {
    final userId = _currentUserId;
    if (userId == null) return;
    final me = snapshot.playerByUserId(userId);
    if (me == null) return;

    if (_juiceAliveLastTick && !me.alive) {
      _mySurvivedMs ??= snapshot.elapsedGameMs;
      if (me.deathReason == 'wall') {
        _juiceController.wallHit();
      } else {
        _juiceController.selfCollision();
      }
    }
    _juiceAliveLastTick = me.alive;
  }

  /// The board has just shown one of my bites — the snake reaching the food
  /// on screen, which is not when the snapshot saying so arrived. The chirp
  /// and the burst belong to that moment.
  void _onLocalFoodShown() {
    if (!mounted) return;
    context.read<MultiplayerCubit>().playLocalEatFeedback();
    _juiceController.foodEaten();
  }

  /// Bring the screen in line with where the match is. Idempotent: called
  /// from the listener on every relevant change and once after the first
  /// frame, so a remounted screen catches up.
  void _syncWithMatch(MultiplayerState state) {
    if (!mounted || _exiting) return;
    if (state.matchEnd != null) {
      _noResultTimer?.cancel();
      _noResultTimer = null;
      _scheduleResult();
      return;
    }
    if (state.status == MultiplayerStatus.finished) {
      _noResultTimer ??= Timer(_noResultGrace, _onNoResult);
    } else {
      _noResultTimer?.cancel();
      _noResultTimer = null;
    }
  }

  /// Show the verdict after the death shake has had a beat to land, unless
  /// it is already up or on its way.
  void _scheduleResult() {
    if (_resultDialogShown || _resultDialogOpen || _resultTimer != null) {
      return;
    }
    _resultTimer = Timer(LBMotion.lingering, () {
      _resultTimer = null;
      if (!mounted || _exiting || _resultDialogShown) return;
      final result = context.read<MultiplayerCubit>().state.matchEnd;
      if (result != null) _showResultDialog(result);
    });
  }

  /// The server finished the match but its result never came. Leave the
  /// frozen board rather than sit on it.
  void _onNoResult() {
    _noResultTimer = null;
    if (!mounted || _exiting) return;
    final state = context.read<MultiplayerCubit>().state;
    if (state.matchEnd != null) {
      _scheduleResult();
      return;
    }
    if (state.status != MultiplayerStatus.finished) return;
    _reportProblem('finished_without_result');
    _leaveWithMessage(AppLocalizations.of(context)!.mpErrNoResult);
  }

  void _leaveWithMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.maybeOf(context)
        ?.showSnackBar(arcadeSnackBar(context, message: message));
    _navigateToLobby();
  }

  /// Versus result trouble goes to Sentry: a winner without a verdict is
  /// invisible otherwise (nothing crashes).
  void _reportProblem(String what, [Object? error, StackTrace? stackTrace]) {
    try {
      if (error != null) {
        unawaited(
          Sentry.captureException(
            error,
            stackTrace: stackTrace,
            withScope: (scope) => scope.setTag('versus_result', what),
          ),
        );
      } else {
        unawaited(
          Sentry.captureMessage(
            'Versus: $what',
            level: SentryLevel.warning,
            withScope: (scope) => scope.setTag('versus_result', what),
          ),
        );
      }
    } catch (_) {
      // Reporting must never be the thing that breaks the exit.
    }
  }

  void _showResultDialog(MatchEndResult result) {
    if (!mounted || _exiting || _resultDialogOpen) return;
    _resultTimer?.cancel();
    _resultTimer = null;
    try {
      _openResultDialog(result);
    } catch (e, st) {
      // Never leave the player locked on the board: report it, then go to
      // the lobby with a plain explanation.
      _resultDialogOpen = false;
      _resultDialogShown = true;
      _reportProblem('result_dialog_failed', e, st);
      _leaveWithMessage(AppLocalizations.of(context)!.mpErrNoResult);
    }
  }

  void _openResultDialog(MatchEndResult result) {
    if (_exitDialogOpen) {
      Navigator.of(context, rootNavigator: true).pop();
      _exitDialogOpen = false;
    }
    final l10n = AppLocalizations.of(context)!;
    final userId = _currentUserId ?? '';
    final won = result.isWinner(userId);
    final draw = result.isDraw;
    final me = result.playerByUserId(userId);
    final opponent = result.players
        .where((p) => p.userId != userId)
        .firstOrNull;
    final rival = opponent?.username ?? l10n.mpOpponent;
    final aborted = result.reason == 'aborted';

    // Plain first, funny second (COPY.md): the first line says how it
    // ended, the second is the joke — never on a cancelled match.
    final summary = _resultSummary(l10n, result, me, won: won, draw: draw);
    final VersusOutcome outcome;
    final String line;
    String? line2;
    if (won) {
      outcome = VersusOutcome.victory;
      line = summary;
      line2 = aborted ? null : l10n.lbVictoryLine(rival);
    } else if (draw) {
      outcome = VersusOutcome.draw;
      line = summary;
      line2 = aborted ? null : l10n.lbDrawLine;
    } else {
      outcome = VersusOutcome.defeat;
      line = result.reason == 'mutual_crash'
          ? l10n.lbDefeatBothCrashed
          : (_isUnexplainedLoss(result, me)
                ? l10n.lbDefeatLine(rival)
                : summary);
      line2 = aborted ? null : l10n.lbDefeatLine2(rival);
    }

    // Lengths and survival come from the last authoritative snapshot; the
    // GameEnded payload carries scores, not bodies.
    final snapshot = context.read<MultiplayerCubit>().state.snapshot;
    final myLen = snapshot?.playerByUserId(userId)?.body.length;
    final rivalLen = opponent == null
        ? null
        : snapshot?.playerByUserId(opponent.userId)?.body.length;
    final lengths = myLen == null
        ? null
        : (rivalLen == null ? '$myLen' : '$myLen · $rivalLen');
    final survivedMs = _mySurvivedMs ?? snapshot?.elapsedGameMs;

    // Quick-match sessions get a one-tap re-queue; friend rooms
    // don't (the room is finished — they re-invite from the lobby).
    final canRematch = context.read<MultiplayerCubit>().lastMatchWasQuickMatch;

    // Flags go up only now, after everything above that could throw.
    _resultDialogShown = true;
    _resultDialogOpen = true;
    showVersusResultDialog(
      context: context,
      outcome: outcome,
      card: (dialogContext) => VersusResultCard(
        outcome: outcome,
        line: line,
        line2: line2,
        myScore: me?.score ?? 0,
        rivalScore: opponent?.score ?? 0,
        lengths: lengths,
        survived: survivedMs == null ? null : versusClock(survivedMs),
        onBackToLobby: () {
          dialogContext.pop();
          _navigateToLobby();
        },
        onRematch: !canRematch
            ? null
            : () {
                dialogContext.pop();
                _exiting = true;
                final cubit = context.read<MultiplayerCubit>();
                context.pushReplacement(AppRoutes.multiplayerLobby);
                cubit.queueAgain();
              },
      ),
    ).whenComplete(() {
      // Dismissed (the system Back closes it too): Back on the board shows
      // it again rather than offering to forfeit a finished match.
      _resultDialogOpen = false;
      _restoreGameplayFocus();
    });
  }

  /// A loss with no specific cause on record — the summary would only say
  /// "better luck next time", so the rival's name says it better.
  bool _isUnexplainedLoss(MatchEndResult result, MatchEndPlayer? me) {
    if (result.reason == 'timeout' ||
        result.reason == 'mutual_crash' ||
        result.reason == 'aborted') {
      return false;
    }
    const known = {'wall', 'self', 'opponent', 'head_on', 'forfeit'};
    return !known.contains(me?.deathReason);
  }

  /// One human line explaining how the match ended, from the winner's or
  /// loser's perspective. Full sentences per branch (never assembled from
  /// fragments) so every language can use natural word order.
  String _resultSummary(
    AppLocalizations l10n,
    MatchEndResult result,
    MatchEndPlayer? me, {
    required bool won,
    required bool draw,
  }) {
    switch (result.reason) {
      case 'timeout':
        return draw
            ? l10n.mpTimeUpDraw
            : (won ? l10n.mpTimeUpYouWon : l10n.mpTimeUpYouLost);
      case 'mutual_crash':
        return draw
            ? l10n.mpMutualCrashDraw
            : (won ? l10n.mpMutualCrashYouWon : l10n.mpMutualCrashYouLost);
      case 'aborted':
        return l10n.mpMatchCancelled;
      default: // last_alive
        if (won) {
          return l10n.mpLastSnakeStanding;
        }
        switch (me?.deathReason) {
          case 'wall':
            return l10n.mpDeathWall;
          case 'self':
            return l10n.mpDeathSelf;
          case 'opponent':
            return l10n.mpDeathOpponent;
          case 'head_on':
            return l10n.mpDeathHeadOn;
          case 'forfeit':
            return l10n.mpDeathForfeit;
          default:
            return l10n.mpBetterLuck;
        }
    }
  }

  void _navigateToLobby() {
    if (_exiting) return;
    // leaveGame emits idle — flag first so the stranded-exit listener
    // doesn't navigate a second time.
    _exiting = true;
    _resultTimer?.cancel();
    _noResultTimer?.cancel();
    context.read<MultiplayerCubit>().leaveGame();
    context.pushReplacement(AppRoutes.multiplayerLobby);
  }

  /// Back (system gesture, the header's back block, Escape).
  ///
  /// The forfeit warning is only true while the match is running. After it
  /// ends, Back brings the verdict back; with no verdict to show it goes
  /// straight to the lobby. (The lobby still needs the finished room
  /// dropped from the cubit, so that path calls leaveGame too; leaving a
  /// finished room forfeits nothing.)
  void _handleBack() {
    if (_exiting || !mounted) return;
    final state = context.read<MultiplayerCubit>().state;
    final result = state.matchEnd;
    if (result != null) {
      _showResultDialog(result);
      return;
    }
    if (state.status == MultiplayerStatus.finished ||
        state.status == MultiplayerStatus.idle ||
        state.status == MultiplayerStatus.error) {
      _navigateToLobby();
      return;
    }
    _showExitDialog();
  }

  /// Restart the stall clock on every fresh snapshot; let it run out only
  /// while a match is live.
  void _watchForStall(MultiplayerState state) {
    final fresh = !identical(state.snapshot, _lastSeenSnapshot);
    _lastSeenSnapshot = state.snapshot;
    final live =
        state.status == MultiplayerStatus.playing &&
        state.matchEnd == null &&
        state.snapshot != null;
    if (!live) {
      _stallTimer?.cancel();
      _stallTimer = null;
      _setStalled(false);
      return;
    }
    if (fresh || (_stallTimer == null && !_stalled)) {
      _setStalled(false);
      _stallTimer?.cancel();
      _stallTimer = Timer(_stallAfter, () {
        _stallTimer = null;
        _setStalled(true);
      });
    }
  }

  void _setStalled(bool value) {
    if (_stalled == value || !mounted) return;
    setState(() => _stalled = value);
  }

  /// One answer for the header badge, the status line and the board pill.
  VersusMatchPhase _phaseOf(MultiplayerState state) {
    if (state.matchEnd != null ||
        state.status == MultiplayerStatus.finished ||
        state.status == MultiplayerStatus.idle ||
        state.status == MultiplayerStatus.error) {
      return VersusMatchPhase.ended;
    }
    if (state.status == MultiplayerStatus.reconnecting || _stalled) {
      return VersusMatchPhase.reconnecting;
    }
    return VersusMatchPhase.live;
  }

  void _showExitDialog() {
    if (_exitDialogOpen) return;
    final l10n = AppLocalizations.of(context)!;

    _exitDialogOpen = true;
    showLBDialog<void>(
      context: context,
      title: l10n.mpLeaveGameTitle,
      body: l10n.mpLeaveGameBody,
      primaryLabel: l10n.mpLeave,
      primaryKind: LBBlockKind.danger,
      titleColor: LB.bonk,
      onPrimary: () {
        // showDialog mounts on the root navigator; pop exactly that route.
        Navigator.of(context, rootNavigator: true).pop();
        _navigateToLobby();
      },
      secondaryLabel: l10n.commonCancel,
    ).whenComplete(() {
      _exitDialogOpen = false;
      _restoreGameplayFocus();
    });
  }

  /// The forfeit question is open. If the match ends under it, it is closed
  /// before the verdict goes up: its warning is no longer true, and its
  /// LEAVE would otherwise pop the verdict instead of itself.
  bool _exitDialogOpen = false;

  /// Give the keyboard back to the match after a modal takes it away.
  ///
  /// A dialog route steals focus and does not hand it back on dismissal, so
  /// on desktop and web the arrow keys silently stopped steering after any
  /// Cancel — in a live match, where the snake keeps moving.
  void _restoreGameplayFocus() {
    if (!mounted) return;
    if (_keyboardFocusNode.hasFocus) return;
    _keyboardFocusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final shakeEnabled = context
        .watch<GameSettingsCubit>()
        .state
        .screenShakeEnabled;
    _juiceController.shakeEnabled = shakeEnabled;

    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, themeState) {
        final theme = themeState.currentTheme;

        return BlocListener<MultiplayerCubit, MultiplayerState>(
          listenWhen: (prev, curr) =>
              !identical(prev.snapshot, curr.snapshot) ||
              (prev.matchEnd == null && curr.matchEnd != null) ||
              prev.status != curr.status,
          listener: (context, state) {
            final snapshot = state.snapshot;
            if (snapshot != null) {
              _applySnapshotJuice(snapshot);
            }
            _watchForStall(state);
            _syncWithMatch(state);

            // Stranded exit: the cubit gave up on the match (reconnect
            // refused/timed out) with no GameEnded result. Leave the
            // dead board instead of freezing on it.
            final stranded =
                !_exiting &&
                !_resultDialogShown &&
                state.matchEnd == null &&
                (state.status == MultiplayerStatus.idle ||
                    state.status == MultiplayerStatus.error);
            if (stranded) {
              _exiting = true;
              final errorCode = state.errorCode;
              if (errorCode != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  arcadeSnackBar(
                    context,
                    message: errorCode.localizedMessage(
                      AppLocalizations.of(context)!,
                    ),
                  ),
                );
              }
              context.pushReplacement(AppRoutes.multiplayerLobby);
            }
          },
          // Everything from here down to the Stack depends on the THEME, not
          // on the snapshot: the board background, the keyboard listener,
          // the exit guard. Only the parts that actually read the snapshot
          // rebuild per tick.
          child: PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, result) {
              if (!didPop) {
                _handleBack();
              }
            },
            child: KeyboardListener(
              focusNode: _keyboardFocusNode,
              onKeyEvent: _handleKeyPress,
              child: GameJuiceWidget(
                controller: _juiceController,
                // The player's motion setting applies here too. This was
                // hard-coded true, so someone who had turned shake off still
                // got shaken by every multiplayer crash. The controller is
                // told as well as the widget, exactly as single-player does
                // it, so a disabled shake is never animated in the first
                // place rather than animated into a widget that drops it.
                applyShake: shakeEnabled,
                child: Scaffold(
                  backgroundColor: context.lb.board,
                  // No SafeArea at this level: the grid and the reconnecting
                  // scrim must reach the status-bar and nav-bar strips, or
                  // they show through as flat bands. The gameplay column
                  // pads its own insets below; the match intro is centred
                  // and needs none.
                  body: LBGridBackground(
                    child: BlocBuilder<MultiplayerCubit, MultiplayerState>(
                      builder: (context, multiplayerState) {
                        return BlocBuilder<AuthCubit, AuthState>(
                          builder: (context, _) {
                            final snapshot = multiplayerState.snapshot;
                            // Rebuilt by this AuthCubit builder, resolved
                            // through the screen's single user-id getter.
                            final currentUserId = _currentUserId ?? '';
                            final phase = _phaseOf(multiplayerState);

                            // Waiting for the first authoritative
                            // snapshot — GameStarted lands right after
                            // the countdown. The exit guard is above
                            // this, so backing out of "GET READY"
                            // still cannot silently leave the room
                            // joined server-side.
                            if (snapshot == null) {
                              return _buildMatchIntro();
                            }

                            final me = snapshot.playerByUserId(currentUserId);
                            final opponent = snapshot.players
                                .where((p) => p.userId != currentUserId)
                                .firstOrNull;

                            return Stack(
                              children: [
                                // Main game content, padded for the insets
                                // the Stack ignores.
                                SafeArea(
                                  child: Column(
                                    children: [
                                      // YOU · clock · RIVAL (render 19).
                                      VersusMatchHeader(
                                        me: me,
                                        opponent: opponent,
                                        elapsedGameMs: snapshot.elapsedGameMs,
                                        onLeave: _handleBack,
                                        phase: phase,
                                      ),

                                      // Board, status row and the control
                                      // zone, laid out together so the zone
                                      // gets every spare dp.
                                      Expanded(
                                        child: _buildBoardArea(
                                          multiplayerState,
                                          snapshot,
                                          currentUserId,
                                          me,
                                          opponent,
                                          theme,
                                          phase,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // Connection-loss overlay: the board
                                // freezes on the last snapshot while
                                // the cubit retries; say so instead of
                                // looking hung.
                                if (multiplayerState.status ==
                                    MultiplayerStatus.reconnecting)
                                  Positioned.fill(
                                    child: _buildReconnectingOverlay(),
                                  ),
                              ],
                            );
                          },
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  /// The split cell row, the board, the status row and the control zone.
  ///
  /// Same frame as single-player: the board sits at the top, and the zone
  /// under it is the same size for every control layout (at least
  /// [_zoneMin], plus any spare height on a tall phone), so switching
  /// controls never moves the board.
  Widget _buildBoardArea(
    MultiplayerState multiplayerState,
    MatchSnapshot snapshot,
    String currentUserId,
    MatchPlayerState? me,
    MatchPlayerState? opponent,
    GameTheme theme,
    VersusMatchPhase phase,
  ) {
    final board = _boardWithStallNotice(
      SwipeDetector(
        onSwipe: _handleSwipe,
        child: MultiplayerFlameBoard(
          snapshot: snapshot,
          boardSize: multiplayerState.boardSize,
          currentUserId: currentUserId,
          prediction: multiplayerState.localPrediction,
          onLocalFoodEaten: _onLocalFoodShown,
        ),
      ),
      // The full-screen scrim already covers a transport drop; this is the
      // quieter case where snapshots stopped without the transport noticing.
      show:
          _stalled && multiplayerState.status != MultiplayerStatus.reconnecting,
    );
    return LayoutBuilder(
      builder: (context, c) {
        final cell = context.lbCell;
        // The board uses every column on phones (DESIGN_SPEC §2), capped on
        // tablets so it doesn't dwarf the uiScale-sized HUD and controls.
        final cap = context.responsive<double>(
          phone: double.infinity,
          tablet: 640,
          largeTablet: 820,
        );
        // The split meter (its track, 3 dp gap and 1 dp wall), plus 4 dp
        // before the board.
        final barH = LBMeter.heightOf(context);
        final topGap = cell * .5;
        final statusH = cell * 3.2;
        final zoneMin = _zoneMin(context);
        // Half a cell of margin per side: edge to edge, the 1 px side walls
        // sat on the screen's own edge, where rounded corners and curved
        // glass hide them (same fix as the single-player board).
        var side = math.min(c.maxWidth - cell, cap);
        final maxH = c.maxHeight - topGap - statusH - zoneMin - barH - 4;
        if (side > maxH) side = math.max(0.0, maxH);
        // Whole device pixels per cell, so the gaps (and the gap to the
        // border) are even on every screen.
        final cols = multiplayerState.boardSize;
        side = BoardFrame.snapWidth(context, side, cols);

        final myScore = me?.score ?? 0;
        final rivalScore = opponent?.score ?? 0;

        // Landscape (tablets, where Android 16 ignores the portrait lock):
        // board at full height on the left, controls in a column on the
        // right, same as single-player.
        if (c.maxWidth > c.maxHeight * 1.25) {
          final zoneW = math.max(240 * context.uiScale, c.maxWidth * .3);
          var ls = c.maxHeight - topGap - statusH - barH - 4;
          ls = math.min(ls, c.maxWidth - zoneW - cell * 1.5);
          ls = BoardFrame.snapWidth(context, ls, cols);
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(width: cell * .5),
              Expanded(
                child: Column(
                  children: [
                    SizedBox(height: topGap),
                    SizedBox(
                      width: ls,
                      child: VersusSplitBar(
                        myScore: myScore,
                        rivalScore: rivalScore,
                      ),
                    ),
                    const SizedBox(height: 4),
                    SizedBox(
                      width: ls,
                      height: ls,
                      child: LBGridAligned(
                        columns: cols,
                        strength: .75,
                        child: board,
                      ),
                    ),
                    SizedBox(
                      width: ls,
                      height: statusH,
                      child: _statusRow(
                        snapshot,
                        currentUserId,
                        me,
                        opponent,
                        phase,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: zoneW,
                child: Padding(
                  padding: EdgeInsets.fromLTRB(0, topGap, cell * .5, cell * .5),
                  child: _controlZone(theme),
                ),
              ),
            ],
          );
        }

        return Column(
          children: [
            SizedBox(height: topGap),
            SizedBox(
              width: side,
              child: VersusSplitBar(myScore: myScore, rivalScore: rivalScore),
            ),
            const SizedBox(height: 4),
            // Swipe recognition is scoped to the board rectangle (and the
            // swipe pad below). It used to wrap the whole column, so a drag
            // starting on the versus header could steer. The board is square;
            // size it HERE, so the frame wraps the playfield exactly.
            SizedBox(
              width: side,
              height: side,
              child: LBGridAligned(columns: cols, strength: .75, child: board),
            ),
            SizedBox(
              width: side,
              height: statusH,
              child: _statusRow(snapshot, currentUserId, me, opponent, phase),
            ),
            Expanded(child: _controlZone(theme)),
          ],
        );
      },
    );
  }

  /// The board with a small RECONNECTING… notice over its top edge while
  /// snapshots have stopped arriving. The board itself stays visible: the
  /// match is still running, only this device has lost sight of it.
  Widget _boardWithStallNotice(Widget board, {required bool show}) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final cell = context.lbCell;
    return Stack(
      fit: StackFit.expand,
      children: [
        board,
        Positioned(
          top: cell * .6,
          left: cell * .6,
          right: cell * .6,
          child: IgnorePointer(
            child: Center(
              child: AnimatedSwitcher(
                duration: LBMotion.of(context, LBMotion.quick),
                switchInCurve: LBMotion.easeOutSoft,
                switchOutCurve: LBMotion.exit,
                child: !show
                    ? const SizedBox.shrink()
                    : Semantics(
                        key: const ValueKey('versus-stall-notice'),
                        liveRegion: true,
                        label: l10n.mpReconnecting,
                        excludeSemantics: true,
                        child: LBBlock(
                          kind: LBBlockKind.sheet,
                          height: cell * 2.4,
                          padding: EdgeInsets.symmetric(horizontal: cell),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              VersusBusyCells(
                                cell: 4 * context.uiScale,
                                color: LB.gold,
                              ),
                              SizedBox(width: cell * .6),
                              Flexible(
                                child: Text(
                                  l10n.mpReconnecting.upper,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: LBText.button(
                                    p,
                                    color: LB.gold,
                                    size: 11.5,
                                  ).copyWith(letterSpacing: 2),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// The control zone's floor, shared with single-player's.
  static double _zoneMin(BuildContext context) {
    final controls = context.read<GameSettingsCubit>().state;
    return GameBottomBar.zoneMin(
      context,
      dPadEnabled: controls.dPadEnabled,
      layout: controls.controlLayout,
      size: controls.controlSize,
    );
  }

  /// Dim the frozen board and say what's happening while the cubit
  /// retries the connection. The match keeps running server-side.
  Widget _buildReconnectingOverlay() {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    return ColoredBox(
      color: p.board.withValues(alpha: .82),
      child: Center(
        child: Semantics(
          liveRegion: true,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const VersusBusyCells(cell: 10),
              const SizedBox(height: 22),
              Text(
                l10n.mpReconnecting.upper,
                style: LBText.button(
                  p,
                  color: p.lime,
                  size: 16,
                ).copyWith(letterSpacing: 3),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: context.lbGutter),
                child: Text(
                  l10n.mpReconnectingBody,
                  textAlign: TextAlign.center,
                  style: LBText.body(p, size: 12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Pre-match splash shown while we wait for the first authoritative
  /// snapshot (right after matchmaking, before the countdown lands).
  Widget _buildMatchIntro() {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          LBCellText(
            l10n.lbVs,
            cell: 14 * context.uiScale,
            glow: true,
          ).gameBreathe(intensity: 1.08),
          const SizedBox(height: 30),
          Text(
            l10n.mpGetReady.upper,
            style: LBText.button(
              p,
              color: p.lime,
              size: 18,
            ).copyWith(letterSpacing: 4),
          ),
          const SizedBox(height: 8),
          Text(l10n.mpDroppingIntoArena, style: LBText.body(p, size: 12)),
          const SizedBox(height: 26),
          const VersusBusyCells(count: 5, cell: 8),
        ],
      ),
    );
  }

  double _getDirectionRotation(Direction? direction) {
    // The pixel arrow (LBIcon.next) points right.
    if (direction == null) return 0.0;
    switch (direction) {
      case Direction.right:
        return 0.0;
      case Direction.down:
        return 0.25;
      case Direction.left:
        return 0.5;
      case Direction.up:
        return 0.75;
    }
  }

  /// Under the board: your length, who is ahead (or a mini scoreboard in a
  /// rare >2-player match), and the steering echo. Swipe players see the
  /// echo in their swipe pad instead, so it is not repeated here.
  Widget _statusRow(
    MatchSnapshot snapshot,
    String currentUserId,
    MatchPlayerState? me,
    MatchPlayerState? opponent,
    VersusMatchPhase phase,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final cell = context.lbCell;
    final length = snapshot.playerByUserId(currentUserId)?.body.length ?? 0;
    final manyPlayers = snapshot.players.length > 2;
    // A read, not a select: this runs inside a LayoutBuilder on the State's
    // context, where provider's select asserts. build() already watches
    // GameSettingsCubit, so a settings change still rebuilds this row.
    final swipe = !context.read<GameSettingsCubit>().state.dPadEnabled;

    final myScore = me?.score ?? 0;
    final rivalScore = opponent?.score ?? 0;
    final gap = (rivalScore - myScore).abs();
    // The taunts are about a race still being run. Once it is over (in
    // last_alive the dead rival can hold more points than the winner) or
    // while this device can't see it, a neutral line replaces them.
    final String? gapLine = switch (phase) {
      VersusMatchPhase.ended => l10n.lbMatchOver,
      VersusMatchPhase.reconnecting => l10n.mpReconnecting,
      VersusMatchPhase.live =>
        opponent == null
            ? null
            : rivalScore > myScore
            ? l10n.lbMatchBehind(opponent.username, context.formatInt(gap))
            : myScore > rivalScore
            ? l10n.lbMatchAhead(context.formatInt(gap))
            : l10n.lbMatchTied,
    };
    final lineColor = phase == VersusMatchPhase.reconnecting ? LB.gold : null;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: cell * .4),
      child: Row(
        children: [
          _lenBlock(length, width: cell * 3.4),
          const SizedBox(width: 8),
          Expanded(
            child: manyPlayers
                ? _miniLeaderboard(snapshot, currentUserId)
                : gapLine == null
                ? const SizedBox.shrink()
                : Text(
                    gapLine,
                    // Two lines before an ellipsis: the taunts run long in
                    // some languages, and a cut-off joke is no joke.
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: LBText.body(p, color: lineColor, size: 11),
                  ),
          ),
          const SizedBox(width: 8),
          if (swipe)
            SizedBox(width: cell * 3.4)
          else
            _swipeIndicator(maxWidth: cell * 5),
        ],
      ),
    );
  }

  /// The control zone: the same widget and the same rules as single-player
  /// (see GameBottomBar), driven by the same settings. Live only while this
  /// player can steer at all; dead, ended or reconnecting all mean no, and
  /// the control dims rather than inviting an input the cubit would discard.
  Widget _controlZone(GameTheme theme) {
    return BlocBuilder<GameSettingsCubit, GameSettingsState>(
      buildWhen: (previous, current) =>
          previous.dPadEnabled != current.dPadEnabled ||
          previous.dPadPosition != current.dPadPosition ||
          previous.controlLayout != current.controlLayout ||
          previous.controlSize != current.controlSize,
      builder: (context, controls) =>
          BlocSelector<MultiplayerCubit, MultiplayerState, bool>(
            selector: (_) => context.read<MultiplayerCubit>().canSteer,
            builder: (context, canSteer) => LayoutBuilder(
              builder: (context, zone) => GameBottomBar(
                theme: theme,
                isSmallScreen: false,
                height: zone.maxHeight,
                dPadEnabled: controls.dPadEnabled,
                dPadPosition: controls.dPadPosition,
                controlLayout: controls.controlLayout,
                controlSize: controls.controlSize,
                onRelativeTurn: _handleRelativeTurn,
                onDirection: _handleSwipe,
                canSteerOverride: canSteer,
                swipeZone: _swipePad(zone.maxHeight),
              ),
            ),
          ),
    );
  }

  /// A swipe player's half of the zone: a second swipe surface with the
  /// compass, exactly as in single-player.
  Widget _swipePad(double height) => SwipeControlZone(
    height: height,
    onDirection: _handleSwipe,
    cue: _swipeCue,
  );

  /// `LEN 4` (render 19).
  Widget _lenBlock(int length, {double? width}) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    // Plain text like the solo info row: a box here sat in a row of
    // other boxes under the board.
    return Semantics(
      label: '${l10n.mpLength} $length',
      child: ExcludeSemantics(
        child: SizedBox(
          width: width,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              l10n.lbHudLen('$length'),
              maxLines: 1,
              style: LBText.label(
                p,
                color: p.inkMuted,
              ).copyWith(letterSpacing: 1.6),
            ),
          ),
        ),
      ),
    );
  }

  /// The steering indicator: idle, accepted, or refused.
  ///
  /// Three states, deliberately, because two were not enough. An accepted
  /// turn lights the block in lime and points it the way you went; a
  /// refused one — a reversal into your own neck, or a repeat of the
  /// direction already sent — turns it red and shows a cross, so it can never
  /// be mistaken for the accepted cue. An input from a player who cannot
  /// steer leaves the block exactly as it was.
  ///
  /// Both cues are local and immediate. Neither waits for the server: the
  /// refusal never left the device, and the acceptance is the client's own
  /// echo until the next snapshot overrides it.
  Widget _swipeIndicator({double? maxWidth}) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    return BlocBuilder<MultiplayerCubit, MultiplayerState>(
      buildWhen: (prev, curr) =>
          prev.lastRejectedInputAt != curr.lastRejectedInputAt ||
          prev.lastRejectedDirection != curr.lastRejectedDirection,
      builder: (context, state) {
        final rejectedDirection = state.lastRejectedInputAt == null
            ? null
            : state.lastRejectedDirection;

        return AnimatedBuilder(
          animation: _gestureIndicatorController,
          builder: (context, child) {
            final isRejected = rejectedDirection != null;
            final isActive =
                !isRejected &&
                _lastSwipeDirection != null &&
                _gestureIndicatorController.isAnimating;

            final kind = isRejected
                ? LBBlockKind.danger
                : (isActive ? LBBlockKind.outline : LBBlockKind.muted);
            final color = isRejected
                ? LB.bonk
                : (isActive ? p.lime : p.inkMuted);

            final block = LBBlock(
              kind: kind,
              selected: isActive,
              height: context.lbCell * 2.4,
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (isRejected)
                    const LBPixelIcon(LBIcon.x, cell: 2.6, color: LB.bonk)
                  else if (_lastSwipeDirection != null)
                    AnimatedRotation(
                      turns: _getDirectionRotation(_lastSwipeDirection),
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeOutCubic,
                      child: LBPixelIcon(
                        LBIcon.next,
                        cell: 2.6,
                        color: isActive ? p.lime : p.lime.withValues(alpha: .6),
                      ),
                    ),
                  if (isRejected || _lastSwipeDirection != null)
                    const SizedBox(width: 8),
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        isRejected
                            ? l10n.mpTurnBlocked.upper
                            : l10n.lbSwipeToSteer,
                        maxLines: 1,
                        style: LBText.button(
                          p,
                          color: color,
                          size: 11.5,
                        ).copyWith(letterSpacing: 2),
                      ),
                    ),
                  ),
                ],
              ),
            );
            return maxWidth == null
                ? block
                : ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: maxWidth),
                    child: block,
                  );
          },
        );
      },
    );
  }

  Widget _miniLeaderboard(MatchSnapshot snapshot, String currentUserId) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final sortedPlayers = List<MatchPlayerState>.from(snapshot.players)
      ..sort((a, b) => b.score.compareTo(a.score));

    return SizedBox(
      height: context.lbCell * 2.4 + LB.inset * 2,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: sortedPlayers.length,
        itemBuilder: (context, index) {
          final player = sortedPlayers[index];
          final isMe = player.userId == currentUserId;
          final color = !player.alive ? p.inkDim : (isMe ? p.lime : LB.rival);

          return LBBlock(
            kind: isMe ? LBBlockKind.outline : LBBlockKind.muted,
            selected: isMe,
            height: context.lbCell * 2.4,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${index + 1}',
                  style: LBText.button(
                    p,
                    color: index == 0 ? LB.gold : p.inkDim,
                    size: 12,
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 76),
                      child: Text(
                        isMe ? l10n.lbYou : player.username,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: LBText.label(p, color: color).copyWith(
                          letterSpacing: 1,
                          decoration: player.alive
                              ? null
                              : TextDecoration.lineThrough,
                        ),
                      ),
                    ),
                    Text(
                      '${context.formatInt(player.score)} ${l10n.lbPts}',
                      style: LBText.body(p, color: color, size: 10),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
