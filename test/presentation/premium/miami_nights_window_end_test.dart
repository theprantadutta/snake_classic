import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/data/database/app_database.dart';
import 'package:snake_classic/presentation/bloc/premium/premium_state.dart';
import 'package:snake_classic/presentation/bloc/theme/theme_cubit.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/storage_service.dart';
import 'package:snake_classic/utils/constants.dart';

/// The Miami Nights free window ends at local midnight on Dec 8 2026. A free
/// player wearing it must drop to Classic then, offline included (the check
/// runs on startup and resume, not only on a backend sync), while owners and
/// Pro keep it.
class _FakeStorage implements StorageService {
  _FakeStorage(this.selected);

  GameTheme selected;
  GameTheme? saved;

  @override
  Future<GameTheme> getSelectedTheme() async => selected;

  @override
  Future<bool> isTrailSystemEnabled() async => false;

  @override
  Stream<GameSetting?> watchSettings() => const Stream.empty();

  @override
  Future<void> saveSelectedTheme(GameTheme theme) async {
    saved = theme;
    selected = theme;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeAnalytics implements AnalyticsFacade {
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

void main() {
  final end = PremiumContent.miamiNightsFreeUntil;

  tearDown(() => PremiumContent.clock = DateTime.now);

  Future<(ThemeCubit, _FakeStorage)> wearingMiami() async {
    final storage = _FakeStorage(GameTheme.miamiNights);
    final cubit = ThemeCubit(storage, _FakeAnalytics());
    await cubit.initialize();
    expect(cubit.state.currentTheme, GameTheme.miamiNights);
    return (cubit, storage);
  }

  test('during the free window a free player keeps Miami Nights', () async {
    PremiumContent.clock = () => end.subtract(const Duration(minutes: 1));
    final (cubit, storage) = await wearingMiami();

    await cubit.applyFallbackIfThemeRevoked(const PremiumState());

    expect(cubit.state.currentTheme, GameTheme.miamiNights);
    expect(storage.saved, isNull);
  });

  test('after the window a free player drops to Classic, and it is saved',
      () async {
    PremiumContent.clock = () => end.add(const Duration(minutes: 1));
    final (cubit, storage) = await wearingMiami();

    await cubit.applyFallbackIfThemeRevoked(const PremiumState());

    expect(cubit.state.currentTheme, GameTheme.classic);
    expect(storage.saved, GameTheme.classic);
  });

  test('after the window a player who bought it keeps it', () async {
    PremiumContent.clock = () => end.add(const Duration(days: 3));
    final (cubit, storage) = await wearingMiami();

    await cubit.applyFallbackIfThemeRevoked(
      const PremiumState(ownedThemes: {GameTheme.miamiNights}),
    );

    expect(cubit.state.currentTheme, GameTheme.miamiNights);
    expect(storage.saved, isNull);
  });

  test('after the window a Pro player keeps it', () async {
    PremiumContent.clock = () => end.add(const Duration(days: 3));
    final (cubit, storage) = await wearingMiami();

    await cubit.applyFallbackIfThemeRevoked(
      PremiumState(
        tier: PremiumTier.pro,
        // Pro counts only with an unexpired subscription (real clock).
        subscriptionExpiry: DateTime.now().add(const Duration(days: 30)),
      ),
    );

    expect(cubit.state.currentTheme, GameTheme.miamiNights);
    expect(storage.saved, isNull);
  });
}
