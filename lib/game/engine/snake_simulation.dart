import 'dart:math';

import 'package:snake_classic/game/engine/tick_result.dart';
import 'package:snake_classic/game/race/race_food_order.dart';
import 'package:snake_classic/game/step/step_rules.dart';
import 'package:snake_classic/models/food.dart';
import 'package:snake_classic/models/game_state.dart' as model;
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/models/power_up.dart';
import 'package:snake_classic/models/snake.dart';
import 'package:snake_classic/utils/constants.dart';

/// Pure, framework-free Snake game mechanics.
///
/// This is the heart of the game extracted out of `GameCubit`: movement,
/// collision (wall / self / no-revisit), food expiry + regeneration,
/// multi-food handling, power-up expiry + collection, combo and level math.
/// It performs **no** side effects (no audio, haptics, analytics, coins, XP,
/// recording, or `emit`) — instead [step] returns the next [model.GameState]
/// plus a list of [TickEvent]s describing what happened, which the host
/// translates into side effects.
///
/// The only state the simulation owns is the per-run [visitedCells] set (for
/// PerfectGame mode) and the sticky [isPro] flag (which biases food / power-up
/// spawn rates). Everything else flows through the [model.GameState] passed to
/// [step].
class SnakeSimulation {
  /// Pro status snapshot, taken once per run at [reset]. Biases the special
  /// food rate and the in-game power-up spawn chance.
  bool isPro = false;

  /// Share of food spawns that are a golden apple / a diet berry. Set once
  /// per run from game tuning; 0 (the default here) keeps the original
  /// three foods only, which is what tests and modes without them get.
  double goldenAppleChance = 0;
  double dietBerryChance = 0;

  /// Race Your Best: the course's fixed food order. Null = random food.
  RaceFoodOrder? raceFood;

  /// A maze's walls, where food can't be placed. Empty on an open board.
  Set<Position> blockedCells = const {};

  /// Step mode: plain apples only. The others run out on the clock, and
  /// Step mode has none.
  bool plainFood = false;

  /// Whether Magnet and Rewind can spawn this run. Set once per run (off
  /// in tournaments, onboarding runs and PerfectGame); false keeps the
  /// original four power-ups only.
  bool newPowerUps = false;

  /// Debug hand tests only (`LB_POWERUP_TEST`): spawn Magnet and Rewind
  /// and nothing else.
  bool debugNewPowerUpsOnly = false;

  /// Debug hand tests only (`LB_POWERUP_CYCLE`): the certain spawns go
  /// through every power-up in turn.
  bool debugCyclePowerUps = false;
  int _debugCycle = 0;

  /// A Rewind was collected this run (held or spent). Only one per run.
  bool rewindTaken = false;

  /// The snake after each of the last [historyLength] ticks, newest last.
  /// Rewind restores one of these.
  final List<Snake> _history = [];
  static const historyLength = 16;

  /// How far back a Rewind goes.
  static const rewindMs = 2000;

  /// How far the Magnet reaches from the cell the head is about to enter
  /// (in cells, any direction including diagonals).
  static const magnetReach = 2;

  /// Every cell the snake's head has occupied this life. Only consulted in
  /// modes where `gameMode.enforcesNoRevisit` is true (PerfectGame). Reset on
  /// game start and on each Survival respawn (the rule is per-life).
  final Set<Position> visitedCells = {};

  /// Reset the per-run simulation state. Call on game start and on Survival
  /// respawn. [isPro] is sticky for the run. [newRun] false (a Survival
  /// respawn) keeps the once-per-run Rewind spent.
  void reset({
    required Iterable<Position> snakeBody,
    bool? isPro,
    bool newRun = true,
  }) {
    if (isPro != null) this.isPro = isPro;
    if (newRun) rewindTaken = false;
    _history.clear();
    visitedCells
      ..clear()
      ..addAll(snakeBody);
  }

  /// The snake from about [rewindMs] ago at a tick of [tickMs], or the
  /// oldest one kept if the run is younger than that. Null with no history.
  Snake? rewindTarget(int tickMs) {
    if (_history.isEmpty) return null;
    final ticksBack = (rewindMs / max(tickMs, 1)).round().clamp(
      1,
      historyLength - 1,
    );
    // The newest entry is where the snake is now.
    final index = max(0, _history.length - 1 - ticksBack);
    return _history[index].copy();
  }

  /// Forget the ticks a Rewind just undid, so a second crash can't reach
  /// past them.
  void trimHistoryTo(Snake snake) {
    _history
      ..clear()
      ..add(snake.copy());
  }

  /// Advance the game by one logical tick. Returns the next state and the
  /// events that occurred. On a fatal collision, [TickResult.crashed] is true,
  /// `nextState` is null, and the events contain a [CrashEvent] carrying the
  /// fatal snake; the host owns the crash flow.
  TickResult step(model.GameState previousState) {
    final events = <TickEvent>[];
    final snake = previousState.snake.copy();
    final isMultiFood = previousState.gameMode.hasMultipleFood;

    // Expired primary food → regenerate, avoiding the extras and the
    // on-board power-up (same non-overlap contract as the eaten-food path;
    // this path used to avoid only the snake, so a regenerated food could
    // land on top of another pickup).
    var currentFood = previousState.food;
    if (currentFood?.isExpired == true) {
      currentFood = generateNonOverlappingFood(
        previousState.boardWidth,
        previousState.boardHeight,
        snake,
        existing: previousState.foods,
        powerUpPosition: previousState.powerUp?.position,
      );
    }

    // MultiFood: refresh any expired extras so the board keeps its target
    // count of simultaneously-visible foods.
    var extraFoods = List<Food>.from(previousState.foods);
    if (isMultiFood) {
      for (var i = 0; i < extraFoods.length; i++) {
        if (extraFoods[i].isExpired) {
          extraFoods[i] = generateNonOverlappingFood(
            previousState.boardWidth,
            previousState.boardHeight,
            snake,
            existing: [
              ?currentFood,
              ...extraFoods.where((f) => f != extraFoods[i]),
            ],
            powerUpPosition: previousState.powerUp?.position,
          );
        }
      }
    }

    // Expired on-board power-up.
    var currentPowerUp = previousState.powerUp;
    var shouldClearPowerUp = false;
    if (currentPowerUp?.isExpired == true) {
      currentPowerUp = null;
      shouldClearPowerUp = true;
    }

    // Detect collisions before moving.
    final nextHeadPosition = snake.head.move(snake.currentDirection);

    // Magnet: the nearest food within [magnetReach] of the cell the head is
    // about to enter jumps into it, so this move eats it. Only onto a free
    // in-bounds cell; a fatal move stays fatal.
    Position? pulledFrom;
    if (previousState.hasMagnet &&
        nextHeadPosition.isWithinBounds(
          previousState.boardWidth,
          previousState.boardHeight,
        ) &&
        !snake.occupiesPosition(nextHeadPosition) &&
        currentFood?.position != nextHeadPosition &&
        !extraFoods.any((f) => f.position == nextHeadPosition)) {
      int distance(Food f) => max(
        (f.position.x - nextHeadPosition.x).abs(),
        (f.position.y - nextHeadPosition.y).abs(),
      );
      var bestIndex = -2; // -1 = primary food, >= 0 = an extra
      var bestDistance = magnetReach + 1;
      if (currentFood != null && distance(currentFood) < bestDistance) {
        bestIndex = -1;
        bestDistance = distance(currentFood);
      }
      for (var i = 0; i < extraFoods.length; i++) {
        if (distance(extraFoods[i]) < bestDistance) {
          bestIndex = i;
          bestDistance = distance(extraFoods[i]);
        }
      }
      if (bestIndex == -1) {
        pulledFrom = currentFood!.position;
        currentFood = _movedFood(currentFood, nextHeadPosition);
      } else if (bestIndex >= 0) {
        pulledFrom = extraFoods[bestIndex].position;
        extraFoods[bestIndex] =
            _movedFood(extraFoods[bestIndex], nextHeadPosition);
      }
    }
    final willEatPrimaryFood =
        currentFood != null && nextHeadPosition == currentFood.position;
    int eatenExtraIndex = -1;
    if (!willEatPrimaryFood && isMultiFood) {
      for (var i = 0; i < extraFoods.length; i++) {
        if (extraFoods[i].position == nextHeadPosition) {
          eatenExtraIndex = i;
          break;
        }
      }
    }
    final willEatFood = willEatPrimaryFood || eatenExtraIndex >= 0;
    // A diet berry is eaten like any food but doesn't grow the snake: the
    // move drops the tail as usual, then the berry takes more below.
    final eatingBerry = willEatFood &&
        (willEatPrimaryFood ? currentFood : extraFoods[eatenExtraIndex])
                .type ==
            FoodType.dietBerry;

    // Power-up collision: check both current and next head position so we
    // don't miss collection if the snake spawned on / passed through it.
    final willCollectPowerUp = currentPowerUp != null &&
        (nextHeadPosition == currentPowerUp.position ||
            snake.head == currentPowerUp.position);

    // Immunity (invincibility / post-revive grace / ghost mode) bypasses the
    // walls. Bypassing is only safe if the snake stays on the board, so while
    // immune we wrap it to the opposite edge (same as no-wall modes).
    final hasImmunity =
        previousState.hasInvincibility || previousState.hasGhostMode;

    snake.move(
      ateFood: willEatFood && !eatingBerry,
      boardWidth: previousState.boardWidth,
      boardHeight: previousState.boardHeight,
      wrapAround: !previousState.gameMode.hasWalls || hasImmunity,
    );

    final wallCollision = !hasImmunity &&
        previousState.gameMode.hasWalls &&
        (snake.checkWallCollision(
              previousState.boardWidth,
              previousState.boardHeight,
            ) ||
            (previousState.maze?.walls.contains(snake.head) ?? false));
    final selfCollision = !hasImmunity && snake.checkSelfCollision();

    if (wallCollision || selfCollision) {
      final reason = wallCollision
          ? model.CrashReason.wallCollision
          : model.CrashReason.selfCollision;
      final collisionBodyPart =
          selfCollision ? snake.getSelfCollisionBodyPart() : null;
      return TickResult(
        nextState: null,
        crashed: true,
        events: [
          CrashEvent(
            reason: reason,
            position: snake.head,
            collisionBodyPart: collisionBodyPart,
            fatalSnake: snake,
          ),
        ],
      );
    }

    // PerfectGame: head re-entering a previously-visited cell is fatal. The
    // self-collision branch above already catches landing on the live body, so
    // any revisit reaching here is a true trail-cross.
    if (previousState.gameMode.enforcesNoRevisit &&
        !hasImmunity &&
        visitedCells.contains(snake.head)) {
      return TickResult(
        nextState: null,
        crashed: true,
        events: [
          CrashEvent(
            reason: model.CrashReason.selfCollision,
            position: snake.head,
            fatalSnake: snake,
          ),
        ],
      );
    }
    visitedCells.add(snake.head);

    // Food consumption → score / combo / level.
    var newScore = previousState.score;
    var newLevel = previousState.level;
    var newCombo = previousState.currentCombo;
    var newMaxCombo = previousState.maxCombo;
    var newComboMultiplier = previousState.comboMultiplier;
    var newComboIdleMs = previousState.comboIdleMs;

    if (willEatFood) {
      final eatenFood =
          willEatPrimaryFood ? currentFood : extraFoods[eatenExtraIndex];

      newComboIdleMs = 0;
      // A streak against the clock means nothing in Step mode.
      if (!previousState.isStep) {
        newCombo++;
        newMaxCombo = max(newMaxCombo, newCombo);
        newComboMultiplier = model.GameState.calculateComboMultiplier(newCombo);
      }
      final comboTierIncreased =
          newComboMultiplier > previousState.comboMultiplier;

      // Diet berry: shed up to [Food.dietBerryShrink] tail segments, never
      // going below [Food.minSnakeLength]. After the collision checks, so
      // a berry can't save a move that was already fatal.
      var shrunkBy = 0;
      if (eatingBerry) {
        while (shrunkBy < Food.dietBerryShrink &&
            snake.body.length > Food.minSnakeLength) {
          snake.body.removeLast();
          shrunkBy++;
        }
      }

      final basePoints = eatenFood.type.points;
      final comboBonus = (basePoints * newComboMultiplier).round();
      final multipliedPoints = comboBonus * previousState.scoreMultiplier;
      newScore += multipliedPoints;

      // Level up (unlimited levels). Loop so a high-combo bite can cross
      // multiple thresholds in one tick.
      final previousLevel = newLevel;
      // A maze has no levels: its meter counts food instead. Step mode's
      // counts moves.
      while (!previousState.isOffRecord &&
          newScore >= model.GameState.getTargetScoreForLevel(newLevel + 1)) {
        newLevel++;
      }

      events.add(FoodEatenEvent(
        food: eatenFood,
        basePoints: basePoints,
        awardedPoints: multipliedPoints,
        newCombo: newCombo,
        newMultiplier: newComboMultiplier,
        comboTierIncreased: comboTierIncreased,
        shrunkBy: shrunkBy,
        pulledFrom: pulledFrom,
      ));
      if (newLevel > previousLevel) {
        events.add(LeveledUpEvent(fromLevel: previousLevel, toLevel: newLevel));
      }

      // Regenerate only the eaten slot, preserving the other visible foods.
      if (willEatPrimaryFood) {
        currentFood = generateNonOverlappingFood(
          previousState.boardWidth,
          previousState.boardHeight,
          snake,
          existing: extraFoods,
          powerUpPosition: currentPowerUp?.position,
        );
      } else {
        extraFoods[eatenExtraIndex] = generateNonOverlappingFood(
          previousState.boardWidth,
          previousState.boardHeight,
          snake,
          existing: [
            ?currentFood,
            ...extraFoods.where((f) => f != extraFoods[eatenExtraIndex]),
          ],
          powerUpPosition: currentPowerUp?.position,
        );
      }
    } else if (newCombo > 0 && previousState.gameMode != GameMode.zen) {
      // Combo decay: the streak breaks after comboDecayMs of accumulated
      // GAME-time without a bite (each tick contributes its own duration,
      // so pause never advances the clock and speed power-ups count the
      // time the player actually experienced). Zen mode is exempt — its
      // whole identity is no pressure. Without decay the "combo" was a
      // monotonic food counter: once 20 foods were eaten the 3x
      // multiplier was permanent, which is a multiplier, not a streak.
      newComboIdleMs += previousState.gameSpeed;
      if (newComboIdleMs >= GameConstants.comboDecayMs) {
        events.add(ComboBrokenEvent(previousCombo: newCombo));
        newCombo = 0;
        newComboMultiplier = 1.0;
        newComboIdleMs = 0;
      }
    }

    // Drop expired active power-ups. (Inline filter instead of
    // removeExpiredPowerUps() which allocates a throwaway GameState.)
    var activePowerUps =
        previousState.activePowerUps.where((p) => !p.isExpired).toList();

    var rewindReady = previousState.rewindReady;
    if (willCollectPowerUp) {
      if (currentPowerUp.type == PowerUpType.rewind) {
        // Held, not timed: spent by the host on the next crash.
        rewindReady = true;
        rewindTaken = true;
      } else {
        activePowerUps = [
          ...activePowerUps,
          ActivePowerUp(type: currentPowerUp.type),
        ];
      }
      events.add(PowerUpCollectedEvent(currentPowerUp));
      currentPowerUp = null;
      shouldClearPowerUp = true;
    }

    // PerfectGame: snapshot visited cells into state for the painter; empty
    // out of mode so the painter early-outs at zero cost.
    final visitedSnapshot = previousState.gameMode.enforcesNoRevisit
        ? Set<Position>.of(visitedCells)
        : const <Position>{};

    final maze = previousState.maze;
    final mazeEaten = maze != null && willEatFood
        ? previousState.mazeEaten + 1
        : previousState.mazeEaten;

    final stepEaten = previousState.stepEaten + (willEatFood ? 1 : 0);
    int? movesLeft;
    var stepBudget = previousState.stepBudget;
    if (previousState.movesLeft case final left?) {
      if (willEatFood) {
        stepBudget = StepRules.movesFor(
          snake,
          currentFood!.position,
          eaten: stepEaten,
          width: previousState.boardWidth,
          height: previousState.boardHeight,
        );
        movesLeft = stepBudget;
      } else {
        movesLeft = left - 1;
      }
    }

    final nextState = previousState.copyWith(
      snake: snake,
      food: currentFood,
      // The last bite of a maze leaves the board empty.
      clearFood: maze != null && mazeEaten >= maze.target,
      mazeEaten: mazeEaten,
      movesLeft: movesLeft,
      stepBudget: stepBudget,
      stepEaten: previousState.isStep ? stepEaten : null,
      foods: extraFoods,
      powerUp: currentPowerUp,
      clearPowerUp: shouldClearPowerUp,
      score: newScore,
      level: newLevel,
      currentCombo: newCombo,
      maxCombo: newMaxCombo,
      comboMultiplier: newComboMultiplier,
      comboIdleMs: newComboIdleMs,
      activePowerUps: activePowerUps,
      lastMoveTime: DateTime.now(),
      visitedCells: visitedSnapshot,
      rewindReady: rewindReady,
    );

    _history.add(snake.copy());
    if (_history.length > historyLength) _history.removeAt(0);

    return TickResult(nextState: nextState, events: events);
  }

  static Food _movedFood(Food food, Position to) =>
      Food(position: to, type: food.type, createdAt: food.createdAt);

  /// The power-ups that may spawn right now.
  Set<PowerUpType> spawnableTypes(model.GameState current) {
    if (!newPowerUps) return PowerUpType.classicTypes;
    return {
      if (!debugNewPowerUpsOnly) ...PowerUpType.classicTypes,
      PowerUpType.magnet,
      if (!rewindTaken && !current.rewindReady) PowerUpType.rewind,
    };
  }

  Food _newFood(int boardWidth, int boardHeight, Snake snake) => plainFood
      ? Food(
          position: Food.generateRandomPosition(
            boardWidth,
            boardHeight,
            snake,
            blocked: blockedCells,
          ),
        )
      : Food.generateRandom(
          boardWidth,
          boardHeight,
          snake,
          isPremium: isPro,
          goldenAppleChance: goldenAppleChance,
          dietBerryChance: dietBerryChance,
          blocked: blockedCells,
        );

  /// Generate the initial food (and MultiFood extras) for a fresh snake. Used
  /// by game start and Survival respawn.
  ({Food primary, List<Food> extras}) generateInitialFoods(
    int boardWidth,
    int boardHeight,
    Snake snake,
    GameMode mode,
  ) {
    final course = raceFood;
    if (course != null) {
      return (
        primary: course.next(boardWidth, boardHeight, snake),
        extras: const [],
      );
    }
    final primary = _newFood(boardWidth, boardHeight, snake);
    final extras = <Food>[];
    if (mode.hasMultipleFood) {
      for (var i = 0; i < 2; i++) {
        extras.add(generateNonOverlappingFood(
          boardWidth,
          boardHeight,
          snake,
          existing: [primary, ...extras],
        ));
      }
    }
    return (primary: primary, extras: extras);
  }

  /// Generate a Food whose position doesn't overlap the snake, any already
  /// placed foods, or the active power-up. Bounded retry then unguarded
  /// fallback so the tick can never deadlock.
  Food generateNonOverlappingFood(
    int boardWidth,
    int boardHeight,
    Snake snake, {
    Iterable<Food> existing = const [],
    Position? powerUpPosition,
  }) {
    // Classic without power-ups: nothing but the snake to avoid.
    final course = raceFood;
    if (course != null) return course.next(boardWidth, boardHeight, snake);
    final taken = <Position>{
      ...existing.map((f) => f.position),
      ?powerUpPosition,
    };
    for (var attempt = 0; attempt < 32; attempt++) {
      final candidate = _newFood(boardWidth, boardHeight, snake);
      if (!taken.contains(candidate.position)) {
        return candidate;
      }
    }
    return _newFood(boardWidth, boardHeight, snake);
  }

  /// Roll the in-game power-up spawn. Returns a new on-board power-up to place,
  /// or null if the roll failed or generation couldn't find a free cell. The
  /// caller is responsible for only calling this when no power-up is present.
  PowerUp? trySpawnPowerUp(model.GameState current) {
    final random = Random();
    final baseChance = current.gameMode.powerUpSpawnChanceOverride ?? 0.5;
    // Pro perk: 30% more spawns, capped at 0.95 so an already-high override
    // doesn't become a guarantee.
    final spawnChance = isPro ? min(0.95, baseChance * 1.3) : baseChance;
    if (random.nextDouble() >= spawnChance) return null;
    return spawnPowerUp(current);
  }

  /// A power-up for certain (the run's first one, a level-up gift).
  /// [gentle] leaves out Speed Boost, for a player still learning to steer.
  PowerUp? spawnPowerUp(model.GameState current, {bool gentle = false}) {
    final cycled = debugCyclePowerUps
        ? PowerUpType.values[_debugCycle++ % PowerUpType.values.length]
        : null;
    return PowerUp.generateRandom(
      current.boardWidth,
      current.boardHeight,
      current.snake,
      foodPosition: current.food?.position,
      foodPositions: current.foods.map((f) => f.position),
      types: {
        if (cycled != null) cycled else
        for (final t in spawnableTypes(current))
          if (!gentle || t != PowerUpType.speedBoost) t,
      },
    );
  }
}
