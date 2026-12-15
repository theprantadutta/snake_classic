import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/game/engine/snake_simulation.dart';
import 'package:snake_classic/game/engine/tick_result.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/models/power_up.dart';
import 'package:snake_classic/services/tuning/game_tuning.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/utils/direction.dart';

import 'sim_test_utils.dart';

/// Magnet and Rewind (Dec 2026 power-up track).
void main() {
  group('PowerUpType', () {
    test('new types are appended, so stored names and indices stay put', () {
      expect(PowerUpType.values.map((t) => t.name).toList(), [
        'Speed Boost',
        'Invincibility',
        'Score Multiplier',
        'Slow Motion',
        'Magnet',
        'Rewind',
      ]);
      expect(PowerUpType.classicTypes, {
        PowerUpType.speedBoost,
        PowerUpType.invincibility,
        PowerUpType.scoreMultiplier,
        PowerUpType.slowMotion,
      });
      expect(PowerUpType.magnet.spriteAsset, endsWith('powerup_magnet.png'));
      expect(PowerUpType.rewind.spriteAsset, endsWith('powerup_rewind.png'));
    });

    test('generateRandom spawns the classic four unless told otherwise', () {
      final snake = makeSnake();
      final rng = Random(3);
      final seen = <PowerUpType>{};
      for (var i = 0; i < 2000; i++) {
        seen.add(PowerUp.generateRandom(20, 20, snake, random: rng)!.type);
      }
      expect(seen, PowerUpType.classicTypes);

      final withNew = <PowerUpType>{};
      for (var i = 0; i < 2000; i++) {
        withNew.add(PowerUp.generateRandom(20, 20, snake,
                types: PowerUpType.values.toSet(), random: rng)!
            .type);
      }
      expect(withNew, PowerUpType.values.toSet());
    });
  });

  group('spawnable types', () {
    test('off (the default): the classic four only', () {
      final sim = SnakeSimulation();
      expect(sim.spawnableTypes(makeState(snake: makeSnake())),
          PowerUpType.classicTypes);
    });

    test('on: magnet always, rewind until one is taken this run', () {
      final sim = SnakeSimulation()..newPowerUps = true;
      final state = makeState(snake: makeSnake());
      expect(sim.spawnableTypes(state),
          {...PowerUpType.classicTypes, PowerUpType.magnet, PowerUpType.rewind});
      expect(sim.spawnableTypes(state.copyWith(rewindReady: true)),
          isNot(contains(PowerUpType.rewind)));
      sim.rewindTaken = true;
      expect(sim.spawnableTypes(state), isNot(contains(PowerUpType.rewind)));
      // A new run gives it back; a Survival respawn doesn't.
      sim.reset(snakeBody: makeSnake().body, newRun: false);
      expect(sim.rewindTaken, isTrue);
      sim.reset(snakeBody: makeSnake().body);
      expect(sim.rewindTaken, isFalse);
    });
  });

  group('magnet', () {
    ActivePowerUp magnet() => ActivePowerUp(type: PowerUpType.magnet);

    test('pulls food two cells away into the cell the head enters', () {
      final sim = SnakeSimulation();
      // Head (5,5) moving right enters (6,5); food at (7,7) is 2 away.
      final state = makeState(
        snake: makeSnake(head: const Position(5, 5), length: 4),
        food: foodAt(const Position(7, 7)),
        activePowerUps: [magnet()],
      );
      final result = sim.step(state);
      final event = result.events.whereType<FoodEatenEvent>().single;
      expect(event.pulledFrom, const Position(7, 7));
      expect(result.nextState!.snake.head, const Position(6, 5));
      expect(result.nextState!.snake.length, 5);
      expect(result.nextState!.score, 10);
    });

    test('leaves food three cells away alone', () {
      final sim = SnakeSimulation();
      final state = makeState(
        snake: makeSnake(head: const Position(5, 5), length: 4),
        food: foodAt(const Position(9, 5)),
        activePowerUps: [magnet()],
      );
      final result = sim.step(state);
      expect(result.events.whereType<FoodEatenEvent>(), isEmpty);
      expect(result.nextState!.food!.position, const Position(9, 5));
    });

    test('does nothing without the power-up', () {
      final sim = SnakeSimulation();
      final state = makeState(
        snake: makeSnake(head: const Position(5, 5), length: 4),
        food: foodAt(const Position(7, 6)),
      );
      expect(sim.step(state).events.whereType<FoodEatenEvent>(), isEmpty);
    });

    test('never pulls into a wall: a fatal move stays fatal', () {
      final sim = SnakeSimulation();
      final state = makeState(
        snake: makeSnake(head: const Position(19, 5), length: 4),
        food: foodAt(const Position(18, 7)),
        activePowerUps: [magnet()],
      );
      final result = sim.step(state);
      expect(result.crashed, isTrue);
    });

    test('picks the nearest of several foods', () {
      final sim = SnakeSimulation();
      final state = makeState(
        snake: makeSnake(head: const Position(5, 5), length: 4),
        food: foodAt(const Position(8, 5)), // 2 away
        foods: [foodAt(const Position(7, 5))], // 1 away
        gameMode: GameMode.multiFood,
        activePowerUps: [magnet()],
      );
      final event =
          sim.step(state).events.whereType<FoodEatenEvent>().single;
      expect(event.pulledFrom, const Position(7, 5));
    });
  });

  group('rewind', () {
    test('collecting it is held, not timed', () {
      final sim = SnakeSimulation();
      final state = makeState(
        snake: makeSnake(head: const Position(5, 5)),
        powerUp: PowerUp(
            position: const Position(6, 5), type: PowerUpType.rewind),
      );
      final next = sim.step(state).nextState!;
      expect(next.rewindReady, isTrue);
      expect(next.activePowerUps, isEmpty);
      expect(sim.rewindTaken, isTrue);
    });

    test('goes back about two seconds of ticks', () {
      final sim = SnakeSimulation();
      var state = makeState(
        snake: makeSnake(head: const Position(2, 5), length: 3),
      );
      sim.reset(snakeBody: state.snake.body);
      expect(sim.rewindTarget(250), isNull);
      for (var i = 0; i < 12; i++) {
        state = sim.step(state).nextState!;
      }
      // Head is at (14,5). 2000 ms at 250 ms a tick = 8 ticks back.
      expect(state.snake.head, const Position(14, 5));
      final back = sim.rewindTarget(250)!;
      expect(back.head, const Position(6, 5));
      expect(back.currentDirection, Direction.right);
      expect(back.length, 3);
    });

    test('a young run goes back to the oldest tick kept', () {
      final sim = SnakeSimulation();
      var state = makeState(snake: makeSnake(head: const Position(2, 5)));
      sim.reset(snakeBody: state.snake.body);
      for (var i = 0; i < 3; i++) {
        state = sim.step(state).nextState!;
      }
      expect(sim.rewindTarget(100)!.head, const Position(3, 5));
    });

    test('after a rewind the undone ticks are gone', () {
      final sim = SnakeSimulation();
      var state = makeState(snake: makeSnake(head: const Position(2, 5)));
      sim.reset(snakeBody: state.snake.body);
      for (var i = 0; i < 10; i++) {
        state = sim.step(state).nextState!;
      }
      final back = sim.rewindTarget(250)!;
      sim.trimHistoryTo(back);
      expect(sim.rewindTarget(250)!.head, back.head);
    });
  });

  group('tuning', () {
    test('on by default, off from the server', () {
      expect(GameTuning.defaults.newPowerUpsEnabled, isTrue);
      expect(GameTuning.knownKeys, contains('new_power_ups_enabled'));
      final off = GameTuning.fromValues({'new_power_ups_enabled': false});
      expect(off.newPowerUpsEnabled, isFalse);
      expect(off == GameTuning.defaults, isFalse);
      expect(
          GameTuning.fromValues({'new_power_ups_enabled': 'no'})
              .newPowerUpsEnabled,
          isTrue);
    });
  });
}
