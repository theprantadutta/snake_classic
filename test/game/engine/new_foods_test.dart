import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/game/engine/snake_simulation.dart';
import 'package:snake_classic/game/engine/tick_result.dart';
import 'package:snake_classic/models/food.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/services/tuning/game_tuning.dart';

import 'sim_test_utils.dart';

/// Golden apple and diet berry (Dec 2026 food track).
void main() {
  group('FoodType', () {
    test('new types are appended, so stored names and indices stay put', () {
      expect(FoodType.values.map((t) => t.name).toList(), [
        'normal',
        'bonus',
        'special',
        'goldenApple',
        'dietBerry',
      ]);
      expect(FoodType.classicTypes,
          {FoodType.normal, FoodType.bonus, FoodType.special});
    });

    test('points and sprites', () {
      expect(FoodType.goldenApple.points, 100);
      expect(FoodType.dietBerry.points, 5);
      expect(FoodType.goldenApple.spriteAsset, endsWith('food_golden_apple.png'));
      expect(FoodType.dietBerry.spriteAsset, endsWith('food_diet_berry.png'));
    });

    test('golden apple and berry expire on their own clocks', () {
      final now = DateTime.now();
      Food aged(FoodType t, int ms) => Food(
          position: const Position(1, 1),
          type: t,
          createdAt: now.subtract(Duration(milliseconds: ms)));
      expect(aged(FoodType.goldenApple, Food.goldenAppleLifetimeMs - 500).isExpired, isFalse);
      expect(aged(FoodType.goldenApple, Food.goldenAppleLifetimeMs + 500).isExpired, isTrue);
      expect(aged(FoodType.dietBerry, Food.dietBerryLifetimeMs - 500).isExpired, isFalse);
      expect(aged(FoodType.dietBerry, Food.dietBerryLifetimeMs + 500).isExpired, isTrue);
    });
  });

  group('spawning', () {
    final long = makeSnake(head: const Position(10, 10), length: 8);
    final short = makeSnake(head: const Position(10, 10), length: 3);

    Map<FoodType, int> sample(
      int n, {
      required double golden,
      required double berry,
      bool longSnake = true,
    }) {
      final rng = Random(7);
      final counts = <FoodType, int>{};
      for (var i = 0; i < n; i++) {
        final f = Food.generateRandom(20, 20, longSnake ? long : short,
            goldenAppleChance: golden, dietBerryChance: berry, random: rng);
        counts[f.type] = (counts[f.type] ?? 0) + 1;
      }
      return counts;
    }

    test('off (the default) spawns only the original three', () {
      final counts = sample(4000, golden: 0, berry: 0);
      expect(counts.keys.toSet().difference(FoodType.classicTypes), isEmpty);
    });

    test('rates land near the tuned values', () {
      final counts = sample(20000, golden: 0.025, berry: 0.05);
      expect(counts[FoodType.goldenApple]! / 20000, closeTo(0.025, 0.006));
      expect(counts[FoodType.dietBerry]! / 20000, closeTo(0.05, 0.008));
    });

    test('no diet berry while the snake is too short to shrink', () {
      final counts = sample(2000, golden: 0, berry: 0.5, longSnake: false);
      expect(counts[FoodType.dietBerry], isNull);
    });

    test('the simulation passes its rates to every spawn', () {
      final sim = SnakeSimulation()
        ..goldenAppleChance = 1
        ..dietBerryChance = 0;
      final f = sim.generateNonOverlappingFood(20, 20, long);
      expect(f.type, FoodType.goldenApple);
      final initial = sim.generateInitialFoods(20, 20, long, makeState(snake: long).gameMode);
      expect(initial.primary.type, FoodType.goldenApple);
    });
  });

  group('eating', () {
    test('golden apple scores 100 and grows the snake by one', () {
      final sim = SnakeSimulation();
      final state = makeState(
        snake: makeSnake(head: const Position(5, 5), length: 4),
        food: foodAt(const Position(6, 5), type: FoodType.goldenApple),
      );
      final result = sim.step(state);
      final event = result.events.whereType<FoodEatenEvent>().single;
      expect(event.basePoints, 100);
      expect(result.nextState!.score, 100);
      expect(result.nextState!.snake.length, 5);
      expect(event.shrunkBy, 0);
    });

    test('diet berry takes 3 segments off and scores 5', () {
      final sim = SnakeSimulation();
      final state = makeState(
        snake: makeSnake(head: const Position(10, 5), length: 8),
        food: foodAt(const Position(11, 5), type: FoodType.dietBerry),
      );
      final result = sim.step(state);
      final event = result.events.whereType<FoodEatenEvent>().single;
      final snake = result.nextState!.snake;
      expect(snake.length, 5);
      expect(snake.head, const Position(11, 5));
      expect(event.shrunkBy, 3);
      expect(result.nextState!.score, 5);
      // It still counts as a bite for the combo.
      expect(result.nextState!.currentCombo, 1);
    });

    test('diet berry never takes the snake below 3', () {
      final sim = SnakeSimulation();
      final state = makeState(
        snake: makeSnake(head: const Position(10, 5), length: 4),
        food: foodAt(const Position(11, 5), type: FoodType.dietBerry),
      );
      final result = sim.step(state);
      expect(result.nextState!.snake.length, 3);
      expect(result.events.whereType<FoodEatenEvent>().single.shrunkBy, 1);
    });

    test('a berry at length 3 keeps the snake at 3', () {
      final sim = SnakeSimulation();
      final state = makeState(
        snake: makeSnake(head: const Position(10, 5), length: 3),
        food: foodAt(const Position(11, 5), type: FoodType.dietBerry),
      );
      final result = sim.step(state);
      expect(result.nextState!.snake.length, 3);
      expect(result.events.whereType<FoodEatenEvent>().single.shrunkBy, 0);
    });
  });

  group('tuning', () {
    test('defaults are the shipped rates', () {
      expect(GameTuning.defaults.goldenAppleChance, 0.025);
      expect(GameTuning.defaults.dietBerryChance, 0.05);
      expect(GameTuning.knownKeys,
          containsAll(['golden_apple_chance', 'diet_berry_chance']));
    });

    test('values are clamped and 0 turns a food off', () {
      final t = GameTuning.fromValues({
        'golden_apple_chance': 0.9,
        'diet_berry_chance': 0,
      });
      expect(t.goldenAppleChance, GameTuning.maxGoldenAppleChance);
      expect(t.dietBerryChance, 0);
      expect(
          GameTuning.fromValues({'golden_apple_chance': 'lots'}).goldenAppleChance,
          GameTuning.defaults.goldenAppleChance);
      expect(t == GameTuning.fromValues({'golden_apple_chance': 0.9, 'diet_berry_chance': 0}), isTrue);
    });
  });
}
