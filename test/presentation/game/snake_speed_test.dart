import 'dart:io';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/game/session/saved_run.dart';
import 'package:snake_classic/models/food.dart';
import 'package:snake_classic/models/game_state.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/models/power_up.dart';
import 'package:snake_classic/models/snake.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/utils/direction.dart';

import 'game_cubit_harness.dart';

/// How fast the snake really moves: the time between two squares in the
/// running game loop, not only what the formula says.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    SavedRunStore.instance = SavedRunStore.createForTest();
    await SavedRunStore.instance.initialize();
  });

  Snake snakeOf(int length) => Snake.fromPositions([
    for (var i = 0; i < length; i++) Position(5 - i, 5),
  ], Direction.right);

  GameState board({
    int level = 1,
    int length = 3,
    GameMode mode = GameMode.classic,
    Difficulty difficulty = Difficulty.normal,
    List<PowerUpType> powerUps = const [],
  }) => GameState.initial().copyWith(
    status: GameStatus.playing,
    level: level,
    score: GameState.getTargetScoreForLevel(level),
    snake: snakeOf(length),
    gameMode: mode,
    difficulty: difficulty,
    boardWidth: 40,
    boardHeight: 40,
    food: Food(position: const Position(0, 39), type: FoodType.normal),
    activePowerUps: [for (final t in powerUps) ActivePowerUp(type: t)],
  );

  /// Milliseconds between two squares, measured on a running game.
  int measured(GameState start) => fakeAsync((async) {
    final game = testGameCubit()..startGame();
    // The "get ready" slow start runs on the real clock.
    sleep(const Duration(milliseconds: 520));
    // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
    game.emit(game.state.copyWith(gameState: start));
    final steps = <int>[];
    var head = start.snake.head;
    for (var ms = 0; ms < 6000 && steps.length < 5; ms++) {
      async.elapse(const Duration(milliseconds: 1));
      final now = game.state.gameState!.snake.head;
      if (now != head) {
        expect(
          (now.x - head.x).abs() + (now.y - head.y).abs(),
          1,
          reason: 'one square a move',
        );
        steps.add(ms);
        head = now;
        expect(game.state.tickDurationMs, isNotNull);
      }
    }
    // The first gap may still be the old pace.
    final gaps = [
      for (var i = 2; i < steps.length; i++) steps[i] - steps[i - 1],
    ];
    expect(gaps.toSet(), hasLength(1), reason: 'an even pace: $gaps');
    expect(
      game.state.tickDurationMs,
      gaps.first,
      reason: 'drawn at the pace it moves',
    );
    game.resetGame();
    async.flushTimers();
    return gaps.first;
  });

  test('the running game moves at the pace of its level and power-ups', () {
    for (final (start, ms) in [
      (board(), 300),
      (board(level: 2), 290),
      (board(level: 5), 260),
      (board(level: 10), 210),
      (board(level: 5, mode: GameMode.speedChallenge), 240),
      (board(powerUps: [PowerUpType.speedBoost]), 150),
      (board(powerUps: [PowerUpType.slowMotion]), 450),
      (board(powerUps: [PowerUpType.speedBoost, PowerUpType.slowMotion]), 225),
    ]) {
      expect(start.gameSpeed, ms);
      expect(measured(start), ms, reason: 'level ${start.level}');
    }
  });

  test('every level and every segment is as fast or faster, never slower', () {
    for (final mode in GameMode.values) {
      for (final difficulty in Difficulty.values) {
        var last = 1 << 30;
        for (var level = 1; level <= 40; level++) {
          final now = board(
            level: level,
            mode: mode,
            difficulty: difficulty,
          ).gameSpeed;
          expect(now, lessThanOrEqualTo(last), reason: '$mode L$level');
          last = now;
        }
        last = 1 << 30;
        for (var length = 3; length <= 120; length++) {
          final now = board(
            length: length,
            mode: mode,
            difficulty: difficulty,
          ).gameSpeed;
          expect(now, lessThanOrEqualTo(last), reason: '$mode length $length');
          last = now;
        }
      }
    }
  });

  test('slow is always slower and fast is always faster, in reach', () {
    for (final difficulty in Difficulty.values) {
      for (var level = 1; level <= 10; level++) {
        for (final length in [3, 10, 25, 60]) {
          GameState at(List<PowerUpType> p) => board(
            level: level,
            length: length,
            difficulty: difficulty,
            powerUps: p,
          );
          final plain = at(const []).gameSpeed;
          final why = '$difficulty level $level length $length';
          expect(
            at([PowerUpType.slowMotion]).gameSpeed,
            (plain * 1.5).round(),
            reason: why,
          );
          expect(
            at([PowerUpType.speedBoost]).gameSpeed,
            lessThan(plain),
            reason: why,
          );
        }
      }
    }
  });

  test('other power-ups leave the pace alone, and an expired one is gone', () {
    for (final type in PowerUpType.values) {
      if (type == PowerUpType.speedBoost || type == PowerUpType.slowMotion) {
        continue;
      }
      expect(board(powerUps: [type]).gameSpeed, 300, reason: '$type');
    }
    final over = board().copyWith(
      activePowerUps: [
        ActivePowerUp(type: PowerUpType.slowMotion, duration: Duration.zero),
      ],
    );
    sleep(const Duration(milliseconds: 5));
    expect(over.gameSpeed, 300);
  });
}
