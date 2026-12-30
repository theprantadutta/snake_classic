import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/game/session/saved_run.dart';
import 'package:snake_classic/models/game_statistics.dart';

import 'game_cubit_harness.dart';

class _Played extends FakeStats {
  _Played(this.days);

  /// Days ago.
  final List<int> days;

  @override
  GameStatistics get statistics {
    final now = DateTime.now();
    return GameStatistics(
      totalGamesPlayed: 9,
      dailyPlayTime: {
        for (final d in days)
          if (DateTime(now.year, now.month, now.day - d) case final day)
            '${day.year}-${day.month}-${day.day}': 60,
      },
    );
  }
}

/// Game over speaks of the streak once a day, from the second day on.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    SavedRunStore.instance = SavedRunStore.createForTest();
    await SavedRunStore.instance.initialize();
  });

  int? reached(List<int> daysAgo) {
    final game = testGameCubit(stats: _Played(daysAgo))..startGame();
    addTearDown(game.close);
    return game.streakReached;
  }

  test('first run of the day carries the streak on', () {
    expect(reached([1]), 2);
    expect(reached([1, 2, 3]), 4);
    expect(reached([2]), 2, reason: 'one missed day is forgiven');
  });

  test('quiet on the first day, after a long gap, and later today', () {
    expect(reached([]), isNull);
    expect(reached([3, 4]), isNull);
    expect(reached([0, 1, 2]), isNull);
  });
}
