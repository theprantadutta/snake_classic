import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/core/di/injection.dart';
import 'package:snake_classic/data/database/app_database.dart';
import 'package:snake_classic/presentation/bloc/premium/premium_cubit.dart';
import 'package:snake_classic/presentation/bloc/theme/theme_cubit.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/purchase_service.dart';
import 'package:snake_classic/services/storage_service.dart';
import 'package:snake_classic/services/temporary_grants_service.dart';
import 'package:snake_classic/utils/constants.dart';

/// Day 7 of the daily bonus lends a premium theme for 24 hours. Owner,
/// 2026-12-17: it must NOT be put on by itself; Home offers "try it now?"
/// and the player chooses.
class _FakeStorage implements StorageService {
  _FakeStorage(this.selected);

  GameTheme selected;

  @override
  Future<GameTheme> getSelectedTheme() async => selected;

  @override
  Future<bool> isTrailSystemEnabled() async => false;

  @override
  Stream<GameSetting?> watchSettings() => const Stream.empty();

  @override
  Future<void> saveSelectedTheme(GameTheme theme) async => selected = theme;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}


void main() {
  late ThemeCubit themeCubit;
  late PremiumCubit premium;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    themeCubit = ThemeCubit(
      _FakeStorage(GameTheme.classic),
      AnalyticsFacade(const []),
    );
    await themeCubit.initialize();
    getIt.registerSingleton<ThemeCubit>(themeCubit);
    final grants = TemporaryGrantsService(
      clock: () => DateTime(2026, 12, 17, 10),
    );
    await grants.load();
    premium = PremiumCubit(
      purchaseService: PurchaseService(),
      storageService: StorageService(),
      analytics: AnalyticsFacade(const []),
      temporaryGrants: grants,
    );
  });

  tearDown(() async {
    await premium.close();
    await getIt.unregister<ThemeCubit>();
  });

  test('the lent theme is unlocked but not equipped', () async {
    final theme = await premium.grantDailyBonusTheme();

    expect(theme, isNotNull);
    expect(premium.state.isThemeUnlocked(theme!), isTrue);
    expect(themeCubit.state.currentTheme, GameTheme.classic);
  });

  test('Home gets the offer exactly once', () async {
    final theme = await premium.grantDailyBonusTheme();

    expect(premium.takeDailyBonusThemeOffer(), theme);
    expect(premium.takeDailyBonusThemeOffer(), isNull);
  });

  test('no grant, no offer', () {
    expect(premium.takeDailyBonusThemeOffer(), isNull);
  });

  test('TRY IT puts the lent theme on', () async {
    final theme = (await premium.grantDailyBonusTheme())!;

    await premium.tryDailyBonusTheme(theme);

    expect(themeCubit.state.currentTheme, theme);
  });

  test('a theme that was never lent cannot be tried', () async {
    final theme = (await premium.grantDailyBonusTheme())!;
    final other = PremiumContent.premiumThemes.firstWhere((t) => t != theme);

    await premium.tryDailyBonusTheme(other);

    expect(themeCubit.state.currentTheme, GameTheme.classic);
  });
}
