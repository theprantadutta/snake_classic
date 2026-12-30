import 'package:snake_classic/game/maze/maze_levels.dart';
import 'package:snake_classic/game/step/step_rules.dart';
import 'package:snake_classic/models/food.dart';
import 'package:snake_classic/models/snake.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/models/power_up.dart';
import 'package:snake_classic/models/premium_power_up.dart';
import 'package:snake_classic/utils/constants.dart';

enum GameStatus {
  playing,
  paused,
  crashed, // New state for showing crash feedback
  gameOver,
  menu,
}

enum CrashReason {
  wallCollision,
  selfCollision;

  String get message {
    switch (this) {
      case CrashReason.wallCollision:
        return 'You crashed into the wall!';
      case CrashReason.selfCollision:
        return 'You crashed into yourself!';
    }
  }

  String get icon {
    switch (this) {
      case CrashReason.wallCollision:
        return '🧱';
      case CrashReason.selfCollision:
        return '🐍';
    }
  }
}

class GameState {
  final Snake snake;
  final Food? food;
  final List<Food> foods;
  final PowerUp? powerUp;
  final List<ActivePowerUp> activePowerUps;
  final int score;
  final int highScore;
  final GameStatus status;
  final CrashReason? crashReason;
  final Position? crashPosition;
  final Position?
  collisionBodyPart; // For self-collision, shows which body part was hit
  final bool showCrashModal; // Whether to show the crash feedback modal
  final int level;
  final int boardWidth;
  final int boardHeight;
  final DateTime? lastMoveTime;
  final GameMode gameMode;
  final Difficulty difficulty;

  /// Overrides the base tick duration for this run, in milliseconds. Null (the
  /// normal case) means use [difficulty]'s own `baseSpeed`.
  ///
  /// Exists so a player's opening games can run at a gentler pace WITHOUT
  /// being recorded as Easy. Simply forcing `Difficulty.easy` would have been
  /// the obvious shortcut and is wrong: `Difficulty.postsToLeaderboard` is
  /// false for Easy, and that flag feeds `countsForHighScore` — so a brand-new
  /// player's first runs would not even become their own personal best, which
  /// is both baffling and would suppress the new-high-score moment the
  /// deferred sign-in prompt keys off. This changes the starting speed and
  /// nothing else; difficulty, leaderboard eligibility and high-score
  /// recording all stay exactly as the player configured them.
  final int? startingSpeedMs;

  /// Scales how much the snake speeds up with level and length, for this
  /// run. 1.0 is the normal curve; adaptive assist lowers it (e.g. 0.7 =
  /// 30% gentler) for a player who keeps dying early. Like
  /// [startingSpeedMs], it changes pace only: difficulty, leaderboard
  /// eligibility and high-score recording are untouched.
  final double rampScale;

  // Combo system. The combo is a real streak: it BREAKS (resets to 0)
  // after [GameConstants.comboDecayMs] of accumulated game-time without
  // eating — see SnakeSimulation.step. Game-time (ticks × tick duration)
  // rather than wall-clock keeps it pause-safe with no pausedAt shifting.
  final int currentCombo; // Current streak count
  final int maxCombo; // Best streak this game
  final double comboMultiplier; // Score multiplier based on combo
  final int comboIdleMs; // Game-time ms since the last bite

  // Survival mode lives. Defaults to 1 so non-survival modes behave as before.
  final int livesRemaining;
  final int initialLives;

  // TimeAttack mode: when the current game started. Null in modes without a
  // time limit so the HUD knows to skip the countdown chip.
  final DateTime? gameStartTime;

  /// Pause-time snapshot for TimeAttack — see ActivePowerUp.pausedAt for
  /// the full pattern. When non-null, timeAttackSecondsRemaining treats
  /// this as 'now' so the countdown chip freezes during pause.
  final DateTime? pausedAt;

  // PerfectGame mode: every cell the snake's head has occupied this run.
  // Empty in modes that don't enforce no-revisit so the painter can early-out
  // without iterating an unused set. The cubit owns the master copy and
  // emits a Set.of(...) snapshot each tick in enforcesNoRevisit modes.
  final Set<Position> visitedCells;

  /// A collected Rewind is held until the snake would crash: then the run
  /// goes back about two seconds instead of ending. One per run.
  final bool rewindReady;

  /// Speed Boost pays double points in this run (tuning
  /// `speed_boost_double_points`; false in tournaments).
  final bool speedPaysDouble;

  /// The maze this run is played in (null = an open board), and the food
  /// eaten of its target.
  final MazeLevel? maze;
  final int mazeEaten;

  /// Step mode: the moves left to reach the next apple (null = any other
  /// run), out of how many, and the apples eaten.
  final int? movesLeft;
  final int stepBudget;
  final int stepEaten;

  GameState({
    required this.snake,
    this.food,
    this.foods = const [],
    this.powerUp,
    this.activePowerUps = const [],
    this.score = 0,
    this.highScore = 0,
    this.status = GameStatus.menu,
    this.crashReason,
    this.crashPosition,
    this.collisionBodyPart,
    this.showCrashModal = false,
    this.level = 1,
    this.boardWidth = 20,
    this.boardHeight = 20,
    this.lastMoveTime,
    this.gameMode = GameMode.classic,
    this.difficulty = Difficulty.normal,
    this.startingSpeedMs,
    this.rampScale = 1.0,
    this.currentCombo = 0,
    this.maxCombo = 0,
    this.comboMultiplier = 1.0,
    this.comboIdleMs = 0,
    this.livesRemaining = 1,
    this.initialLives = 1,
    this.gameStartTime,
    this.pausedAt,
    this.visitedCells = const {},
    this.rewindReady = false,
    this.speedPaysDouble = false,
    this.maze,
    this.mazeEaten = 0,
    this.movesLeft,
    this.stepBudget = 0,
    this.stepEaten = 0,
  });

  factory GameState.initial() {
    return GameState(
      snake: Snake.initial(),
      status: GameStatus.menu,
      crashReason: null,
      crashPosition: null,
      collisionBodyPart: null,
      showCrashModal: false,
      powerUp: null,
      activePowerUps: const [],
      currentCombo: 0,
      maxCombo: 0,
      comboMultiplier: 1.0,
    );
  }

  /// Calculates the combo multiplier based on the current combo count
  /// - 1-4 foods: 1x multiplier
  /// - 5-9 foods: 1.5x multiplier
  /// - 10-19 foods: 2x multiplier
  /// - 20+ foods: 3x multiplier
  static double calculateComboMultiplier(int combo) {
    if (combo >= 20) return 3.0;
    if (combo >= 10) return 2.0;
    if (combo >= 5) return 1.5;
    return 1.0;
  }

  /// Game speed in milliseconds per tick. Recomputed on each access so that
  /// power-up expiry (which doesn't always trigger a new state emit) is
  /// reflected immediately. Called on the game-tick scheduling path, not the
  /// 60fps render path, so the cost is negligible.
  /// How much faster each grown segment makes the snake, as a fraction of the
  /// current tick. 0.8% a segment: about 11% by the tenth food, a third by
  /// the thirtieth.
  static const double _lengthSpeedRate = 0.008;

  /// The most the length ramp alone may contribute — 40% faster, reached
  /// around fifty segments of growth.
  static const double _lengthSpeedFloor = 0.60;

  int get gameSpeed {
    // Moves when the player does; this is only how long one step glides.
    if (isStep) return StepRules.glideMs;
    // Speed increases with level (lower milliseconds = faster).
    // Base tick comes from the player's difficulty preset (Normal is the
    // historical 300ms), unless this run carries an explicit override — see
    // [startingSpeedMs]. The per-level ramp stays mode-owned either way, so an
    // overridden run still accelerates on exactly the same curve.
    final baseSpeed = startingSpeedMs ?? difficulty.baseSpeed;
    // [rampScale] softens both ramps for an assisted run (1.0 = unchanged).
    final ramp = rampScale.clamp(0.0, 1.0);
    final speedDecrease =
        ((level - 1) * gameMode.speedIncreaseRate * ramp).round();
    // Upper bound is baseSpeed, NOT a literal 300 — the snake must never
    // start slower than its own base, and a hard-coded 300 would have
    // clamped Easy's 380ms start straight back down to Normal, making the
    // whole preset a no-op.
    int speed = (baseSpeed - speedDecrease).clamp(50, baseSpeed);

    // Then the snake itself. Level alone did not track what the player is
    // actually steering: levels come off a triangular score curve (100, 300,
    // 600, 1000...) so they arrive ever more slowly, while length grows one
    // segment per food, forever. Between the 10th and 20th food the snake
    // nearly doubles and the old speed did not change at all — both are
    // level 2 — which is the whole of "it does not get faster as it grows".
    //
    // Multiplicative rather than a flat millisecond step per segment, so it
    // stays proportionate across the difficulty presets: Hard starts at
    // 220ms and a fixed step would drive it into the floor while Easy's 380
    // barely moved.
    //
    // Capped at [_lengthSpeedFloor]: past roughly fifty segments the length
    // ramp stops and the level ramp carries on alone, so a very long snake
    // is fast but still steerable.
    final grown = (snake.length - Snake.initialLength).clamp(0, 1 << 30);
    final lengthFactor = (1.0 - grown * _lengthSpeedRate * ramp)
        .clamp(1.0 - (1.0 - _lengthSpeedFloor) * ramp, 1.0);
    speed = (speed * lengthFactor).round().clamp(50, baseSpeed);

    final hasSpeedBoost = activePowerUps.any(
      (p) => _grantsEffect(p, PowerUpType.speedBoost),
    );
    final hasSlowMotion = activePowerUps.any(
      (p) => _grantsEffect(p, PowerUpType.slowMotion),
    );

    if (hasSpeedBoost) {
      speed = (speed * 0.5).round();
    }
    if (hasSlowMotion) {
      speed = (speed * 1.5).round();
    }

    return speed.clamp(50, 600);
  }

  /// Get cumulative score needed to reach a specific level
  /// Uses triangular progression: 100, 300, 600, 1000, 1500, 2100...
  /// Each level requires 100 more points than the previous level
  static int getTargetScoreForLevel(int lvl) {
    if (lvl <= 1) return 0;
    // Triangular formula: 50 * (lvl - 1) * lvl
    // Level 2: 100, Level 3: 300, Level 4: 600, Level 5: 1000...
    return 50 * (lvl - 1) * lvl;
  }

  /// Target score to reach the NEXT level
  int get targetScore => getTargetScoreForLevel(level + 1);

  /// Score at the START of current level
  int get levelStartScore => getTargetScoreForLevel(level);

  /// Points needed to complete current level (increases each level)
  /// Level 1: 100, Level 2: 200, Level 3: 300, Level 4: 400...
  int get pointsForCurrentLevel => targetScore - levelStartScore;

  /// Progress within current level (0.0 to 1.0)
  /// In a maze: the food eaten of its target. In Step mode: the moves left.
  double get levelProgress {
    if (maze != null) return (mazeEaten / maze!.target).clamp(0.0, 1.0);
    if (isStep) {
      return stepBudget <= 0 ? 0 : (movesLeft! / stepBudget).clamp(0.0, 1.0);
    }
    if (pointsForCurrentLevel <= 0) return 0.0;
    final pointsInLevel = score - levelStartScore;
    return (pointsInLevel / pointsForCurrentLevel).clamp(0.0, 1.0);
  }

  /// Points earned within current level
  int get pointsInCurrentLevel =>
      (score - levelStartScore).clamp(0, pointsForCurrentLevel);

  bool get shouldLevelUp => score >= targetScore;

  // Additional power-up effect getters (hasInvincibility is defined later in file)
  bool get hasSpeedBoost =>
      activePowerUps.any((p) => _grantsEffect(p, PowerUpType.speedBoost));

  bool get hasSlowMotion =>
      activePowerUps.any((p) => _grantsEffect(p, PowerUpType.slowMotion));

  bool get hasScoreMultiplier => activePowerUps
      .any((p) => _grantsEffect(p, PowerUpType.scoreMultiplier));

  bool get hasMagnet =>
      activePowerUps.any((p) => _grantsEffect(p, PowerUpType.magnet));

  // Premium-specific power-up effects
  bool get hasGhostMode => activePowerUps.any(
    (p) =>
        p is PremiumActivePowerUp &&
        p.premiumType == PremiumPowerUpType.ghostMode &&
        !p.isExpired,
  );

  bool get hasSizeReducer => activePowerUps.any(
    (p) =>
        p is PremiumActivePowerUp &&
        p.premiumType == PremiumPowerUpType.sizeReducer &&
        !p.isExpired,
  );

  bool get hasScoreShield => activePowerUps.any(
    (p) =>
        p is PremiumActivePowerUp &&
        p.premiumType == PremiumPowerUpType.scoreShield &&
        !p.isExpired,
  );

  bool get hasTimeWarp => activePowerUps.any(
    (p) =>
        p is PremiumActivePowerUp &&
        p.premiumType == PremiumPowerUpType.timeWarp &&
        !p.isExpired,
  );

  bool get hasMagneticFood => activePowerUps.any(
    (p) =>
        p is PremiumActivePowerUp &&
        p.premiumType == PremiumPowerUpType.magneticFood &&
        !p.isExpired,
  );

  bool get hasComboMultiplier => activePowerUps.any(
    (p) =>
        p is PremiumActivePowerUp &&
        p.premiumType == PremiumPowerUpType.comboMultiplier &&
        !p.isExpired,
  );

  /// Whether an active power-up grants the given basic effect right now.
  ///
  /// Premium actives are judged by their [PremiumPowerUpType.basicEffect] —
  /// NEVER by the inherited `type` field, which is a display-compat mapping
  /// that used to default every non-mega premium type to speedBoost and
  /// silently halve the tick (e.g. an active ghost mode doubled the snake's
  /// speed). Premium types with no basic analog grant nothing here; their
  /// effects have dedicated checks (e.g. [hasGhostMode], [hasScoreShield]).
  bool _grantsEffect(ActivePowerUp p, PowerUpType effect) {
    if (p.isExpired) return false;
    if (p is PremiumActivePowerUp) return p.premiumType.basicEffect == effect;
    return p.type == effect;
  }

  GameState copyWith({
    Snake? snake,
    Food? food,
    List<Food>? foods,
    PowerUp? powerUp,
    bool clearPowerUp = false,
    List<ActivePowerUp>? activePowerUps,
    int? score,
    int? highScore,
    GameStatus? status,
    CrashReason? crashReason,
    Position? crashPosition,
    Position? collisionBodyPart,
    bool? showCrashModal,
    int? level,
    int? boardWidth,
    int? boardHeight,
    DateTime? lastMoveTime,
    GameMode? gameMode,
    Difficulty? difficulty,
    int? startingSpeedMs,
    double? rampScale,
    int? currentCombo,
    int? maxCombo,
    double? comboMultiplier,
    int? comboIdleMs,
    int? livesRemaining,
    int? initialLives,
    DateTime? gameStartTime,
    DateTime? pausedAt,
    Set<Position>? visitedCells,
    bool? rewindReady,
    bool? speedPaysDouble,
    MazeLevel? maze,
    int? mazeEaten,
    int? movesLeft,
    int? stepBudget,
    int? stepEaten,
    bool clearPausedAt = false,
    bool clearFood = false,
  }) {
    return GameState(
      snake: snake ?? this.snake,
      // `food ?? this.food` can't express "set to null" — the explicit flag
      // does (same pattern as clearPowerUp / clearPausedAt). Without it,
      // clearFood() was silently a no-op.
      food: clearFood ? null : (food ?? this.food),
      foods: foods ?? this.foods,
      powerUp: clearPowerUp ? null : (powerUp ?? this.powerUp),
      activePowerUps: activePowerUps ?? this.activePowerUps,
      score: score ?? this.score,
      highScore: highScore ?? this.highScore,
      status: status ?? this.status,
      crashReason: crashReason ?? this.crashReason,
      crashPosition: crashPosition ?? this.crashPosition,
      collisionBodyPart: collisionBodyPart ?? this.collisionBodyPart,
      showCrashModal: showCrashModal ?? this.showCrashModal,
      level: level ?? this.level,
      boardWidth: boardWidth ?? this.boardWidth,
      boardHeight: boardHeight ?? this.boardHeight,
      lastMoveTime: lastMoveTime ?? this.lastMoveTime,
      gameMode: gameMode ?? this.gameMode,
      difficulty: difficulty ?? this.difficulty,
      startingSpeedMs: startingSpeedMs ?? this.startingSpeedMs,
      rampScale: rampScale ?? this.rampScale,
      currentCombo: currentCombo ?? this.currentCombo,
      maxCombo: maxCombo ?? this.maxCombo,
      comboMultiplier: comboMultiplier ?? this.comboMultiplier,
      comboIdleMs: comboIdleMs ?? this.comboIdleMs,
      livesRemaining: livesRemaining ?? this.livesRemaining,
      initialLives: initialLives ?? this.initialLives,
      gameStartTime: gameStartTime ?? this.gameStartTime,
      pausedAt: clearPausedAt ? null : (pausedAt ?? this.pausedAt),
      visitedCells: visitedCells ?? this.visitedCells,
      rewindReady: rewindReady ?? this.rewindReady,
      speedPaysDouble: speedPaysDouble ?? this.speedPaysDouble,
      maze: maze ?? this.maze,
      mazeEaten: mazeEaten ?? this.mazeEaten,
      movesLeft: movesLeft ?? this.movesLeft,
      stepBudget: stepBudget ?? this.stepBudget,
      stepEaten: stepEaten ?? this.stepEaten,
    );
  }

  bool get isStep => movesLeft != null;

  /// A maze or a Step run: no levels, no power-ups, and never a high score.
  bool get isOffRecord => maze != null || isStep;

  bool get mazeCleared => maze != null && mazeEaten >= maze!.target;

  /// One star per life left when the maze was cleared; 0 when it wasn't.
  int get mazeStars => mazeCleared ? livesRemaining : 0;

  /// Seconds remaining in TimeAttack mode (0 if not a timed mode). Uses
  /// pausedAt as the effective "now" so the chip freezes mid-pause.
  int get timeAttackSecondsRemaining {
    final limit = gameMode.timeLimit;
    if (limit == null || gameStartTime == null) return 0;
    final effectiveNow = pausedAt ?? DateTime.now();
    final elapsed = effectiveNow.difference(gameStartTime!);
    final remaining = limit - elapsed;
    return remaining.isNegative ? 0 : remaining.inSeconds;
  }

  GameState clearFood() {
    return copyWith(clearFood: true);
  }

  GameState clearPowerUp() {
    return copyWith(clearPowerUp: true);
  }

  GameState addActivePowerUp(ActivePowerUp activePowerUp) {
    return copyWith(activePowerUps: [...activePowerUps, activePowerUp]);
  }

  bool get hasInvincibility {
    return activePowerUps.any(
      (p) => _grantsEffect(p, PowerUpType.invincibility),
    );
  }

  int get scoreMultiplier {
    final hasMultiplier = activePowerUps.any(
      (p) => _grantsEffect(p, PowerUpType.scoreMultiplier),
    );
    // Speed Boost is the risky one, so it pays too. The two never stack:
    // 2x is the ceiling, on top of the combo.
    return hasMultiplier || (speedPaysDouble && hasSpeedBoost) ? 2 : 1;
  }
}
