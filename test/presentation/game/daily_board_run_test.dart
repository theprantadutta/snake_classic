import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/game/daily/daily_board.dart';
import 'package:snake_classic/game/maze/maze_levels.dart';
import 'package:snake_classic/game/session/game_run_summary.dart';
import 'package:snake_classic/game/session/saved_run.dart';
import 'package:snake_classic/presentation/bloc/game/game_cubit.dart';
import 'package:snake_classic/utils/constants.dart';

import 'game_cubit_harness.dart';

class _Pipeline extends FakePipeline {
  final summaries = <GameRunSummary>[];
  @override
  dynamic noSuchMethod(Invocation i) {
    if (i.memberName == #runPostGame) {
      summaries.add(i.positionalArguments.first as GameRunSummary);
    }
    return super.noSuchMethod(i);
  }
}

/// A run on the shared daily board: the same for everyone, and it never
/// touches the player's real best score.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    SavedRunStore.instance = SavedRunStore.createForTest();
    await SavedRunStore.instance.initialize();
    await DailyBoardBest.instance.clear();
  });

  test('two players get the same start and the same first food', () {
    fakeAsync((async) {
      String start() {
        final game = testGameCubit()
          ..stageDailyBoard()
          ..startGame();
        final gs = game.state.gameState!;
        expect(game.state.isDailyBoard, isTrue);
        expect(game.state.race!.dailyDay, DailyBoard.today);
        expect((gs.boardWidth, gs.boardHeight), (20, 20));
        expect(gs.gameMode, GameMode.classic);
        expect(gs.difficulty, Difficulty.normal);
        expect(gs.startingSpeedMs ?? gs.difficulty.baseSpeed, 300);
        final f = gs.food!;
        final line = '${gs.snake.body} ${f.position.x},${f.position.y} ${f.type}';
        game.resetGame();
        return line;
      }

      expect(start(), start());
      async.flushTimers();
    });
  });

  test('left to itself the run ends, counts for its day and nothing else', () {
    fakeAsync((async) {
      final pipeline = _Pipeline();
      final game = testGameCubit(pipeline: pipeline)
        ..stageDailyBoard()
        ..startGame();
      // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
      game.emit(
        game.state.copyWith(
          gameState: game.state.gameState!.copyWith(score: 1500),
        ),
      );
      // Straight into the wall, then through the crash screens.
      async.elapse(const Duration(seconds: 30));
      expect(game.state.status, GamePlayStatus.gameOver);
      expect(game.canContinueFromGameOver, isFalse);
      final summary = pipeline.summaries.single;
      expect(summary.dailyBoardDay, DailyBoard.today);
      expect(summary.countsForHighScore, isFalse);
      expect(game.state.gameState!.highScore, isNot(1500));
      expect(
        DailyBoardBest.instance.scoreOn(DailyBoard.today),
        greaterThanOrEqualTo(1500),
      );
      expect(DailyBoardBest.instance.triesOn(DailyBoard.today), 1);

      // AGAIN stays on the board, now with a best to beat.
      game
        ..resetGame()
        ..startGame();
      expect(game.state.isDailyBoard, isTrue);
      expect(game.state.race!.bestScore, greaterThanOrEqualTo(1500));
      game.resetGame();
      async.flushTimers();
    });
  });

  test('whatever is picked after it wins', () {
    fakeAsync((async) {
      final game = testGameCubit()..stageDailyBoard();
      game.stageRace();
      async.elapse(const Duration(milliseconds: 50));
      game.startGame();
      expect(game.state.isRace, isTrue);
      expect(game.state.isDailyBoard, isFalse);

      game
        ..resetGame()
        ..stageDailyBoard()
        ..stageMaze(MazeLevels.all.first)
        ..startGame();
      expect(game.state.isRace, isFalse);

      game
        ..resetGame()
        ..stageDailyBoard()
        ..leaveRace()
        ..startGame();
      expect(game.state.isDailyBoard, isFalse);
      game.resetGame();
      async.flushTimers();
    });
  });
}
