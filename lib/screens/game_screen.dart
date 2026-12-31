import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:snake_classic/debug/autopilot.dart';
import 'package:snake_classic/widgets/dialogs/control_choice_dialog.dart';
import 'package:snake_classic/widgets/board_frame.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/widgets/lb/lb_game_hud.dart';
import 'package:go_router/go_router.dart';
import 'package:snake_classic/core/di/injection.dart';
import 'package:snake_classic/game/engine/tap_steer.dart';
import 'package:snake_classic/game/engine/tick_result.dart';
import 'package:snake_classic/game/session/input_quality_tracker.dart';
import 'package:snake_classic/models/game_state.dart';
import 'package:snake_classic/models/snake_coins.dart';
import 'package:snake_classic/presentation/bloc/coins/coins_cubit.dart';
import 'package:snake_classic/presentation/bloc/game/game_cubit.dart';
import 'package:snake_classic/presentation/bloc/theme/theme_cubit.dart';
import 'package:snake_classic/router/routes.dart';
import 'package:snake_classic/services/pickup_hints.dart';
import 'package:snake_classic/services/ads/ad_service.dart';
import 'package:snake_classic/services/audio_service.dart';
import 'package:snake_classic/services/first_run_service.dart';
import 'package:snake_classic/widgets/game/controls_hint.dart';
import 'package:snake_classic/widgets/revive_overlay.dart';
import 'package:snake_classic/widgets/time_bonus_overlay.dart';
import 'package:snake_classic/widgets/perk_draft_overlay.dart';
import 'package:snake_classic/services/walkthrough_service.dart';
import 'package:snake_classic/utils/constants.dart' show ControlLayout, GameTheme;
import 'package:snake_classic/utils/direction.dart';
import 'package:snake_classic/widgets/flame_game_board.dart';
import 'package:snake_classic/widgets/pause_overlay.dart';
import 'package:snake_classic/widgets/swipe_control_zone.dart';
import 'package:snake_classic/widgets/swipe_detector.dart';
import 'package:snake_classic/widgets/crash_feedback_overlay.dart';
import 'package:snake_classic/widgets/screen_shake.dart';
import 'package:snake_classic/widgets/dialogs/exit_game_dialog.dart';
import 'package:snake_classic/widgets/game_bottom_bar.dart';
import 'package:snake_classic/widgets/rejected_input_flash.dart';
import 'package:snake_classic/widgets/score_popup_layer.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/analytics/analytics_values.dart';
import 'package:snake_classic/widgets/walkthrough/game_tutorial.dart';
import 'package:snake_classic/models/food.dart';
import 'package:snake_classic/models/input_result.dart';
import 'package:snake_classic/game/race/race_run.dart';
import 'package:snake_classic/services/haptic_service.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/utils/upper_case.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key, this.startTutorial = false});

  /// A one-shot request, carried on the route, to run the tutorial over this
  /// game. Settings → Replay Tutorial is the only thing that sets it.
  ///
  /// It is deliberately not a stored flag. The old flow reset
  /// `game_tutorial` in preferences and navigated to `/game`, where nothing
  /// read it — so the player who explicitly asked to be taught got a normal
  /// run, and the reset flag sat there waiting to surprise somebody later.
  final bool startTutorial;

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen>
    with WidgetsBindingObserver, TickerProviderStateMixin {
  // Per-swipe direction + animation controller driving the centered
  // gesture-indicator chip above the board. Rotates an arrow to match
  // the most recent accepted direction and glows for ~800ms after each
  // input, so the player sees confirmation in dedicated chrome (the
  // edge-bloom on the board itself handles in-arena feedback).
  late GameJuiceController _juiceController;
  GameState? _previousGameState;
  late FocusNode _keyboardFocusNode;
  bool _hasNavigatedToGameOver = false;
  // Prevents the exit-confirmation dialog from stacking when a rapid tap on
  // the exit button fires _showExitConfirmation twice before the first dialog
  // is on screen. Cleared in the dialog's then() so both Cancel and Exit
  // reset it.
  bool _exitDialogOpen = false;

  // Score popup system - extracted into separate widget to avoid full screen rebuilds
  final GlobalKey<ScorePopupLayerState> _scorePopupLayerKey =
      GlobalKey<ScorePopupLayerState>();

  // Game tutorial
  bool _tutorialActive = false;

  /// Which entry point opened the running tutorial, held so the finish/skip
  /// event carries the same value its start did.
  String? _tutorialEntryPoint;
  GameTutorialController? _tutorialController;
  bool _tutorialChecked = false;

  /// This screen is hosting the player's very first game: no gameplay banner
  /// (retention plan 2026-11, B5). Decided once, before [_bootstrapGame]
  /// starts the run and bumps the games-started counter, so the layout never
  /// changes mid-game.
  late final bool _firstEverGame;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _firstEverGame = FirstRunService().isFirstGame;

    // While the game screen is mounted, suppress App Open ads so backgrounding
    // and returning mid-run never drops a full-screen ad over live/paused play.
    getIt<AdService>().setGameActive(true);
    // The banner row and this screen's insets both follow
    // shouldReserveBannerSpace: rebuild with the banner when the forced-ads
    // switch flips, so they never disagree.
    getIt<AdService>()
        .forcedAdsSettingListenable
        .addListener(_onForcedAdsSettingChanged);

    // Note: the status bar is hidden app-wide via WindowInsetsController in
    // MainActivity.kt — no per-screen SystemUiMode tweak needed here. The
    // navigation bar stays visible during gameplay so the back gesture
    // remains accessible (matches the original SystemUiMode.manual +
    // [SystemUiOverlay.bottom] behavior the app shipped with).

    // Initialize keyboard focus node
    _keyboardFocusNode = FocusNode();

    // Initialize game juice controller
    _juiceController = GameJuiceController();

    // Start the game when screen loads (only if not already playing)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _keyboardFocusNode.requestFocus();
      _bootstrapGame();
    });

    // Profiling only (--dart-define=LB_AUTOPILOT=true): self-steering snake
    // plus frame-timing logs. A no-op otherwise.
    if (Autopilot.enabled) {
      _autopilot = Autopilot(context.read<GameCubit>())..start();
    }
  }

  Autopilot? _autopilot;

  /// Starts the game. Runs once per GameScreen mount.
  ///
  /// This used to be a three-stage gauntlet: a blocking control-scheme modal,
  /// THEN the game start, THEN a twelve-step tutorial that immediately paused
  /// the game it had just started. Tapping PLAY did not play. On a fresh
  /// install that was two more walls stacked behind the ones already removed
  /// from the launch path — and the worst-placed ones, because the player had
  /// already committed by pressing the button.
  ///
  /// Both are gone as forced steps, not deleted as features:
  ///   * Controls default to swipe (the setting's own default) and remain
  ///     fully editable under Settings → Controls, which is exactly what the
  ///     modal's own subtitle told people to do anyway.
  ///   * How-to-play lives on the Instructions screen, already one tap from
  ///     the home screen's "?" button, where someone who wants it can find it.
  ///
  /// Snake does not need a twelve-step tutorial before the first move. Anyone
  /// who does want one can reach it; nobody has to sit through it.
  Future<void> _bootstrapGame() async {
    if (_tutorialChecked) return;
    _tutorialChecked = true;

    if (!mounted) return;

    final gameCubit = context.read<GameCubit>();
    debugPrint(
      '[GameScreen] bootstrap - cubit status: ${gameCubit.state.status}',
    );
    if (gameCubit.state.status == GamePlayStatus.ready ||
        gameCubit.state.status == GamePlayStatus.initial) {
      // Once per install, before the second game (never the first: see
      // ControlsIntro): the control styles and how to tune them.
      if (!widget.startTutorial &&
          !Autopilot.enabled &&
          await ControlsIntro.shouldShow(
            gamesStarted: FirstRunService().gamesStarted,
          )) {
        if (!mounted) return;
        await showControlsIntroSheet(context);
        if (!mounted) return;
      }
      debugPrint('[GameScreen] Starting game...');
      if (widget.startTutorial) gameCubit.leaveMaze();
      gameCubit.startGame();
      final maze = gameCubit.state.gameState?.maze;
      if (maze != null && mounted) {
        _showCallout(
          AppLocalizations.of(context)!.mazeGoal('${maze.target}'),
          time: const Duration(seconds: 4),
        );
      }
      if (mounted && _isStep) {
        _showCallout(
          AppLocalizations.of(context)!.stepStart,
          time: const Duration(seconds: 4),
        );
      }
      debugPrint(
        '[GameScreen] startGame() called, new status: ${gameCubit.state.status}',
      );
    } else {
      debugPrint(
        '[GameScreen] Game already in status: ${gameCubit.state.status}, not starting',
      );
    }

    // The explicit replay request. Start the game first so the tutorial has a
    // real board to point at, then pause it on the next frame — the tutorial
    // teaches over a still game, and pausing inside the same frame as the
    // start would race the cubit's own status transition.
    if (widget.startTutorial) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _startTutorial(entryPoint: TutorialEntryPoint.settingsReplay);
      });
    }
  }

  /// Start the game tutorial.
  ///
  /// [entryPoint] is one of [TutorialEntryPoint] — the pause menu or the
  /// Settings replay. They are different intents and are measured separately.
  void _startTutorial({required String entryPoint}) {
    if (_tutorialActive) return;
    final gameCubit = context.read<GameCubit>();
    gameCubit.pauseGame();

    _tutorialEntryPoint = entryPoint;
    getIt<AnalyticsFacade>().trackGameTutorialStarted(entryPoint: entryPoint);

    setState(() {
      _tutorialActive = true;
      _tutorialController = GameTutorialController();
      _tutorialController!.onFinished = _onTutorialFinished;
      _tutorialController!.start();
    });
  }

  /// Called once when the tutorial ends, however it ended.
  ///
  /// Exactly once is the property that matters. The overlay used to call
  /// `controller.skip()` — whose completion callback already ran this — and
  /// then call `onSkip`, which ran it again: two resumes, two writes of the
  /// completion flag, and a second `setState` against a controller the first
  /// one had already disposed. The controller is now the single owner and
  /// reports how it ended.
  void _onTutorialFinished(TutorialOutcome outcome) async {
    if (!_tutorialActive) return;
    _tutorialActive = false;

    final entryPoint = _tutorialEntryPoint ?? TutorialEntryPoint.pause;
    _tutorialEntryPoint = null;
    final analytics = getIt<AnalyticsFacade>();
    switch (outcome) {
      case TutorialOutcome.finished:
        analytics.trackGameTutorialFinished(entryPoint: entryPoint);
      case TutorialOutcome.skipped:
        // Recorded separately. The old code called both endings "completed",
        // which is precisely the distinction a tutorial is judged on.
        analytics.trackGameTutorialSkipped(entryPoint: entryPoint);
    }

    final walkthroughService = WalkthroughService();
    await walkthroughService.markComplete(WalkthroughService.gameTutorialId);

    if (mounted) {
      setState(() {
        _tutorialController?.dispose();
        _tutorialController = null;
      });

      // Resume the game
      context.read<GameCubit>().resumeGame();
    }
  }

  void _onForcedAdsSettingChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _autopilot?.stop();
    WidgetsBinding.instance.removeObserver(this);
    getIt<AdService>().setGameActive(false);
    getIt<AdService>()
        .forcedAdsSettingListenable
        .removeListener(_onForcedAdsSettingChanged);
    _keyboardFocusNode.dispose();
    _juiceController.dispose();
    _tutorialController?.dispose();
    _calloutTimer?.cancel();
    _callout.dispose();
    _swipeCue.dispose();
    super.dispose();
  }

  /// The last steering input and whether it was taken, for the swipe
  /// compass under the board (swipe players only).
  final ValueNotifier<LBSwipeCue?> _swipeCue = ValueNotifier(null);

  /// The run's one-line callout in the strip under the board (COPY.md
  /// "In-run": level up, combo dropped, life lost, Time Attack's last 10s).
  final ValueNotifier<String?> _callout = ValueNotifier(null);
  Timer? _calloutTimer;

  void _showCallout(
    String text, {
    Duration time = const Duration(milliseconds: 2200),
  }) {
    _callout.value = text;
    _calloutTimer?.cancel();
    _calloutTimer = Timer(time, () {
      if (mounted) _callout.value = null;
    });
  }

  // Listener for game state changes - handles navigation and events
  void _onGameStateChanged(GameCubitState state) {
    if (!mounted) return;

    final gameState = state.gameState;
    if (gameState == null) return;

    // Only check for game events when the actual game state object changes
    // (not on animation frame updates which only change moveProgress)
    // This reduces overhead from ~60 calls/sec to ~3-5 calls/sec
    if (!identical(_previousGameState, gameState)) {
      _checkForGameEvents(_previousGameState, gameState, state.tickEvents);
      _previousGameState = gameState;
    }

    // Handle game over navigation
    if (state.status == GamePlayStatus.gameOver && !_hasNavigatedToGameOver) {
      _hasNavigatedToGameOver = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          context.pushReplacement(AppRoutes.gameOver);
        }
      });
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final gameCubit = context.read<GameCubit>();

    if (state == AppLifecycleState.hidden ||
        state == AppLifecycleState.paused) {
      gameCubit.noteAppBackgrounded();
      unawaited(gameCubit.settleRunOnAppBackground());
      gameCubit.saveRunOnAppBackground();
    }

    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      if (gameCubit.state.isPlaying) {
        gameCubit.pauseGame(); // also pauses gameplay music
      } else {
        // Already paused (overlay up) — music can still be audible if the
        // user enabled it from the pause menu; silence it with the app.
        // It comes back through resumeGame's resumeGameplayMusic.
        AudioService().pauseGameplayMusic();
      }
    }
  }

  /// A press on the two-button layout. Resolved to an absolute direction
  /// off the snake's planned heading, then handled exactly like a swipe,
  ///so acceptance, haptics and the compass indicator have one path.
  void _handleRelativeTurn(RelativeTurn turn) {
    if (!mounted) return;
    // Tutorial: any turn completes a practice step (see
    // GameTutorialController.onRelativeTurnDetected).
    if (_tutorialActive && _tutorialController != null) {
      _tutorialController!.onRelativeTurnDetected();
      return;
    }
    final target = context.read<GameCubit>().relativeTarget(turn);
    if (target != null) _handleSwipe(target);
  }

  void _handleSwipe(Direction direction) {
    // A drag that is still in flight when the game screen is replaced (game
    // over) keeps delivering pointer moves; reading context then throws
    // (Sentry SNAKE-CLASSIC-FLUTTER-2C). Nothing to steer any more.
    if (!mounted) return;

    // If tutorial is active, send swipe to tutorial controller
    if (_tutorialActive && _tutorialController != null) {
      _tutorialController!.onSwipeDetected(direction);
      return;
    }

    final result = context.read<GameCubit>().changeDirection(direction);
    if (result != InputResult.ignored) {
      // A fresh object each time, so a repeat swipe re-fires the cue.
      _swipeCue.value = LBSwipeCue(direction, rejected: result.isRejected);
    }
  }

  // ── Touches that did not turn the snake (InputQualityTracker) ──────────

  InputQualityTracker get _touches => context.read<GameCubit>().inputQuality;

  bool get _canSteer =>
      !_tutorialActive &&
      context.read<GameCubit>().state.status == GamePlayStatus.playing;

  /// Around the play area, outside every control in it, so it sees each
  /// pointer event after the control has handled it. Only watches: it never
  /// takes a touch.
  Widget _watchTouches(Widget child) => Listener(
    behavior: HitTestBehavior.translucent,
    onPointerDown: (e) => _touches.pointerDown(e.pointer, live: _canSteer),
    onPointerMove: (e) {
      // The finger can outlast the screen (game over).
      if (mounted) _touches.pointerMove(e.pointer);
    },
    onPointerUp: (e) {
      if (mounted) _touches.pointerUp(e.pointer, live: _canSteer);
    },
    onPointerCancel: (e) {
      if (mounted) _touches.pointerCancel(e.pointer, live: _canSteer);
    },
    child: child,
  );

  Widget _touchZone(TouchZone zone, Widget child) => Listener(
    behavior: HitTestBehavior.translucent,
    onPointerDown: (_) => _touches.markZone(zone),
    child: child,
  );

  /// The board is a swipe player's control. With on-screen controls it still
  /// takes swipes, but a touch there that does nothing missed the controls.
  Widget _boardZone(Widget child) => Listener(
    behavior: HitTestBehavior.translucent,
    onPointerDown: (_) {
      if (!context.read<GameSettingsCubit>().state.dPadEnabled) {
        _touches.markZone(TouchZone.steering);
      }
    },
    child: child,
  );

  bool get _isStep =>
      context.read<GameCubit>().state.gameState?.isStep ?? false;

  /// Stick players only: a tap on the board turns the snake toward it. The
  /// d-pad and turn buttons show exactly what to press, and a swipe player's
  /// taps stay harmless. In Step mode a tap is a move for everyone.
  ValueChanged<Offset>? _boardTap() {
    if (_isStep) return _onBoardTap;
    final controls = context.read<GameSettingsCubit>().state;
    if (!controls.dPadEnabled ||
        controls.controlLayout != ControlLayout.joystick) {
      return null;
    }
    return _onBoardTap;
  }

  void _onBoardTap(Offset at) {
    if (!mounted) return;
    final gameState = context.read<GameCubit>().state.gameState;
    // The badge layer covers exactly the board.
    final board = _scorePopupLayerKey.currentContext?.size;
    if (gameState == null || board == null) return;
    if (gameState.isStep) {
      final step = tapStep(
        tap: at,
        board: board,
        columns: gameState.boardWidth,
        rows: gameState.boardHeight,
        head: gameState.snake.head,
      );
      if (step != null) _handleSwipe(step);
      return;
    }
    final direction = tapSteer(
      tap: at,
      board: board,
      columns: gameState.boardWidth,
      rows: gameState.boardHeight,
      head: gameState.snake.head,
      heading: gameState.snake.plannedDirection,
    );
    if (direction != null) _handleSwipe(direction);
  }

  /// The HUD strip (level, combo, power-ups, pause). Its own scoped rebuild
  /// on score/level/combo/power-up changes, so a bite repaints just this
  /// strip, not the whole gameplay tree. Across the top in portrait; at the
  /// top of the control column in landscape. Only one is ever mounted, so
  /// the pause button's GlobalKey stays unique.
  Widget _topBar(GameState fallback, {double? horizontalPadding}) =>
      BlocBuilder<GameCubit, GameCubitState>(
        buildWhen: (previous, current) {
          final prev = previous.gameState;
          final curr = current.gameState;
          if (prev == null || curr == null) return true;
          return prev.score != curr.score ||
              prev.level != curr.level ||
              prev.movesLeft != curr.movesLeft ||
              prev.currentCombo != curr.currentCombo ||
              prev.activePowerUps.length != curr.activePowerUps.length ||
              prev.status != curr.status ||
              previous.tournamentId != current.tournamentId;
        },
        builder: (context, hudState) => _touchZone(TouchZone.ignored, LBGameTopBar(
          gameState: hudState.gameState ?? fallback,
          onPause: () => context.read<GameCubit>().togglePause(),
          tournamentMode: hudState.tournamentId != null
              ? hudState.tournamentMode
              : null,
          pauseButtonKey: GameTutorialKeys.pauseButtonKey,
          tickEvents: hudState.tickEvents,
          horizontalPadding: horizontalPadding,
        )),
      );

  /// The control zone under the board. Its size comes from the layout
  /// above, the same for every control layout; what fills it follows the
  /// settings live, so a change made from the Pause sheet shows at once.
  /// Scoped rebuild: the settings it draws, and the game status that decides
  /// whether the control is live.
  Widget _controlZone(GameState fallback, GameTheme theme, bool isSmallScreen) {
    return BlocBuilder<GameSettingsCubit, GameSettingsState>(
      buildWhen: (previous, current) =>
          previous.dPadEnabled != current.dPadEnabled ||
          previous.dPadPosition != current.dPadPosition ||
          previous.controlLayout != current.controlLayout ||
          previous.controlSize != current.controlSize,
      builder: (context, controls) => BlocBuilder<GameCubit, GameCubitState>(
        buildWhen: (previous, current) =>
            previous.gameState?.status != current.gameState?.status,
        builder: (context, zoneState) => LayoutBuilder(
          builder: (context, zone) => _touchZone(TouchZone.steering, GameBottomBar(
            gameState: zoneState.gameState ?? fallback,
            theme: theme,
            isSmallScreen: isSmallScreen,
            height: zone.maxHeight,
            dPadEnabled: controls.dPadEnabled,
            dPadPosition: controls.dPadPosition,
            controlLayout: controls.controlLayout,
            controlSize: controls.controlSize,
            onRelativeTurn: _handleRelativeTurn,
            onDirection: _handleSwipe,
            swipeZone: _swipeZone(zone.maxHeight),
            steps: _isStep,
            // The tutorial pauses the game and then asks for a turn.
            // Without this the control it is teaching would be dimmed
            // and inert, and the player could not finish the practice.
            canSteerOverride: _tutorialActive ? true : null,
          )),
        ),
      ),
    );
  }

  /// A swipe player's half of the control zone: a second swipe surface, so
  /// a thumb can steer from the bottom of the screen instead of reaching
  /// over the board, with the compass showing what each swipe did.
  Widget _swipeZone(double height) => SwipeControlZone(
    height: height,
    onDirection: _handleSwipe,
    cue: _swipeCue,
    steps: _isStep,
  );

  /// The strip under the board (power-ups, clock, lives, length, speed).
  /// Scoped rebuild: only the fields it shows.
  Widget _boardInfoRow(
    GameState fallback,
    double width, {
    double? horizontalPadding,
  }) {
    return SizedBox(
      width: width,
      child: BlocBuilder<GameCubit, GameCubitState>(
        buildWhen: (previous, current) {
          final prev = previous.gameState;
          final curr = current.gameState;
          if (prev == null || curr == null) return true;
          return prev.snake.length != curr.snake.length ||
              prev.gameSpeed != curr.gameSpeed ||
              prev.activePowerUps.length != curr.activePowerUps.length ||
              prev.livesRemaining != curr.livesRemaining ||
              prev.rewindReady != curr.rewindReady ||
              previous.race != current.race ||
              prev.status != curr.status;
        },
        builder: (context, state) => LBGameInfoRow(
          gameState: state.gameState ?? fallback,
          showJoke: !context.read<GameSettingsCubit>().state.dPadEnabled,
          callout: _callout,
          dailyBest: state.isDailyBoard ? state.race!.bestScore : null,
          raceGap: state.race == null || state.isDailyBoard
              ? null
              : () => state.race?.gap(
                  context.read<GameCubit>().state.score,
                ),
          horizontalPadding: horizontalPadding,
          // Only the landscape control column sets its own padding.
          stacked: horizontalPadding != null,
        ),
      ),
    );
  }

  void _showExitConfirmation(BuildContext context) {
    if (_exitDialogOpen) return;
    final gameCubit = context.read<GameCubit>();
    if (gameCubit.handleBackAfterRunEnd()) return;
    final theme = context.read<ThemeCubit>().state.currentTheme;

    // Remember whether we paused on entry so Cancel only resumes a game we
    // actually paused. If the user crashed between tap and dialog or it was
    // already paused, Cancel must not flip the state.
    final didPauseHere = gameCubit.state.isPlaying;
    if (didPauseHere) {
      gameCubit.pauseGame();
    }

    _exitDialogOpen = true;
    showExitGameDialog(context, theme)
        .then((confirmedExit) {
          if (confirmedExit == true) {
            gameCubit.resetGame();
            // The dialog resolves across an async gap; the screen is always
            // still mounted here in practice (it sits beneath the dialog
            // route), so this guard only satisfies the lint without changing
            // behavior.
            if (!context.mounted) return;
            // The game screen can be reached either by pushing onto Home
            // (canPop == true) or via context.go() from game-over "Play
            // Again" / settings, which makes Game the root of the stack
            // (canPop == false). Popping the latter throws GoError "There is
            // nothing to pop", so fall back to navigating Home.
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(AppRoutes.home);
            }
          } else if (confirmedExit == false) {
            // Cancel only resumes a game we actually paused on entry.
            if (didPauseHere && gameCubit.state.isPaused) {
              gameCubit.resumeGame();
            }
          }
        })
        .whenComplete(() {
          _exitDialogOpen = false;
          _restoreGameplayFocus();
        });
  }

  /// Pause > Restart asks first: a restart throws the current run away, and
  /// a stray tap used to do it with no warning (owner, 2026-11-21). The game
  /// is already paused behind the overlay, so Cancel just leaves it paused.
  void _confirmRestart(BuildContext context) {
    if (_exitDialogOpen) return;
    final gameCubit = context.read<GameCubit>();
    _exitDialogOpen = true;
    showRestartGameDialog(context)
        .then((confirmed) {
          if (confirmed == true) gameCubit.startGame();
        })
        .whenComplete(() {
          _exitDialogOpen = false;
          _restoreGameplayFocus();
        });
  }

  /// Give the keyboard back to the board after a modal takes it away.
  ///
  /// A dialog route steals focus and does not return it on dismissal, so on
  /// desktop/web the arrow keys silently stopped steering after any Cancel.
  void _restoreGameplayFocus() {
    if (!mounted) return;
    if (_keyboardFocusNode.hasFocus) return;
    _keyboardFocusNode.requestFocus();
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
        case LogicalKeyboardKey.space:
          context.read<GameCubit>().togglePause();
          break;
        case LogicalKeyboardKey.escape:
          // Parity with multiplayer's Escape-to-leave. Single-player exits
          // through the same confirmation the Home button uses, so a stray
          // Escape can never throw away a run.
          _showExitConfirmation(context);
          break;
      }

      if (direction != null) {
        _handleSwipe(direction);
      }
    }
  }

  /// Screen juice for one state change. Tick-borne effects (eat, power-up,
  /// level) come from the simulation's [TickEvent]s carried on the cubit
  /// state — the same single source Flame's particles use, so this method no
  /// longer re-derives events by diffing states. Crash / game-over remain
  /// status transitions (they arrive on non-tick emits with no events).
  void _checkForGameEvents(
    GameState? previous,
    GameState current,
    List<TickEvent> events,
  ) {
    final l10n = AppLocalizations.of(context)!;
    // What a pickup just did, the first few times. A level-up in the same
    // tick has the line, and the hint waits for the next pickup.
    if (!events.any((e) => e is LeveledUpEvent)) {
      for (final event in events) {
        final hint = PickupHints.instance.take(event, l10n);
        if (hint != null) {
          _showCallout(hint, time: const Duration(milliseconds: 3200));
        }
      }
    }
    for (final event in events) {
      switch (event) {
        case FoodEatenEvent():
          // Popup at the exact eaten cell — event-carried, so it lands
          // correctly even in MultiFood mode when an "extra" food was
          // eaten (the old score-diff derivation always used the primary
          // food's position).
          _spawnScorePopup(
            event.food,
            event.awardedPoints,
            current.boardWidth,
            current.boardHeight,
            comboMultiplier: event.newMultiplier,
            doubled: event.awardedPoints >
                (event.basePoints * event.newMultiplier).round(),
            label: event.shrunkBy > 0
                ? l10n.lbPopShorter(event.shrunkBy)
                : null,
          );
          switch (event.food.type) {
            case FoodType.normal:
              _juiceController.foodEaten();
              break;
            case FoodType.bonus:
              _juiceController.bonusFoodEaten();
              break;
            case FoodType.special:
            case FoodType.goldenApple:
              _juiceController.specialFoodEaten();
              break;
            case FoodType.dietBerry:
              _juiceController.foodEaten();
              break;
          }
        case PowerUpCollectedEvent():
          _juiceController.powerUpCollected();
        case LeveledUpEvent():
          // ONE consolidated cue: the HUD level badge burst/scale (see
          // GameHUD._triggerLevelUpEffect) plus a light shake.
          _juiceController.levelUp();
          // The level-up line goes under the board, in the info row; the
          // owner didn't want it over the middle of the board (Dec 2026).
          // A power-up that appeared on this very tick is the level's gift.
          final gift = current.powerUp != null &&
              current.powerUp?.position != previous?.powerUp?.position;
          _showCallout(
            gift
                ? l10n.lbLevelGift('${event.toLevel}')
                : l10n.lbLevelUp('${event.toLevel}'),
          );
        case ComboBrokenEvent(:final previousCombo) when previousCombo >= 5:
          _showCallout(l10n.lbComboBroken.upper);
        default:
          break;
      }
    }

    // Race Your Best: overtaking, outliving the old run, a new best.
    if (current.status == GameStatus.playing) {
      final moment = context.read<GameCubit>().state.race?.moment(current.score);
      if (moment != null) {
        _showCallout(switch (moment) {
          RaceMoment.tookLead => l10n.raceTookLead,
          RaceMoment.rivalDone => l10n.raceRivalDone,
          RaceMoment.newBest => l10n.raceNewBest,
        });
        HapticService().lightImpact();
      }
    }

    if (previous == null) return;

    // Survival: a life spent (the crash resumes instead of ending the run).
    if (current.livesRemaining < previous.livesRemaining &&
        current.livesRemaining > 0) {
      _showCallout(l10n.lbLifeLost('${current.livesRemaining}'));
    }

    if (current.mazeCleared && !previous.mazeCleared) {
      _showCallout(l10n.mazeCleared);
    }

    // Time Attack: crossing into the last ten seconds, once.
    if (current.gameMode.timeLimit != null &&
        current.status == GameStatus.playing &&
        previous.timeAttackSecondsRemaining > 10 &&
        current.timeAttackSecondsRemaining <= 10) {
      _showCallout(l10n.lbTimeAttackPanic);
    }

    // Crash effects
    if (current.status == GameStatus.crashed &&
        previous.status != GameStatus.crashed) {
      if (current.crashReason == CrashReason.wallCollision) {
        _juiceController.wallHit();
      } else if (current.crashReason == CrashReason.selfCollision) {
        _juiceController.selfCollision();
      }
    }

    // Game over effects
    if (current.status == GameStatus.gameOver &&
        previous.status != GameStatus.gameOver &&
        !current.mazeCleared) {
      _juiceController.gameOver();
    }
  }

  /// The board with its score-badge layer laid exactly over it, so badges
  /// are placed in board coordinates and clipped to the board (never over
  /// the HUD or the controls). Only one board branch is built at a time, so
  /// the single GlobalKey is safe across the portrait/landscape layouts.
  Widget _boardWithPopups(Widget board) {
    return Stack(
      fit: StackFit.expand,
      children: [
        _boardZone(board),
        ScorePopupLayer(key: _scorePopupLayerKey),
      ],
    );
  }

  /// Spawns a score badge on the eaten cell. Delegates to ScorePopupLayer
  /// (its own setState) so the game screen does not rebuild per bite.
  void _spawnScorePopup(
    Food food,
    int points,
    int boardWidth,
    int boardHeight, {
    double comboMultiplier = 1.0,
    bool doubled = false,
    String? label,
  }) {
    _scorePopupLayerKey.currentState?.addPopup(
      food: food,
      points: points,
      boardWidth: boardWidth,
      boardHeight: boardHeight,
      comboMultiplier: comboMultiplier,
      doubled: doubled,
      label: label,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<GameCubit, GameCubitState>(
      listener: (context, state) {
        _onGameStateChanged(state);
      },
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, themeState) {
          final theme = themeState.currentTheme;

          return BlocBuilder<GameCubit, GameCubitState>(
            // Performance: Only rebuild when UI-visible state changes,
            // NOT on every snake move tick. The GameBoard handles its own
            // snake rendering via its internal BlocBuilder + AnimatedBuilder.
            buildWhen: (previous, current) {
              // Structural chrome only. Score / level / combo / power-up
              // changes are scoped to the HUD and bottom-bar BlocBuilders
              // below — rebuilding this whole gameplay tree (HUD + gesture
              // row + board layout + overlays) on every bite was a per-eat
              // jank spike that normal ticks never paid.
              if (previous.status != current.status) return true;
              if ((previous.gameState == null) != (current.gameState == null)) {
                return true;
              }
              if (previous.gameState == null || current.gameState == null) {
                return false;
              }
              final prev = previous.gameState!;
              final curr = current.gameState!;
              return prev.status != curr.status ||
                  prev.showCrashModal != curr.showCrashModal ||
                  previous.tournamentId != current.tournamentId ||
                  previous.offeringRevive != current.offeringRevive ||
                  previous.offeringTimeBonus != current.offeringTimeBonus ||
                  previous.perkChoices != current.perkChoices;
            },
            builder: (context, gameCubitState) {
              final gameState = gameCubitState.gameState;
              // Performance: Use read instead of watch. Settings don't change
              // during gameplay, so we don't need to subscribe to changes here.
              final settingsState = context.read<GameSettingsCubit>().state;

              // Sync shake enabled state with controller to prevent background animation loops
              _juiceController.shakeEnabled = settingsState.screenShakeEnabled;

              // Handle null gameState gracefully
              if (gameState == null) {
                return Scaffold(
                  backgroundColor: theme.backgroundColor,
                  body: Center(
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        theme.accentColor,
                      ),
                    ),
                  ),
                );
              }

              // Whether a banner row is present at the bottom (free users on
              // mobile). Decides who owns the bottom inset — see the play
              // area's SafeArea below.
              // A player's very first game has no banner (see the slot below).
              final bannerReserved =
                  getIt<AdService>().shouldReserveBannerSpace &&
                  !_firstEverGame;

              return PopScope(
                canPop: false,
                onPopInvokedWithResult: (didPop, result) {
                  if (!didPop) {
                    _showExitConfirmation(context);
                  }
                },
                child: KeyboardListener(
                  focusNode: _keyboardFocusNode,
                  onKeyEvent: _handleKeyPress,
                  child: Scaffold(
                    backgroundColor: context.lb.board,
                    // The only text field here is in a sheet opened from pause.
                    // Resizing for its keyboard flipped the game to landscape,
                    // which rebuilt the board, and Flame's GameWidget
                    // autofocuses: the keyboard shut as soon as it opened.
                    resizeToAvoidBottomInset: false,
                    // Backdrop sits OUTSIDE the SafeArea so the gradient
                    // and grid paint under the status-bar inset — same as
                    // AppBackground on every other screen. With it inside,
                    // the inset showed the flat scaffold colour as a band.
                    // Explicit colour: a themed scene (Miami Nights) belongs
                    // on the board only, not doubled up behind it.
                    body: LBGridBackground(
                      color: context.lb.board,
                      child: Stack(
                        children: [
                          // Top/bottom insets are handled INSIDE, per row:
                          // the play area pads itself, and the banner
                          // widget pads its own bottom. That leaves the
                          // modal overlays below free to cover the
                          // status-bar / nav-bar strips — with a plain
                          // SafeArea here they stopped short of both and
                          // the insets showed through un-dimmed.
                          SafeArea(
                            top: false,
                            bottom: false,
                            child: Column(
                              children: [
                                // Revenue-bearing banner, kept by explicit
                                // product decision. It sits at the TOP, with
                                // the HUD, keeping the bottom of the screen
                                // free for the board and controls.
                                //
                                // OUTSIDE the shake and the SwipeDetector, so
                                // it never moves with a crash and never eats a
                                // swipe. Its 12 dp gap and hairline keep it
                                // clear of the HUD's pause button below.
                                //
                                // Shown for every control layout: on-screen
                                // controls live at the bottom now, the whole
                                // screen height away from it. (When it sat at
                                // the bottom it was hidden for d-pad players,
                                // because Google names ads next to game
                                // controls as an accidental-click placement.)
                                // Not during a player's very first game: the
                                // first impression is the game, not an ad
                                // (retention plan 2026-11, B5).
                                if (bannerReserved)
                                  const LBBannerSlot(topGap: 12, atTop: true),
                                Expanded(
                                  // Shake scoped to the play area (HUD + board +
                                  // controls) — wrapping the whole Scaffold
                                  // dragged the banner ad along with the shake.
                                  //
                                  // With a banner, it already took the top
                                  // inset, so the overlays below (pause,
                                  // revive) must not add it a second time.
                                  child: MediaQuery.removePadding(
                                    context: context,
                                    removeTop: bannerReserved,
                                    child: Stack(
                                      children: [
                                        // The play area always owns the bottom
                                        // inset. The top one belongs to the
                                        // banner when a banner is reserved
                                        // (SnakeBannerAd wraps its own SafeArea);
                                        // with no banner (Pro) the play area
                                        // takes it.
                                        SafeArea(
                                          top: !bannerReserved,
                                          child: GameJuiceWidget(
                                            controller: _juiceController,
                                            applyShake: settingsState
                                                .screenShakeEnabled,
                                            child: Stack(
                                              children: [
                                                // SwipeDetector only wraps the game content, not overlays.
                                                // No onTap handler — pause is reserved for the HUD's
                                                // pause button (and spacebar on keyboard). Previously
                                                // this called togglePause() on any tap, which made
                                                // accidental finger-rests near the d-pad or HUD edges
                                                // pause the game with no obvious cause.
                                                Stack(
                                                  children: [
                                                    // Main game content
                                                    _watchTouches(LayoutBuilder(
                                                      builder: (context, constraints) {
                                                        final screenHeight =
                                                            constraints
                                                                .maxHeight;
                                                        final isSmallScreen =
                                                            screenHeight < 700;
                                                        // Decided once, for the HUD and the board:
                                                        // two tests on different heights disagreed
                                                        // on a near-square window (foldable, split
                                                        // screen) and drew the HUD twice.
                                                        final landscape =
                                                            constraints
                                                                .maxWidth >
                                                            constraints
                                                                    .maxHeight *
                                                                1.25;

                                                        return Column(
                                                          children: [
                                                            // HUD across the top. Landscape puts it
                                                            // at the top of the control column
                                                            // instead, so the board gets the height.
                                                            if (!landscape)
                                                              _topBar(
                                                                gameState,
                                                              ),

                                                            // Game Board - always clean, no overlays
                                                            Expanded(
                                                              child: Container(
                                                                // Full width on phones: the
                                                                // board uses every column
                                                                // (DESIGN_SPEC §2).
                                                                padding:
                                                                    EdgeInsets.only(
                                                                      top: context
                                                                          .scaled(
                                                                            4,
                                                                          ),
                                                                    ),
                                                                child: LayoutBuilder(
                                                                  builder: (context, boardConstraints) {
                                                                    // Fit the board to ITS OWN aspect
                                                                    // ratio, largest that still fits.
                                                                    //
                                                                    // This used to force a square box.
                                                                    // That was fine while every board
                                                                    // was square, but the painter derives
                                                                    // cells as width/boardWidth and
                                                                    // height/boardHeight independently —
                                                                    // so a non-square board in a square
                                                                    // box renders stretched cells and a
                                                                    // visibly distorted snake. A square
                                                                    // board still resolves to exactly
                                                                    // min(w,h), so nothing changes for
                                                                    // the existing sizes.
                                                                    //
                                                                    // On tablets the board is capped so
                                                                    // it doesn't swell edge-to-edge and
                                                                    // dwarf the uiScale-sized HUD and
                                                                    // controls.
                                                                    final boardCap =
                                                                        context.responsive<
                                                                          double
                                                                        >(
                                                                          phone:
                                                                              double.infinity,
                                                                          tablet:
                                                                              640,
                                                                          largeTablet:
                                                                              820,
                                                                        );
                                                                    final aspect =
                                                                        gameState
                                                                            .boardWidth /
                                                                        gameState
                                                                            .boardHeight;
                                                                    // Side margin. Edge to edge,
                                                                    // the 1 px side walls sat on
                                                                    // the screen's own edge,
                                                                    // where rounded corners and
                                                                    // curved glass hide them, so
                                                                    // the board read as cut off
                                                                    // with no left/right border.
                                                                    final sideMargin =
                                                                        context
                                                                            .lbCell *
                                                                        .5;
                                                                    final maxW = math.min(
                                                                      boardConstraints
                                                                              .maxWidth -
                                                                          sideMargin *
                                                                              2,
                                                                      boardCap,
                                                                    );
                                                                    // The control zone under the board is the same size
                                                                    // for every control layout, so the board never moves
                                                                    // when the player switches controls. It gets at least
                                                                    // this much, and any spare height on a tall phone goes
                                                                    // to it too rather than to a dead band.
                                                                    final controls = context
                                                                        .read<
                                                                          GameSettingsCubit
                                                                        >()
                                                                        .state;
                                                                    final zoneMin = GameBottomBar.zoneMin(
                                                                      context,
                                                                      dPadEnabled:
                                                                          controls
                                                                              .dPadEnabled,
                                                                      layout: controls
                                                                          .controlLayout,
                                                                      size: controls
                                                                          .controlSize,
                                                                    );
                                                                    final topGap =
                                                                        context
                                                                            .lbCell *
                                                                        .5;
                                                                    // Leave room for the level meter above the board
                                                                    // and the info row under it.
                                                                    final wallH =
                                                                        LBLevelWall.heightOf(context) +
                                                                        4 +
                                                                        context.lbCell *
                                                                            2;
                                                                    final maxH = math.min(
                                                                      boardConstraints
                                                                              .maxHeight -
                                                                          topGap -
                                                                          wallH -
                                                                          zoneMin,
                                                                      boardCap,
                                                                    );
                                                                    // Start from the full width, fall back to height-driven
                                                                    // when that would overflow vertically.
                                                                    var boardW =
                                                                        maxW;
                                                                    var boardH =
                                                                        boardW /
                                                                        aspect;
                                                                    if (boardH >
                                                                        maxH) {
                                                                      boardH =
                                                                          maxH;
                                                                      boardW =
                                                                          boardH *
                                                                          aspect;
                                                                    }
                                                                    // Whole device pixels per cell, so the gaps (and
                                                                    // the gap to the border) are even on every screen.
                                                                    boardW = BoardFrame.snapWidth(
                                                                      context,
                                                                      boardW,
                                                                      gameState.boardWidth,
                                                                    );
                                                                    boardH =
                                                                        boardW /
                                                                        aspect;

                                                                    // Landscape (tablets, where Android 16 ignores the portrait
                                                                    // lock): the board takes the full height and the control zone
                                                                    // becomes a column on the right, instead of a small board above
                                                                    // a wide strip.
                                                                    if (landscape) {
                                                                      final zoneW = math.max(
                                                                        240 *
                                                                            context.uiScale,
                                                                        boardConstraints.maxWidth *
                                                                            .3,
                                                                      );
                                                                      final availW =
                                                                          boardConstraints
                                                                              .maxWidth -
                                                                          zoneW -
                                                                          sideMargin *
                                                                              3;
                                                                      // Height left after the level meter, its gap and a
                                                                      // bottom margin. The HUD and the info row live in the
                                                                      // control column, so the board gets the rest of the
                                                                      // height (tablet review 2026-12-13: it read small
                                                                      // under a banner).
                                                                      final fixedH =
                                                                          topGap +
                                                                          LBLevelWall.heightOf(context) +
                                                                          4 +
                                                                          sideMargin;
                                                                      var lh =
                                                                          boardConstraints.maxHeight -
                                                                          fixedH;
                                                                      var lw =
                                                                          lh *
                                                                          aspect;
                                                                      if (lw >
                                                                          availW) {
                                                                        lw =
                                                                            availW;
                                                                        lh =
                                                                            lw /
                                                                            aspect;
                                                                      }
                                                                      lw = BoardFrame.snapWidth(
                                                                        context,
                                                                        lw,
                                                                        gameState.boardWidth,
                                                                      );
                                                                      lh =
                                                                          lw /
                                                                          aspect;
                                                                      return Row(
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children: [
                                                                          SizedBox(
                                                                            width:
                                                                                sideMargin,
                                                                          ),
                                                                          Expanded(
                                                                            child: Column(
                                                                              children: [
                                                                                SizedBox(height: topGap),
                                                                                BlocBuilder<GameCubit, GameCubitState>(
                                                                                  buildWhen: (a, b) =>
                                                                                      a.gameState?.level != b.gameState?.level ||
                                                                                      a.gameState?.maze != b.gameState?.maze || a.gameState?.movesLeft != b.gameState?.movesLeft ||
                                                                                      a.gameState?.score != b.gameState?.score,
                                                                                  builder: (context, wallState) => LBLevelWall(
                                                                                    gameState: wallState.gameState ?? gameState,
                                                                                    width: lw,
                                                                                    tickEvents: wallState.tickEvents,
                                                                                  ),
                                                                                ),
                                                                                const SizedBox(height: 4),
                                                                                SizedBox(
                                                                                  width: lw,
                                                                                  height: lh,
                                                                                  child: LBGridAligned(
                                                                                    columns: gameState.boardWidth,
                                                                                    child: SwipeDetector(
                                                                                    onSwipe: _handleSwipe,
                                                                                    onTapAt: _boardTap(), steps: _isStep,
                                                                                    child: _boardWithPopups(
                                                                                      FlameGameBoard(gameState: gameState, isTournamentMode: gameCubitState.isTournamentMode),
                                                                                    ),
                                                                                  ),
                                                                                  ),
                                                                                ),
                                                                              ],
                                                                            ),
                                                                          ),
                                                                          SizedBox(
                                                                            width:
                                                                                zoneW,
                                                                            child: Padding(
                                                                              padding: EdgeInsets.fromLTRB(
                                                                                0,
                                                                                topGap,
                                                                                sideMargin,
                                                                                sideMargin,
                                                                              ),
                                                                              child: Column(
                                                                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                                                                children: [
                                                                                  _topBar(gameState, horizontalPadding: 0),
                                                                                  _boardInfoRow(gameState, zoneW - sideMargin, horizontalPadding: 0),
                                                                                  SizedBox(height: topGap),
                                                                                  Expanded(child: _controlZone(gameState, theme, isSmallScreen)),
                                                                                ],
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      );
                                                                    }

                                                                    // Swipe recognition lives on the board's exact rectangle
                                                                    // (and on the swipe pad in the zone), not on the column
                                                                    // around them, so a drag that starts on the HUD can never
                                                                    // steer the snake.
                                                                    return Column(
                                                                      children: [
                                                                        SizedBox(
                                                                          height:
                                                                              topGap,
                                                                        ),
                                                                        BlocBuilder<
                                                                          GameCubit,
                                                                          GameCubitState
                                                                        >(
                                                                          buildWhen: (a, b) =>
                                                                              a.gameState?.level != b.gameState?.level ||
                                                                              a.gameState?.maze != b.gameState?.maze || a.gameState?.movesLeft != b.gameState?.movesLeft ||
                                                                              a.gameState?.score != b.gameState?.score,
                                                                          builder: (context, wallState) => LBLevelWall(
                                                                            gameState:
                                                                                wallState.gameState ??
                                                                                gameState,
                                                                            width:
                                                                                boardW,
                                                                            tickEvents:
                                                                                wallState.tickEvents,
                                                                          ),
                                                                        ),
                                                                        const SizedBox(
                                                                          height:
                                                                              4,
                                                                        ),
                                                                        SizedBox(
                                                                          width:
                                                                              boardW,
                                                                          height:
                                                                              boardH,
                                                                          child: LBGridAligned(
                                                                            columns: gameState.boardWidth,
                                                                            child: SwipeDetector(
                                                                            onSwipe:
                                                                                _handleSwipe,
                                                                            onTapAt: _boardTap(), steps: _isStep,
                                                                            child: _boardWithPopups(
                                                                              FlameGameBoard(
                                                                                gameState: gameState,
                                                                                isTournamentMode: gameCubitState.isTournamentMode,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          ),
                                                                        ),
                                                                        _boardInfoRow(
                                                                          gameState,
                                                                          boardW,
                                                                        ),
                                                                        Expanded(
                                                                          child: _controlZone(
                                                                            gameState,
                                                                            theme,
                                                                            isSmallScreen,
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    );
                                                                  },
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        );
                                                      },
                                                    )),

                                                    // Level-Up Corner Popup
                                                  ],
                                                ),

                                                // Crash Feedback Overlay - OUTSIDE SwipeDetector so taps work
                                                if (gameState.status ==
                                                        GameStatus.crashed &&
                                                    gameState.crashReason !=
                                                        null &&
                                                    gameState.showCrashModal)
                                                  CrashFeedbackOverlay(
                                                    crashReason:
                                                        gameState.crashReason!,
                                                    gameState: gameState,
                                                    theme: theme,
                                                    onSkip: () => context
                                                        .read<GameCubit>()
                                                        .skipCrashFeedback(),
                                                    duration: settingsState
                                                        .crashFeedbackDuration,
                                                  ),

                                                // Game Tutorial Overlay
                                                if (_tutorialActive &&
                                                    _tutorialController != null)
                                                  GameTutorialOverlay(
                                                    controller:
                                                        _tutorialController!,
                                                    theme: theme,
                                                  ),
                                                // Rejected-input flash. Paints a brief centered
                                                // red ring whenever the cubit denies a direction
                                                // change (reverse-into-self or already-queued).
                                                // Independent BlocSelector keeps it isolated from
                                                // the main rebuild path.
                                                //
                                                // Accepted-input edge bloom lives INSIDE the
                                                // board painter (game_board.dart) so it scopes
                                                // to the play area and rides the existing 60fps
                                                // repaint cycle — no extra full-screen paints.
                                                const RejectedInputFlash(),
                                              ],
                                            ),
                                          ),
                                        ),

                                        // Modal overlays — pause, revive, +30s —
                                        // sit OUTSIDE the inner SafeArea so their
                                        // scrim/blur covers the inset strips too.
                                        // Still outside SwipeDetector, still above
                                        // the board, still below the banner.
                                        // Pause Overlay (don't show during tutorial,
                                        // or while the Time-Attack bonus offer — which
                                        // freezes the run via the same paused status —
                                        // is on screen).
                                        // First games: "swipe to turn" until
                                        // the first accepted turn. Its own
                                        // builder, since this tree only
                                        // rebuilds on structural changes.
                                        BlocBuilder<GameCubit, GameCubitState>(
                                          buildWhen: (a, b) =>
                                              a.status != b.status ||
                                              a.lastAcceptedInputAt !=
                                                  b.lastAcceptedInputAt,
                                          builder: (context, _) {
                                            final gc = context
                                                .read<GameCubit>();
                                            return gc.showControlsHint
                                                ? ControlsHint(
                                                    controlScheme:
                                                        gc.controlSchemeName,
                                                  )
                                                : const SizedBox.shrink();
                                          },
                                        ),
                                        // Level-up perk draft: the run is
                                        // paused until a pick, so it takes
                                        // the pause sheet's place.
                                        if (gameCubitState
                                            .perkChoices.isNotEmpty)
                                          PerkDraftOverlay(
                                            level: gameState.level,
                                            choices:
                                                gameCubitState.perkChoices,
                                            onPick: (perk) => context
                                                .read<GameCubit>()
                                                .choosePerk(perk),
                                          )
                                        else if (gameState.status ==
                                                GameStatus.paused &&
                                            !_tutorialActive &&
                                            !gameCubitState.offeringTimeBonus)
                                          PauseOverlay(
                                            theme: theme,
                                            gameState: gameState,
                                            onResume: () => context
                                                .read<GameCubit>()
                                                .resumeGame(),
                                            onRestart: () =>
                                                _confirmRestart(context),
                                            onHome: () =>
                                                _showExitConfirmation(context),
                                            onShowTutorial: () =>
                                                _startTutorial(
                                                  entryPoint:
                                                      TutorialEntryPoint.pause,
                                                ),
                                          ),

                                        // Revive offer — shown instead of the crash modal
                                        // while the cubit is awaiting a revive decision.
                                        // Outside SwipeDetector so the buttons receive taps.
                                        if (gameCubitState.offeringRevive)
                                          // The price rises with each revive in the
                                          // run, so read it from the cubit rather
                                          // than the base constant.
                                          ReviveOverlay(
                                            theme: theme,
                                            gameState: gameState,
                                            coinBalance: context
                                                .read<CoinsCubit>()
                                                .state
                                                .balance
                                                .total,
                                            seconds: 10,
                                            coinCost: context
                                                .read<GameCubit>()
                                                .currentReviveCoinCost,
                                            isPro: context
                                                .read<GameCubit>()
                                                .isProSession,
                                            onProRevive: () => context
                                                .read<GameCubit>()
                                                .revive(via: 'free'),
                                            canAffordCoins:
                                                context
                                                    .read<CoinsCubit>()
                                                    .state
                                                    .balance
                                                    .total >=
                                                context
                                                    .read<GameCubit>()
                                                    .currentReviveCoinCost,
                                            onWatchAd: () async {
                                              final gc = context
                                                  .read<GameCubit>();
                                              final outcome =
                                                  await gc.holdOfferWhile(
                                                    () => getIt<AdService>()
                                                        .showRewardedOrWait(
                                                          onReward: () =>
                                                              gc.revive(),
                                                          placement: 'revive',
                                                        ),
                                                  );
                                              return outcome !=
                                                  RewardedOutcome.unavailable;
                                            },
                                            onUseCoins: () async {
                                              final gc = context
                                                  .read<GameCubit>();
                                              final ok = await context
                                                  .read<CoinsCubit>()
                                                  .spendCoins(
                                                    gc.currentReviveCoinCost,
                                                    CoinSpendingCategory
                                                        .extraLives,
                                                    itemName: 'Revive',
                                                  );
                                              if (ok) gc.revive(via: 'coins');
                                            },
                                            onDecline: () => context
                                                .read<GameCubit>()
                                                .declineRevive(),
                                          ),

                                        // Time-Attack "+30s" offer — shown when the clock
                                        // hits zero with an extension still available.
                                        // Outside SwipeDetector so the buttons receive taps.
                                        if (gameCubitState.offeringTimeBonus)
                                          TimeBonusOverlay(
                                            theme: theme,
                                            bonusSeconds:
                                                GameCubit.timeBonusSeconds,
                                            onWatchAd: () async {
                                              final gc = context
                                                  .read<GameCubit>();
                                              final outcome =
                                                  await gc.holdOfferWhile(
                                                    () => getIt<AdService>()
                                                        .showRewardedOrWait(
                                                          onReward:
                                                              gc.grantTimeBonus,
                                                          placement:
                                                              'time_bonus',
                                                        ),
                                                  );
                                              return outcome !=
                                                  RewardedOutcome.unavailable;
                                            },
                                            onDecline: () => context
                                                .read<GameCubit>()
                                                .declineTimeBonus(),
                                          ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ), // Close Scaffold
                ), // Close KeyboardListener
              ); // Close PopScope
            },
          );
        },
      ),
    );
  }
}
