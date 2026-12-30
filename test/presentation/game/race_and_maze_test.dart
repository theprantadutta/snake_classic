import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/game/maze/maze_levels.dart';
import 'package:snake_classic/game/session/saved_run.dart';

import 'game_cubit_harness.dart';

/// A race and a maze both change the rules of the next run, so only the one
/// picked last may count, and a race is never kept for later.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    SavedRunStore.instance = SavedRunStore.createForTest();
    await SavedRunStore.instance.initialize();
  });

  test('the one picked last wins', () {
    fakeAsync((async) {
      final game = testGameCubit()..stageMaze(MazeLevels.all.first);
      game.stageRace();
      async.elapse(const Duration(milliseconds: 50));
      game.startGame();
      expect(game.state.isRace, isTrue);
      expect(game.state.gameState!.maze, isNull);

      game
        ..resetGame()
        ..stageMaze(MazeLevels.all.first)
        ..startGame();
      expect(game.state.isRace, isFalse);
      expect(game.state.gameState!.maze, MazeLevels.all.first);
      game.resetGame();
      async.flushTimers();
    });
  });

  test('a race is not saved for later', () {
    fakeAsync((async) {
      final game = testGameCubit()..stageRace();
      async.elapse(const Duration(milliseconds: 50));
      game.startGame();
      // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
      game.emit(
        game.state.copyWith(
          gameState: game.state.gameState!.copyWith(score: 50),
        ),
      );
      game.saveRunOnAppBackground();
      async.flushMicrotasks();
      expect(SavedRunStore.instance.current, isNull);
      game.resetGame();
      async.flushTimers();
    });
  });
}
