import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/data/database/app_database.dart';
import 'package:snake_classic/presentation/bloc/premium/premium_state.dart';
import 'package:snake_classic/presentation/bloc/theme/theme_cubit.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/storage_service.dart';
import 'package:snake_classic/services/tuning/game_tuning.dart';
import 'package:snake_classic/services/tuning/tuning_service.dart';
import 'package:snake_classic/utils/constants.dart';

/// Sleighther: a limited FREE theme that only exists inside its window
/// (Dec 15 2026 .. Jan 1 2027, local, server-tunable). Hidden before it,
/// free for everyone inside it, gone after it; whoever wears it then goes
/// back to the theme they had before (else Classic), offline included.
class _FakeStorage implements StorageService {
  _FakeStorage(this.selected);

  GameTheme selected;
  GameTheme? saved;
  final settings = StreamController<GameSetting?>.broadcast();

  @override
  Future<GameTheme> getSelectedTheme() async => selected;

  @override
  Future<bool> isTrailSystemEnabled() async => false;

  @override
  Stream<GameSetting?> watchSettings() => settings.stream;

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
  Future<void> trackThemeSelected(String themeName) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

final before = DateTime(2026, 12, 10, 12);
final during = DateTime(2026, 12, 16, 20);
final after = DateTime(2027, 1, 3, 9);

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  tearDown(() {
    PremiumContent.clock = DateTime.now;
    PremiumContent.tuning = () => TuningService.instance.current;
  });

  group('index stability', () {
    test('Sleighther is appended last; Miami Nights keeps index 10', () {
      expect(GameTheme.values.last, GameTheme.sleighther);
      expect(GameTheme.sleighther.index, 11);
      expect(GameTheme.miamiNights.index, 10);
      expect(GameTheme.crystal.index, 9);
      expect(GameTheme.classic.index, 0);
    });
  });

  group('availability', () {
    test('hidden before the start, for Pro too', () {
      PremiumContent.clock = () => before;
      expect(PremiumContent.isThemeAvailable(GameTheme.sleighther), isFalse);
      const pro = PremiumState(tier: PremiumTier.pro);
      expect(pro.isThemeUnlocked(GameTheme.sleighther), isFalse);
      expect(const PremiumState().isThemeUnlocked(GameTheme.sleighther), isFalse);
    });

    test('free for everyone during the window', () {
      PremiumContent.clock = () => during;
      expect(PremiumContent.isThemeAvailable(GameTheme.sleighther), isTrue);
      expect(PremiumContent.isPremiumTheme(GameTheme.sleighther), isFalse);
      expect(PremiumContent.isEventFree(GameTheme.sleighther), isTrue);
      expect(PremiumContent.eventLastFreeDay(GameTheme.sleighther),
          DateTime(2027, 1, 1));
      expect(const PremiumState().isThemeUnlocked(GameTheme.sleighther), isTrue);
      expect(const PremiumState().isThemePermanentlyUnlocked(GameTheme.sleighther),
          isTrue);
    });

    test('gone after the window', () {
      PremiumContent.clock = () => after;
      expect(PremiumContent.isThemeAvailable(GameTheme.sleighther), isFalse);
      expect(const PremiumState(tier: PremiumTier.pro)
          .isThemeUnlocked(GameTheme.sleighther), isFalse);
    });

    test('every other theme is always available', () {
      for (final now in [before, during, after]) {
        for (final t in GameTheme.values) {
          if (t == GameTheme.sleighther) continue;
          expect(PremiumContent.isThemeAvailable(t, now), isTrue);
        }
      }
    });

    test('a tuning override moves it; forced off hides it', () {
      PremiumContent.clock = () => before;
      PremiumContent.tuning =
          () => GameTuning.fromValues(const {'sleighther_start': 20261209});
      expect(PremiumContent.isThemeAvailable(GameTheme.sleighther), isTrue);

      PremiumContent.clock = () => during;
      PremiumContent.tuning =
          () => GameTuning.fromValues(const {'sleighther_enabled': false});
      expect(PremiumContent.isThemeAvailable(GameTheme.sleighther), isFalse);
    });

    test('no store product, no bundle, never a premium theme', () {
      expect(PremiumContent.themeProductIds.containsValue(GameTheme.sleighther),
          isFalse);
      expect(PremiumContent.allPremiumThemes, isNot(contains(GameTheme.sleighther)));
      expect(PremiumContent.premiumThemes, isNot(contains(GameTheme.sleighther)));
      expect(GameTheme.sleighther.isPremium, isFalse);
      // The bundle / Pro copy counts stay as they were.
      expect(PremiumContent.premiumThemes.length, 6);
      expect(PremiumContent.allPremiumThemes.length, 7);
    });
  });

  group('ThemeCubit', () {
    Future<ThemeCubit> cubitOn(_FakeStorage storage) async {
      final cubit = ThemeCubit(storage, _FakeAnalytics());
      await cubit.initialize();
      return cubit;
    }

    test('wearing it during the window keeps it', () async {
      PremiumContent.clock = () => during;
      final storage = _FakeStorage(GameTheme.sleighther);
      final cubit = await cubitOn(storage);
      await cubit.applyFallbackIfThemeRevoked(const PremiumState());
      expect(cubit.state.currentTheme, GameTheme.sleighther);
      expect(storage.saved, isNull);
    });

    test('putting it on remembers the previous theme; the window end gives '
        'it back (resume, offline)', () async {
      PremiumContent.clock = () => during;
      final storage = _FakeStorage(GameTheme.neon);
      final cubit = await cubitOn(storage);
      await cubit.setTheme(GameTheme.sleighther, pushToBackend: false);
      expect(cubit.state.currentTheme, GameTheme.sleighther);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(ThemeCubit.themeBeforeLimitedKey), 'neon');

      PremiumContent.clock = () => after;
      await cubit.applyFallbackIfThemeRevoked(const PremiumState());
      expect(cubit.state.currentTheme, GameTheme.neon);
      expect(storage.saved, GameTheme.neon);
    });

    test('a cold start after the window restores the previous theme before '
        'anything is drawn', () async {
      SharedPreferences.setMockInitialValues(
          {ThemeCubit.themeBeforeLimitedKey: 'retro'});
      PremiumContent.clock = () => after;
      final storage = _FakeStorage(GameTheme.sleighther);
      final cubit = await cubitOn(storage);
      expect(cubit.state.currentTheme, GameTheme.retro);
      expect(storage.saved, GameTheme.retro);
    });

    test('unknown previous theme: Classic', () async {
      PremiumContent.clock = () => after;
      final storage = _FakeStorage(GameTheme.sleighther);
      final cubit = await cubitOn(storage);
      expect(cubit.state.currentTheme, GameTheme.classic);
      expect(storage.saved, GameTheme.classic);
    });

    test('a previous premium theme the player no longer has: Classic',
        () async {
      PremiumContent.clock = () => during;
      final storage = _FakeStorage(GameTheme.sleighther);
      final cubit = await cubitOn(storage);
      SharedPreferences.setMockInitialValues(
          {ThemeCubit.themeBeforeLimitedKey: 'crystal'});
      PremiumContent.clock = () => after;
      await cubit.applyFallbackIfThemeRevoked(const PremiumState());
      expect(cubit.state.currentTheme, GameTheme.classic);
    });

    test('a previous premium theme the player owns comes back', () async {
      PremiumContent.clock = () => during;
      final storage = _FakeStorage(GameTheme.crystal);
      final cubit = await cubitOn(storage);
      await cubit.setTheme(GameTheme.sleighther, pushToBackend: false);
      PremiumContent.clock = () => after;
      await cubit.applyFallbackIfThemeRevoked(
          const PremiumState(ownedThemes: {GameTheme.crystal}));
      expect(cubit.state.currentTheme, GameTheme.crystal);
    });

    test('the server forcing it off falls back too', () async {
      PremiumContent.clock = () => during;
      final storage = _FakeStorage(GameTheme.modern);
      final cubit = await cubitOn(storage);
      await cubit.setTheme(GameTheme.sleighther, pushToBackend: false);
      PremiumContent.tuning =
          () => GameTuning.fromValues(const {'sleighther_enabled': false});
      await cubit.applyFallbackIfThemeRevoked(const PremiumState());
      expect(cubit.state.currentTheme, GameTheme.modern);
    });

    test('it can not be put on outside the window', () async {
      PremiumContent.clock = () => before;
      final storage = _FakeStorage(GameTheme.classic);
      final cubit = await cubitOn(storage);
      await cubit.setTheme(GameTheme.sleighther, pushToBackend: false);
      expect(cubit.state.currentTheme, GameTheme.classic);
      expect(storage.saved, isNull);
      await cubit.applyEquippedThemeFromBackend('Sleighther');
      expect(cubit.state.currentTheme, GameTheme.classic);
    });

    test('cycling skips it while hidden', () async {
      PremiumContent.clock = () => after;
      final storage = _FakeStorage(GameTheme.retro);
      final cubit = await cubitOn(storage);
      cubit.cycleTheme();
      await Future<void>.delayed(Duration.zero);
      expect(cubit.state.currentTheme, isNot(GameTheme.sleighther));
    });
  });
}
