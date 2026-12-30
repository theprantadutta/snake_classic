import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';

// Database
import 'package:snake_classic/data/database/app_database.dart';

// Services
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/analytics/firebase_analytics_client.dart';
import 'package:snake_classic/services/analytics/logger_analytics_client.dart';
import 'package:snake_classic/services/api_service.dart';
import 'package:snake_classic/services/coin_catalog_cache.dart';
import 'package:snake_classic/services/offline_cache_service.dart';
import 'package:snake_classic/services/connectivity_service.dart';
import 'package:snake_classic/services/audio_service.dart';
import 'package:snake_classic/services/haptic_service.dart';
import 'package:snake_classic/services/storage_service.dart';
import 'package:snake_classic/services/unified_user_service.dart';
import 'package:snake_classic/services/multiplayer_service.dart';
import 'package:snake_classic/services/achievement_service.dart';
import 'package:snake_classic/services/statistics_service.dart';
import 'package:snake_classic/services/daily_challenge_service.dart';
import 'package:snake_classic/services/game_end_pipeline.dart';
import 'package:snake_classic/services/multiplayer/multiplayer_settlement_service.dart';
import 'package:snake_classic/services/progression_service.dart';
import 'package:snake_classic/services/daily_bonus_item_granter.dart';
import 'package:snake_classic/services/coin_cosmetic_purchaser.dart';
import 'package:snake_classic/services/temporary_grants_service.dart';
import 'package:snake_classic/services/weekly_quest_service.dart';
import 'package:snake_classic/services/ads/ad_service.dart';
import 'package:snake_classic/services/purchase_service.dart';
import 'package:snake_classic/services/app_data_cache.dart';
import 'package:snake_classic/services/review_service.dart';
import 'package:snake_classic/services/tournament_service.dart';
import 'package:snake_classic/services/sync/sync_engine.dart';
import 'package:snake_classic/services/first_run_service.dart';
import 'package:snake_classic/services/telemetry/design_feedback.dart';
import 'package:snake_classic/services/telemetry/install_identity.dart';
import 'package:snake_classic/services/telemetry/player_feedback.dart';
import 'package:snake_classic/services/telemetry/telemetry_analytics_client.dart';
import 'package:snake_classic/services/telemetry/telemetry_service.dart';
import 'package:snake_classic/services/telemetry/telemetry_session_tracker.dart';
import 'package:snake_classic/services/telemetry/telemetry_uploader.dart';

// Core
import 'package:snake_classic/core/network/network_info.dart';

// Data Sources
import 'package:snake_classic/data/datasources/local/cache_datasource.dart';
import 'package:snake_classic/data/datasources/remote/api_datasource.dart';

// Cubits
import 'package:snake_classic/presentation/bloc/display/display_cubit.dart';
import 'package:snake_classic/presentation/bloc/theme/theme_cubit.dart';
import 'package:snake_classic/presentation/bloc/auth/auth_cubit.dart';
import 'package:snake_classic/presentation/bloc/coins/coins_cubit.dart';
import 'package:snake_classic/presentation/bloc/multiplayer/multiplayer_cubit.dart';
import 'package:snake_classic/presentation/bloc/game/game_cubit.dart'; // Also exports game_settings_cubit
import 'package:snake_classic/presentation/bloc/premium/premium_cubit.dart';
import 'package:snake_classic/presentation/bloc/premium/battle_pass_cubit.dart';
import 'package:snake_classic/presentation/bloc/power_up/power_up_cubit.dart';

/// Global GetIt instance for dependency injection
final getIt = GetIt.instance;

/// Initialize all dependencies
/// Call this in main() before runApp()
Future<void> configureDependencies() async {
  // ==================== Database ====================
  // Register AppDatabase as a singleton (created once, used everywhere)
  final database = AppDatabase();
  getIt.registerSingleton<AppDatabase>(database);

  // Initialize database defaults
  await database.initializeDefaults();

  // ==================== External Services ====================
  // These are services that already exist and have their own singleton patterns
  // We register them so other dependencies can use DI

  getIt.registerLazySingleton<ApiService>(() => ApiService());

  // OfflineCacheService needs database initialization
  getIt.registerLazySingleton<OfflineCacheService>(() {
    final service = OfflineCacheService();
    service.initializeWithDatabase(getIt<AppDatabase>());
    return service;
  });

  getIt.registerLazySingleton<ConnectivityService>(() => ConnectivityService());
  getIt.registerLazySingleton<AudioService>(() => AudioService());
  getIt.registerLazySingleton<HapticService>(() => HapticService());

  // StorageService needs database initialization
  getIt.registerLazySingleton<StorageService>(() {
    final service = StorageService();
    service.initialize(getIt<AppDatabase>());
    return service;
  });

  getIt.registerLazySingleton<UnifiedUserService>(() => UnifiedUserService());
  getIt.registerLazySingleton<MultiplayerService>(() => MultiplayerService());
  getIt.registerLazySingleton<AchievementService>(() => AchievementService());
  getIt.registerLazySingleton<StatisticsService>(() => StatisticsService());
  getIt.registerLazySingleton<ProgressionService>(() => ProgressionService());
  getIt.registerLazySingleton<AdService>(() => AdService());
  getIt.registerLazySingleton<PurchaseService>(() => PurchaseService());
  getIt.registerLazySingleton<AppDataCache>(() => AppDataCache());
  getIt.registerLazySingleton<ReviewService>(
    () => ReviewService(
      statisticsService: getIt<StatisticsService>(),
      analytics: getIt<AnalyticsFacade>(),
    ),
  );

  // ==================== Telemetry ====================
  // Design-metrics sessions + feedback (docs/design-metrics/CONTRACT.md).
  // InstallIdentity.load() has already run in the bootstrap, before this.
  getIt.registerLazySingleton<DesignFeedbackStore>(() => DesignFeedbackStore());

  getIt.registerLazySingleton<TelemetrySessionTracker>(
    () => TelemetrySessionTracker(
      dao: getIt<AppDatabase>().telemetryDao,
      identity: InstallIdentity.current ?? InstallIdentity.unloaded(),
    ),
  );

  getIt.registerLazySingleton<TelemetryUploader>(
    () => TelemetryUploader(
      dao: getIt<AppDatabase>().telemetryDao,
      api: getIt<ApiService>(),
      identity: () => InstallIdentity.current,
      locale: _telemetryLocale,
      installedAt: () => FirstRunService().installedAt,
      beforeFlush: () => getIt<TelemetrySessionTracker>().persistNow(),
      canAttempt: () =>
          getIt<ConnectivityService>().shouldAttemptNetworkWork,
    ),
  );

  getIt.registerLazySingleton<TelemetryService>(
    () => TelemetryService(
      tracker: getIt<TelemetrySessionTracker>(),
      uploader: getIt<TelemetryUploader>(),
      connectivity: getIt<ConnectivityService>(),
      playerFeedback: getIt<PlayerFeedbackService>(),
    ),
  );

  getIt.registerLazySingleton<PlayerFeedbackService>(
    () => PlayerFeedbackService(
      dao: getIt<AppDatabase>().telemetryDao,
      api: getIt<ApiService>(),
      identity: () => InstallIdentity.current,
      locale: _telemetryLocale,
      gamesStarted: () => FirstRunService().gamesStarted,
      canAttempt: () =>
          getIt<ConnectivityService>().shouldAttemptNetworkWork,
    ),
  );

  getIt.registerLazySingleton<DesignFeedbackService>(
    () => DesignFeedbackService(
      store: getIt<DesignFeedbackStore>(),
      dao: getIt<AppDatabase>().telemetryDao,
      identity: () => InstallIdentity.current ?? InstallIdentity.unloaded(),
      installedAt: () => FirstRunService().installedAt,
      onAnswered: () => getIt<TelemetryUploader>().flush(),
    ),
  );

  // ==================== Analytics ====================
  // Debug builds never hit production Firebase Analytics — they log locally only.
  // The telemetry client rides along in BOTH: it counts the same events into
  // the design-metrics session, and debug builds report to the dev backend.
  getIt.registerLazySingleton<AnalyticsFacade>(() {
    return AnalyticsFacade([
      if (kDebugMode) LoggerAnalyticsClient() else FirebaseAnalyticsClient(),
      TelemetryAnalyticsClient(
        tracker: getIt<TelemetrySessionTracker>(),
        feedbackStore: getIt<DesignFeedbackStore>(),
      ),
    ]);
  });

  // ==================== Core ====================

  getIt.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(getIt<ConnectivityService>()),
  );

  // ==================== Data Sources ====================

  getIt.registerLazySingleton<CacheDataSource>(
    () => CacheDataSource(getIt<OfflineCacheService>()),
  );

  getIt.registerLazySingleton<ApiDataSource>(
    () => ApiDataSource(getIt<ApiService>()),
  );

  // ==================== Cubits ====================
  // Cubits are registered as factories (new instance each time)
  // This ensures fresh state when navigating to new screens

  getIt.registerLazySingleton<ThemeCubit>(
    () => ThemeCubit(getIt<StorageService>(), getIt<AnalyticsFacade>()),
  );

  // Singleton, not a factory: it holds the app-wide refresh-rate opt-in and is
  // re-applied from the lifecycle observer on every resume.
  getIt.registerLazySingleton<DisplayCubit>(
    () => DisplayCubit(getIt<StorageService>()),
  );

  getIt.registerFactory<AuthCubit>(
    () => AuthCubit(getIt<UnifiedUserService>(), getIt<AnalyticsFacade>()),
  );

  getIt.registerFactory<MultiplayerCubit>(
    () => MultiplayerCubit(
      multiplayerService: getIt<MultiplayerService>(),
      userService: getIt<UnifiedUserService>(),
      audioService: getIt<AudioService>(),
      hapticService: getIt<HapticService>(),
      analytics: getIt<AnalyticsFacade>(),
      settlementService: getIt<MultiplayerSettlementService>(),
      connectivity: getIt<ConnectivityService>(),
      endPipeline: getIt<GameEndPipeline>(),
    ),
  );

  getIt.registerLazySingleton<GameSettingsCubit>(
    () => GameSettingsCubit(getIt<StorageService>()),
  );

  // Device-local temporary unlocks: daily-bonus XP boost / theme day and
  // the "watch 2 ads, wear it for a day" trials. Never synced.
  getIt.registerLazySingleton<TemporaryGrantsService>(
    () => TemporaryGrantsService(analytics: getIt<AnalyticsFacade>()),
  );

  // Coin-priced cosmetics, charged on the server. Under the sync engine's
  // drain lock: push the local balance (awaited), buy, adopt the server's
  // balance (StoreDao.adoptServerBalanceAfterCharge). See
  // CoinCosmeticPurchaser.
  getIt.registerLazySingleton<CoinCosmeticsApi>(() => ApiCoinCosmeticsApi());
  getIt.registerLazySingleton<CoinCosmeticPurchaser>(
    () => CoinCosmeticPurchaser(
      api: getIt<CoinCosmeticsApi>(),
      serialize: <T>(Future<T> Function() body) =>
          getIt<SyncEngine>().runExclusive<T>(body),
      pushBalance: () => getIt<SyncEngine>().pushCoinBalanceNow(),
      adoptBalance: ({
        required int serverBalance,
        required int pushedBalance,
        required int charged,
        required String description,
      }) =>
          getIt<StorageService>().storeDao.adoptServerBalanceAfterCharge(
            serverBalance: serverBalance,
            pushedBalance: pushedBalance,
            charged: charged,
            description: description,
          ),
      applyOwnership: (offer, outcome) =>
          getIt<PremiumCubit>().applyCoinCosmeticPurchase(offer, outcome),
      localBalance: () => getIt<CoinsCubit>().state.balance.total,
    ),
  );

  getIt.registerLazySingleton<DailyBonusItemGranter>(
    () => DailyBonusItemGranter(
      powerUps: getIt<PowerUpCubit>(),
      premium: getIt<PremiumCubit>(),
      grants: getIt<TemporaryGrantsService>(),
      analytics: getIt<AnalyticsFacade>(),
    ),
  );

  // Register CoinsCubit as singleton so it can be shared across game sessions
  getIt.registerLazySingleton<CoinsCubit>(
    () => CoinsCubit(
      dailyBonusItemGranter: () => getIt<DailyBonusItemGranter>(),
    ),
  );

  // The one end-of-game rewards/stats/achievements pipeline, shared by the
  // single-player GameCubit and the MultiplayerCubit so economy rules live
  // in exactly one place. DailyChallenge/WeeklyQuest/Progression services
  // are self-singleton classes — constructing them here returns the same
  // instances the rest of the app uses.
  getIt.registerLazySingleton<GameEndPipeline>(
    () => GameEndPipeline(
      statisticsService: getIt<StatisticsService>(),
      achievementService: getIt<AchievementService>(),
      coinsCubit: getIt<CoinsCubit>(),
      battlePassCubit: getIt<BattlePassCubit>(),
      dailyChallengeService: DailyChallengeService(),
      weeklyQuestService: WeeklyQuestService(),
      progressionService: ProgressionService(),
      appDataCache: getIt<AppDataCache>(),
      database: getIt<AppDatabase>(),
    ),
  );

  // Applies the match rewards the server says a player is owed. Singleton so
  // its in-flight guard actually guards — a match ending while the launch
  // pass is still running must not read the applied-ledger twice.
  getIt.registerLazySingleton<MultiplayerSettlementService>(
    () {
      final service = MultiplayerSettlementService(
        database: getIt<AppDatabase>(),
      );
      // The third durability leg. The launch pass covers an app restart and
      // the backoff covers a transient failure; this covers a device that was
      // simply offline when the match ended and is not going to be restarted
      // any time soon.
      service.startWatching(ConnectivityService());
      return service;
    },
  );

  getIt.registerFactory<GameCubit>(
    () => GameCubit(
      audioService: getIt<AudioService>(),
      hapticService: getIt<HapticService>(),
      achievementService: getIt<AchievementService>(),
      statisticsService: getIt<StatisticsService>(),
      storageService: getIt<StorageService>(),
      settingsCubit: getIt<GameSettingsCubit>(),
      coinsCubit: getIt<CoinsCubit>(),
      battlePassCubit: getIt<BattlePassCubit>(),
      analytics: getIt<AnalyticsFacade>(),
      endPipeline: getIt<GameEndPipeline>(),
      premiumCubit: getIt<PremiumCubit>(),
      powerUpCubit: getIt<PowerUpCubit>(),
      reviewService: getIt<ReviewService>(),
      // Self-singleton service (same instance app-wide).
      tournamentService: TournamentService(),
      userService: getIt<UnifiedUserService>(),
      // Ads may be unregistered on some platforms/builds — the cubit
      // null-guards every use.
      adService:
          getIt.isRegistered<AdService>() ? getIt<AdService>() : null,
    ),
  );

  getIt.registerLazySingleton<PremiumCubit>(
    () => PremiumCubit(
      purchaseService: getIt<PurchaseService>(),
      storageService: getIt<StorageService>(),
      coinsCubit: getIt<CoinsCubit>(),
      analytics: getIt<AnalyticsFacade>(),
      temporaryGrants: getIt<TemporaryGrantsService>(),
      coinCatalogCache: CoinCatalogCache(),
      statistics: getIt<StatisticsService>(),
    ),
  );

  getIt.registerLazySingleton<BattlePassCubit>(
    () => BattlePassCubit(
      storageService: getIt<StorageService>(),
      premiumCubit: getIt<PremiumCubit>(),
      analytics: getIt<AnalyticsFacade>(),
      progressionService: getIt<ProgressionService>(),
      temporaryGrants: getIt<TemporaryGrantsService>(),
    ),
  );

  getIt.registerLazySingleton<PowerUpCubit>(() => PowerUpCubit());

  // ==================== Sync ====================
  // SyncEngine owns the outbox drain (Drift SyncQueue → backend
  // batch endpoints). Registered as a lazy singleton; `initialize`
  // is kicked off from main.dart after the DB is ready.
  getIt.registerLazySingleton<SyncEngine>(() => SyncEngine());
}

/// The language telemetry reports: the player's in-app choice, else the
/// device's.
String _telemetryLocale() {
  final chosen = getIt.isRegistered<GameSettingsCubit>()
      ? getIt<GameSettingsCubit>().state.localeCode
      : null;
  return chosen ?? PlatformDispatcher.instance.locale.languageCode;
}

/// Reset all dependencies (useful for testing)
Future<void> resetDependencies() async {
  await getIt.reset();
}

/// Check if dependencies are registered
bool get dependenciesRegistered => getIt.isRegistered<ApiService>();
