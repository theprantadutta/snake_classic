import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/game/session/saved_run.dart';
import 'package:snake_classic/game/step/step_rules.dart';
import 'package:snake_classic/models/food.dart';
import 'package:snake_classic/models/input_result.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/presentation/bloc/game/game_cubit.dart';
import 'package:snake_classic/utils/direction.dart';

import 'game_cubit_harness.dart';

/// Step mode on the real [GameCubit].
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakePipeline pipeline;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    SavedRunStore.instance = SavedRunStore.createForTest();
    await SavedRunStore.instance.initialize();
    pipeline = FakePipeline();
  });

  GameCubit started() => testGameCubit(pipeline: pipeline)
    ..stageStep()
    ..startGame();

  void put(GameCubit game, {Position? food, int? moves}) {
    // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
    game.emit(
      game.state.copyWith(
        gameState: game.state.gameState!.copyWith(
          food: food == null
              ? null
              : Food(position: food, type: FoodType.normal),
          movesLeft: moves,
        ),
      ),
    );
  }

  test('nothing moves until the player does', () {
    fakeAsync((async) {
      final game = started();
      final board = game.state.gameState!;
      expect(board.isStep, isTrue);
      expect(board.boardWidth, StepRules.boardSize);
      final head = board.snake.head;
      async.elapse(const Duration(seconds: 30));
      expect(game.state.gameState!.snake.head, head);
      expect(game.state.status, GamePlayStatus.playing);
      game.close();
    });
  });

  test('one input is one cell and one move; a blocked one costs nothing', () {
    fakeAsync((async) {
      final game = started();
      put(game, food: const Position(9, 9));
      final head = game.state.gameState!.snake.head;
      final moves = game.state.gameState!.movesLeft!;

      expect(game.changeDirection(Direction.right), InputResult.accepted);
      expect(game.changeDirection(Direction.right), InputResult.accepted);
      expect(game.state.gameState!.snake.head, Position(head.x + 2, head.y));
      expect(game.state.gameState!.movesLeft, moves - 2);

      expect(game.changeDirection(Direction.left), InputResult.rejected);
      expect(game.state.gameState!.snake.head, Position(head.x + 2, head.y));
      expect(game.state.gameState!.movesLeft, moves - 2);
      game.close();
    });
  });

  test('an apple scores and brings a new set of moves', () {
    fakeAsync((async) {
      final game = started();
      final head = game.state.gameState!.snake.head;
      put(game, food: head.move(Direction.right), moves: 1);
      game.changeDirection(Direction.right);
      final board = game.state.gameState!;
      expect(board.stepEaten, 1);
      expect(board.score, greaterThan(0));
      expect(board.movesLeft, greaterThan(StepRules.minSpare));
      expect(game.state.status, GamePlayStatus.playing);
      game.close();
    });
  });

  test('out of moves ends the run, and there is nothing to practise', () {
    fakeAsync((async) {
      final game = started();
      put(game, food: const Position(9, 9), moves: 1);
      game.changeDirection(Direction.right);
      expect(game.state.gameState!.movesLeft, 0);
      async.elapse(const Duration(seconds: 3));
      expect(game.state.status, GamePlayStatus.gameOver);
      expect(game.practiceClip, isNull);
      game.close();
    });
  });

  test('a waiting step run comes back as it was', () {
    fakeAsync((async) {
      final game = started();
      final head = game.state.gameState!.snake.head;
      put(game, food: head.move(Direction.right));
      game.changeDirection(Direction.right);
      final left = game.state.gameState!;
      game.saveRunOnAppBackground();
      async.flushMicrotasks();
      game.close();

      final next = testGameCubit(pipeline: pipeline);
      expect(next.continueSavedRun(), isTrue);
      final back = next.state.gameState!;
      expect(back.isStep, isTrue);
      expect(back.movesLeft, left.movesLeft);
      expect(back.stepEaten, 1);
      expect(back.snake.body, left.snake.body);
      next.resumeGame();
      async.elapse(const Duration(seconds: 5));
      expect(next.state.gameState!.snake.body, left.snake.body);
      next.close();
    });
  });

  test('leaving it brings the clock back', () {
    fakeAsync((async) {
      final game = started();
      game
        ..resetGame()
        ..leaveMaze()
        ..startGame();
      expect(game.state.gameState!.isStep, isFalse);
      final head = game.state.gameState!.snake.head;
      async.elapse(const Duration(milliseconds: 700));
      expect(game.state.gameState!.snake.head, isNot(head));
      game.close();
    });
  });
}
