import 'dart:async';
import 'dart:convert';

import 'package:snake_classic/game/practice/practice_clip.dart';
import 'package:drift/drift.dart' show Value;
import 'package:snake_classic/debug/demo_autopilot.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:snake_classic/data/database/app_database.dart' show ReplaysCompanion;
import 'package:snake_classic/game/engine/late_turn_grace.dart';
import 'package:snake_classic/game/engine/snake_simulation.dart';
import 'package:snake_classic/game/engine/tick_result.dart';
import 'package:snake_classic/game/maze/maze_levels.dart';
import 'package:snake_classic/game/perks/perk_draft.dart';
import 'package:snake_classic/game/session/game_feedback.dart';
import 'package:snake_classic/game/session/game_run_summary.dart';
import 'package:snake_classic/game/session/input_quality_tracker.dart';
import 'package:snake_classic/game/session/pause_shift.dart';
import 'package:snake_classic/game/session/saved_run.dart';
import 'package:snake_classic/game/step/step_best.dart';
import 'package:snake_classic/game/step/step_rules.dart';
import 'package:snake_classic/models/first_goals.dart';
import 'package:snake_classic/models/game_statistics.dart';
import 'package:snake_classic/models/play_streak.dart';
import 'package:snake_classic/services/game_end_pipeline.dart';
import 'package:snake_classic/models/achievement.dart';
import 'package:snake_classic/models/food.dart';
import 'package:snake_classic/models/game_state.dart' as model;
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/models/power_up.dart';
import 'package:snake_classic/models/snake.dart';
import 'package:snake_classic/game/race/race_food_order.dart';
import 'package:snake_classic/game/daily/daily_board.dart';
import 'package:snake_classic/game/race/race_run.dart';
import 'package:snake_classic/models/game_replay.dart' show GameRecorder, GameReplay;
import 'package:snake_classic/models/tournament.dart';
import 'package:snake_classic/presentation/bloc/coins/coins_cubit.dart';
import 'package:snake_classic/core/di/injection.dart' show getIt;
import 'package:snake_classic/presentation/bloc/premium/premium_cubit.dart';
import 'package:snake_classic/presentation/bloc/theme/theme_cubit.dart';
import 'package:snake_classic/presentation/bloc/power_up/power_up_cubit.dart';
import 'package:snake_classic/services/ads/ad_service.dart';
import 'package:snake_classic/services/audio_service.dart';
import 'package:snake_classic/services/first_run_service.dart';
import 'package:snake_classic/services/haptic_service.dart';
import 'package:snake_classic/services/achievement_service.dart';
import 'package:snake_classic/services/review_service.dart';
import 'package:snake_classic/services/statistics_service.dart';
import 'package:snake_classic/services/storage_service.dart';
import 'package:snake_classic/services/tournament_service.dart';
import 'package:snake_classic/services/unified_user_service.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/analytics/retention_events.dart';
import 'package:snake_classic/models/battle_pass.dart';
import 'package:snake_classic/presentation/bloc/premium/battle_pass_cubit.dart';
import 'package:snake_classic/models/input_result.dart';
import 'package:snake_classic/utils/direction.dart';
import 'package:snake_classic/utils/logger.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/game/assist/adaptive_assist.dart';
import 'package:snake_classic/services/tuning/game_tuning.dart';
import 'package:snake_classic/services/tuning/tuning_service.dart';

import 'game_state.dart';
import 'game_settings_cubit.dart';

export 'game_state.dart';
export 'game_settings_state.dart';
export 'game_settings_cubit.dart';

/// Cubit for managing the game loop and gameplay state
class GameCubit extends Cubit<GameCubitState> {
  final AudioService _audioService;
  final HapticService _hapticService;
  final AchievementService _achievementService;
  final StatisticsService _statisticsService;
  final StorageService _storageService;
  final GameSettingsCubit _settingsCubit;
  final CoinsCubit _coinsCubit;
  final BattlePassCubit _battlePassCubit;
  final AnalyticsFacade _analytics;

  /// All end-of-run rewards / stats / achievements / sync choreography.
  /// The cubit packages the run into a [GameRunSummary] and delegates.
  final GameEndPipeline _endPipeline;

  // Collaborators that used to be resolved ad hoc (getIt / singleton
  // constructors) deep inside methods. Injected so the cubit's true
  // dependency fan-out is visible at the constructor.
  final PremiumCubit _premiumCubit;
  final PowerUpCubit _powerUpCubit;
  final ReviewService _reviewService;
  final TournamentService _tournamentService;
  final UnifiedUserService _userService;

  /// Null when ads are unavailable in this build/platform — every use is
  /// null-guarded (previously `getIt.isRegistered<AdService>()` checks).
  final AdService? _adService;

  Timer? _gameTimer;
  Timer? _powerUpTimer;
  Timer? _timeAttackTimer;
  Duration? _timeAttackRemaining;

  // Delays the post-crash revive offer until the death animation has played
  // (the offer used to cover the crash the instant it happened). Guarded by
  // run id + status inside the callback; cancelled on reset/close.
  Timer? _reviveOfferTimer;

  final GameRecorder _gameRecorder = GameRecorder();

  /// Pure game mechanics (movement, collision, spawning, combo/level). The
  /// cubit drives it each tick and translates the returned [TickEvent]s into
  /// audio / haptic / analytics / coin / XP / replay side effects.
  final SnakeSimulation _simulation = SnakeSimulation();

  // Note: Smooth movement animation is now handled locally in GameBoard widget

  // Achievement tracking
  DateTime? _gameStartTime;
  final Set<String> _foodTypesEatenThisGame = {};
  // Per-game collision tracking. The booleans answer "did this game have
  // any wall/self hits at all" (used by achievements + cause-of-death
  // reporting). The int counters accumulate each crash so Survival mode's
  // multi-respawn games record the true number of collisions instead of 1.
  bool _hitWallThisGame = false;
  bool _hitSelfThisGame = false;
  int _wallHitsThisGame = 0;
  int _selfHitsThisGame = 0;
  int _powerUpsCollectedThisGame = 0;

  /// Late-turn saves this run: a fatal move was held one beat and the
  /// next tick moved (the player's turn landed). Achievement input.
  int _lateTurnSavesThisGame = 0;

  /// Steering inputs this run, by outcome. Reported at game over so the
  /// rejected rate per control scheme is a number rather than a review.
  int _inputsAcceptedThisGame = 0;
  int _inputsRejectedThisGame = 0;

  /// Touches of the current run that did not turn the snake. Fed by the
  /// game screen; [changeDirection] reports the turns.
  final InputQualityTracker inputQuality = InputQualityTracker();
  int _consecutiveGamesWithoutWallHits = 0;

  // PerfectGame mode visited-cell tracking now lives in [_simulation].

  // Brief tick-rate slowdown after a level-up so the moment lands. Cleared
  // automatically when the window passes (checked in _scheduleNextGameTick).
  DateTime? _levelUpSlowdownUntil;

  // Timer that clears state.lastRejectedInputAt after the gesture indicators
  // have flashed red. Cancelled on each new rejection so back-to-back
  // rejections keep the flash visible.
  Timer? _rejectedInputClearTimer;

  // Same pattern for accepted inputs — drives the edge bloom + snake-head
  // intent shimmer. Cancelled on each new acceptance so back-to-back swipes
  // each get a fresh pulse.
  Timer? _acceptedInputClearTimer;

  // Wall-clock timestamp of the moment pauseGame() last fired. resumeGame
  // reads it to shift every wall-clock-driven game timer (active power-ups,
  // on-board power-up expiry, TimeAttack countdown) forward by the pause
  // duration — otherwise a 10s power-up sitting under a 20s pause is gone
  // when the player resumes.
  DateTime? _pauseStartedAt;

  /// The single audio+haptic mapping for in-play tick events (eat, level,
  /// combo, power-ups, countdown buzzes). Constructed over the injected
  /// services; reset per run.
  late final GameFeedback _feedback = GameFeedback(
    audioService: _audioService,
    hapticService: _hapticService,
  );

  // Battle pass milestone tracking (reset per game)
  final Set<String> _bpMilestonesThisGame = {};

  // Statistics tracking
  final Map<String, int> _currentGameFoodTypes = {};
  int _currentGameFoodPoints = 0;
  final Map<String, int> _currentGamePowerUpTypes = {};
  int _currentGamePowerUpTime = 0;

  // Pro perks (read from PremiumCubit at game start). Drives the boosted
  // special-food rate in Food.generateRandom and the boosted in-game
  // power-up spawn chance in _trySpawnPowerUp. Sticky for the duration of
  // a single game so a mid-session Pro lapse doesn't visibly degrade what
  // the player was just experiencing.
  bool _isPro = false;

  /// Whether this run's player is Pro (snapshotted at game start). Used by the
  /// revive overlay to offer a free Pro life instead of the watch-ad button.
  bool get isProSession => _isPro;

  // Coins credited during this game session — snapshotted from balance.earned
  // diffs around each earnCoins call so it stays accurate after the daily
  // cap or Pro multiplier adjusts the actual grant. Reset on game start;
  // surfaced via GameCubitState.coinsEarnedThisGame for the game-over screen.
  int _currentGameCoinsEarned = 0;

  // Level-up coin grants buffered during play. Awarding coins does a Drift
  // write + outbox enqueue + CoinsCubit emit + SharedPreferences daily-cap
  // write — too heavy to ride a gameplay tick (it landed exactly on the
  // level-up bite and contributed to the post-eat lag). Buffered here and
  // flushed at game end / reset / close instead.
  final List<int> _pendingLevelUpCoinLevels = [];

  // Snapshot of the finished run, built once in _trackGameEndLocal and
  // consumed by _postGameSync. Null while a run is in progress.
  GameRunSummary? _lastRunSummary;

  /// Package the per-run trackers into the pipeline's input.
  /// The run's mode as statistics and analytics know it. A maze is not a
  /// [GameMode], so counting it as Classic would skew both.
  static String _modeLabel(model.GameState gs) =>
      gs.maze != null ? 'maze' : gs.isStep ? 'step' : gs.gameMode.name;

  GameRunSummary _buildRunSummary(
    model.GameState gameState,
    int gameDurationSeconds,
  ) {
    return GameRunSummary(
      score: gameState.score,
      level: gameState.level,
      maxCombo: gameState.maxCombo,
      snakeLength: gameState.snake.body.length,
      gameMode: _modeLabel(gameState),
      // Both spellings of the mode travel with the run: `name` is the
      // display label the statistics keys are built from, `wireName` is what
      // the backend's GameMode enum can actually parse. Sending the former
      // to the server would silently record every non-classic run as
      // Classic — see GameMode.wireName.
      gameModeWire: gameState.gameMode.wireName,
      difficulty: gameState.difficulty.name,
      isTournament: state.isTournamentMode,
      durationSeconds: gameDurationSeconds,
      foodTypes: Map<String, int>.from(_currentGameFoodTypes),
      foodPoints: _currentGameFoodPoints,
      foodTypesEaten: Set<String>.from(_foodTypesEatenThisGame),
      powerUpsCollected: _powerUpsCollectedThisGame,
      powerUpTypes: Map<String, int>.from(_currentGamePowerUpTypes),
      powerUpTimeSeconds: _currentGamePowerUpTime,
      hitWall: _hitWallThisGame,
      hitSelf: _hitSelfThisGame,
      wallHits: _wallHitsThisGame,
      selfHits: _selfHitsThisGame,
      consecutiveGamesWithoutWallHits: _consecutiveGamesWithoutWallHits,
      countsForHighScore:
          gameState.difficulty.postsToLeaderboard &&
              !state.isRace &&
              !gameState.isOffRecord,
      lateTurnSaves: _lateTurnSavesThisGame,
      // Owned = bought or earned in the Season. Pro's access to every theme
      // doesn't count as collecting them.
      premiumThemesUnlocked: PremiumContent.allPremiumThemes
          .where(_premiumCubit.state.isThemeOwned)
          .length,
      wearingSkinAndTrail: _premiumCubit.state.selectedSkinId != 'classic' &&
          _premiumCubit.state.selectedTrailId != 'none',
      // The autopilot plays test builds; it has no place in a ranking.
      dailyBoardDay: kDemoAutopilot ? null : state.race?.dailyDay,
      wearingLimitedTheme: getIt.isRegistered<ThemeCubit>() &&
          PremiumContent.limitedThemes
              .contains(getIt<ThemeCubit>().state.currentTheme),
    );
  }

  GameCubit({
    required this._audioService,
    required this._hapticService,
    required this._achievementService,
    required this._statisticsService,
    required this._storageService,
    required this._settingsCubit,
    required this._coinsCubit,
    required this._battlePassCubit,
    required this._analytics,
    required this._endPipeline,
    required this._premiumCubit,
    required this._powerUpCubit,
    required this._reviewService,
    required this._tournamentService,
    required this._userService,
    this._adService,
  }) : super(GameCubitState.initial());

  /// Initialize the game cubit
  Future<void> initialize() async {
    await _audioService.initialize();
    await _achievementService.initialize();
    await _statisticsService.initialize();

    _statisticsService.startNewSession();

    final gameState = model.GameState.initial().copyWith(
      highScore: _settingsCubit.state.highScore,
      boardWidth: _settingsCubit.state.boardSize.width,
      boardHeight: _settingsCubit.state.boardSize.height,
      gameMode: _settingsCubit.state.gameMode,
      difficulty: _settingsCubit.state.difficulty,
    );

    // main() starts this fire-and-forget, and the awaits above can take many
    // seconds when the network is slow (the services retry their backend
    // calls). A player who taps PLAY in that window has a live run by now —
    // emitting `ready` here would overwrite it, and every tick after that is
    // skipped: a frozen board with no food and no way out but quitting.
    if (state.status != GamePlayStatus.initial) return;

    emit(state.copyWith(status: GamePlayStatus.ready, gameState: gameState));
  }

  /// Start a new game
  /// Built-in coin cost of the FIRST revive in a run. The live price comes
  /// from server tuning (`revive_coin_cost`, defaulting to this); each
  /// further revive costs a multiple of it — see [reviveCoinCostFor].
  static const int reviveCoinCost = 1500;

  /// How many times a single run can be revived. One, for everybody.
  ///
  /// This was briefly two, on the reasoning that a player who has just
  /// watched an ad to save a run is the most willing person in the app to
  /// watch another. That reasoning only ever looked at the ad-watching
  /// player. It is not a per-player setting, so it also handed Pro users a
  /// SECOND free life — Pro revives cost neither an ad nor coins, so two
  /// revives is simply two free continues, which was never the offer.
  ///
  /// One life per run, earned the same way by everyone: free players watch a
  /// rewarded ad (or pay coins), Pro players get theirs as a perk. What
  /// differs is the price, not the count.
  static const int maxRevivesPerGame = 1;

  /// Coin price of the revive after [used] revives.
  ///
  /// With [maxRevivesPerGame] at 1 only `used == 0` is reachable, so this is
  /// effectively [reviveCoinCost]. The escalation is kept because it is the
  /// correct shape if the cap is ever raised again — a flat price would make
  /// a second revive a formality.
  static int reviveCoinCostFor(int used) =>
      TuningService.instance.current.reviveCoinCost * (used + 1);

  /// Coin price of the revive currently on offer.
  int get currentReviveCoinCost => reviveCoinCostFor(_revivesThisGame);

  /// Revives already spent in this run, 0-based.
  int get revivesUsedThisGame => _revivesThisGame;

  /// Revives spent in this run. Bumped by [revive], reset by [startGame].
  int _revivesThisGame = 0;

  /// Level-up perk draft (tuning `perk_draft_enabled`): on for this run,
  /// the levels that open it, the ones already offered, and a draft
  /// waiting for the end of the current tick.
  bool _perkDraftThisRun = false;
  List<int> _perkDraftLevels = PerkDraft.levels;
  final Set<int> _perkLevelsDrafted = {};
  int? _pendingPerkDraftLevel;

  /// The run's guaranteed first power-up: game-time left before it appears
  /// (null = done or off). Counted in ticks, so a pause never eats it.
  int? _firstPowerUpInMs;
  static const bool _debugPowerUpCycle =
      !kReleaseMode && bool.fromEnvironment('LB_POWERUP_CYCLE');

  /// Level-ups drop a power-up in this run, and one is owed (it waits for
  /// the board's power-up slot to be free).
  bool _levelGiftsThisRun = false;
  bool _levelGiftPending = false;

  /// Hold for a move into a wall in the player's first games (0 = normal).
  int _beginnerWallHoldMs = 0;

  /// This run is one of the player's first [FirstRunService.onboardingGameCount]
  /// games. Captured in [startGame] before the games-started counter moves.
  ///
  /// Onboarding runs get no revive overlay and no game-over CONTINUE (Pro's
  /// free revive excepted): a new player can't afford the coin path, and the
  /// two back-to-back paid offers cost ~12 s between death and the score, at
  /// the moment they decide whether to play again (retention plan 2026-11,
  /// B1). Death goes straight to the game-over screen instead.
  bool _onboardingRun = false;

  /// Whether this run is one of the player's first three games.
  bool get isOnboardingRun => _onboardingRun;

  /// The first-game controls hint stays up until the player's first accepted
  /// turn of an onboarding run (retention plan B4).
  bool get showControlsHint =>
      _onboardingRun &&
      _inputsAcceptedThisGame == 0 &&
      state.status == GamePlayStatus.playing;

  /// Per-food points of the current run, in bite order, for the game-over
  /// "uncoiled" chart. Local only — never synced (like replays).
  /// The last seconds of the run, for TRY THAT AGAIN on game over.
  final PracticeRecorder _practice = PracticeRecorder();

  /// Null when the run gives nothing to practise: it did not end in a
  /// crash, or it is a kind of run with its own rules.
  PracticeClip? get practiceClip {
    final gs = state.gameState;
    if (gs == null || gs.isOffRecord || state.isTournamentMode) return null;
    // A race is played on its own terms: no trying a piece of it again.
    if (state.isRace) return null;
    if (_onboardingRun || gs.crashReason == null) return null;
    return _practice.clip;
  }

  /// The statistics as they were when this run started.
  GameStatistics _statsAtStart = GameStatistics.initial();

  FirstGoals get firstGoalsBefore => FirstGoals(_statsAtStart);

  /// The first goals with this run counted in, whether or not it has been
  /// written to the statistics yet.
  FirstGoals get firstGoals {
    final stats = _statisticsService.statistics;
    if (stats.totalGamesPlayed > _statsAtStart.totalGamesPlayed) {
      return FirstGoals(stats);
    }
    return FirstGoals(
      stats,
      food: _currentGameFoodTypes.values.fold(0, (a, b) => a + b),
      score: state.gameState?.isOffRecord ?? true ? 0 : state.score,
      powerUps: _powerUpsCollectedThisGame,
      games: 1,
    );
  }

  /// Days played in a row, when this run was the first finished one today
  /// and there is a streak to speak of. Null otherwise.
  int? get streakReached {
    final now = DateTime.now();
    final before = _statsAtStart.dailyPlayTime.keys;
    if (PlayStreak.of(before, now: now).playedToday) return null;
    final days = PlayStreak.of(before, now: now, countToday: true).days;
    return days >= 2 ? days : null;
  }

  final List<RunBite> _bitesThisGame = [];
  List<RunBite> get bitesThisGame => List.unmodifiable(_bitesThisGame);

  // ── Game-over continue (one per run) ────────────────────────────────────
  //
  // Game over shows at once, but the run's finalization (analytics, rewards
  // and stats via the end pipeline, tournament submission, replay save) is
  // held back while the continue offer is open, so continuing never pays
  // out or counts a run twice. [finalizeGameOver] runs it exactly once: when
  // the window closes, when the player leaves the screen, when a new run
  // starts, or when the cubit closes.
  static const int maxGameOverContinuesPerGame = 1;
  /// Counted from the moment game over appears, but the buttons only arrive
  /// and take taps ~2.7 s later (the beat sheet's `_actionsLiveAt`). It was
  /// 8 s, which left ~5 s of tappable CONTINUE: players reached for it after
  /// it had closed and the tap did nothing (owner, 2026-12-11). 11 s keeps
  /// about 8 s of real choice.
  static const Duration gameOverContinueWindow = Duration(seconds: 11);
  int _gameOverContinuesThisGame = 0;
  Timer? _continueWindowTimer;
  DateTime? _continueDeadline;
  Future<void> Function()? _pendingFinalization;
  // True while the player is paying for a continue (sheet or rewarded ad up).
  // A full-screen ad backgrounds the Flutter activity, so the app-background
  // finalize must leave a held offer alone.
  bool _continueHeld = false;

  /// True while the player is in the CONTINUE sheet: the deadline is pushed
  /// a day out, so there is no countdown worth drawing.
  bool get isGameOverContinueHeld => _continueHeld;
  // What closed the continue window for the run being finalized; read
  // synchronously by the pending closure for the `game_over` event.
  String _endTrigger = 'no_offer';
  // The run `game_backgrounded` was last logged for (once per run).
  int _backgroundedRunId = -1;
  int _preEndConsecutiveNoWall = 0;
  int _preEndPowerUpTime = 0;
  int _preEndHighScore = 0;

  /// Id of the last finished run's replay (set when the run finalizes).
  String? _lastReplayId;
  String? get lastReplayId => _lastReplayId;

  /// Lifetime run number of the current run (1 = first game ever).
  int _runNumber = 0;
  int get runNumber => _runNumber;

  /// This run's pace (onboarding / adaptive assist) and the tuning it came
  /// from, logged with game_over so assist can be judged per variant.
  RunPace _runPace = RunPace.standard;
  int _runTuningVersion = 0;
  String _runVariantLabel = '';

  /// When the game-over continue offer closes; null when none is open.
  DateTime? get gameOverContinueDeadline => _continueDeadline;

  /// Whether the game-over screen may offer CONTINUE right now.
  bool get canContinueFromGameOver =>
      _pendingFinalization != null &&
      _continueDeadline != null &&
      DateTime.now().isBefore(_continueDeadline!);

  /// Time-Attack rewarded "+30s" extension: how many seconds each ad grants,
  /// and how many extensions a single run may earn (kept low so it can't beat
  /// a fresh game). Reset per run on [startGame].
  static const int timeBonusSeconds = 30;
  static const int maxTimeBonusesPerRun = 2;
  int _timeBonusesUsed = 0;

  /// Monotonic run counter — bumped by every startGame(). Delayed
  /// callbacks capture it to detect "a different run is now playing".
  int _runId = 0;

  void startGame() {
    debugPrint('🎮 [GameCubit] startGame() called');
    // Restart from the pause menu: the run being replaced never ends.
    _trackAbandonIfMidRun('restart');
    // A previous run still waiting out its continue window is over now.
    unawaited(finalizeGameOver(trigger: 'new_run'));
    // One waiting run at a time: this one replaces it. A tournament run is
    // never saved, so it leaves the waiting run alone.
    if (!state.isTournamentMode) unawaited(SavedRunStore.instance.clear());
    _musicStartsOnResume = false;

    // Warm the ads this run might need, using the run itself as load time.
    // The interstitial is offered at game over and the rewarded on a crash —
    // both minutes away — so anything that failed to load at launch has a long
    // window to recover instead of being found empty at the moment of use.
    final ads = _adService;
    if (ads != null && ads.adsEnabled) {
      ads.preloadGameOverAd();
      ads.preloadRewarded();
    }

    final settings = _settingsCubit.state;
    // Tournament mode: honor the tournament's declared rules instead of the
    // user's settings mode. Previously the cubit ignored tournamentMode at
    // tick time, so PowerUpMadness tournaments played identically to Classic.
    // A maze brings its own rules too: Classic at the maze's own pace.
    final maze =
        state.isTournamentMode || _raceStaged ? null : _mazeStaged;
    // So does Step mode: its own small board, and no clock.
    final step = _stepStaged && !state.isTournamentMode && !_raceStaged;
    final effectiveGameMode = maze != null || _raceStaged || step
        ? GameMode.classic
        : state.tournamentMode?.toGameMode() ?? settings.gameMode;
    // Tournaments are ranked play against everyone else's runs, so they
    // always use the standard pace regardless of the player's preset — the
    // same reason Easy runs don't reach the leaderboards.
    final effectiveDifficulty =
        state.tournamentMode != null || _raceStaged || maze != null || step
            ? Difficulty.normal
            : settings.difficulty;

    // Gentler pace for a player's opening games. Normal starts the snake at
    // 300ms/tick, which gives someone who has never played Snake — and who may
    // not yet realise they steer by swiping — only a few seconds before the
    // first wall. Easy's 380ms start is described in its own docs as "a
    // gentler on-ramp rather than a permanently slower game": the per-level
    // ramp is untouched, so it converges back on Normal's pace by about level
    // 9 and costs an experienced player nothing.
    //
    // Deliberately narrow:
    //   * speed only — see GameState.startingSpeedMs for why hijacking
    //     Difficulty would have broken high-score recording;
    //   * never in tournaments, which are ranked against everyone else's runs;
    //   * only when the player is still on the default difficulty. Anyone who
    //     went to Settings and chose Easy or Hard before their third game has
    //     made an explicit statement about how they want to play, and this
    //     does not second-guess it.
    _onboardingRun = FirstRunService().isInOnboarding;
    //
    // Adaptive assist (A/B tested through the server tuning, off by default)
    // builds on the same idea: a player who keeps dying in the first seconds
    // gets a slower start and a softer ramp, until they last longer or their
    // best score reaches the cap. See AdaptiveAssist for the rules. Tuning
    // is read once here, so a refresh mid-run never changes this run.
    final tuning = TuningService.instance.current;
    // A race runs at the standard pace, or two runs of it couldn't be compared.
    final pace = maze != null
        ? RunPace(
            assistLevel: 0,
            startingSpeedMs: maze.speedMs,
            rampScale: MazeLevels.rampScale,
          )
        : _raceStaged
        ? RunPace.standard
        : AdaptiveAssist.paceFor(
            tuning: tuning,
            difficulty: effectiveDifficulty,
            mode: effectiveGameMode,
            isTournament: state.tournamentMode != null,
            onboarding:
                _onboardingRun && settings.difficulty == Difficulty.normal,
            recentRunSeconds: RunHistoryStore.instance.recentRunSeconds,
            bestScore: settings.highScore,
          );
    _runPace = pace;
    _runTuningVersion = TuningService.instance.version;
    _runVariantLabel = TuningService.instance.variantLabel;
    final startingSpeedMs = pace.startingSpeedMs;
    debugPrint(
      '🎮 [GameCubit] Settings: boardSize=${settings.boardSize.width}x${settings.boardSize.height}, gameMode=${effectiveGameMode.name}, highScore=${settings.highScore}',
    );

    final daily = _raceStaged && _dailyStaged;
    final initialLives =
        maze != null ? MazeLevels.lives : effectiveGameMode.initialLives;
    final startTime = DateTime.now();
    final gameState = model.GameState.initial().copyWith(
      highScore: settings.highScore,
      snake: step
          ? StepRules.startSnake()
          : maze == null
              ? null
              : Snake.fromPositions(maze.startBody, Direction.right),
      maze: maze,
      boardWidth: step
          ? StepRules.boardSize
          : daily
          ? DailyBoard.size
          : maze?.size ?? settings.boardSize.width,
      boardHeight: step
          ? StepRules.boardSize
          : daily
          ? DailyBoard.size
          : maze?.size ?? settings.boardSize.height,
      gameMode: effectiveGameMode,
      difficulty: effectiveDifficulty,
      startingSpeedMs: startingSpeedMs,
      rampScale: pace.rampScale,
      status: model.GameStatus.playing,
      currentCombo: 0,
      maxCombo: 0,
      comboMultiplier: 1.0,
      initialLives: initialLives,
      livesRemaining: initialLives,
      gameStartTime: startTime,
    );

    // Reset tracking
    _runId++;
    _gameStartTime = DateTime.now();
    _foodTypesEatenThisGame.clear();
    _hitWallThisGame = false;
    _hitSelfThisGame = false;
    _wallHitsThisGame = 0;
    _selfHitsThisGame = 0;
    _powerUpsCollectedThisGame = 0;
    _lateTurnSavesThisGame = 0;
    _inputsAcceptedThisGame = 0;
    _inputsRejectedThisGame = 0;
    inputQuality.reset();
    _currentGameFoodTypes.clear();
    _currentGameFoodPoints = 0;
    _currentGamePowerUpTypes.clear();
    _currentGamePowerUpTime = 0;
    _updateCount = 0;
    _bpMilestonesThisGame.clear();
    _currentGameCoinsEarned = 0;
    _pendingLevelUpCoinLevels.clear();
    _lastRunSummary = null;
    _revivesThisGame = 0;
    _gameOverContinuesThisGame = 0;
    _perkLevelsDrafted.clear();
    _pendingPerkDraftLevel = null;
    _bitesThisGame.clear();
    _statsAtStart = _statisticsService.statistics;
    _practice.clear();
    _runNumber = _statsAtStart.totalGamesPlayed + 1;
    _timeBonusesUsed = 0;
    // Snapshot Pro status once at game start — sticky for the session.
    // (PremiumCubit is injected, so registration is guaranteed.)
    _isPro = _premiumCubit.state.hasPremium;
    _achievementService.resetLastGameUnlocks();
    _simulation.reset(snakeBody: gameState.snake.body, isPro: _isPro);
    _simulation.blockedCells = maze?.walls ?? const {};
    _simulation.plainFood = step;
    // Golden apples and diet berries (Dec 2026): rates from tuning, read
    // once per run. Not in tournaments (ranked against everyone's runs, so
    // the food stays the classic three) and not in the first three games,
    // which teach the basics.
    final race = _raceStaged ? _newRace(gameState) : null;
    _simulation.raceFood = race == null ? null : RaceFoodOrder(race.seed);
    final newFoods =
        state.tournamentMode == null &&
        !_onboardingRun &&
        race == null &&
        maze == null &&
        !step;
    _simulation.goldenAppleChance = newFoods ? tuning.goldenAppleChance : 0;
    _simulation.dietBerryChance = newFoods ? tuning.dietBerryChance : 0;
    // Device testing, never in release: `--dart-define=LB_FOOD_TEST=true` makes
    // both foods common so a hand test meets them in seconds.
    if (!kReleaseMode && const bool.fromEnvironment('LB_FOOD_TEST')) {
      _simulation.goldenAppleChance = 0.3;
      _simulation.dietBerryChance = 0.3;
    }
    // Magnet and Rewind (Dec 2026): same exclusions, plus PerfectGame, where
    // going back over your own trail is fatal, so a rewind would only
    // replay the crash.
    _simulation.newPowerUps = newFoods &&
        tuning.newPowerUpsEnabled &&
        !gameState.gameMode.enforcesNoRevisit;
    // Debug-only: `--dart-define=LB_POWERUP_TEST=true` spawns only Magnet
    // and Rewind, so a hand test meets them in seconds.
    _simulation.debugNewPowerUpsOnly =
        kDebugMode && const bool.fromEnvironment('LB_POWERUP_TEST');
    if (_simulation.debugNewPowerUpsOnly) _simulation.newPowerUps = true;
    // Perk draft: experiment perk_draft_v1. Same exclusions as the foods.
    // Debug-only `LB_PERK_TEST=true` turns it on at levels 2, 3 and 4.
    const perkTest =
        kDebugMode && bool.fromEnvironment('LB_PERK_TEST');
    _perkDraftThisRun = perkTest || (newFoods && tuning.perkDraftEnabled);
    _perkDraftLevels = perkTest
        ? const [2, 3, 4]
        : PerkDraft.levelsFrom(tuning.perkDraftFirstLevel);
    // The Dec 2026 gameplay round. None of it in tournaments, where runs are
    // ranked against players on older builds, and none in a race, a maze or
    // Step mode, which have no power-ups at all.
    final ranked = state.tournamentMode != null ||
        race != null ||
        maze != null ||
        step;
    _firstPowerUpInMs = ranked || tuning.firstPowerUpSeconds <= 0
        ? null
        : tuning.firstPowerUpSeconds * 1000;
    // Never in release: `--dart-define=LB_POWERUP_CYCLE=true` puts every power-up
    // on the board in turn, the next one 3 s after the last was taken.
    _simulation.debugCyclePowerUps = _debugPowerUpCycle;
    if (_debugPowerUpCycle) _firstPowerUpInMs = 3000;
    _levelGiftsThisRun = !ranked && tuning.levelGiftEnabled;
    _levelGiftPending = false;
    _beginnerWallHoldMs = !ranked &&
            FirstRunService().gamesStarted < GameTuning.beginnerWallGames
        ? tuning.beginnerWallHoldMs
        : 0;
    _feedback.resetForNewRun();

    // Daily first game XP
    _awardDailyFirstGameXP();

    // Generate initial food. MultiFood mode spawns 3 simultaneously.
    final initialFoods = _simulation.generateInitialFoods(
      gameState.boardWidth,
      gameState.boardHeight,
      gameState.snake,
      gameState.gameMode,
    );

    _gameRecorder.startRecording();

    final stepMoves = step
        ? StepRules.movesFor(
            gameState.snake,
            initialFoods.primary.position,
            eaten: 0,
          )
        : null;
    _stepNewBest = false;

    final newState = state.copyWith(
      status: GamePlayStatus.playing,
      gameState: gameState.copyWith(
        food: initialFoods.primary,
        foods: initialFoods.extras,
        movesLeft: stepMoves,
        stepBudget: stepMoves,
        speedPaysDouble: !ranked && tuning.speedBoostDoublePoints,
        // LB_POWERUP_TEST (debug only): start holding both, so a hand test
        // sees the magnet pull and can crash into a rewind at once.
        rewindReady: _simulation.debugNewPowerUpsOnly ? true : null,
        activePowerUps: _simulation.debugNewPowerUpsOnly
            ? [
                ActivePowerUp(
                  type: PowerUpType.magnet,
                  duration: const Duration(seconds: 60),
                ),
              ]
            : null,
      ),
      clearPreviousGameState: true,
      tournamentScoreSubmission: TournamentScoreSubmission.none,
      coinsEarnedThisGame: 0,
      // A draft left open by a quit must not follow into the new run.
      perkChoices: const [],
      race: race,
      clearRace: race == null,
    );

    debugPrint(
      '🎮 [GameCubit] Emitting new state: status=${newState.status}, gameState.snake.length=${newState.gameState?.snake.length}',
    );
    emit(newState);
    debugPrint(
      '🎮 [GameCubit] State emitted. Current state.status=${state.status}',
    );

    // Brief "Ready" beat before the first tick fires so the player gets a
    // moment to focus on the snake's starting position. Reuses the
    // level-up slowdown plumbing — set the deadline 500ms out and
    // _scheduleNextGameTick will stretch the very first tick by 1.5x.
    // Auto-clears once the window passes.
    _levelUpSlowdownUntil =
        DateTime.now().add(const Duration(milliseconds: 500));

    _startGameLoop();
    if (race == null) _startPowerUpTimer();
    // Must be the EFFECTIVE mode — a TimeAttack tournament played while
    // the user's settings say Classic previously never started its
    // end-of-time timer.
    _startTimeAttackTimer(effectiveGameMode);

    // Pre-game power-up activation: if the user armed a power-up via the
    // home-screen loadout, fire it 5 seconds into the game so they have
    // time to settle into the run before the effect kicks in. Consuming
    // from inventory + clearing the armed slot is handled by the cubit.
    if (race == null) _activateArmedPowerUpIfAny();

    // Tournament-mode start sounds louder + adds a medium haptic so the
    // moment registers as different from a casual run. Casual play keeps
    // the original 0.8 game_start volume with no haptic.
    //
    // Single service only — a previous build also called the legacy
    // _audioService.playSound('game_start') here, which double-played
    // the cue on cold start (one service warm, one loading lazily =
    // two audible plays ~half a second apart).
    if (state.isTournamentMode) {
      _audioService.playSound('game_start', volume: 1.0);
      unawaited(_hapticService.mediumImpact());
    } else {
      _audioService.playSound('game_start', volume: 0.8);
    }

    // Looping background track for the run — gated inside the service on
    // the user's Background Music setting, paused/resumed with the game,
    // stopped at game over / quit.
    unawaited(_audioService.startGameplayMusic());

    _analytics.trackGameStarted(
      boardWidth: gameState.boardWidth,
      boardHeight: gameState.boardHeight,
      gameMode: state.isRace
          ? _raceLabel(state.race)
          : state.isTournamentMode
              ? 'tournament'
              : _modeLabel(gameState),
      controlScheme: _controlSchemeName,
    );

    // Advances the first-run counter that every onboarding gate reads, and
    // emits `first_game_started` (with install→play latency) exactly once.
    // Fire-and-forget: a prefs write must never delay the first tick.
    unawaited(FirstRunService().recordGameStarted());

    debugPrint('🎮 [GameCubit] startGame() completed');
  }

  /// The next run is a Race Your Best run. Stays on for AGAIN, off again
  /// when any other kind of run is started.
  bool _raceStaged = false;
  bool get raceStaged => _raceStaged;

  /// With [_raceStaged]: the staged race is the shared daily board.
  bool _dailyStaged = false;
  bool get dailyStaged => _raceStaged && _dailyStaged;

  static String _raceLabel(RaceRun? race) =>
      race?.isDaily ?? false ? 'daily_board' : 'race';

  /// Make the next [startGame] a race (and stop being in a tournament).
  Future<void> stageRace() async {
    await RaceStore.warmUp();
    if (isClosed) return;
    _stageRaceRules(daily: false);
  }

  /// Make the next [startGame] a run on the shared daily board. Stays on for
  /// AGAIN like a race; a run started after midnight UTC gets the new board.
  void stageDailyBoard() => _stageRaceRules(daily: true);

  void _stageRaceRules({required bool daily}) {
    _raceStaged = true;
    _dailyStaged = daily;
    _mazeStaged = null;
    _stepStaged = false;
    emit(state.copyWith(clearTournament: true));
  }

  void leaveRace() => _raceStaged = false;

  /// The picked course with the picked rival, or a new food order to set the
  /// pace on.
  RaceRun _newRace(model.GameState start) {
    if (_dailyStaged) {
      final day = DailyBoard.today;
      return RaceRun(
        dailyDay: day,
        bestScore: DailyBoardBest.instance.scoreOn(day),
        seed: DailyBoard.seedFor(day),
        boardWidth: start.boardWidth,
        boardHeight: start.boardHeight,
        startBody: start.snake.body,
      );
    }
    final best = RaceStore.best(start.boardWidth, start.boardHeight);
    final rival = RaceStore.versusLast
        ? RaceStore.last(start.boardWidth, start.boardHeight) ?? best
        : best;
    return RaceRun(
      course: RaceStore.course,
      bestScore: best?.finalScore,
      seed: best?.seed ?? DateTime.now().millisecondsSinceEpoch & 0x7FFFFFFF,
      boardWidth: start.boardWidth,
      boardHeight: start.boardHeight,
      startBody: start.snake.body,
      rival: rival,
    );
  }

  /// The next run is played in this maze. Stays on for TRY AGAIN; every
  /// other way of starting a run calls [leaveMaze].
  MazeLevel? _mazeStaged;

  void stageMaze(MazeLevel maze) {
    exitTournamentMode();
    _raceStaged = false;
    _stepStaged = false;
    _mazeStaged = maze;
  }

  /// The next run is a Step mode run. Stays on for AGAIN, like a maze.
  bool _stepStaged = false;

  void stageStep() {
    exitTournamentMode();
    _raceStaged = false;
    _mazeStaged = null;
    _stepStaged = true;
  }

  /// Back to an ordinary run: no maze, no Step mode.
  void leaveMaze() {
    _mazeStaged = null;
    _stepStaged = false;
  }

  /// This Step run beat the best on this phone (set as it ends).
  bool get stepNewBest => _stepNewBest;
  bool _stepNewBest = false;

  /// Consume the user's armed pre-game power-up (if any) and schedule its
  /// in-game activation 5 seconds in. The PowerUpCubit handles the
  /// server round-trip + inventory decrement; we just inject the
  /// ActivePowerUp into the game state once the delay elapses.
  void _activateArmedPowerUpIfAny() {
    // Kept for a run that has power-ups.
    if (state.gameState?.isOffRecord ?? false) return;
    final powerUpCubit = _powerUpCubit;
    final armedKey = powerUpCubit.state.armed;
    if (armedKey == null) return;
    final type = PowerUpCubit.typeFromInventoryKey(armedKey);
    if (type == null) {
      AppLogger.warning('Armed power-up key has no PowerUpType mapping: $armedKey');
      return;
    }
    // Consume eagerly so the user can't double-spend by exiting and
    // restarting before the timer fires. consume() also clears the armed
    // slot — re-arming for the next game is intentional.
    unawaited(powerUpCubit.consume(armedKey));
    // Capture the run id so the callback can tell "this run is still
    // going" apart from "a NEW run started within the 5s window" — the
    // status==playing check alone let game A's armed power-up inject
    // itself into game B.
    final runId = _runId;
    Future.delayed(const Duration(seconds: 5), () {
      if (isClosed) return;
      // If the game ended (game over / quit) before the activation
      // window, silently drop. Inventory was already consumed — that's
      // a deliberate "you paid for it" cost.
      if (runId != _runId) return;
      if (state.status != GamePlayStatus.playing) return;
      final gameState = state.gameState;
      if (gameState == null) return;
      final updated = gameState.copyWith(
        activePowerUps: [
          ...gameState.activePowerUps,
          ActivePowerUp(type: type),
        ],
      );
      emit(state.copyWith(gameState: updated));
      // Single service only — see startGame() for the cold-start
      // double-play story this avoids. The id must be 'power_up' —
      // that's the shipped asset (power_up.wav); there is no
      // power_up_collect.wav, and a bad id fails silently.
      _audioService.playSound('power_up', volume: 0.8);
    });
  }

  /// Set tournament mode
  void setTournamentMode(String tournamentId, TournamentGameMode gameMode) {
    leaveRace();
    leaveMaze();
    emit(state.copyWith(tournamentId: tournamentId, tournamentMode: gameMode));
  }

  /// Exit tournament mode
  void exitTournamentMode() {
    emit(state.copyWith(clearTournament: true));
  }

  /// Pause the game
  void pauseGame() {
    if (state.status != GamePlayStatus.playing) return;

    _gameTimer?.cancel();
    _powerUpTimer?.cancel();
    state.race?.clock.stop();
    unawaited(_audioService.pauseGameplayMusic());

    // TimeAttack: snapshot how much time is left so resume can re-arm.
    if (_timeAttackTimer != null && _timeAttackScheduledAt != null) {
      final elapsed = DateTime.now().difference(_timeAttackScheduledAt!);
      final remaining = (_timeAttackRemaining ?? Duration.zero) - elapsed;
      _timeAttackRemaining =
          remaining.isNegative ? Duration.zero : remaining;
      _timeAttackTimer?.cancel();
      _timeAttackTimer = null;
    }

    final pauseStamp = DateTime.now();
    _pauseStartedAt = pauseStamp;

    final current = state.gameState;
    if (current != null) {
      // Freeze every wall-clock-driven object (pure math in pause_shift.dart;
      // preserves premium power-up identity). Without this, the HUD's 60fps
      // animation controllers tick the displayed seconds down even while the
      // game tick timer is cancelled.
      emit(
        state.copyWith(
          status: GamePlayStatus.paused,
          gameState: stampPausedAt(current, pauseStamp)
              .copyWith(status: model.GameStatus.paused),
        ),
      );
    } else {
      emit(
        state.copyWith(
          status: GamePlayStatus.paused,
          gameState: state.gameState?.copyWith(status: model.GameStatus.paused),
        ),
      );
    }

    _analytics.trackGamePaused();
  }

  /// Resume the game
  void resumeGame() {
    if (state.status != GamePlayStatus.paused) return;
    // A perk draft is open: only a pick resumes (choosePerk clears it first).
    if (state.perkChoices.isNotEmpty) return;

    if (_musicStartsOnResume) {
      _musicStartsOnResume = false;
      unawaited(_audioService.startGameplayMusic());
    } else {
      unawaited(_audioService.resumeGameplayMusic());
    }

    // Shift every wall-clock timer forward by the time we spent paused so
    // power-ups + TimeAttack pick up where they left off instead of losing
    // their remaining seconds to real-world time.
    final pauseDuration = _pauseStartedAt != null
        ? DateTime.now().difference(_pauseStartedAt!)
        : Duration.zero;
    _pauseStartedAt = null;

    // The end-of-game duration stats are measured from this private anchor, so
    // it must skip the paused window too — otherwise time spent paused (incl.
    // the app being backgrounded for hours, which auto-pauses) is recorded as
    // play time. Mirrors the state.gameStartTime shift applied below for the
    // HUD; the two anchors must move together to stay consistent.
    if (pauseDuration > Duration.zero) {
      _gameStartTime = _gameStartTime?.add(pauseDuration);
    }

    final current = state.gameState;
    if (current != null && pauseDuration > Duration.zero) {
      // Unfreeze: shift every wall-clock anchor forward by the pause window
      // AND clear pausedAt (pure math in pause_shift.dart). The two halves
      // keep the displayed remaining time stable across the pause boundary:
      // the shift cancels out the elapsed real-world time, the pausedAt
      // clear makes the math use DateTime.now() again.
      emit(
        state.copyWith(
          status: GamePlayStatus.playing,
          gameState: shiftAfterPause(current, pauseDuration)
              .copyWith(status: model.GameStatus.playing),
        ),
      );
    } else {
      emit(
        state.copyWith(
          status: GamePlayStatus.playing,
          gameState: current?.copyWith(
            status: model.GameStatus.playing,
            clearPausedAt: true,
          ),
        ),
      );
    }

    // Resume cue: reuse the button_click SFX at low volume + light haptic so
    // the player feels the world come back to life rather than silently
    // sliding from frozen to running.
    _audioService.playSound('button_click', volume: 0.4);
    unawaited(_hapticService.lightImpact());

    _startGameLoop();
    if (!state.isRace) _startPowerUpTimer();
    _scheduleTimeAttackTimer();

    _analytics.trackGameResumed();
  }

  /// Toggle pause
  void togglePause() {
    if (state.isPlaying) {
      pauseGame();
    } else if (state.isPaused) {
      resumeGame();
    }
  }

  /// Change snake direction
  /// Steer, and say what became of the input.
  ///
  /// Returns [InputResult.ignored] when the game was not running to receive
  /// it, [InputResult.rejected] when the two-slot queue refused it (a reversal
  /// into your own neck), and [InputResult.accepted] otherwise. The screen
  /// used to animate its indicator before knowing which, so a refused input
  /// still looked partly successful.
  ///
  /// Haptics stay here. One owner, so the three entry points cannot each add
  /// their own.
  /// Where a relative turn would send the snake: a quarter turn off the
  /// heading it will have once every buffered turn has applied, so two
  /// quick presses compose into a corner. Null with no game to steer.
  /// The screen feeds the answer to [changeDirection] like any swipe,
  /// which keeps one owner for acceptance, haptics and the indicators.
  /// The control scheme in force, as the analytics see it.
  /// `swipe`, `dpad`, `turn_buttons` or `joystick`.
  String get controlSchemeName => _controlSchemeName;

  String get _controlSchemeName {
    final settings = _settingsCubit.state;
    if (!settings.dPadEnabled) return 'swipe';
    switch (settings.controlLayout) {
      case ControlLayout.dPad:
        return 'dpad';
      case ControlLayout.turnButtons:
        return 'turn_buttons';
      case ControlLayout.joystick:
        return 'joystick';
    }
  }

  Direction? relativeTarget(RelativeTurn turn) {
    final snake = state.gameState?.snake;
    if (snake == null) return null;
    return turn.applyTo(snake.plannedDirection);
  }

  InputResult changeDirection(Direction newDirection) {
    if (state.status != GamePlayStatus.playing) return InputResult.ignored;
    if (state.gameState == null) return InputResult.ignored;

    if (state.gameState!.isStep) return _takeStep(newDirection);

    final snake = state.gameState!.snake;
    // While held at a fatal move, a press replaces that move rather than
    // queuing behind it (a queued turn may BE the fatal move).
    final held = _lateTurnGrace.held;
    final heldDirection = snake.currentDirection;
    final accepted = held
        ? snake.replaceHeldMove(newDirection)
        : snake.changeDirection(newDirection);
    inputQuality.noteSteer(accepted: accepted);
    if (accepted) {
      _inputsAcceptedThisGame++;
      if (_inputsAcceptedThisGame == 1 && _onboardingRun) {
        final start = _gameStartTime;
        unawaited(
          _analytics.trackFirstInput(
            runNumber: _runNumber,
            secondsSinceRunStart: start == null
                ? 0
                : DateTime.now().difference(start).inMilliseconds / 1000,
            controlScheme: _controlSchemeName,
          ),
        );
      }
      _feedAcceptedInput(newDirection);
      // A turn while the snake is held at a fatal move: play the move now
      // rather than at the end of the hold, so the save feels instant. A
      // press of the same (fatal) direction changes nothing and must not
      // cut the hold short.
      if (held && snake.currentDirection != heldDirection) {
        if (kDebugMode) {
          debugPrint('[LateTurn] save: ${newDirection.name} plays now');
        }
        _gameTimer?.cancel();
        _runTick();
      }
    } else {
      _feedRejectedInput();
    }

    return accepted ? InputResult.accepted : InputResult.rejected;
  }

  /// The sound, buzz and glow of a turn that was taken.
  void _feedAcceptedInput(Direction newDirection) {
    _hapticService.selectionClick();
    // Fires on every accepted turn, so the asset is a soft tick that sits
    // under the music; 0.8 keeps it there next to eat/coin.
    _audioService.playSound('turn', volume: 0.8);
    // Emit timestamp + direction so the edge bloom and snake-head intent
    // shimmer and the turn animation can fire. Clears after 400ms (the
    // turn feedback runs EffectCurves.turnDuration = 360ms).
    final stamp = DateTime.now();
    emit(state.copyWith(
      lastAcceptedInputAt: stamp,
      lastAcceptedDirection: newDirection,
    ));
    _acceptedInputClearTimer?.cancel();
    _acceptedInputClearTimer = Timer(const Duration(milliseconds: 400), () {
      if (state.lastAcceptedInputAt == stamp) {
        emit(state.copyWith(clearAcceptedInput: true));
      }
    });
  }

  void _feedRejectedInput() {
    _inputsRejectedThisGame++;
    // Denied: surface a double-buzz haptic + timestamp the rejection so
    // the gesture indicators can flash red. Without this, reverse-into-
    // self attempts look like the game ignored the input entirely.
    _hapticService.selectionClick();
    Future.delayed(const Duration(milliseconds: 80), () {
      _hapticService.selectionClick();
    });
    final stamp = DateTime.now();
    emit(state.copyWith(lastRejectedInputAt: stamp));
    _rejectedInputClearTimer?.cancel();
    _rejectedInputClearTimer = Timer(const Duration(milliseconds: 250), () {
      if (state.lastRejectedInputAt == stamp) {
        emit(state.copyWith(clearRejectedInput: true));
      }
    });
  }

  /// Step mode: a swipe is one move, played at once. A move that would hit
  /// something is refused, so only the move limit ends a run.
  InputResult _takeStep(Direction direction) {
    final gs = state.gameState!;
    final possible = StepRules.canStep(
      gs.snake,
      direction,
      width: gs.boardWidth,
      height: gs.boardHeight,
    );
    inputQuality.noteSteer(accepted: possible);
    if (!possible) {
      _feedRejectedInput();
      return InputResult.rejected;
    }
    _inputsAcceptedThisGame++;
    gs.snake.replaceHeldMove(direction);
    _feedAcceptedInput(direction);
    _updateGame();
    return InputResult.accepted;
  }

  void _startGameLoop() {
    _gameTimer?.cancel();
    _lateTurnGrace.reset();
    _pendingTickDurationMs = null;
    // Step mode has no clock: _takeStep plays every move.
    if (state.gameState?.isStep ?? false) return;
    state.race?.clock.start();
    _scheduleNextGameTick();
  }

  /// A move that would crash is held once, for about a tick, so a late
  /// turn can still save the run. See [LateTurnGrace].
  final LateTurnGrace _lateTurnGrace = LateTurnGrace();

  /// Debug-only device testing: `--dart-define=LB_LATE_TURN_HOLD_MS=1500`
  /// stretches the hold so an injected `adb shell input` turn (hundreds of
  /// ms to start) can land inside it. Ignored outside debug builds.
  static const int _debugHoldMs = int.fromEnvironment('LB_LATE_TURN_HOLD_MS');

  /// Tick duration computed by _updateGame for the tick it just emitted, so
  /// the armed timer and the state's [tickDurationMs] snapshot are the exact
  /// same number. Consumed (and cleared) by _scheduleNextGameTick; null when
  /// scheduling happens outside a tick (loop start / resume).
  int? _pendingTickDurationMs;

  /// Duration of the upcoming tick: current speed, stretched 1.5x while the
  /// level-up beat window is open. The window is cleared automatically when
  /// DateTime.now() passes the deadline.
  int _computeNextTickDurationMs(int baseSpeed) {
    var speed = baseSpeed;
    final slowdown = _levelUpSlowdownUntil;
    if (slowdown != null) {
      if (DateTime.now().isBefore(slowdown)) {
        speed = (speed * 1.5).round();
      } else {
        _levelUpSlowdownUntil = null;
      }
    }
    return speed;
  }

  /// Schedules the next game tick using the current game speed.
  /// This pattern allows speed changes to take effect immediately
  /// without causing a pause when the timer is restarted.
  void _scheduleNextGameTick() {
    final speed = _pendingTickDurationMs ??
        _computeNextTickDurationMs(state.gameState?.gameSpeed ?? 150);
    _pendingTickDurationMs = null;
    final level = state.gameState?.level ?? 1;
    if (_updateCount <= 5 || _updateCount % 100 == 0) {
      debugPrint(
        '🎮 [GameCubit] Scheduling next tick: speed=${speed}ms, level=$level',
      );
    }

    _gameTimer = Timer(Duration(milliseconds: speed), _runTick);
  }

  /// One scheduled tick, then the next one is armed. Also run directly
  /// when a turn arrives during the late-turn grace.
  void _runTick() {
    {
      try {
        // DEMO ONLY (demo/autopilot branch): steer before each tick.
        final gs = state.gameState;
        if (kDemoAutopilot && gs != null && gs.snake.bufferedTurns == 0) {
          final d = demoAutopilotDirection(gs);
          if (d != null && d != gs.snake.currentDirection) {
            gs.snake.changeDirection(d);
          }
        }
        _updateGame();
      } catch (e, stackTrace) {
        debugPrint('🎮 [GameCubit] ERROR in game update loop: $e');
        AppLogger.error('Error in game update loop', e, stackTrace);
      }

      // Schedule next tick only if game is still active (playing or paused)
      // Speed is read fresh each time, so level-up speed changes apply immediately
      final currentStatus = state.status;
      if (currentStatus == GamePlayStatus.playing) {
        _scheduleNextGameTick();
      } else if (currentStatus == GamePlayStatus.paused) {
        // Game is paused - don't schedule. resumeGame() will restart the loop.
      }
      // For crashed/gameOver/ready - don't schedule, game has ended
    }
  }

  void _startPowerUpTimer() {
    _powerUpTimer?.cancel();
    if (state.gameState?.isOffRecord ?? false) return;
    final mode = state.gameState?.gameMode;
    final intervalSeconds = mode?.powerUpSpawnIntervalSecondsOverride ??
        GameConstants.powerUpSpawnIntervalSeconds;
    _powerUpTimer = Timer.periodic(
      Duration(seconds: intervalSeconds),
      (_) => _trySpawnPowerUp(),
    );
  }

  /// TimeAttack mode: schedule a one-shot timer that ends the game when
  /// the mode's timeLimit elapses. _timeAttackRemaining tracks the
  /// outstanding duration so pause/resume can re-arm with the leftover.
  void _startTimeAttackTimer(GameMode mode) {
    _timeAttackTimer?.cancel();
    final limit = mode.timeLimit;
    if (limit == null) {
      _timeAttackRemaining = null;
      return;
    }
    _timeAttackRemaining = limit;
    _scheduleTimeAttackTimer();
  }

  void _scheduleTimeAttackTimer() {
    final remaining = _timeAttackRemaining;
    if (remaining == null || remaining <= Duration.zero) return;
    final scheduledAt = DateTime.now();
    _timeAttackTimer?.cancel();
    _timeAttackTimer = Timer(remaining, () async {
      if (state.status == GamePlayStatus.playing) {
        _timeAttackRemaining = Duration.zero;
        // Offer a rewarded "+30s" extension before ending the run, if eligible
        // and an ad is (or can become) ready. Otherwise just end the game.
        if (_canOfferTimeBonus()) {
          final ads = _adService;
          final adReady = ads != null && ads.isRewardedReady;
          ads?.preloadRewarded();
          if (adReady) {
            _offerTimeBonus();
            return;
          }
        }
        await _gameOver();
      }
    });
    // Remember the scheduling moment so resumeGame can compute leftover.
    _timeAttackScheduledAt = scheduledAt;
  }

  DateTime? _timeAttackScheduledAt;

  // Note: _updateAnimation removed - animation is now handled locally in GameBoard widget

  // Track update count for debugging (disabled in production)
  int _updateCount = 0;
  DateTime? _lastTickTime;

  void _updateGame() {
    _updateCount++;
    final now = DateTime.now();
    if (_lastTickTime != null) {
      final timeSinceLastTick = now.difference(_lastTickTime!).inMilliseconds;
      final expectedSpeed = state.gameState?.gameSpeed ?? 150;
      // Warn if tick took much longer than expected (more than 50% over)
      if (timeSinceLastTick > expectedSpeed * 1.5) {
        debugPrint(
          '🎮 [GameCubit] WARNING: ${timeSinceLastTick}ms since last tick (expected ~${expectedSpeed}ms)',
        );
      }
    }
    _lastTickTime = now;

    if (state.status != GamePlayStatus.playing) {
      if (_updateCount <= 5) {
        debugPrint(
          '🎮 [GameCubit] _updateGame #$_updateCount skipped: status=${state.status}',
        );
      }
      return;
    }
    if (state.gameState == null) {
      debugPrint(
        '🎮 [GameCubit] _updateGame #$_updateCount skipped: gameState is null',
      );
      return;
    }

    if (_updateCount <= 5 || _updateCount % 50 == 0) {
      debugPrint(
        '🎮 [GameCubit] _updateGame #$_updateCount running, snake at ${state.gameState!.snake.head}',
      );
    }

    final previousState = state.gameState!;

    // Advance the pure simulation by one tick. It returns the next state plus
    // a list of domain events; the cubit translates those into side effects.
    final result = _simulation.step(previousState);

    if (result.crashed) {
      // Late-turn grace: hold the snake where it is for about a tick. The
      // step worked on a copy, so the board is untouched.
      if (_lateTurnGrace.onFatalMove()) {
        _pendingTickDurationMs = kDebugMode && _debugHoldMs > 0
            ? _debugHoldMs
            : LateTurnGrace.wallHoldMs(
                _computeNextTickDurationMs(previousState.gameSpeed),
                result.crashEvent!.reason == model.CrashReason.wallCollision
                    ? _beginnerWallHoldMs
                    : 0,
              );
        if (kDebugMode) {
          debugPrint('[LateTurn] hold ${_pendingTickDurationMs}ms at '
              '${previousState.snake.head} heading ${previousState.snake.currentDirection.name}');
        }
        return;
      }
      if (kDebugMode) debugPrint('[LateTurn] hold spent: crash');
      if (previousState.rewindReady && _rewind(previousState)) return;
      final crash = result.crashEvent!;
      _handleCrash(
        crash.reason,
        crash.position,
        collisionBodyPart: crash.collisionBodyPart,
        fatalSnake: crash.fatalSnake,
      );
      return;
    }

    // A held move followed by a tick that moves = the player's late turn
    // landed: a save.
    if (_lateTurnGrace.held) _lateTurnSavesThisGame++;
    _lateTurnGrace.onMoved();
    var newGameState = result.nextState!;
    // The type names are captured from the EVENTS, not re-derived from the
    // post-tick state, because by then the information is gone: the simulation
    // nulls out a collected power-up and regenerates eaten food in the same
    // tick. Reading `newGameState.powerUp` therefore always yielded null on the
    // very frame a power-up was collected, and `newGameState.food` yielded the
    // REPLACEMENT food rather than the one eaten. See _recordFrame.
    String? eatenFoodType;
    String? collectedPowerUpType;

    // Bookkeeping per event (trackers / analytics / XP / coin buffering).
    // Audio + haptics for the same events are handled by _feedback below —
    // the sound/vibration mapping lives in ONE place (GameFeedback).
    for (final event in result.events) {
      switch (event) {
        case FoodEatenEvent():
          if (kDebugMode && event.pulledFrom != null) {
            debugPrint('[Magnet] pulled ${event.pulledFrom} -> '
                '${newGameState.snake.head}');
          }
          eatenFoodType = event.food.type.name;
          _foodTypesEatenThisGame.add(event.food.type.name);
          _currentGameFoodTypes[event.food.type.name] =
              (_currentGameFoodTypes[event.food.type.name] ?? 0) + 1;
          _currentGameFoodPoints += event.awardedPoints;
          _bitesThisGame.add(RunBite(
            points: event.awardedPoints,
            bonus: event.food.type != FoodType.normal || event.newMultiplier > 1,
          ));

          // Battle pass score milestones - deferred to avoid event loop
          // contention during the tick (addXP can trigger HTTP on first call).
          Future.microtask(() => _checkScoreMilestones(newGameState.score));
        case LeveledUpEvent():
          debugPrint(
            '🎮 [GameCubit] LEVEL UP! ${event.fromLevel} -> ${event.toLevel} (next target: ${model.GameState.getTargetScoreForLevel(event.toLevel + 1)})',
          );
          // 300ms tick slowdown so the level transition reads as an event
          // rather than a silent counter increment.
          _levelUpSlowdownUntil =
              DateTime.now().add(const Duration(milliseconds: 300));
          _analytics.trackLevelUp(event.toLevel);

          // Buffer the coin award for every level gained this tick; the
          // actual grant (Drift write + emits) is flushed at game end so
          // no storage work runs during the tick.
          for (var lvl = event.fromLevel + 1; lvl <= event.toLevel; lvl++) {
            _pendingLevelUpCoinLevels.add(lvl);
          }
          if (_levelGiftsThisRun) _levelGiftPending = true;
          if (_perkDraftThisRun) {
            final draft = PerkDraft.levelCrossed(
              event.fromLevel,
              event.toLevel,
              at: _perkDraftLevels,
            );
            if (draft != null && _perkLevelsDrafted.add(draft)) {
              _pendingPerkDraftLevel = draft;
            }
          }
        case PowerUpCollectedEvent():
          collectedPowerUpType = event.powerUp.type.name;
          debugPrint('🎁 Collecting power-up: ${event.powerUp.type.name}');
          _powerUpsCollectedThisGame++;
          _analytics.trackPowerUpUsed(event.powerUp.type.name);

          // Buffer battle pass XP for power-up collection (flushed at game end).
          _battlePassCubit.bufferXP(
            BattlePassXpSource.getXpForAction('power_up_collected'),
            source: 'power_up_collected',
          );

          // Track power-up type for statistics.
          _currentGamePowerUpTypes[event.powerUp.type.name] =
              (_currentGamePowerUpTypes[event.powerUp.type.name] ?? 0) + 1;

          // Pre-credit the full duration to the power-up-time counter; at
          // game-end we subtract any leftover time on still-active power-ups.
          _currentGamePowerUpTime += event.powerUp.type.duration.inSeconds;
        case ComboBrokenEvent():
          break; // Feedback-only event — handled by _feedback below.
        case CrashEvent():
          break; // Handled above via result.crashed.
      }
    }

    // Before the emit, never after it: a second emit in the same turn would
    // replace this tick's events before the board built them.
    newGameState = _withOwedPowerUp(newGameState, previousState.gameSpeed);

    // Audio + haptics for this tick, in one place.
    _feedback.onTickEvents(result.events);
    _feedback.onActivePowerUps(newGameState.activePowerUps);

    _practice.add(
      previousState,
      newGameState,
      state.tickDurationMs ?? previousState.gameSpeed,
    );

    // Snapshot the upcoming tick's duration once: the emitted state carries it
    // for the renderer's interpolation window, and _scheduleNextGameTick (which
    // runs right after this method returns) arms the timer with the same value.
    final nextTickMs = _computeNextTickDurationMs(newGameState.gameSpeed);
    _pendingTickDurationMs = nextTickMs;

    final newCubitState = state.copyWith(
      gameState: newGameState,
      previousGameState: previousState,
      tickDurationMs: nextTickMs,
      tickEvents: result.events,
    );

    if (_updateCount <= 5) {
      debugPrint(
        '🎮 [GameCubit] _updateGame #$_updateCount emitting: snake moved to ${newGameState.snake.head}',
      );
    }

    final race = state.race;
    race?.recorder.add(
      ms: race.ms,
      head: newGameState.snake.head,
      length: newGameState.snake.length,
      score: newGameState.score,
    );

    emit(newCubitState);

    // Note: No need to restart the game loop on level-up — _scheduleNextGameTick
    // reads speed fresh each tick, so level-up speed changes apply immediately.

    _recordFrame(
      newGameState.snake,
      newGameState.food,
      newGameState.powerUp,
      newGameState,
      eatenFoodType,
      collectedPowerUpType,
    );

    if (newGameState.mazeCleared) {
      _finishRunQuietly('level_up');
      return;
    }
    if (StepRules.endOf(newGameState) != null) {
      _finishRunQuietly('game_over');
      return;
    }

    final draftLevel = _pendingPerkDraftLevel;
    if (draftLevel != null) {
      _pendingPerkDraftLevel = null;
      _openPerkDraft(draftLevel);
    }
  }

  /// The maze's last bite, or Step mode's last move: the snake stops and the
  /// board stays up for a beat before game over. The run has ended without a
  /// game over yet, which is what `crashed` means here, so closing the app
  /// or pressing back during the beat settles it like after a crash.
  void _finishRunQuietly(String sound) {
    _forgetSavedRun();
    _gameTimer?.cancel();
    _audioService.playSound(sound, volume: 0.9);
    unawaited(_audioService.pauseGameplayMusic());
    _hapticService.mediumImpact();
    emit(state.copyWith(status: GamePlayStatus.crashed));
    final runId = _runId;
    Future.delayed(const Duration(milliseconds: 900), () async {
      if (isClosed || runId != _runId) return;
      if (state.status == GamePlayStatus.crashed) await _gameOver();
    });
  }

  /// Pause the run and offer three perks (level-up perk draft). The tick
  /// loop sees the paused status and stops; [choosePerk] resumes it.
  void _openPerkDraft(int level) {
    final current = state.gameState;
    if (current == null || state.status != GamePlayStatus.playing) return;
    final choices = PerkDraft.choices(current);
    pauseGame();
    emit(state.copyWith(perkChoices: choices));
    unawaited(_analytics.trackPerkDraft(
      stage: 'shown',
      level: level,
      runNumber: _runNumber,
    ));
  }

  /// The player picked [perk] in the draft: apply it and play on after
  /// the usual short "ready" beat.
  void choosePerk(Perk perk) {
    if (!state.perkChoices.contains(perk)) return;
    final current = state.gameState;
    if (current == null) return;
    emit(state.copyWith(
      perkChoices: const [],
      gameState: PerkDraft.apply(current, perk, now: current.pausedAt),
    ));
    unawaited(_analytics.trackPerkDraft(
      stage: 'picked',
      level: current.level,
      perk: perk.id,
      runNumber: _runNumber,
    ));
    _audioService.playSound('power_up', volume: 0.8);
    _levelUpSlowdownUntil =
        DateTime.now().add(const Duration(milliseconds: 600));
    resumeGame();
  }

  /// Records one replay frame.
  ///
  /// [eatenFoodType] / [collectedPowerUpType] are non-null only on the tick
  /// where that thing happened, and carry the type name taken straight off the
  /// tick event. They are passed in rather than read off [gameState] because
  /// the post-tick state no longer describes what happened:
  ///
  ///   * a collected power-up has already been cleared, so `gameState.powerUp`
  ///     is null on exactly the frame we want to label — which produced
  ///     `{'powerUpType': null}` for EVERY power-up pickup, and a fatal
  ///     "type 'Null' is not a subtype of type 'Object'" in the replay viewer
  ///     the moment that frame was scrubbed to;
  ///   * eaten food has already been regenerated, so `gameState.food` is the
  ///     replacement, and the frame was silently labelled with the wrong type.
  ///
  /// This is the rule ARCHITECTURE.md already states — tickEvents are the only
  /// event source, never diff the states.
  void _recordFrame(
    Snake snake,
    Food? food,
    PowerUp? powerUp,
    model.GameState gameState,
    String? eatenFoodType,
    String? collectedPowerUpType,
  ) {
    Map<String, dynamic>? event;
    if (eatenFoodType != null) {
      event = {'type': 'food_consumed', 'foodType': eatenFoodType};
    } else if (collectedPowerUpType != null) {
      event = {'type': 'power_up_collected', 'powerUpType': collectedPowerUpType};
    }

    final snakePositions = <List<int>>[];
    for (final pos in snake.body) {
      snakePositions.add(<int>[pos.x, pos.y]);
    }

    _gameRecorder.recordFrame(
      snakePositions: snakePositions,
      foodPosition: food != null
          ? <int>[food.position.x, food.position.y]
          : null,
      powerUpPosition: powerUp != null
          ? <int>[powerUp.position.x, powerUp.position.y]
          : null,
      powerUpType: powerUp?.type.name,
      score: gameState.score,
      level: gameState.level,
      direction: snake.currentDirection.name,
      activePowerUps: gameState.activePowerUps.map((p) => p.type.name).toList(),
      gameEvent: event,
    );
  }

  /// Places the run's guaranteed first power-up once its time has come, or a
  /// level-up gift, as soon as the board has no power-up on it.
  model.GameState _withOwedPowerUp(model.GameState current, int tickMs) {
    final wait = _firstPowerUpInMs;
    if (wait != null) _firstPowerUpInMs = wait - tickMs;
    final firstDue = wait != null && wait - tickMs <= 0;
    if (!firstDue && !_levelGiftPending) return current;
    if (current.powerUp != null) {
      // One is already waiting on the board: the first one has happened.
      if (firstDue) _firstPowerUpInMs = _debugPowerUpCycle ? 3000 : null;
      return current;
    }
    final powerUp = _simulation.spawnPowerUp(current, gentle: _onboardingRun);
    if (powerUp == null) return current;
    _firstPowerUpInMs = _debugPowerUpCycle ? 3000 : null;
    _levelGiftPending = false;
    return current.copyWith(powerUp: powerUp);
  }

  void _trySpawnPowerUp() {
    if (state.status != GamePlayStatus.playing) return;
    final current = state.gameState;
    if (current == null || current.powerUp != null) return;

    final powerUp = _simulation.trySpawnPowerUp(current);
    if (powerUp != null) {
      emit(state.copyWith(gameState: current.copyWith(powerUp: powerUp)));
    }
  }

  /// Survival-mode respawn: rebuild snake at spawn, regenerate food, keep
  /// the current score and level, and decrement livesRemaining by one.
  /// Plays a softer "crash" cue rather than the full game-over flow.
  void _respawnAfterCrash(model.GameState current) {
    // Single service only — the legacy _audioService.playSound('game_over')
    // alongside this double-played the cue. The enhanced call stays because
    // it supports the softer volume this per-life crash wants (0.8: the
    // Dec 2026 game_over.wav is mastered quieter than the old one).
    _audioService.playSound('game_over', volume: 0.8);
    _hapticService.heavyImpact();

    final maze = current.maze;
    final newSnake = maze == null
        ? Snake.initial()
        : Snake.fromPositions(maze.startBody, Direction.right);
    if (maze != null) {
      // Back at the start with the food count kept: a beat to look around.
      _levelUpSlowdownUntil =
          DateTime.now().add(const Duration(milliseconds: 900));
    }
    // PerfectGame respawns get a fresh visited-cell map; the rule applies
    // per-life rather than across the whole run.
    _simulation.reset(snakeBody: newSnake.body, newRun: false);
    // Re-seed food (and MultiFood extras) for the fresh snake.
    final respawnFoods = _simulation.generateInitialFoods(
      current.boardWidth,
      current.boardHeight,
      newSnake,
      current.gameMode,
    );

    emit(
      state.copyWith(
        gameState: current.copyWith(
          snake: newSnake,
          food: respawnFoods.primary,
          foods: respawnFoods.extras,
          activePowerUps: const [],
          clearPowerUp: true,
          // Survival respawn: preserve combo across lives instead of zeroing
          // it. Resetting punished the player twice — once with the lost life,
          // once by dropping their multiplier — which felt unfair.
          currentCombo: current.currentCombo,
          comboMultiplier: current.comboMultiplier,
          livesRemaining: current.livesRemaining - 1,
          status: model.GameStatus.playing,
          crashReason: null,
          crashPosition: null,
          collisionBodyPart: null,
          showCrashModal: false,
        ),
        previousGameState: current,
        ),
    );
  }

  /// Spend a held Rewind: instead of crashing, the snake goes back to where
  /// it was about two seconds ago. Score, combo, food eaten and timers stay;
  /// only the snake moves. Returns false (crash as usual) when there is no
  /// history to go back to.
  bool _rewind(model.GameState current) {
    final target = _simulation.rewindTarget(current.gameSpeed);
    if (target == null) return false;
    _simulation.trimHistoryTo(target);

    // Food the old snake now lies on moves somewhere free.
    final body = target.body.toSet();
    var food = current.food;
    if (food != null && body.contains(food.position)) {
      food = _simulation.generateNonOverlappingFood(
        current.boardWidth,
        current.boardHeight,
        target,
        existing: current.foods,
        powerUpPosition: current.powerUp?.position,
      );
    }
    final foods = <Food>[];
    for (var i = 0; i < current.foods.length; i++) {
      final f = current.foods[i];
      foods.add(
        body.contains(f.position)
            ? _simulation.generateNonOverlappingFood(
                current.boardWidth,
                current.boardHeight,
                target,
                existing: [?food, ...foods, ...current.foods.skip(i + 1)],
                powerUpPosition: current.powerUp?.position,
              )
            : f,
      );
    }

    final rewound = current.copyWith(
      snake: target,
      food: food,
      foods: foods,
      rewindReady: false,
      lastMoveTime: DateTime.now(),
    );
    if (kDebugMode) {
      debugPrint('[Rewind] ${current.snake.head} -> ${target.head}');
    }
    _lateTurnGrace.onMoved();
    // The same short "ready" beat as a revive, so the player can steer.
    _levelUpSlowdownUntil =
        DateTime.now().add(const Duration(milliseconds: 600));
    final nextTickMs = _computeNextTickDurationMs(rewound.gameSpeed);
    _pendingTickDurationMs = nextTickMs;
    _audioService.playSound('revive', volume: 0.8);
    _hapticService.mediumImpact();
    emit(
      state.copyWith(
        gameState: rewound,
        // No glide: the snake jumps back.
        previousGameState: rewound,
        tickDurationMs: nextTickMs,
        tickEvents: const [],
      ),
    );
    _recordFrame(rewound.snake, rewound.food, rewound.powerUp, rewound, null, null);
    return true;
  }

  void _handleCrash(
    model.CrashReason reason,
    Position? crashPosition, {
    Position? collisionBodyPart,
    Snake? fatalSnake,
  }) {
    debugPrint(
      '🎮 [GameCubit] _handleCrash called: reason=$reason, crashPosition=$crashPosition',
    );

    // Track what type of crash for achievements + per-game counts. In
    // Survival mode this method fires once per life lost; the int counters
    // accumulate while the booleans stay true after the first hit.
    if (reason == model.CrashReason.wallCollision) {
      _hitWallThisGame = true;
      _wallHitsThisGame++;
      _hapticService.wallHit();
    } else if (reason == model.CrashReason.selfCollision) {
      _hitSelfThisGame = true;
      _selfHitsThisGame++;
      _hapticService.selfCollision();
    }

    // Survival mode: consume a life and respawn instead of ending the game.
    final currentGameState = state.gameState;
    if (currentGameState != null &&
        currentGameState.initialLives > 1 &&
        currentGameState.livesRemaining > 1) {
      _respawnAfterCrash(currentGameState);
      return;
    }

    // Crash render: we commit the FATAL snake ([fatalSnake], head on the cell
    // it died on — into the wall / onto its body) as the crash-frame snake, and
    // pin previousGameState to the pre-move state (head on the last valid cell).
    // The board interpolates the head from previousGameState → gameState, so it
    // gets a clean one-cell delta to lunge across; the board plays that as a
    // short one-shot "lunge into the wall" on crash (see GameBoard's crash
    // lunge controller). Without committing the fatal snake the head would stay
    // a cell back from where it died.
    final preMoveState = currentGameState;
    // Dead: a copy saved earlier in the run must not bring it back.
    _forgetSavedRun();

    // Cancel all timers
    state.race?.clock.stop();
    _gameTimer?.cancel();
    _powerUpTimer?.cancel();
    _timeAttackTimer?.cancel();
    _timeAttackTimer = null;
    _timeAttackRemaining = null;

    // Play crash sound and haptic feedback immediately. Music freezes with
    // the run; revive() resumes it. Wall and self have their own cues.
    _audioService.playSound(
      reason == model.CrashReason.selfCollision ? 'crash_self' : 'crash_wall',
    );
    unawaited(_audioService.pauseGameplayMusic());
    _hapticService.heavyImpact();

    // Offer a revive (rewarded ad or coins) before ending the game. Once per
    // run, single-life modes only, and whenever a revive path is *possible*:
    // ads are enabled (so a rewarded ad can be shown — even if it's still
    // loading), or the player can afford the coin cost. We intentionally gate
    // on "ads enabled" rather than "ad already loaded" so the popup still
    // appears while the ad finishes loading; the ReviveOverlay greys the
    // watch-ad button until it's ready (live re-check) and re-enables it the
    // moment it loads during the countdown — same UX as the greyed-out coin
    // button. revive() / declineRevive() resolve it. We DON'T schedule
    // game-over here — the overlay owns that timeout.
    if (_canOfferRevive()) {
      final adsPossible = _adService != null && _adService.adsEnabled;
      // Kick a (re)load so the ad can become ready during the offer countdown
      // — the overlay re-checks readiness live and enables the button then.
      if (adsPossible) _adService.preloadRewarded();
      final canAfford =
          _coinsCubit.state.balance.total >= currentReviveCoinCost;
      // Pro users never see ads, so the watch-ad path is off for them — but
      // their revive is FREE: always offer it (the overlay shows a free-life
      // button instead of watch-ad/coins). Without this, a Pro user short on
      // coins would get no revive offer at all.
      if (adsPossible || canAfford || _isPro) {
        // Commit the crash frame FIRST — without the revive offer — so the
        // player actually sees what killed them: the death lunge, white
        // blink, shockwave + X/self-collision marker, and the tail-to-head
        // disintegration (the in-world sequence runs ~1.5s). The offer used
        // to appear in the same frame as the crash, covering all of it —
        // players had no idea what happened before being asked to revive.
        emit(
          state.copyWith(
            status: GamePlayStatus.crashed,
            gameState: state.gameState?.copyWith(
              snake: fatalSnake,
              status: model.GameStatus.crashed,
              crashReason: reason,
              crashPosition: crashPosition,
              collisionBodyPart: collisionBodyPart,
              showCrashModal: false,
            ),
            previousGameState: preMoveState,
          ),
        );

        // Raise the offer once the death has played out. Players who chose
        // the "skip" crash-feedback setting have said they want speed —
        // they get a short impact beat instead of the full sequence.
        final skipFeedback = _settingsCubit.state.crashFeedbackDuration
                .inSeconds ==
            GameConstants.crashFeedbackSkip;
        final reviveDelay = skipFeedback
            ? const Duration(milliseconds: 600)
            : const Duration(milliseconds: 1800);
        final runId = _runId;
        _reviveOfferTimer?.cancel();
        _reviveOfferTimer = Timer(reviveDelay, () {
          // Only offer if this exact crash is still on screen: same run,
          // still crashed, nothing else resolved it meanwhile.
          if (runId != _runId) return;
          if (state.status != GamePlayStatus.crashed) return;
          if (state.offeringRevive) return;
          emit(state.copyWith(offeringRevive: true));
        });
        return;
      }
    }

    // Get crash feedback duration from settings
    final crashFeedbackDuration = _settingsCubit.state.crashFeedbackDuration;
    final durationSeconds = crashFeedbackDuration.inSeconds;

    // Skip mode: go directly to game over with minimal feedback
    if (durationSeconds == GameConstants.crashFeedbackSkip) {
      final crashedGameState = state.gameState?.copyWith(
        snake: fatalSnake,
        status: model.GameStatus.crashed,
        crashReason: reason,
        crashPosition: crashPosition,
        collisionBodyPart: collisionBodyPart,
        showCrashModal: false,
      );

      emit(
        state.copyWith(
          status: GamePlayStatus.crashed,
          gameState: crashedGameState,
          previousGameState: preMoveState,
        ),
      );

      // Immediately transition to game over after short delay
      Future.delayed(const Duration(milliseconds: 500), () async {
        if (state.status == GamePlayStatus.crashed) {
          await _gameOver();
        }
      });
      return;
    }

    // First show crash feedback with reason and position details (visual only)
    final crashedGameState = state.gameState?.copyWith(
      snake: fatalSnake,
      status: model.GameStatus.crashed,
      crashReason: reason,
      crashPosition: crashPosition,
      collisionBodyPart: collisionBodyPart,
      showCrashModal: false, // Start with visual feedback only
    );

    emit(
      state.copyWith(
        status: GamePlayStatus.crashed,
        gameState: crashedGameState,
        previousGameState: preMoveState,
      ),
    );

    // Let the in-world death sequence play (lunge + flash + tail-to-head
    // disintegration ends at ~1.5s — see SnakeFlameGame), then slide the
    // crash banner in over the settled scene.
    Future.delayed(const Duration(milliseconds: 1500), () async {
      if (state.status == GamePlayStatus.crashed) {
        // Onboarding runs skip the crash banner's extra seconds: the death
        // sequence has already shown what happened, and a new player's next
        // decision (play again?) is on the game-over screen.
        if (_onboardingRun) {
          await _gameOver();
          return;
        }
        // Now show the crash banner (bottom chrome, no scrim)
        emit(
          state.copyWith(
            gameState: state.gameState?.copyWith(showCrashModal: true),
          ),
        );

        // Until Tap mode: don't auto-advance, wait for user to skip
        if (durationSeconds == GameConstants.crashFeedbackUntilTap) {
          // User must tap to continue - handled by skipCrashFeedback()
          return;
        }

        // Normal mode: use configured duration
        final modalDuration = Duration(seconds: durationSeconds.clamp(1, 10));
        Future.delayed(modalDuration, () async {
          if (state.status == GamePlayStatus.crashed) {
            await _gameOver();
          }
        });
      }
    });
  }

  /// Revive eligibility: once per run, and not in Time Attack (a fresh game
  /// loop there would hand back a full timer, which would be exploitable).
  bool _canOfferRevive() {
    if (state.isRace || (state.gameState?.isOffRecord ?? false)) return false;
    if (_onboardingRun && !_isPro) return false;
    if (_revivesThisGame >= maxRevivesPerGame) return false;
    final gs = state.gameState;
    if (gs == null) return false;
    if (gs.gameMode == GameMode.timeAttack) return false;
    return true;
  }

  /// Continue the current run after a crash — this is a true "revive", not a
  /// restart. The snake the player crashed with is KEPT as-is (same length,
  /// same score/level/combo/food/power-ups). The crash FRAME's snake is the
  /// fatal snake (head lunged into the wall / onto its body, possibly out of
  /// bounds) used only for the death animation — so we revive from the
  /// pre-crash snake we pinned into `previousGameState`, which is the last
  /// valid in-bounds snake.
  ///
  /// The only thing we change is the heading — it's still pointed at the wall
  /// / its own body that killed it, so without turning it the next tick would
  /// re-crash instantly. We pick a safe direction to continue in and grant a
  /// short invincibility grace period so the player can reorient.
  ///
  /// Driven by the ReviveOverlay after a rewarded ad or coin spend; the caller
  /// owns the ad/coin side, this just resumes play.
  ///
  /// [via] is how it was paid for (`ad`, `coins` or `free` for Pro), for the
  /// `revive_offer` event.
  void revive({String via = 'ad'}) {
    final current = state.gameState;
    if (current == null || _revivesThisGame >= maxRevivesPerGame) return;
    _revivesThisGame++;
    unawaited(
      _analytics.trackReviveOffer(outcome: via, runNumber: _runNumber),
    );

    // The run continues — pick the music back up from where the crash
    // paused it (see _handleCrash).
    unawaited(_audioService.resumeGameplayMusic());
    _resumeFromCrash();
  }

  /// Shared by [revive] and [continueAfterGameOver]: restore the last valid
  /// snake, steer it somewhere safe, grant a short invincibility grace and
  /// restart the loop.
  void _resumeFromCrash() {
    final current = state.gameState;
    if (current == null) return;
    _audioService.playSound('revive', volume: 0.8);

    // Restore the last valid (in-bounds) snake from the pinned pre-crash state,
    // not the fatal crash-frame snake; only steer it somewhere safe to continue.
    final preCrash = state.previousGameState ?? current;
    final snake = preCrash.snake.copy();
    final safeDir = _safeReviveDirection(snake, current);
    final revivedSnake = safeDir != null
        ? Snake.fromPositions(snake.body, safeDir)
        : snake;

    // 3-second invincibility grace so the immediate surroundings (and the
    // wall/body it just hit) can't re-kill before the player reacts.
    final grace = ActivePowerUp(
      type: PowerUpType.invincibility,
      duration: const Duration(seconds: 3),
    );

    emit(
      state.copyWith(
        status: GamePlayStatus.playing,
        offeringRevive: false,
        gameState: current.copyWith(
          snake: revivedSnake,
          activePowerUps: [...current.activePowerUps, grace],
          status: model.GameStatus.playing,
          crashReason: null,
          crashPosition: null,
          collisionBodyPart: null,
          showCrashModal: false,
        ),
        ),
    );

    // A brief "ready" beat before the first tick, same as startGame.
    _levelUpSlowdownUntil =
        DateTime.now().add(const Duration(milliseconds: 600));
    _startGameLoop();
    _startPowerUpTimer();
    _hapticService.mediumImpact();
  }

  /// Pick a direction to continue in after a revive that won't immediately
  /// re-crash: prefer a heading whose next cell is in-bounds and not part of
  /// the snake's body, and never a 180° reverse into the neck. Returns null
  /// if the snake is fully boxed in (the invincibility grace then covers it).
  Direction? _safeReviveDirection(Snake snake, model.GameState gs) {
    final head = snake.head;
    final body = snake.body.toSet();
    final reverse = snake.currentDirection.opposite;
    for (final dir in Direction.values) {
      if (dir == reverse) continue; // can't flip straight back into the body
      final next = head.move(dir);
      final inBounds = !gs.gameMode.hasWalls ||
          next.isWithinBounds(gs.boardWidth, gs.boardHeight);
      if (inBounds && !body.contains(next)) return dir;
    }
    return null;
  }

  /// Dismiss the revive offer and fall through to the normal game-over flow.
  /// The overlay calls this for both an explicit decline and its countdown
  /// running out, so `revive_offer` logs both as `declined`.
  Future<void> declineRevive() async {
    if (state.status != GamePlayStatus.crashed) return;
    unawaited(
      _analytics.trackReviveOffer(outcome: 'declined', runNumber: _runNumber),
    );
    emit(state.copyWith(offeringRevive: false));
    await _gameOver();
  }

  /// Time-Attack "+30s" eligibility: only in Time Attack, capped per run.
  bool _canOfferTimeBonus() {
    final gs = state.gameState;
    if (gs == null) return false;
    if (gs.gameMode != GameMode.timeAttack) return false;
    return _timeBonusesUsed < maxTimeBonusesPerRun;
  }

  /// The Time-Attack timer hit zero with an extension still available and an ad
  /// ready. Freeze the run (reusing the pause freeze so power-up timers don't
  /// bleed during the offer) and flag the offer; the TimeBonusOverlay drives
  /// [grantTimeBonus] / [declineTimeBonus].
  void _offerTimeBonus() {
    pauseGame(); // sets status=paused, cancels loops, stamps wall-clock anchors
    emit(state.copyWith(offeringTimeBonus: true));
  }

  /// Player watched a rewarded ad: add [timeBonusSeconds] to the Time-Attack
  /// clock and resume the frozen run. The caller owns the ad side; this just
  /// extends the timer and unfreezes (resumeGame reschedules the TA timer with
  /// the bumped remaining and shifts power-ups past the offer window).
  void grantTimeBonus() {
    if (!state.offeringTimeBonus) return;
    _timeBonusesUsed++;
    _timeAttackRemaining = (_timeAttackRemaining ?? Duration.zero) +
        const Duration(seconds: timeBonusSeconds);
    emit(state.copyWith(offeringTimeBonus: false));
    resumeGame();
  }

  /// Dismiss the Time-Attack offer and end the run.
  Future<void> declineTimeBonus() async {
    if (!state.offeringTimeBonus) return;
    emit(state.copyWith(offeringTimeBonus: false));
    await _gameOver();
  }

  /// Local-only game end processing: achievement checks + coin awards + recording.
  /// No API calls — all syncing is deferred to [_postGameSync].
  void _trackGameEndLocal() {
    // Calculate game duration
    final gameDurationSeconds = _gameStartTime != null
        ? DateTime.now().difference(_gameStartTime!).inSeconds
        : 0;

    // Track consecutive games without wall hits
    if (_hitWallThisGame) {
      _consecutiveGamesWithoutWallHits = 0;
    } else if (!(state.gameState?.isStep ?? false)) {
      _consecutiveGamesWithoutWallHits++;
    }

    final gameState = state.gameState;
    if (gameState == null) return;

    // Calculate power-up time. `_currentGamePowerUpTime` was pre-credited
    // with each collected power-up's full duration at collection time.
    // Subtract any time that wasn't actually spent — the remaining time
    // on power-ups still active when the game ended.
    final unspentPowerUpSeconds = gameState.activePowerUps.fold<int>(
      0,
      (sum, p) => sum + p.remainingTime.inSeconds,
    );
    _currentGamePowerUpTime = (_currentGamePowerUpTime - unspentPowerUpSeconds)
        .clamp(0, 1 << 30);

    // Package the run once; _postGameSync reuses the same summary.
    _lastRunSummary = _buildRunSummary(gameState, gameDurationSeconds);

    // Local (offline-capable) achievement evaluation + per-unlock BP XP.
    // Server-only unlocks earn their XP after the post-game sync completes
    // (handled inside the pipeline's runPostGame).
    if (!kDemoAutopilot) _endPipeline.evaluateLocalUnlocks(_lastRunSummary!);
  }

  /// Finish and save the run's replay (local only). Part of the deferred
  /// game-over finalization so a continued run is recorded as one replay.
  Future<void> _finishReplay(model.GameState gameState, int gameDurationSeconds) async {
    if (gameState.isOffRecord) {
      // The replay viewer has no walls to show, and plays at a steady pace.
      _gameRecorder.stopRecording();
      _lastReplayId = null;
      return;
    }

    // Finish game recording (local only)
    final crashReasonStr = _hitWallThisGame
        ? 'wall'
        : _hitSelfThisGame
        ? 'self'
        : null;
    final replay = _gameRecorder.finishRecording(
      // Falls back to 'Player' inside the getter for signed-out users.
      playerName: _userService.displayName,
      finalScore: gameState.score,
      gameMode: gameState.gameMode.name,
      gameSettings: {
        'boardWidth': gameState.boardWidth,
        'boardHeight': gameState.boardHeight,
        'gameSpeed': gameState.gameSpeed,
      },
      crashReason: crashReasonStr,
      gameStats: {
        'level': gameState.level,
        'foodConsumed': _currentGameFoodTypes.values.fold(
          0,
          (sum, count) => sum + count,
        ),
        'powerUpsCollected': _powerUpsCollectedThisGame,
        'gameDurationSeconds': gameDurationSeconds,
      },
    );

    // Persist the replay locally. GameDao's saveReplay enforces the
    // retention policy (top 10 by score + 10 most recent), so the
    // table can never exceed 20 rows even after a long play session.
    // Fire-and-forget — a failed write must not block the game-over
    // UI; talker logs catch any errors.
    if (replay != null) {
      _lastReplayId = replay.id;
      await _persistReplay(replay, gameState);
    }
  }

  Future<void> _persistReplay(
    GameReplay replay,
    model.GameState gameState,
  ) async {
    try {
      await _storageService.gameDao.saveReplay(
        ReplaysCompanion(
          id: Value(replay.id),
          name: Value(replay.playerName),
          score: Value(replay.finalScore),
          snakeLength: Value(gameState.snake.length),
          gameDurationSeconds: Value(replay.gameTimeSeconds),
          gameMode: Value(replay.gameMode),
          boardSize: Value('${gameState.boardWidth}x${gameState.boardHeight}'),
          replayData: Value(jsonEncode(replay.toJson())),
          recordedAt: Value(replay.createdAt),
        ),
      );
    } catch (e) {
      AppLogger.error('Failed to persist replay', e);
    }
  }

  /// Get game recording data (simplified)
  Map<String, dynamic>? getRecordingData() {
    try {
      return {
        'score': state.gameState?.score ?? 0,
        'level': state.gameState?.level ?? 1,
        'maxCombo': state.gameState?.maxCombo ?? 0,
        'foodEaten': _currentGameFoodTypes.values.fold(0, (a, b) => a + b),
        'powerUpsCollected': _powerUpsCollectedThisGame,
      };
    } catch (e) {
      return null;
    }
  }

  /// Reset the game to initial state while preserving high score
  void resetGame() {
    if (_midRun) _forgetSavedRun();
    _trackAbandonIfMidRun('quit');
    unawaited(finalizeGameOver(trigger: 'reset'));
    _gameTimer?.cancel();
    _powerUpTimer?.cancel();
    _timeAttackTimer?.cancel();
    _timeAttackTimer = null;
    _timeAttackRemaining = null;
    _reviveOfferTimer?.cancel();
    unawaited(_audioService.stopGameplayMusic());
    _gameRecorder.stopRecording();
    // Don't lose level-up coins if the run is abandoned before game over.
    unawaited(_flushPendingLevelUpCoins());

    final highScore =
        state.gameState?.highScore ?? _settingsCubit.state.highScore;
    final gameState = model.GameState.initial().copyWith(
      highScore: highScore,
      boardWidth: _settingsCubit.state.boardSize.width,
      boardHeight: _settingsCubit.state.boardSize.height,
      gameMode: _settingsCubit.state.gameMode,
      foods: const [],
    );

    emit(
      state.copyWith(
        status: GamePlayStatus.ready,
        gameState: gameState,
        clearPreviousGameState: true,
        perkChoices: const [],
        ),
    );
  }

  /// Return to menu state
  void backToMenu() {
    leaveRace();
    leaveMaze();
    if (_midRun) _forgetSavedRun();
    _trackAbandonIfMidRun('quit');
    unawaited(finalizeGameOver(trigger: 'menu'));
    _gameTimer?.cancel();
    _powerUpTimer?.cancel();
    _timeAttackTimer?.cancel();
    _timeAttackTimer = null;
    _timeAttackRemaining = null;
    _reviveOfferTimer?.cancel();
    _gameRecorder.stopRecording();
    // Don't lose level-up coins if the run is abandoned before game over.
    unawaited(_flushPendingLevelUpCoins());

    emit(
      state.copyWith(
        status: GamePlayStatus.ready,
        clearPreviousGameState: true,
        perkChoices: const [],
        ),
    );
  }

  /// Skip crash feedback and go directly to game over
  void skipCrashFeedback() {
    if (state.status == GamePlayStatus.crashed) {
      _finalizeGameOver();
    }
  }

  /// Finalize game over after crash feedback - transitions from crashed to gameOver
  ///
  /// [quiet]: the app is on its way out, so no buzz for a player who left.
  Future<void> _gameOver({bool quiet = false}) async {
    debugPrint('🎮 [GameCubit] _gameOver called');

    _forgetSavedRun();
    unawaited(_audioService.stopGameplayMusic());

    final gameState = state.gameState;
    if (!quiet && !(gameState?.mazeCleared ?? false)) {
      _hapticService.gameOver();
    }
    if (gameState == null) return;
    _recordMaze(gameState);
    _recordStep(gameState);

    // Determine high score FIRST (sync operation).
    //
    // Easy is practice: the run still earns coins, XP, achievements and
    // statistics, but it cannot set the high score. The high score IS the
    // leaderboard entry — it syncs to the backend and the global/friends
    // boards are rendered from it — so allowing a 380ms-start run to write
    // it would put Easy scores on boards built entirely from 300ms runs.
    // There is no separate "submit to leaderboard" call to gate instead.
    //
    // A race neither: its food order can be learnt by heart. Nor does a maze,
    // which is a puzzle with an end, or a Step run.
    final countsForHighScore = gameState.difficulty.postsToLeaderboard &&
        !state.isRace &&
        !gameState.isOffRecord;
    int highScore = gameState.highScore;
    bool isNewHighScore =
        countsForHighScore && gameState.score > highScore;
    if (isNewHighScore) {
      highScore = gameState.score;
    }

    _finishRace(gameState.score);

    // Snapshot what local end-of-run tracking mutates, so a continue can
    // put the run back exactly as it was.
    _preEndConsecutiveNoWall = _consecutiveGamesWithoutWallHits;
    _preEndPowerUpTime = _currentGamePowerUpTime;
    _preEndHighScore = gameState.highScore;

    // Local-only achievement checks (no API calls) so game over screen has data
    _trackGameEndLocal();

    // If this game unlocked anything rare or better, treat it as a positive
    // moment. Only noted here: Home asks for the review later, when nothing
    // else is going on (ReviewService).
    final unlockedSomethingMeaningful =
        _achievementService.lastGameUnlocks.any(
      (a) => a.rarity.index >= AchievementRarity.rare.index,
    );
    if (unlockedSomethingMeaningful) {
      unawaited(
        _reviewService.noteGoodMoment(ReviewTrigger.achievementUnlocked),
      );
    }

    // EMIT STATE immediately — UI transitions to game over screen INSTANTLY
    emit(
      state.copyWith(
        status: GamePlayStatus.gameOver,
        gameState: gameState.copyWith(
          status: model.GameStatus.gameOver,
          highScore: highScore,
        ),
      ),
    );

    final tournamentId = state.tournamentId;
    final isRace = state.isRace;
    final raceLabel = isRace ? _raceLabel(state.race) : null;
    final runId = _runId;
    // Per-run fields, read now: finalization may run after startGame() has
    // reset them for the next run.
    final runNumber = _runNumber;
    final onboardingRun = _onboardingRun;
    final runPace = _runPace;
    final tuningParams = <String, Object>{
      'difficulty': gameState.difficulty.name,
      'start_speed_ms': gameState.startingSpeedMs ?? gameState.difficulty.baseSpeed,
      'assist_level': runPace.assistLevel,
      'tuning_version': _runTuningVersion,
      if (_runVariantLabel.isNotEmpty) 'exp_variant': _runVariantLabel,
    };
    final countsForAssistHistory =
        tournamentId == null &&
        !isRace &&
        !gameState.isOffRecord &&
        gameState.difficulty == Difficulty.normal;
    // Measured now, at the moment of game over — finalization may run up
    // to gameOverContinueWindow later.
    final gameDuration = _gameStartTime != null
        ? DateTime.now().difference(_gameStartTime!).inSeconds
        : 0;
    _pendingFinalization = () async {
      // Everything below that reads per-run fields does so synchronously,
      // before the first await: startGame() calls finalizeGameOver() and
      // then resets those fields for the next run.
      final totalFoodEaten = _currentGameFoodTypes.values.fold(0, (a, b) => a + b);
      final cause = gameState.mazeCleared
          ? 'cleared'
          : gameState.isStep
          ? 'moves'
          : _hitWallThisGame
          ? 'wall'
          : _hitSelfThisGame
              ? 'self'
              : 'unknown';
      final summary = _lastRunSummary ?? _buildRunSummary(gameState, gameDuration);
      final levelUps = List<int>.of(_pendingLevelUpCoinLevels);
      _pendingLevelUpCoinLevels.clear();
      final milestones = Set<String>.of(_bpMilestonesThisGame);
      _analytics.trackGameOver(
        score: gameState.score,
        level: gameState.level,
        durationSeconds: gameDuration,
        cause: cause,
        foodEaten: totalFoodEaten,
        powerUpsCollected: _powerUpsCollectedThisGame,
        inputsAccepted: _inputsAcceptedThisGame,
        inputsRejected: _inputsRejectedThisGame,
        maxCombo: gameState.maxCombo,
        isNewHighScore: isNewHighScore,
        endTrigger: _endTrigger,
        runNumber: runNumber,
        gameMode: raceLabel ?? _modeLabel(gameState),
        onboarding: onboardingRun,
        tuning: tuningParams,
      );
      _trackInputQuality(runNumber);

      // Adaptive assist reads how long recent runs lasted. Recorded at
      // finalization, so a continued run counts once, at its real length.
      if (countsForAssistHistory) {
        unawaited(RunHistoryStore.instance.record(gameDuration));
      }


      // All remaining work is fire-and-forget — user already sees game over screen
      unawaited(_postGameSync(
        isNewHighScore: isNewHighScore,
        highScore: highScore,
        summary: summary,
        levelUps: levelUps,
        milestones: milestones,
        runId: runId,
      ));

      // Tournament runs: submit the final score. Fire-and-forget — the
      // game-over ribbon renders live from state.tournamentScoreSubmission,
      // so it never claims "submitted" unless the server actually accepted.
      if (tournamentId != null) {
        unawaited(_submitTournamentScore(
          tournamentId: tournamentId,
          score: gameState.score,
          durationSeconds: gameDuration,
          foodsEaten: totalFoodEaten,
        ));
      }

      await _finishReplay(gameState, gameDuration);
      debugPrint('🎮 [GameCubit] run $runId finalized');
    };

    // Offer a continue on the game-over screen when this run can take one;
    // otherwise finalize straight away, exactly as before.
    if (_canOfferGameOverContinue(gameState)) {
      _continueHeld = false;
      _continueDeadline = DateTime.now().add(gameOverContinueWindow);
      _continueWindowTimer?.cancel();
      _continueWindowTimer = Timer(gameOverContinueWindow, () {
        unawaited(finalizeGameOver(trigger: 'timer'));
      });
    } else {
      await finalizeGameOver(trigger: quiet ? 'background' : 'no_offer');
    }
  }

  /// Keep the race for next time (its best and its last run) and settle the
  /// winning streak. A run without a single bite is no rival for anyone.
  void _finishRace(int score) {
    final race = state.race;
    if (race == null) return;
    if (race.dailyDay case final day?) {
      if (!kDemoAutopilot) unawaited(DailyBoardBest.instance.offer(day, score));
      unawaited(_analytics.trackDailyBoard(
        stage: 'finished',
        score: score,
        newBest: race.beats(score),
        tries: DailyBoardBest.instance.triesOn(day),
      ));
      return;
    }
    final margin = race.margin(score);
    race.streak = margin == null
        ? RaceStore.streak
        : race.won(score)
            ? RaceStore.streak + 1
            : 0;
    final trace = race.result;
    unawaited(() async {
      try {
        await RaceStore.setStreak(race.streak);
        if (trace != null && score > 0) {
          await RaceStore.save(
            trace,
            course: race.course,
            isBest: race.beats(score),
          );
        }
      } catch (e) {
        AppLogger.error('Failed to save the race run', e);
      }
    }());
    unawaited(_analytics.trackRaceResult(
      result: margin == null
          ? 'pace'
          : margin > 0
              ? 'won'
              : margin < 0
                  ? 'lost'
                  : 'tie',
      rival: RaceStore.versusLast ? 'last' : 'best',
      course: race.course + 1,
      margin: margin ?? 0,
      streak: race.streak,
    ));
  }

  void _recordMaze(model.GameState gs) {
    final maze = gs.maze;
    if (maze == null) return;
    final before =
        _statisticsService.statistics.mazeStars['${maze.number}'] ?? 0;
    if (gs.mazeCleared && !kDemoAutopilot) {
      unawaited(_statisticsService.recordMazeStars(maze.number, gs.mazeStars));
    }
    unawaited(_analytics.trackMazeResult(
      maze: maze.number,
      stars: gs.mazeStars,
      firstClear: gs.mazeCleared && before == 0,
      eaten: gs.mazeEaten,
    ));
  }

  void _recordStep(model.GameState gs) {
    if (!gs.isStep) return;
    _stepNewBest = gs.score > StepBest.instance.value;
    if (!kDemoAutopilot) {
      unawaited(StepBest.instance.offer(gs.score));
    }
    unawaited(_analytics.trackStepResult(
      result: switch (StepRules.endOf(gs)) {
        StepEnd.outOfMoves => 'out_of_moves',
        StepEnd.boxedIn => 'boxed_in',
        null => 'left',
      },
      eaten: gs.stepEaten,
      newBest: _stepNewBest,
    ));
  }

  /// Game-over continue eligibility: once per run, after a crash, never in
  /// Time Attack (a fresh loop would hand back the clock).
  bool _canOfferGameOverContinue(model.GameState gs) {
    if (state.isRace || gs.isOffRecord) return false;
    if (_onboardingRun && !_isPro) return false;
    if (_gameOverContinuesThisGame >= maxGameOverContinuesPerGame) return false;
    if (gs.gameMode == GameMode.timeAttack) return false;
    if (gs.crashReason == null) return false;
    return true;
  }

  /// Pause the continue window's countdown while the player is choosing how
  /// to pay for it (ad or coins). The offer stays open until they continue
  /// or [finalizeGameOver] runs.
  void holdGameOverContinue() {
    if (_pendingFinalization == null) return;
    _continueHeld = true;
    _continueWindowTimer?.cancel();
    _continueWindowTimer = null;
    _continueDeadline = DateTime.now().add(const Duration(days: 1));
  }

  /// Run the held-back game-over work (see [gameOverContinueWindow]). Safe
  /// to call any number of times; only the first call does anything.
  /// [trigger] says what ended the offer and rides on the `game_over` event.
  Future<void> finalizeGameOver({String trigger = 'other'}) async {
    final pending = _pendingFinalization;
    if (pending == null) return;
    _pendingFinalization = null;
    _continueHeld = false;
    _continueWindowTimer?.cancel();
    _continueWindowTimer = null;
    _continueDeadline = null;
    _endTrigger = trigger;
    await pending();
  }

  /// The app left the foreground with a run still waiting out its continue
  /// window. Dart timers stop when the process is suspended or killed, so
  /// without this a player who closed the app on the game-over screen lost
  /// the run: no high score, coins, XP, stats or `game_over` event. A held
  /// offer is left alone, because the rewarded ad that pays for it is itself
  /// what sends the app to the background.
  Future<void> finalizeOnAppBackground() async {
    if (_pendingFinalization == null || _continueHeld) return;
    await finalizeGameOver(trigger: 'background');
  }

  /// True while the player is paying for a revive or +30 s. The rewarded ad
  /// sends the app to the background itself, so [settleRunOnAppBackground]
  /// must leave the run alone.
  bool _offerHeld = false;

  /// Run [pay] (the offer's ad) with the stopped run kept open.
  Future<T> holdOfferWhile<T>(Future<T> Function() pay) async {
    _offerHeld = true;
    try {
      return await pay();
    } finally {
      _offerHeld = false;
    }
  }

  /// Back button on a run that already ended. On an offer it means "no
  /// thanks", which leads to the score; quitting from there lost the run.
  /// Returns false when the run is still on and the quit dialog applies.
  bool handleBackAfterRunEnd() {
    final ended =
        state.status == GamePlayStatus.crashed || state.offeringTimeBonus;
    if (!ended) return false;
    if (!_offerHeld) {
      if (state.offeringRevive) unawaited(declineRevive());
      if (state.offeringTimeBonus) unawaited(declineTimeBonus());
    }
    return true;
  }

  /// The app left the foreground on a run that ended without a game over yet:
  /// the death animation, the crash message, the revive or +30 s offer is up.
  /// Closing the app there threw the whole run away (no high score, coins,
  /// XP, stats or `game_over`), and right after dying is when players leave.
  /// So the run ends now. Coming back shows its game-over screen.
  Future<void> settleRunOnAppBackground() async {
    final ended =
        state.status == GamePlayStatus.crashed || state.offeringTimeBonus;
    if (!ended || _offerHeld) return;
    _reviveOfferTimer?.cancel();
    emit(state.copyWith(offeringRevive: false, offeringTimeBonus: false));
    // Everything up to the pending finalization runs before the first await.
    unawaited(_gameOver(quiet: true));
    await finalizeGameOver(trigger: 'background');
  }

  bool get _midRun =>
      state.status == GamePlayStatus.playing ||
      state.status == GamePlayStatus.paused ||
      state.status == GamePlayStatus.crashed;

  /// Forget the copy of the run being played. A tournament run has none; the
  /// waiting one is an older, ordinary run.
  void _forgetSavedRun() {
    if (!state.isTournamentMode) unawaited(SavedRunStore.instance.clear());
  }

  /// A continued run has no music voice yet: it starts with the first resume.
  bool _musicStartsOnResume = false;

  /// The app left the foreground mid-run. Android may close it before the
  /// player is back, so keep a copy that [continueSavedRun] can restore.
  /// Not for tournaments (ranked runs are played in one go) or for a run
  /// without a single bite, which is not worth coming back to.
  void saveRunOnAppBackground() {
    if (kDemoAutopilot ||
        state.isTournamentMode ||
        state.isRace ||
        state.offeringTimeBonus) {
      return;
    }
    if (state.status == GamePlayStatus.playing) pauseGame();
    final gs = state.gameState;
    final pausedAt = _pauseStartedAt;
    if (state.status != GamePlayStatus.paused || gs == null) return;
    if (pausedAt == null || gs.score == 0) return;
    unawaited(SavedRunStore.instance.save(SavedRun(
      state: gs,
      pausedAt: pausedAt,
      perkChoices: state.perkChoices,
      run: SavedRunCounters(
        runNumber: _runNumber,
        playedMs: pausedAt
            .difference(_gameStartTime ?? pausedAt)
            .inMilliseconds,
        foodTypes: Map.of(_currentGameFoodTypes),
        foodPoints: _currentGameFoodPoints,
        foodTypesEaten: Set.of(_foodTypesEatenThisGame),
        powerUpTypes: Map.of(_currentGamePowerUpTypes),
        powerUpSeconds: _currentGamePowerUpTime,
        powerUpsCollected: _powerUpsCollectedThisGame,
        wallHits: _wallHitsThisGame,
        selfHits: _selfHitsThisGame,
        lateTurnSaves: _lateTurnSavesThisGame,
        inputsAccepted: _inputsAcceptedThisGame,
        inputsRejected: _inputsRejectedThisGame,
        milestones: Set.of(_bpMilestonesThisGame),
        pendingLevelCoins: List.of(_pendingLevelUpCoinLevels),
        coinsEarned: _currentGameCoinsEarned,
        revives: _revivesThisGame,
        continues: _gameOverContinuesThisGame,
        timeBonuses: _timeBonusesUsed,
        timeLeftMs: _timeAttackRemaining?.inMilliseconds,
        perkDraft: _perkDraftThisRun,
        perkDraftLevels: List.of(_perkDraftLevels),
        perkLevelsDrafted: Set.of(_perkLevelsDrafted),
        firstPowerUpInMs: _firstPowerUpInMs,
        levelGifts: _levelGiftsThisRun,
        levelGiftPending: _levelGiftPending,
        beginnerWallHoldMs: _beginnerWallHoldMs,
        onboarding: _onboardingRun,
        pace: _runPace,
        tuningVersion: _runTuningVersion,
        variantLabel: _runVariantLabel,
        goldenAppleChance: _simulation.goldenAppleChance,
        dietBerryChance: _simulation.dietBerryChance,
        newPowerUps: _simulation.newPowerUps,
        rewindTaken: _simulation.rewindTaken,
        bites: [for (final b in _bitesThisGame) (b.points, b.bonus)],
      ),
    )));
  }

  /// Put the waiting run back on the board, paused. The game screen opens on
  /// its pause sheet and RESUME plays on. Returns false when there is none
  /// or a run is already on.
  bool continueSavedRun() {
    if (_midRun) return false;
    final waiting = SavedRunStore.instance.current;
    if (waiting == null) return false;
    unawaited(finalizeGameOver(trigger: 'new_run'));

    final ads = _adService;
    if (ads != null && ads.adsEnabled) {
      ads.preloadGameOverAd();
      ads.preloadRewarded();
    }

    final now = DateTime.now();
    final saved = waiting.rebasedTo(now);
    final run = saved.run;
    final board = saved.state;

    _runId++;
    _backgroundedRunId = _runId; // logged before the app was closed
    _runNumber = run.runNumber;
    _statsAtStart = _statisticsService.statistics;
    _practice.clear();
    _gameStartTime = now.subtract(Duration(milliseconds: run.playedMs));
    _pauseStartedAt = now;
    _hitWallThisGame = run.wallHits > 0;
    _hitSelfThisGame = run.selfHits > 0;
    _wallHitsThisGame = run.wallHits;
    _selfHitsThisGame = run.selfHits;
    _powerUpsCollectedThisGame = run.powerUpsCollected;
    _lateTurnSavesThisGame = run.lateTurnSaves;
    _inputsAcceptedThisGame = run.inputsAccepted;
    _inputsRejectedThisGame = run.inputsRejected;
    inputQuality.reset();
    _foodTypesEatenThisGame
      ..clear()
      ..addAll(run.foodTypesEaten);
    _currentGameFoodTypes
      ..clear()
      ..addAll(run.foodTypes);
    _currentGameFoodPoints = run.foodPoints;
    _currentGamePowerUpTypes
      ..clear()
      ..addAll(run.powerUpTypes);
    _currentGamePowerUpTime = run.powerUpSeconds;
    _updateCount = 0;
    _bpMilestonesThisGame
      ..clear()
      ..addAll(run.milestones);
    _currentGameCoinsEarned = run.coinsEarned;
    _pendingLevelUpCoinLevels
      ..clear()
      ..addAll(run.pendingLevelCoins);
    _lastRunSummary = null;
    _revivesThisGame = run.revives;
    _gameOverContinuesThisGame = run.continues;
    _timeBonusesUsed = run.timeBonuses;
    _timeAttackTimer?.cancel();
    _timeAttackTimer = null;
    _timeAttackRemaining = run.timeLeftMs == null
        ? null
        : Duration(milliseconds: run.timeLeftMs!);
    _perkDraftThisRun = run.perkDraft;
    _perkDraftLevels = run.perkDraftLevels;
    _perkLevelsDrafted
      ..clear()
      ..addAll(run.perkLevelsDrafted);
    _pendingPerkDraftLevel = null;
    _firstPowerUpInMs = run.firstPowerUpInMs;
    _levelGiftsThisRun = run.levelGifts;
    _levelGiftPending = run.levelGiftPending;
    _beginnerWallHoldMs = run.beginnerWallHoldMs;
    _onboardingRun = run.onboarding;
    _runPace = run.pace;
    _runTuningVersion = run.tuningVersion;
    _runVariantLabel = run.variantLabel;
    _bitesThisGame
      ..clear()
      ..addAll([
        for (final (points, bonus) in run.bites)
          RunBite(points: points, bonus: bonus),
      ]);
    _isPro = _premiumCubit.state.hasPremium;
    _achievementService.resetLastGameUnlocks();
    _raceStaged = false;
    _mazeStaged = board.maze;
    _stepStaged = board.isStep;
    _simulation
      ..reset(snakeBody: board.snake.body, isPro: _isPro)
      ..blockedCells = board.maze?.walls ?? const {}
      ..raceFood = null
      ..plainFood = board.isStep
      ..goldenAppleChance = run.goldenAppleChance
      ..dietBerryChance = run.dietBerryChance
      ..newPowerUps = run.newPowerUps
      ..debugNewPowerUpsOnly = false
      ..debugCyclePowerUps = false
      ..rewindTaken = run.rewindTaken
      ..visitedCells.addAll(board.visitedCells)
      ..trimHistoryTo(board.snake);
    _levelUpSlowdownUntil = null;
    _feedback.resetForNewRun();
    // The replay starts here: frames are too many to keep with the run.
    _gameRecorder.startRecording();
    _musicStartsOnResume = true;

    emit(state.copyWith(
      status: GamePlayStatus.paused,
      gameState: board.copyWith(
        status: model.GameStatus.paused,
        highScore: _settingsCubit.state.highScore,
      ),
      clearPreviousGameState: true,
      clearTournament: true,
      clearRace: true,
      offeringRevive: false,
      offeringTimeBonus: false,
      tournamentScoreSubmission: TournamentScoreSubmission.none,
      coinsEarnedThisGame: _currentGameCoinsEarned,
      perkChoices: saved.perkChoices,
    ));
    return true;
  }

  /// The player chose a new game over the waiting one.
  void dropSavedRun() {
    final waiting = SavedRunStore.instance.current;
    if (waiting == null || _midRun) return;
    unawaited(SavedRunStore.instance.clear());
    _analytics.trackGameAbandoned(
      reason: 'not_continued',
      score: waiting.state.score,
      durationSeconds: waiting.run.playedMs ~/ 1000,
      runNumber: waiting.run.runNumber,
      gameMode: _modeLabel(waiting.state),
    );
  }

  /// The app went to the background with a run on the board (playing,
  /// paused or crashed). Logged once per run: together with game_over and
  /// game_abandoned it accounts for every started run.
  void noteAppBackgrounded() {
    final status = state.status;
    if (status != GamePlayStatus.playing &&
        status != GamePlayStatus.paused &&
        status != GamePlayStatus.crashed) {
      return;
    }
    // A revive or +30s rewarded ad also backgrounds the app; that is not
    // the player leaving.
    if (state.offeringRevive || state.offeringTimeBonus) return;
    if (_backgroundedRunId == _runId) return;
    final gs = state.gameState;
    if (gs == null) return;
    _backgroundedRunId = _runId;
    final seconds = _gameStartTime != null
        ? DateTime.now().difference(_gameStartTime!).inSeconds
        : 0;
    _analytics.trackGameBackgrounded(
      score: gs.score,
      durationSeconds: seconds,
      runNumber: _runNumber,
    );
  }

  /// `game_abandoned` for a run that is left before it ends (pause-menu
  /// restart, exit to menu). Without it, "started but never finished" in the
  /// funnel can't be split into players quitting and runs lost in transit.
  void _trackAbandonIfMidRun(String reason) {
    final status = state.status;
    if (status != GamePlayStatus.playing && status != GamePlayStatus.paused) {
      return;
    }
    final gs = state.gameState;
    if (gs == null) return;
    // _gameStartTime is shifted forward by every pause, so this is play time.
    final seconds = _gameStartTime != null
        ? DateTime.now().difference(_gameStartTime!).inSeconds
        : 0;
    _analytics.trackGameAbandoned(
      reason: reason,
      score: gs.score,
      durationSeconds: seconds,
      runNumber: _runNumber,
      gameMode: state.isRace
          ? _raceLabel(state.race)
          : state.isTournamentMode
              ? 'tournament'
              : _modeLabel(gs),
    );
    _trackInputQuality(_runNumber);
  }

  void _trackInputQuality(int runNumber) {
    final quality = inputQuality.counts;
    if (quality.touches == 0) return;
    unawaited(
      _analytics.trackInputQuality(
        quality: quality,
        controlScheme: _controlSchemeName,
        runNumber: runNumber,
      ),
    );
  }

  /// Continue the run from the game-over screen (after a rewarded ad, coins,
  /// or free for Pro — the caller owns that side). Undoes the local
  /// end-of-run bookkeeping and resumes exactly like the in-crash revive.
  /// Returns false if the offer has already closed.
  bool continueAfterGameOver() {
    if (!canContinueFromGameOver) return false;
    final current = state.gameState;
    if (current == null) return false;

    _pendingFinalization = null;
    _continueHeld = false;
    _continueWindowTimer?.cancel();
    _continueWindowTimer = null;
    _continueDeadline = null;
    _gameOverContinuesThisGame++;
    _consecutiveGamesWithoutWallHits = _preEndConsecutiveNoWall;
    _currentGamePowerUpTime = _preEndPowerUpTime;
    _lastRunSummary = null;

    unawaited(_audioService.startGameplayMusic());
    emit(
      state.copyWith(
        status: GamePlayStatus.crashed,
        gameState: current.copyWith(
          status: model.GameStatus.crashed,
          highScore: _preEndHighScore,
        ),
      ),
    );
    _resumeFromCrash();
    return true;
  }

  /// Submit a tournament score and reflect the outcome in state.
  /// TournamentService.submitScore is a live call with a client-side
  /// idempotency key; it returns false on any failure (offline, 4xx/5xx).
  Future<void> _submitTournamentScore({
    required String tournamentId,
    required int score,
    required int durationSeconds,
    required int foodsEaten,
  }) async {
    emit(state.copyWith(
      tournamentScoreSubmission: TournamentScoreSubmission.submitting,
    ));
    final ok = await _tournamentService.submitScore(tournamentId, score, {
      'gameDurationSeconds': durationSeconds,
      'foodsEaten': foodsEaten,
    });
    if (isClosed) return;
    // A new run may have started while the call was in flight — only
    // stamp the outcome if we're still on the same tournament.
    if (state.tournamentId != tournamentId) return;
    emit(state.copyWith(
      tournamentScoreSubmission: ok
          ? TournamentScoreSubmission.submitted
          : TournamentScoreSubmission.failed,
    ));
  }

  /// Runs all post-game syncs in the background (non-blocking). The high
  /// score is settled here (it touches settings + audio + review prompts —
  /// single-player chrome, not economy); everything else is the shared
  /// [GameEndPipeline].
  Future<void> _postGameSync({
    required bool isNewHighScore,
    required int highScore,
    required GameRunSummary summary,
    required List<int> levelUps,
    required Set<String> milestones,
    required int runId,
  }) async {
    // DEMO ONLY: autopilot runs never reach leaderboards, stats or rewards.
    if (kDemoAutopilot) return;
    try {
      if (isNewHighScore) {
        await _storageService.saveHighScore(highScore);
        _settingsCubit.updateHighScore(highScore);
        // Single service — the legacy playSound('high_score') isn't in
        // AudioService's preload list, so it degraded to a system click
        // on top of this fanfare.
        _audioService.playSound('high_score', volume: 1.0);

        // Strongest positive signal we have. Noted, not asked: this also
        // runs when the player taps AGAIN, so asking here put the store's
        // sheet into the next game.
        await _reviewService.noteGoodMoment(ReviewTrigger.newHighScore);
      }
      _reviewService.noteRunFinished();

      await _endPipeline.runPostGame(
        summary,
        pendingLevelUpCoinLevels: levelUps,
        awardedMilestones: milestones,
        onCoinsAwarded: (granted) {
          // A newer run may have started while this one finalized; its
          // game-over total must not include this run's coins.
          if (runId != _runId) return;
          _currentGameCoinsEarned += granted;
          // Surface the running per-game total so the game-over screen can
          // render it. Emitted even when 0 (e.g., daily cap maxed out) so
          // the screen always reads a fresh value.
          if (!isClosed) {
            emit(state.copyWith(
              coinsEarnedThisGame: _currentGameCoinsEarned,
            ));
          }
        },
      );
    } catch (e) {
      debugPrint('🎮 [GameCubit] Post-game sync error: $e');
    }
  }

  /// Grant every buffered level-up coin award (used when a run is abandoned
  /// before game over — resetGame / backToMenu). Safe to call more than
  /// once; the buffer is drained up front.
  Future<void> _flushPendingLevelUpCoins() async {
    if (_pendingLevelUpCoinLevels.isEmpty) return;
    final levels = List<int>.from(_pendingLevelUpCoinLevels);
    _pendingLevelUpCoinLevels.clear();
    final granted = await _endPipeline.flushLevelUpCoins(levels);
    if (granted > 0) _currentGameCoinsEarned += granted;
  }

  /// Check and award battle pass XP for score milestones
  void _checkScoreMilestones(int score) {
    if (score >= 1000 && !_bpMilestonesThisGame.contains('score_1000')) {
      _bpMilestonesThisGame.add('score_1000');
      final xp = BattlePassXpSource.getXpForAction('score_milestone_1000');
      if (xp > 0) _battlePassCubit.bufferXP(xp, source: 'score_milestone_1000');
    }
    if (score >= 500 && !_bpMilestonesThisGame.contains('score_500')) {
      _bpMilestonesThisGame.add('score_500');
      final xp = BattlePassXpSource.getXpForAction('score_milestone_500');
      if (xp > 0) _battlePassCubit.bufferXP(xp, source: 'score_milestone_500');
    }
    if (score >= 100 && !_bpMilestonesThisGame.contains('score_100')) {
      _bpMilestonesThisGame.add('score_100');
      final xp = BattlePassXpSource.getXpForAction('score_milestone_100');
      if (xp > 0) _battlePassCubit.bufferXP(xp, source: 'score_milestone_100');
    }
  }

  /// Award daily first game XP if this is the first game today
  Future<void> _awardDailyFirstGameXP() async {
    try {
      final lastPlayDate = await _storageService.getLastPlayDate();
      final today = DateTime.now();
      final isFirstGameToday = lastPlayDate == null ||
          lastPlayDate.year != today.year ||
          lastPlayDate.month != today.month ||
          lastPlayDate.day != today.day;

      if (isFirstGameToday) {
        final xp = BattlePassXpSource.getXpForAction('daily_game');
        if (xp > 0) {
          _battlePassCubit.bufferXP(xp, source: 'daily_game');
        }
        await _storageService.saveLastPlayDate(today);
      }
    } catch (e) {
      AppLogger.error('Error checking daily first game', e);
    }
  }

  /// Alias for _gameOver - kept for compatibility with skipCrashFeedback
  void _finalizeGameOver() {
    _gameOver();
  }

  @override
  Future<void> close() {
    _gameTimer?.cancel();
    _powerUpTimer?.cancel();
    _timeAttackTimer?.cancel();
    _reviveOfferTimer?.cancel();
    // Never drop a finished run's rewards because the cubit went away.
    unawaited(finalizeGameOver(trigger: 'close'));
    _rejectedInputClearTimer?.cancel();
    _acceptedInputClearTimer?.cancel();
    return super.close();
  }
}

/// One bite of a run, for the game-over "uncoiled" chart: the points it
/// scored and whether it was a gold moment (bonus/special food or a combo
/// multiplier).
class RunBite {
  const RunBite({required this.points, required this.bonus});

  final int points;
  final bool bonus;
}
