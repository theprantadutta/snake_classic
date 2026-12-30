import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/services/mode_suggestion.dart';
import 'package:snake_classic/utils/constants.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('a new best offers a different game, once a day, in turn', () async {
    final offered = <GameMode?>[];
    for (var day = 1; day <= 4; day++) {
      final now = DateTime(2027, 1, day, 9);
      offered.add(await ModeSuggestion.afterNewBest(GameMode.classic, now));
      expect(
        await ModeSuggestion.afterNewBest(
          GameMode.classic,
          now.add(const Duration(hours: 5)),
        ),
        isNull,
      );
    }
    expect(offered, [...ModeSuggestion.afterBest, GameMode.timeAttack]);
  });

  test('never offers the mode just played', () async {
    for (final mode in ModeSuggestion.afterBest) {
      for (var day = 1; day <= 6; day++) {
        final next = await ModeSuggestion.afterNewBest(
          mode,
          DateTime(2027, mode.index + 1, day),
        );
        expect(next, isNotNull);
        expect(next, isNot(mode));
      }
    }
  });
}
