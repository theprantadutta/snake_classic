import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/game/maze/maze_levels.dart';
import 'package:snake_classic/game/session/saved_run.dart';
import 'package:snake_classic/models/food.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/models/snake.dart';
import 'package:snake_classic/presentation/bloc/game/game_cubit.dart';
import 'package:snake_classic/utils/direction.dart';

import 'game_cubit_harness.dart';

/// A maze from PLAY to its stars, on the real [GameCubit].
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeStats stats;
  late FakePipeline pipeline;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    SavedRunStore.instance = SavedRunStore.createForTest();
    await SavedRunStore.instance.initialize();
    stats = FakeStats();
    pipeline = FakePipeline();
  });

  GameCubit cubit() => testGameCubit(stats: stats, pipeline: pipeline);
  final maze = MazeLevels.all.first;

  /// Puts the snake back at the start with food (or a crash) just ahead.
  void place(GameCubit game, {required bool food}) {
    final board = game.state.gameState!;
    final body = food
        ? maze.startBody
        : const [Position(14, 0), Position(13, 0), Position(12, 0)];
    // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
    game.emit(
      game.state.copyWith(
        gameState: board.copyWith(
          snake: Snake.fromPositions(body, Direction.right),
          food: Food(
            position: food ? maze.start.move(Direction.right) : maze.start,
            type: FoodType.normal,
          ),
        ),
      ),
    );
  }

  void eat(FakeAsync async, GameCubit game) {
    final before = game.state.gameState!.mazeEaten;
    place(game, food: true);
    for (var i = 0; i < 60 && game.state.gameState!.mazeEaten == before; i++) {
      async.elapse(const Duration(milliseconds: 25));
    }
    expect(game.state.gameState!.mazeEaten, before + 1);
  }

  void crash(FakeAsync async, GameCubit game) {
    place(game, food: false);
    async.elapse(const Duration(milliseconds: 1500));
  }

  test('eating its target clears it, with a star for each life left', () {
    fakeAsync((async) {
      final game = cubit()
        ..stageMaze(maze)
        ..startGame();
      final board = game.state.gameState!;
      expect(board.maze, maze);
      expect(board.livesRemaining, 3);
      expect(board.gameSpeed, maze.speedMs);

      eat(async, game);
      crash(async, game);
      expect(game.state.status, GamePlayStatus.playing, reason: 'a life down');
      expect(game.state.gameState!.livesRemaining, 2);
      expect(game.state.gameState!.mazeEaten, 1, reason: 'the food counts on');

      while (game.state.gameState!.mazeEaten < maze.target) {
        eat(async, game);
      }
      async.elapse(const Duration(seconds: 2));
      async.flushMicrotasks();
      expect(game.state.status, GamePlayStatus.gameOver);
      expect(game.state.gameState!.mazeStars, 2);
      expect(stats.mazeStars, {'1': 2});
      expect(pipeline.runs, 1);
      expect(
        game.state.gameState!.highScore,
        0,
        reason: 'a maze never sets the best score',
      );
      async.flushTimers();
    });
  });

  test('three crashes end it with no star, and AGAIN is the same maze', () {
    fakeAsync((async) {
      final game = cubit()
        ..stageMaze(maze)
        ..startGame();
      for (var i = 0; i < 3; i++) {
        crash(async, game);
      }
      async.elapse(const Duration(seconds: 20));
      expect(game.state.status, GamePlayStatus.gameOver);
      expect(stats.mazeStars, isEmpty);
      game
        ..resetGame()
        ..startGame();
      expect(game.state.gameState!.maze, maze);
      game
        ..leaveMaze()
        ..startGame();
      expect(game.state.gameState!.maze, isNull);
      game.resetGame();
      async.flushTimers();
    });
  });

  test('closing the app keeps the maze and what was eaten', () {
    fakeAsync((async) {
      final first = cubit()
        ..stageMaze(maze)
        ..startGame();
      eat(async, first);
      first.saveRunOnAppBackground();
      async.flushMicrotasks();
      SavedRunStore.instance = SavedRunStore.createForTest();
      SavedRunStore.instance.initialize();
      async.flushMicrotasks();

      final game = cubit();
      expect(game.continueSavedRun(), isTrue);
      expect(game.state.gameState!.maze, maze);
      expect(game.state.gameState!.mazeEaten, 1);
      game.resumeGame();
      while (game.state.gameState!.mazeEaten < maze.target) {
        eat(async, game);
      }
      async.elapse(const Duration(seconds: 2));
      expect(stats.mazeStars, {'1': 3});
      async.flushTimers();
    });
  });
}
