import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/presentation/bloc/premium/premium_state.dart';
import 'package:snake_classic/services/tuning/game_tuning.dart';
import 'package:snake_classic/services/tuning/tuning_service.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/widgets/sleighther_promo.dart';

/// The one-time Sleighther invitation is due from the day AFTER the window
/// opens (launch day belongs to the 18:00 notification) until it closes,
/// and never for a player already wearing the theme.
void main() {
  setUp(() => PremiumContent.tuning = () => GameTuning.defaults);
  tearDown(() => PremiumContent.tuning = () => TuningService.instance.current);

  bool due(DateTime now, [GameTheme current = GameTheme.classic]) =>
      sleightherPromoDue(current: current, now: now);

  test('not before the window, nor on launch day', () {
    expect(due(DateTime(2026, 12, 10)), isFalse);
    expect(due(DateTime(2026, 12, 15, 0, 1)), isFalse);
    expect(due(DateTime(2026, 12, 15, 23, 59)), isFalse);
  });

  test('from Dec 16 through the last day', () {
    expect(due(DateTime(2026, 12, 16)), isTrue);
    expect(due(DateTime(2026, 12, 25, 12)), isTrue);
    expect(due(DateTime(2027, 1, 1, 23, 59)), isTrue);
  });

  test('never after the window', () {
    expect(due(DateTime(2027, 1, 2)), isFalse);
  });

  test('never for a player already wearing it', () {
    expect(due(DateTime(2026, 12, 20), GameTheme.sleighther), isFalse);
  });

  test('follows a tuning override and the kill switch', () {
    PremiumContent.tuning =
        () => GameTuning.fromValues(const {'sleighther_start': 20261220});
    expect(due(DateTime(2026, 12, 20, 12)), isFalse);
    expect(due(DateTime(2026, 12, 21)), isTrue);

    PremiumContent.tuning =
        () => GameTuning.fromValues(const {'sleighther_enabled': false});
    expect(due(DateTime(2026, 12, 21)), isFalse);
  });
}
