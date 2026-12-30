import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/game/practice/practice_clip.dart';
import 'package:snake_classic/game/practice/practice_cubit.dart';
import 'package:snake_classic/game/session/saved_run.dart';
import 'package:snake_classic/models/food.dart';
import 'package:snake_classic/models/game_state.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/models/snake.dart';
import 'package:snake_classic/presentation/bloc/game/game_cubit.dart';
import 'package:snake_classic/utils/direction.dart';

import '../../presentation/game/game_cubit_harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  GameState board(int x) => GameState.initial().copyWith(
    snake: Snake.fromPositions([
      for (var i = 0; i < 3; i++) Position(x - i, 5),
    ], Direction.right),
    food: Food(position: const Position(0, 0), type: FoodType.normal),
    status: GameStatus.playing,
  );

  PracticeRecorder recorded({int moves = 40, int ms = 200, int from = 3}) {
    final recorder = PracticeRecorder();
    for (var i = 0; i < moves; i++) {
      recorder.add(board(from + i), board(from + i + 1), ms);
    }
    return recorder;
  }

  group('the recorder', () {
    test('keeps the last five seconds or so', () {
      final clip = recorded().clip!;
      expect(clip.untilCrashMs, inInclusiveRange(4600, 5000));
      expect(clip.start.snake.head.x, greaterThan(3));
    });

    test('a short run gives nothing to practise', () {
      expect(PracticeRecorder().clip, isNull);
      expect(recorded(moves: 4).clip, isNull);
    });

    test('a snake that was put elsewhere starts it afresh', () {
      final recorder = recorded();
      for (var i = 0; i < 12; i++) {
        recorder.add(board(4 + i), board(5 + i), 200);
      }
      expect(recorder.clip!.start.snake.head.x, 5);
    });
  });

  test('the way the snake was moving, also through an edge', () {
    Direction way(Position head, Position neck) =>
        PracticeClip.headingOf([head, neck]);
    expect(way(const Position(5, 5), const Position(4, 5)), Direction.right);
    expect(way(const Position(5, 5), const Position(5, 6)), Direction.up);
    expect(way(const Position(0, 5), const Position(19, 5)), Direction.right);
    expect(way(const Position(19, 5), const Position(0, 5)), Direction.left);
    expect(way(const Position(5, 0), const Position(5, 19)), Direction.down);
  });

  group('a try', () {
    PracticeClip clip() => PracticeClip(
      start: board(14).copyWith(lastMoveTime: DateTime(2026)),
      untilCrashMs: 1600,
    );

    test('waits for the start, then crashes where the run did', () {
      fakeAsync((async) {
        final game = PracticeCubit(clip());
        async.elapse(const Duration(seconds: 5));
        expect(game.state.status, GamePlayStatus.ready);
        expect(game.state.gameState!.snake.head.x, 14);
        game.start();
        async.elapse(const Duration(seconds: 5));
        expect(game.state.status, GamePlayStatus.crashed);
        expect(game.state.gameState!.crashReason, CrashReason.wallCollision);

        // As often as the player likes, always from the same place.
        game
          ..rewind()
          ..start();
        expect(game.state.gameState!.snake.head.x, 14);
        expect(game.state.status, GamePlayStatus.playing);
        game.close();
      });
    });

    test('getting well past the old crash is making it', () {
      fakeAsync((async) {
        final game = PracticeCubit(clip())..start();
        // Round and round, away from the wall.
        const loop = [
          Direction.down,
          Direction.left,
          Direction.up,
          Direction.right,
        ];
        for (var i = 0; game.state.status == GamePlayStatus.playing; i++) {
          game.changeDirection(loop[i % 4]);
          async.elapse(
            Duration(milliseconds: 2 * game.state.gameState!.gameSpeed),
          );
          expect(i, lessThan(60));
        }
        expect(game.state.status, GamePlayStatus.gameOver);
        game.close();
      });
    });
  });

  test('a real run that crashes can be tried again, and stays as it was', () {
    fakeAsync((async) {
      SharedPreferences.setMockInitialValues({});
      SavedRunStore.instance = SavedRunStore.createForTest();
      SavedRunStore.instance.initialize();
      async.flushMicrotasks();
      final pipeline = FakePipeline();
      final game = testGameCubit(pipeline: pipeline)..startGame();
      async.elapse(const Duration(seconds: 25));
      expect(game.state.gameState!.crashReason, isNotNull);
      final clip = game.practiceClip!;
      final finished = game.state;
      final runs = pipeline.runs;

      final practice = PracticeCubit(clip)..start();
      async.elapse(const Duration(seconds: 12));
      expect(practice.state.status, GamePlayStatus.crashed);
      expect(game.state, finished);
      expect(pipeline.runs, runs);
      practice.close();
      game.close();
    });
  });
}
