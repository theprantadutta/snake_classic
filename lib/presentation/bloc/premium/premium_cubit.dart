import 'dart:async';

import 'package:flutter/foundation.dart' show visibleForTesting;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:snake_classic/core/di/injection.dart';
import 'package:snake_classic/data/database/app_database.dart' as db;
import 'package:snake_classic/models/first_goals.dart';
import 'package:snake_classic/presentation/bloc/power_up/power_up_cubit.dart';
import 'package:snake_classic/models/snake_coins.dart';
import 'package:snake_classic/presentation/bloc/coins/coins_cubit.dart';
import 'package:snake_classic/presentation/bloc/theme/theme_cubit.dart';
import 'package:snake_classic/services/api_service.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/purchase_service.dart';
import 'package:snake_classic/services/statistics_service.dart';
import 'package:snake_classic/services/storage_service.dart';
import 'package:snake_classic/models/premium_cosmetics.dart';
import 'package:snake_classic/models/premium_power_up.dart';
import 'package:snake_classic/models/coin_cosmetic.dart';
import 'package:snake_classic/models/season_cosmetics.dart';
import 'package:snake_classic/presentation/bloc/premium/battle_pass_cubit.dart';
import 'package:snake_classic/models/temporary_grant.dart';
import 'package:snake_classic/services/coin_catalog_cache.dart';
import 'package:snake_classic/services/coin_cosmetic_purchaser.dart';
import 'package:snake_classic/models/tournament_entry_ledger.dart';
import 'package:snake_classic/services/temporary_grants_service.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/utils/logger.dart';

import 'premium_state.dart';

export 'premium_state.dart';

/// Cubit for managing premium subscription and owned content
class PremiumCubit extends Cubit<PremiumState> {
  final PurchaseService _purchaseService;
  final StorageService _storageService;
  final CoinsCubit? _coinsCubit;
  final AnalyticsFacade _analytics;
  StreamSubscription<String>? _purchaseStatusSubscription;

  /// Drift watch on the `premium_status` singleton. Keeps the Pro
  /// entitlement state in lock-step with writes from elsewhere —
  /// most importantly the first-sign-in snapshot apply, which lands
  /// the cloud's IsPremiumActive / expiry AFTER initialize() ran.
  /// Without the watch, a returning Pro user briefly sees free-tier
  /// UI on a fresh install (until something else triggers a reload).
  StreamSubscription<db.PremiumStatusData?>? _premiumStatusWatch;
  bool _reloadingFromDrift = false;

  /// Device-local temporary unlocks (daily-bonus theme, ad trials). Null in
  /// tests / builds that don't wire it: temporary unlocks are then off.
  final TemporaryGrantsService? _temporaryGrants;
  StreamSubscription<TemporaryGrantLedger>? _grantChangesSub;
  StreamSubscription<List<TemporaryGrant>>? _grantExpirySub;

  /// The last coin price list, for offline cold starts. Null in tests /
  /// builds that don't wire it: coin prices then exist only once fetched.
  final CoinCatalogCache? _coinCatalogCache;

  /// For the skin the first goals unlock. Null in tests that don't need it.
  final StatisticsService? _statistics;

  PremiumCubit({
    required this._purchaseService,
    required this._storageService,
    this._coinsCubit,
    required this._analytics,
    this._temporaryGrants,
    this._coinCatalogCache,
    this._statistics,
  }) : super(PremiumState.initial()) {
    _statistics?.addListener(_onStatistics);
    _onStatistics();
  }

  /// Finishing the first goals earns the Sprout skin.
  void _onStatistics() {
    final statistics = _statistics;
    if (isClosed || statistics == null) return;
    final done = FirstGoals(statistics.statistics).complete;
    if (done != state.firstGoalsDone) {
      emit(state.copyWith(firstGoalsDone: done));
    }
  }

  /// Initialize premium status
  Future<void> initialize() async {
    if (state.status == PremiumStatus.ready) return;

    emit(state.copyWith(status: PremiumStatus.loading));

    try {
      // Saved Pro / Remove Ads first, before the store connection (which can
      // take seconds): until these land the state reads as free, and the
      // banner slot reserved its height for a Pro player, then collapsed
      // (the layout shift the owner saw on Home, 2026-12-13).
      final isPremiumActive = await _storageService.isPremiumActive();
      final expiryDateStr = await _storageService.getPremiumExpirationDate();
      final ownedBundles = await _storageService.getUnlockedBundles();
      final DateTime? expiryDate = expiryDateStr == null
          ? null
          : DateTime.tryParse(expiryDateStr);
      emit(
        state.copyWith(
          tier: isPremiumActive ? PremiumTier.pro : PremiumTier.free,
          subscriptionExpiry: expiryDate,
          ownedBundles: ownedBundles.toSet(),
          entitlementsKnown: true,
        ),
      );

      await _purchaseService.initialize();

      // Load the rest of the saved premium state
      final selectedSkinId =
          await _storageService.getSelectedSkinId() ?? 'classic';
      final selectedTrailId =
          await _storageService.getSelectedTrailId() ?? 'none';
      final ownedThemes = await _storageService.getUnlockedThemes();
      final ownedSkins = await _storageService.getUnlockedSkins();
      final ownedTrails = await _storageService.getUnlockedTrails();
      final ownedPowerUps = await _storageService.getUnlockedPowerUps();
      final tournamentEntries = await _storageService.getTournamentEntries();

      // Migrate bare trail IDs to prefixed form (trail_particle, etc.)
      final migratedTrails = _migrateTrailIds(ownedTrails.toSet());
      final migratedSelectedTrail = _migrateTrailId(selectedTrailId);

      emit(
        state.copyWith(
          status: PremiumStatus.ready,
          tier: isPremiumActive ? PremiumTier.pro : PremiumTier.free,
          subscriptionExpiry: expiryDate,
          selectedSkinId: selectedSkinId,
          selectedTrailId: migratedSelectedTrail,
          ownedThemes: _parseThemes(ownedThemes),
          ownedSkins: ownedSkins.toSet(),
          ownedTrails: migratedTrails,
          ownedPowerUps: ownedPowerUps.toSet(),
          ownedBundles: ownedBundles.toSet(),
          bronzeTournamentEntries: tournamentEntries['bronze'] ?? 0,
          silverTournamentEntries: tournamentEntries['silver'] ?? 0,
          goldTournamentEntries: tournamentEntries['gold'] ?? 0,
        ),
      );

      // Persist migrated trail data if any IDs were changed
      if (migratedTrails.length != ownedTrails.length ||
          !migratedTrails.every((t) => ownedTrails.contains(t))) {
        await _storageService.setUnlockedTrails(migratedTrails.toList());
      }
      if (migratedSelectedTrail != selectedTrailId) {
        await _storageService.setSelectedTrailId(migratedSelectedTrail);
      }

      // Reconcile bundle contents for existing bundle owners
      for (final bundleId in state.ownedBundles) {
        // Cosmetic bundles — skins + trails
        final cosmeticBundle = CosmeticBundle.availableBundles
            .where((b) => b.id == bundleId)
            .firstOrNull;
        if (cosmeticBundle != null) {
          for (final skin in cosmeticBundle.skins) {
            if (!state.ownedSkins.contains(skin.id)) {
              await unlockSkin(skin.id);
            }
          }
          for (final trail in cosmeticBundle.trails) {
            if (!state.ownedTrails.contains(trail.id)) {
              await unlockTrail(trail.id);
            }
          }
        }

        // Power-up bundles — power-ups
        final powerUpBundle = PowerUpBundle.availableBundles
            .where((b) => b.id == bundleId)
            .firstOrNull;
        if (powerUpBundle != null) {
          for (final powerUp in powerUpBundle.powerUps) {
            if (!state.ownedPowerUps.contains(powerUp.id)) {
              await unlockPowerUp(powerUp.id);
            }
          }
        }
      }

      // Listen to purchase updates
      _setupPurchaseListener();

      // Subscribe to PremiumStatus Drift writes so a cloud-restore /
      // server reconcile that lands AFTER this init flips the local
      // entitlement state without a screen rebuild.
      _wireDriftWatch();

      // Temporary unlocks: hydrate, and fall back from any that ran out
      // while the app was closed.
      await _wireTemporaryGrants();

      // Coin prices from the last online session, so the coin shop works
      // offline. A fresh server list (premium-content / coin-catalog)
      // replaces them as soon as it arrives.
      await _hydrateCoinCatalog();

      // A theme that stopped being usable while the app was closed (the
      // Miami Nights free window ending, a lapsed Pro) falls back now,
      // offline included. After the grants, so a temporary unlock counts.
      unawaited(ensureEquippedThemeAllowed());

      // Backend reconcile (which is what catches server-side Pro
      // revocations) is no longer fired here — AuthCubit triggers it
      // after the user is authenticated (see
      // AuthCubit._firePostAuthSyncs). Firing here raced auth: on a
      // cold start the JWT often wasn't ready yet, syncWithBackend
      // early-returned, and a stale tier=pro would persist locally
      // even though the backend had revoked.

      AppLogger.info('PremiumCubit initialized. Premium: ${state.hasPremium}');
    } catch (e) {
      AppLogger.error('Error initializing PremiumCubit', e);
      emit(
        state.copyWith(
          status: PremiumStatus.error,
          errorMessage: e.toString(),
          // Nothing more is coming: let the banner decide on what it has.
          entitlementsKnown: true,
        ),
      );
    }
  }

  /// Known bare trail enum names that need the 'trail_' prefix
  static const _bareTrailNames = {
    'particle', 'glow', 'rainbow', 'fire', 'electric',
    'star', 'cosmic', 'neon', 'shadow', 'crystal', 'dragon',
  };

  /// Migrate a single trail ID: bare name → prefixed form
  String _migrateTrailId(String trailId) {
    if (trailId == 'none') return 'none';
    if (_bareTrailNames.contains(trailId)) return 'trail_$trailId';
    return trailId;
  }

  /// Migrate a set of trail IDs from bare to prefixed form
  Set<String> _migrateTrailIds(Set<String> trailIds) {
    return trailIds.map(_migrateTrailId).toSet();
  }

  Set<GameTheme> _parseThemes(List<String> themeNames) {
    return themeNames
        .map((name) {
          try {
            return GameTheme.values.firstWhere((t) => t.name == name);
          } catch (e) {
            return null;
          }
        })
        .whereType<GameTheme>()
        .toSet();
  }

  void _setupPurchaseListener() {
    _purchaseStatusSubscription = _purchaseService.purchaseStatusStream.listen((
      status,
    ) {
      if (status == 'premium_purchased' || status == 'premium_restored') {
        _handlePremiumPurchased();
      } else if (status.startsWith('purchase_completed:')) {
        final productId = status.substring('purchase_completed:'.length);
        _handlePurchaseCompleted(productId);
      }
    });
  }

  Future<void> _handlePurchaseCompleted(String productId) async {
    AppLogger.info('Handling purchase completion: $productId');

    // Strip store prefix — all comparisons below use internal IDs
    final internalId = ProductIds.stripPrefix(productId);

    // Subscriptions — route monthly vs yearly for correct expiry
    if (internalId.contains('pro_monthly')) {
      _handlePremiumPurchased(isYearly: false);
      return;
    }
    if (internalId.contains('pro_yearly')) {
      _handlePremiumPurchased(isYearly: true);
      return;
    }

    // Coin packs — credit coins via CoinsCubit
    const coinPackIds = {
      'coin_pack_small',
      'coin_pack_medium',
      'coin_pack_large',
      'coin_pack_mega',
    };
    if (coinPackIds.contains(internalId)) {
      final option = CoinPurchaseOption.availableOptions
          .where((o) => o.id == internalId)
          .firstOrNull;
      if (option != null && _coinsCubit != null) {
        await _coinsCubit.purchaseCoins(option, productId);
        AppLogger.info(
          'Coin pack delivered: ${option.totalCoins} coins for $internalId',
        );
        // Pull the authoritative balance from the server. Backend's
        // VerifyPurchaseCommandHandler increments User.Coins on a successful
        // verify; this sync keeps local in step with the server-side total
        // (and is a no-op if local is already ahead).
        unawaited(_coinsCubit.syncWithBackend());
      } else {
        AppLogger.error(
          'Failed to deliver coin pack: option=$option, coinsCubit=$_coinsCubit',
        );
      }
      return;
    }

    // Theme purchases
    const themeProductMap = PremiumContent.themeProductIds;
    if (themeProductMap.containsKey(internalId)) {
      await unlockTheme(themeProductMap[internalId]!);
      return;
    }

    // Remove Ads: recorded like a bundle (device storage + ownedBundles);
    // premium-content's owned_bundles confirms it, and a refund drops it.
    if (internalId == PremiumState.removeAdsId) {
      await unlockBundle(PremiumState.removeAdsId);
      _analytics.trackEvent('remove_ads_purchased', const {});
      return;
    }

    // Theme bundle — unlock all premium themes
    if (internalId == 'premium_themes_bundle') {
      for (final theme in PremiumContent.premiumThemes) {
        await unlockTheme(theme);
      }
      return;
    }

    // Trail effects (prefixed with 'trail_')
    if (internalId.startsWith('trail_')) {
      await unlockTrail(internalId);
      return;
    }

    // Snake skins (store IDs use skin_ prefix, strip it for internal ID)
    const skinNames = {
      'golden', 'rainbow', 'galaxy', 'dragon', 'electric',
      'fire', 'ice', 'shadow', 'neon', 'crystal', 'cosmic',
    };
    final skinInternalId = internalId.startsWith('skin_')
        ? internalId.substring('skin_'.length)
        : internalId;
    if (skinNames.contains(skinInternalId)) {
      await unlockSkin(skinInternalId);
      return;
    }

    // Tournament entries. Only Silver and Gold are sold as IAPs; bronze
    // entries are earned via rewarded ad / Pro, not purchased.
    //
    // A purchased entry is a SERVER grant: the verify call added it to the
    // server's grant counter, and it reaches this device the way Pro's
    // per-period entries do — absorbed from premium-content
    // ([_applyBackendEntitlements]). Adding it here as well would count it
    // twice. When the backend could not be reached the grant lands with the
    // queued verify, and the resume refresh absorbs it; joining a
    // tournament needs the backend anyway.
    if (internalId.contains('tournament')) {
      unawaited(syncWithBackend());
      return;
    }

    AppLogger.warning('Unhandled purchase product: $internalId');
  }

  void _handlePremiumPurchased({bool isYearly = false}) {
    final duration = isYearly
        ? const Duration(days: 365)
        : const Duration(days: 30);
    final expiry = DateTime.now().add(duration);
    emit(state.copyWith(
      tier: PremiumTier.pro,
      subscriptionExpiry: expiry,
      // Record WHICH plan, not just that Pro is on. The premium screen needs
      // this to show the right plan and offer the right switch — and a promo
      // grant deliberately leaves it null, because there is nothing to switch.
      activeSubscriptionId: isYearly
          ? ProductIds.snakeClassicProYearly
          : ProductIds.snakeClassicProMonthly,
    ));
    _storageService.setPremiumActive(true);
    _storageService.setPremiumExpirationDate(expiry.toIso8601String());
    _coinsCubit?.updatePremiumMultiplier(true, state.hasBattlePass);
    _analytics.trackPremiumSubscriptionStarted();
    _analytics.setUserProperties(isPremium: true);

    // The Pro purchase server-side now grants a premium power-up bundle
    // + free tournament tier entries (VerifyPurchaseCommandHandler). Kick
    // off a sync so those grants land in local state immediately rather
    // than waiting for the next manual refresh. Fire-and-forget — the
    // user-visible status flip already happened above.
    unawaited(syncWithBackend());
    unawaited(getIt<PowerUpCubit>().loadInventory());
  }

  /// Purchase premium subscription (monthly)
  /// Note: actual unlock happens via purchase stream in _handlePurchaseCompleted
  Future<bool> purchasePremium() async {
    try {
      final result = await _purchaseService.purchaseProduct(
        ProductIds.snakeClassicProMonthly,
      );
      // Do NOT call _handlePremiumPurchased() here — purchaseProduct() only
      // initiates the billing flow. The actual completion arrives asynchronously
      // via the purchase stream and is handled in _handlePurchaseCompleted().
      return result.isAccepted;
    } catch (e) {
      emit(state.copyWith(errorMessage: 'Purchase failed: $e'));
      return false;
    }
  }

  /// Move an existing subscription to the other billing period.
  ///
  /// This is a REPLACEMENT, not a purchase: Play rejects buying the yearly SKU
  /// while monthly is active unless the old purchase is named. PurchaseService
  /// picks the replacement mode by direction — upgrading to yearly bills now
  /// with the unused month credited, downgrading to monthly waits for the paid
  /// period to run out. See [PurchaseService.switchSubscription].
  ///
  /// Returns what the store made of it. The new plan itself lands on the
  /// purchase stream, same as any buy.
  Future<PurchaseResult> switchPlan(String targetProductId) async {
    try {
      return await _purchaseService.switchSubscription(targetProductId);
    } catch (e) {
      emit(state.copyWith(errorMessage: 'Could not change plan: $e'));
      return PurchaseResult.unavailable;
    }
  }

  /// Ask the store which subscription this account actually holds and record
  /// it. Cheap no-op when the store already told us on the purchase stream.
  ///
  /// Needed on a cold start: the stream is silent until something happens, so
  /// a long-standing subscriber opens the premium screen with no plan known
  /// and would otherwise be shown the free-user paywall.
  Future<void> refreshActivePlan() async {
    try {
      final owned = await _purchaseService.currentSubscription();
      if (owned == null) return;
      if (owned.productId == state.activeSubscriptionId) return;
      emit(state.copyWith(activeSubscriptionId: owned.productId));
    } catch (e) {
      AppLogger.warning('Could not refresh the active plan: $e');
    }
  }

  /// Open the store's own subscription management page (cancel, payment
  /// method, restore). Play and the App Store both require that these live
  /// with them, not in the app.
  Future<void> openManageSubscription() =>
      _purchaseService.openManageSubscription(
        productId: state.activeSubscriptionId,
      );

  /// Restore purchases
  Future<void> restorePurchases() async {
    try {
      await _purchaseService.restorePurchases();
      // The purchase stream will handle updating state if purchases are found
    } catch (e) {
      emit(state.copyWith(errorMessage: 'Restore failed: $e'));
    }
  }

  /// Sync battle pass status from BattlePassCubit
  void syncBattlePassStatus({required bool isActive, required int tier}) {
    if (state.hasBattlePass == isActive && state.battlePassTier == tier) return;
    emit(state.copyWith(hasBattlePass: isActive, battlePassTier: tier));
    _coinsCubit?.updatePremiumMultiplier(state.hasPremium, isActive);
  }

  /// Select skin (validates ownership — classic is always allowed).
  /// Pushes the choice to the backend so it survives reinstall/device-switch.
  Future<void> selectSkin(String skinId) async {
    if (state.selectedSkinId == skinId) return;
    if (skinId != 'classic' && !state.isSkinUsable(skinId)) {
      AppLogger.warning('Attempted to select unowned skin: $skinId');
      return;
    }

    emit(state.copyWith(selectedSkinId: skinId));
    await _storageService.setSelectedSkinId(skinId);
    _analytics.trackCosmeticEquipped(cosmeticType: 'skin', cosmeticId: skinId);
    // A skin worn on a temporary unlock is not the account's to restore
    // on another device, so the backend keeps the last owned pick.
    // Nor is Sprout: the server doesn't know it.
    if (skinId == 'classic' ||
        (state.isSkinOwned(skinId) && skinId != FirstGoals.rewardSkinId)) {
      unawaited(ApiService().setEquippedCosmetics(skinId: skinId));
    }
  }

  /// Select trail (validates ownership — 'none' is always allowed).
  /// Pushes the choice to the backend so it survives reinstall/device-switch.
  Future<void> selectTrail(String trailId) async {
    if (state.selectedTrailId == trailId) return;
    if (trailId != 'none' && !state.isTrailUsable(trailId)) {
      AppLogger.warning('Attempted to select unowned trail: $trailId');
      return;
    }

    emit(state.copyWith(selectedTrailId: trailId));
    await _storageService.setSelectedTrailId(trailId);
    _analytics.trackCosmeticEquipped(cosmeticType: 'trail', cosmeticId: trailId);
    if (trailId == 'none' || state.isTrailOwned(trailId)) {
      unawaited(ApiService().setEquippedCosmetics(trailId: trailId));
    }
  }

  /// Push the currently-applied theme to the backend so it survives
  /// reinstall/device-switch. The actual local theme state lives in
  /// ThemeCubit — this is a fire-and-forget passthrough for sync.
  Future<void> syncSelectedTheme(String themeName) async {
    unawaited(ApiService().setEquippedCosmetics(themeId: themeName));
  }

  /// Unlock a theme
  Future<void> unlockTheme(GameTheme theme) async {
    final updatedThemes = {...state.ownedThemes, theme};
    emit(state.copyWith(ownedThemes: updatedThemes));
    // Single-item write: only the new theme goes into the outbox,
    // not every theme the user already owns.
    await _storageService.unlockItem(theme.name, 'theme');
  }

  /// Unlock a skin
  Future<void> unlockSkin(String skinId) async {
    final updatedSkins = {...state.ownedSkins, skinId};
    emit(state.copyWith(ownedSkins: updatedSkins));
    await _storageService.unlockItem(skinId, 'skin');
  }

  /// Unlock a trail
  Future<void> unlockTrail(String trailId) async {
    final updatedTrails = {...state.ownedTrails, trailId};
    emit(state.copyWith(ownedTrails: updatedTrails));
    await _storageService.unlockItem(trailId, 'trail');
  }

  /// Unlock a power-up
  Future<void> unlockPowerUp(String powerUpId) async {
    final updatedPowerUps = {...state.ownedPowerUps, powerUpId};
    emit(state.copyWith(ownedPowerUps: updatedPowerUps));
    await _storageService.unlockItem(powerUpId, 'powerup');
    AppLogger.info('Power-up unlocked: $powerUpId');
  }

  /// Unlock a bundle (and all its contents — cosmetic or power-up)
  Future<void> unlockBundle(String bundleId) async {
    if (state.ownedBundles.contains(bundleId)) return;

    final updatedBundles = {...state.ownedBundles, bundleId};
    emit(state.copyWith(ownedBundles: updatedBundles));
    await _storageService.unlockItem(bundleId, 'bundle');

    // Unlock cosmetic bundle contents (skins + trails)
    final cosmeticBundle = CosmeticBundle.availableBundles
        .where((b) => b.id == bundleId)
        .firstOrNull;
    if (cosmeticBundle != null) {
      for (final skin in cosmeticBundle.skins) {
        await unlockSkin(skin.id);
      }
      for (final trail in cosmeticBundle.trails) {
        await unlockTrail(trail.id);
      }
    }

    // Unlock power-up bundle contents
    final powerUpBundle = PowerUpBundle.availableBundles
        .where((b) => b.id == bundleId)
        .firstOrNull;
    if (powerUpBundle != null) {
      for (final powerUp in powerUpBundle.powerUps) {
        await unlockPowerUp(powerUp.id);
      }
    }

    AppLogger.info('Bundle unlocked: $bundleId');
  }

  /// Add tournament entries the DEVICE mints (the rewarded-ad Bronze
  /// entry, battle-pass rewards). Server grants are absorbed in
  /// [_applyBackendEntitlements] instead (they come through here only from
  /// a backend too old to report its grant ledger). Accepts a tier
  /// (`bronze`) or an entry id (`tournament_bronze`, which is what
  /// battle-pass rewards carry).
  Future<void> addTournamentEntry(
    String tournamentType, {
    int count = 1,
  }) async {
    switch (TournamentEntryLedger.tierOf(tournamentType)) {
      case 'bronze':
        emit(
          state.copyWith(
            bronzeTournamentEntries: state.bronzeTournamentEntries + count,
          ),
        );
        break;
      case 'silver':
        emit(
          state.copyWith(
            silverTournamentEntries: state.silverTournamentEntries + count,
          ),
        );
        break;
      case 'gold':
        emit(
          state.copyWith(
            goldTournamentEntries: state.goldTournamentEntries + count,
          ),
        );
        break;
    }
    await _saveTournamentEntries();
    AppLogger.info('Tournament entry added: $tournamentType x$count');
  }

  /// Use tournament entry
  Future<void> useTournamentEntry(String tournamentType, {int count = 1}) async {
    switch (tournamentType.toLowerCase()) {
      case 'bronze':
        if (state.bronzeTournamentEntries >= count) {
          emit(
            state.copyWith(
              bronzeTournamentEntries: state.bronzeTournamentEntries - count,
            ),
          );
        }
        break;
      case 'silver':
        if (state.silverTournamentEntries >= count) {
          emit(
            state.copyWith(
              silverTournamentEntries: state.silverTournamentEntries - count,
            ),
          );
        }
        break;
      case 'gold':
        if (state.goldTournamentEntries >= count) {
          emit(
            state.copyWith(
              goldTournamentEntries: state.goldTournamentEntries - count,
            ),
          );
        }
        break;
    }
    await _saveTournamentEntries();
    AppLogger.info('Tournament entry used: $tournamentType x$count');
  }

  Future<void> _saveTournamentEntries() async {
    await _storageService.setTournamentEntries(
      bronze: state.bronzeTournamentEntries,
      silver: state.silverTournamentEntries,
      gold: state.goldTournamentEntries,
    );
  }

  // Convenience checker methods (delegate to state)
  bool isThemeUnlocked(GameTheme theme) => state.isThemeUnlocked(theme);
  bool isSkinUnlocked(String skinId) => state.isSkinUsable(skinId);
  bool isTrailUnlocked(String trailId) => state.isTrailUsable(trailId);
  bool isPowerUpUnlocked(String powerUpId) =>
      state.isPowerUpUnlocked(powerUpId);
  bool isBundleOwned(String bundleId) => state.isBundleOwned(bundleId);
  bool hasTournamentEntry(String type) => state.hasTournamentEntry(type);

  /// Sync premium entitlements from backend.
  /// Merges server-side entitlements into local state so purchases made on
  /// other devices or granted server-side are reflected.
  Future<void> syncWithBackend() async {
    try {
      final apiService = ApiService();
      if (!apiService.isAuthenticated) return;

      // Wait for the cubit to finish hydrating before applying backend
      // state. _applyBackendEntitlements gates several branches on the
      // current in-memory state — most importantly the revocation block
      // (`is_premium == false && state.tier == PremiumTier.pro`). If the
      // sync fires before initialize() reads `isPremiumActive=true` from
      // disk, `state.tier` is still the default `free` and the gate
      // misses, leaving the revocation unpersisted. AuthCubit only fires
      // the post-auth sync once per UID (`_lastSyncedUid` guard), so a
      // missed downgrade then persists until the user signs out/in.
      if (state.status != PremiumStatus.ready) {
        try {
          await stream
              .firstWhere((s) => s.status == PremiumStatus.ready)
              .timeout(const Duration(seconds: 10));
        } catch (_) {
          AppLogger.warning(
            'PremiumCubit not ready within 10s — skipping backend sync; '
            'will retry on next launch',
          );
          return;
        }
      }

      final data = await apiService.getPremiumContent();
      if (data == null) return;

      await _applyBackendEntitlements(data);
      AppLogger.info(
        'Premium state synced with backend (is_premium=${data['is_premium']}, '
        'local_tier=${state.tier.name})',
      );
    } catch (e) {
      AppLogger.error('Error syncing premium state with backend', e);
    }
  }

  /// Re-evaluate the LOCAL Pro entitlement against its stored expiry,
  /// with NO network call. This complements [syncWithBackend], which can
  /// only downgrade when online AND the server says is_premium=false.
  ///
  /// The gap it closes: a subscription that lapses while the device is
  /// offline (or while the app sits foregrounded for a long time). Once
  /// the stored — now server-authoritative, see [_applyBackendEntitlements]
  /// — expiry passes, this drops the user to free on the next resume even
  /// with no connectivity. Reading [StorageService.isPremiumActive] flips
  /// the persisted flag + enqueues a sync_outbox row when the expiry is in
  /// the past; the Drift watch then re-projects tier=free into state, and
  /// the explicit emit below makes the downgrade take effect immediately.
  Future<void> recheckLocalExpiry() async {
    if (state.status != PremiumStatus.ready) return;
    // Temporary unlocks that ran out while the app was in the background.
    // Their fallback runs from the expirations listener.
    await _temporaryGrants?.pruneExpired();
    // Before the Pro early-return: a free player's equipped theme can stop
    // being usable too (the Miami Nights free window ends Dec 8 2026).
    await ensureEquippedThemeAllowed();
    if (state.tier != PremiumTier.pro) return;
    final stillActive = await _storageService.isPremiumActive();
    if (!stillActive && state.tier == PremiumTier.pro) {
      AppLogger.info(
        'Local Pro expiry passed (${state.subscriptionExpiry}) — '
        'downgrading to free without waiting for the backend',
      );
      emit(state.copyWith(tier: PremiumTier.free));
      _coinsCubit?.updatePremiumMultiplier(false, state.hasBattlePass);
    }
  }

  /// Drop the equipped theme to Classic if the player can no longer use
  /// it, with no network call.
  ///
  /// The backend sync ([_applyBackendEntitlements]) runs the same fallback,
  /// but only for a signed-in player who is online. A theme can also stop
  /// being usable on the clock alone: Miami Nights is free for everyone
  /// until [PremiumContent.miamiNightsFreeUntil], then paid. Without this
  /// a player who was offline, never signed in, or had the app open over
  /// that midnight kept it for free indefinitely. Runs at startup and on
  /// every resume ([recheckLocalExpiry]). Never throws.
  Future<void> ensureEquippedThemeAllowed() async {
    try {
      if (!getIt.isRegistered<ThemeCubit>()) return;
      final themeCubit = getIt<ThemeCubit>();
      if (!themeCubit.state.isReady) {
        // Cold start: let the ThemeCubit finish loading the stored theme,
        // or the fallback would be overwritten by it.
        await themeCubit.stream
            .firstWhere((s) => s.isReady)
            .timeout(const Duration(seconds: 10));
      }
      await themeCubit.applyFallbackIfThemeRevoked(state);
    } catch (e) {
      AppLogger.warning('Local theme access check failed: $e');
    }
  }

  /// Apply entitlements returned by the backend to local state.
  ///
  /// AUTHORITATIVE sync: the server is the source of truth for ownership.
  /// If a refund/chargeback/revocation removes an item server-side, the
  /// local owned-set is pruned to match, and any currently-equipped item
  /// that's no longer owned falls back to the default (Classic skin /
  /// "none" trail / Classic theme). Without this, a user whose payment
  /// was reversed would keep using premium cosmetics indefinitely.
  ///
  /// Defensive: only prune a list if the server actually sent it. A
  /// missing key (network error reading one section) leaves the local
  /// set alone rather than wiping everything.
  Future<void> _applyBackendEntitlements(Map<String, dynamic> data) async {
    // ---- Owned themes ----
    if (data['owned_themes'] is List) {
      final serverThemeNames =
          (data['owned_themes'] as List).whereType<String>().toSet();
      // The server sends product ids ("crystal_theme"); GameTheme.name is
      // the display name ("Crystal"). Matching only on the name dropped
      // every individually bought theme from state on each sync.
      final serverThemes = serverThemeNames
          .map((name) =>
              PremiumContent.themeProductIds[name] ??
              GameTheme.values.where((t) => t.name == name).firstOrNull)
          .whereType<GameTheme>()
          .toSet();
      if (serverThemes != state.ownedThemes) {
        emit(state.copyWith(ownedThemes: serverThemes));
        // Merge-only: locally-owned themes the server doesn't know
        // about (e.g., achievement rewards that bypass /premium-content)
        // are preserved, and we don't echo the server's data back.
        await _storageService.applyUnlockedThemesFromServer(
          serverThemes.map((t) => t.name).toList(),
        );
      }
    }

    // ---- Owned skins ----
    if (data['owned_skins'] is List) {
      await _adoptServerSkins(
        (data['owned_skins'] as List).whereType<String>().toSet(),
      );
    }

    // ---- Owned trails ----
    if (data['owned_trails'] is List) {
      await _adoptServerTrails(
        (data['owned_trails'] as List).whereType<String>().toSet(),
      );
    }

    // ---- Coin-priced cosmetics (server prices) ----
    final coinOffers = CoinCosmeticOffer.parseList(data['coin_cosmetics']);
    if (coinOffers != null) {
      _adoptCoinCatalog(coinOffers);
    }

    // ---- Owned bundles ----
    if (data['owned_bundles'] is List) {
      final serverBundles =
          (data['owned_bundles'] as List).whereType<String>().toSet();
      if (serverBundles != state.ownedBundles) {
        emit(state.copyWith(ownedBundles: serverBundles));
        await _storageService.applyUnlockedBundlesFromServer(
          serverBundles.toList(),
        );
      }
    }

    // ---- Tournament entries ----
    // Entries are the player's to keep: nothing here ever lowers a count.
    // The server reports its grant ledger; fold in the grants this device
    // has not absorbed yet (TournamentEntryLedger). Only an older backend
    // without the ledger falls back to raising each count to its total.
    final ledger = TournamentEntryLedger.parse(data['tournament_entry_ledger']);
    if (ledger != null) {
      await _absorbServerGrants(ledger);
    } else if (data['tournament_entries'] is Map) {
      final entries = data['tournament_entries'] as Map<String, dynamic>;
      for (final tier in TournamentEntryLedger.tiers) {
        final backendCount = (entries[tier] ?? 0) as int;
        final localCount = state.getTournamentEntryCount(tier);
        if (backendCount > localCount) {
          await addTournamentEntry(tier, count: backendCount - localCount);
        }
      }
    }

    // ---- Promo state (read first so the tier block can layer on top) ----
    // is_promo true => the user has free server-granted Pro.
    // The backend already merges promo + paid into a single is_premium /
    // subscription_expiry pair, so the tier-handling below works the same
    // for both — promo just adds the free-Pro badge + revocation timing.
    final isPromo = data['is_promo'] == true;
    final promoExpiresStr = data['promo_expires_at'] as String?;
    final promoExpires =
        promoExpiresStr != null ? DateTime.tryParse(promoExpiresStr) : null;
    final promoSource = data['promo_source'] as String?;
    if (isPromo != state.isOnPromo ||
        promoExpires != state.promoExpiresAt ||
        promoSource != state.promoSource) {
      if (isPromo) {
        emit(state.copyWith(
          isOnPromo: true,
          promoExpiresAt: promoExpires,
          promoSource: promoSource,
        ));
      } else {
        emit(state.copyWith(clearPromo: true));
      }
    }

    // ---- Subscription tier ----
    if (data['is_premium'] == true) {
      final expiryStr = data['subscription_expiry'] as String?;
      final expiry = expiryStr != null ? DateTime.tryParse(expiryStr) : null;
      // The server is authoritative for the REAL subscription end date.
      // Adopt whatever it sends — EARLIER or later — rather than the old
      // max-merge that only ever extended the local expiry. The previous
      // behaviour let the optimistic +30d/+365d guess from
      // _handlePremiumPurchased outlive the true subscription: a cancelled
      // or short (test) sub kept Pro alive locally until an explicit
      // is_premium=false arrived, and OFFLINE it never expired at all.
      // Storing the true expiry lets the local self-expiry
      // (StoreDao.isPremiumActive / PremiumState.isSubscriptionExpired)
      // drop the user to free at the correct moment, even with no network.
      if (expiry != null && expiry.isAfter(DateTime.now())) {
        if (state.tier != PremiumTier.pro ||
            state.subscriptionExpiry != expiry) {
          emit(state.copyWith(
            tier: PremiumTier.pro,
            subscriptionExpiry: expiry,
          ));
          // Atomic write: setPremiumExpirationDate derives the active flag
          // from expiry-vs-now and persists BOTH fields in one transaction.
          // A bare setPremiumActive(true) would null the expiry column.
          await _storageService.setPremiumExpirationDate(
            expiry.toIso8601String(),
          );
        }
      }
      // is_premium=true with an absent/already-past expiry is a backend
      // contract violation (GetPremiumContent only reports true when the
      // expiry is in the future). Don't grant Pro off it here — the local
      // self-expiry and the is_premium==false branch settle that case.
    } else if (data['is_premium'] == false && state.tier == PremiumTier.pro) {
      // Subscription lapsed or was revoked. Downgrade tier locally so
      // paywall gating reactivates immediately, then also revert the
      // per-feature state that depended on Pro. The backend
      // EntitlementRecomputer already pruned Pro's implicit OwnedThemes /
      // OwnedCosmetics on the server — the sections above have already
      // mirrored those down. What remains here is the client-only
      // bookkeeping that nothing else touches.
      //
      // Tournament entries are NOT touched: they are the player's to keep,
      // like Pro's power-up grant, whether Pro granted them or they were
      // bought. A lapse takes the perks, never the entries.
      emit(state.copyWith(tier: PremiumTier.free));
      _storageService.setPremiumActive(false);

      // Coin multiplier: drop from 2x / 2.25x back to 1.0x. Without this
      // the player keeps earning at Pro rate until the next app start.
      _coinsCubit?.updatePremiumMultiplier(false, state.hasBattlePass);

      // Power-up inventory: pull fresh from the server so the wiped Pro
      // power-up charges land locally without waiting for the next
      // PowerUpCubit refresh trigger.
      unawaited(getIt<PowerUpCubit>().loadInventory());
    }

    // ---- Equipped-cosmetic restore (reinstall / device-switch) ----
    // Same rules as before: only adopt backend's selection if the local
    // choice is still at the default.
    final backendSkinId = data['selected_skin_id'] as String?;
    if (backendSkinId != null &&
        backendSkinId.isNotEmpty &&
        state.selectedSkinId == 'classic' &&
        backendSkinId != 'classic') {
      await selectSkin(backendSkinId);
    }
    final backendTrailId = data['selected_trail_id'] as String?;
    if (backendTrailId != null &&
        backendTrailId.isNotEmpty &&
        state.selectedTrailId == 'none' &&
        backendTrailId != 'none') {
      await selectTrail(backendTrailId);
    }
    final backendThemeId = data['selected_theme_id'] as String?;
    if (backendThemeId != null && backendThemeId.isNotEmpty) {
      try {
        await getIt<ThemeCubit>().applyEquippedThemeFromBackend(backendThemeId);
      } catch (e) {
        AppLogger.warning('Failed to apply backend theme: $e');
      }
    }

    // ---- Revocation fallback ----
    // If the user was equipped on a cosmetic they no longer own (refund,
    // chargeback, etc.), drop back to the default so the game doesn't
    // keep rendering a paid item they shouldn't have. Pro subscribers
    // implicitly own all premium themes, so the theme fallback only
    // applies to free-tier users.
    await _ensureSeasonCosmeticsLoaded();
    // Temporary unlocks and Season claims count: neither is in the
    // server's owned sets, so a strict check would strip a trial skin on
    // every sync.
    // Sprout comes from the statistics, which may not have loaded yet, and
    // no server can take it back.
    if (state.selectedSkinId != 'classic' &&
        state.selectedSkinId != FirstGoals.rewardSkinId &&
        !state.isSkinUsable(state.selectedSkinId)) {
      AppLogger.info(
          'Equipped skin "${state.selectedSkinId}" no longer owned — falling back to classic');
      await selectSkin('classic');
    }
    if (state.selectedTrailId != 'none' &&
        !state.isTrailUsable(state.selectedTrailId)) {
      AppLogger.info(
          'Equipped trail "${state.selectedTrailId}" no longer owned — falling back to none');
      await selectTrail('none');
    }
    try {
      await getIt<ThemeCubit>().applyFallbackIfThemeRevoked(state);
    } catch (e) {
      AppLogger.warning('Failed to evaluate theme revocation fallback: $e');
    }
  }

  /// Folds the server's tournament-entry grants this device hasn't absorbed
  /// into its own counts — Pro's per-period entries, purchased entries —
  /// writing each tier's count and absorbed counter together through Drift
  /// (one transaction, one outbox row), so the push that follows tells the
  /// server they're in.
  ///
  /// Runs one at a time: the resume refresh and the post-auth sync can both
  /// fetch premium-content at once, and two absorbs reading the same
  /// absorbed counter would add the same grant twice.
  Future<void> _absorbServerGrants(Map<String, ServerTierLedger> ledger) {
    final run = _absorbing.then((_) => _absorbServerGrantsNow(ledger));
    _absorbing = run.catchError((Object _) {});
    return run;
  }

  Future<void> _absorbing = Future.value();

  Future<void> _absorbServerGrantsNow(Map<String, ServerTierLedger> ledger) async {
    final counts = await _storageService.getTournamentEntries();
    final absorbed = await _storageService.getTournamentGrantsAbsorbed();
    final changes = <String, ({int count, int absorbed})>{};
    for (final entry in ledger.entries) {
      final next = TournamentEntryLedger.absorb(
        count: counts[entry.key] ?? 0,
        absorbed: absorbed[entry.key],
        server: entry.value,
      );
      if (next != null) {
        changes[entry.key] = (count: next.count, absorbed: next.absorbed);
      }
    }
    if (changes.isEmpty) return;

    await _storageService.absorbTournamentGrants(changes);
    emit(state.copyWith(
      bronzeTournamentEntries: changes['bronze']?.count,
      silverTournamentEntries: changes['silver']?.count,
      goldTournamentEntries: changes['gold']?.count,
    ));
    AppLogger.info('Absorbed server tournament-entry grants: $changes');
  }

  /// The server's owned-skin list replaces the in-memory set (it is
  /// authoritative: refunds prune). Drift is merged, never echoed back.
  Future<void> _adoptServerSkins(Set<String> serverSkins) async {
    if (serverSkins == state.ownedSkins) return;
    emit(state.copyWith(ownedSkins: serverSkins));
    await _storageService.applyUnlockedSkinsFromServer(serverSkins.toList());
  }

  /// Trail twin of [_adoptServerSkins].
  Future<void> _adoptServerTrails(Set<String> serverTrails) async {
    if (serverTrails == state.ownedTrails) return;
    emit(state.copyWith(ownedTrails: serverTrails));
    await _storageService.applyUnlockedTrailsFromServer(serverTrails.toList());
  }

  /// Runs the premium-content apply on [data], as a backend sync would.
  @visibleForTesting
  Future<void> applyBackendEntitlementsForTest(Map<String, dynamic> data) =>
      _applyBackendEntitlements(data);

  // ==================== Season-claimed cosmetics ====================

  /// The Season rewards the player has claimed (derived by BattlePassCubit
  /// from its claimed tiers). Overlaid on ownership; never stored or synced.
  void applySeasonCosmetics(SeasonCosmetics season) {
    if (isClosed || season == state.seasonCosmetics) return;
    emit(state.copyWith(seasonCosmetics: season));
  }

  /// Before deciding what a sync revoked, make sure the Season overlay is
  /// loaded: on a cold start the post-auth sync can land before the battle
  /// pass has read its claims, and an empty overlay would unequip a
  /// Season skin.
  Future<void> _ensureSeasonCosmeticsLoaded() async {
    if (!getIt.isRegistered<BattlePassCubit>()) return;
    final bp = getIt<BattlePassCubit>();
    if (bp.state.status != BattlePassStatus.ready) {
      try {
        await bp.stream
            .firstWhere((s) => s.status == BattlePassStatus.ready)
            .timeout(const Duration(seconds: 5));
      } catch (_) {
        // Not ready: fall through with whatever overlay we have.
      }
    }
    applySeasonCosmetics(BattlePassCubit.seasonCosmeticsOf(bp.state));
  }

  // ==================== Coin-priced cosmetics ====================

  /// Refresh the coin price list from GET /cosmetics/coin-catalog (the
  /// store calls this on open; premium-content also carries it).
  Future<void> refreshCoinCatalog(CoinCosmeticsApi api) async {
    if (!api.isAuthenticated) return;
    final offers = await api.catalog();
    if (offers == null || isClosed) return;
    _adoptCoinCatalog(offers);
  }

  /// A server price list: show it and keep it for offline starts.
  void _adoptCoinCatalog(List<CoinCosmeticOffer> offers) {
    _coinCatalogHydrated = true;
    emit(state.copyWith(coinCosmetics: offers));
    unawaited(_coinCatalogCache?.save(offers));
  }

  /// Set once a server list arrived, so a slow cache read never overwrites
  /// fresher prices.
  bool _coinCatalogHydrated = false;

  Future<void> _hydrateCoinCatalog() async {
    final cache = _coinCatalogCache;
    if (cache == null || _coinCatalogHydrated) return;
    final cached = await cache.load();
    if (cached == null || isClosed || _coinCatalogHydrated) return;
    emit(state.copyWith(coinCosmetics: cached));
  }

  /// A coin purchase succeeded on the server: adopt its owned lists through
  /// the same path premium-content uses (so the next sync agrees), and mark
  /// the offer owned. No unlock row is written to the outbox: the server
  /// already holds the ownership, and refuses that marker from clients.
  Future<void> applyCoinCosmeticPurchase(
    CoinCosmeticOffer offer,
    CoinBuyOutcome outcome,
  ) async {
    final skins = outcome.ownedSkins;
    final trails = outcome.ownedTrails;
    if (skins != null) await _adoptServerSkins(skins.toSet());
    if (trails != null) await _adoptServerTrails(trails.toSet());
    // Belt and braces: the item itself, even if a list was missing.
    switch (offer.type) {
      case 'skin':
        if (!state.ownedSkins.contains(offer.id)) {
          await _adoptServerSkins({...state.ownedSkins, offer.id});
        }
      case 'trail':
        if (!state.ownedTrails.contains(offer.id)) {
          await _adoptServerTrails({...state.ownedTrails, offer.id});
        }
      case 'theme':
        final theme = PremiumContent.themeProductIds[offer.id] ??
            TemporaryGrant.themeFromGrantId(offer.id);
        if (theme != null && !state.ownedThemes.contains(theme)) {
          final themes = {...state.ownedThemes, theme};
          emit(state.copyWith(ownedThemes: themes));
          await _storageService.applyUnlockedThemesFromServer(
            themes.map((t) => t.name).toList(),
          );
        }
    }
    emit(state.copyWith(
      coinCosmetics: [
        for (final o in state.coinCosmetics)
          o.type == offer.type && o.id == offer.id ? o.copyWith(owned: true) : o,
      ],
    ));
  }

  // ==================== Temporary unlocks ====================
  //
  // The daily-bonus premium theme and the "watch 2 ads, wear it for a day"
  // trials. They live in TemporaryGrantsService (device-local, never
  // synced) and are projected into state.temporaryUnlocks, which the
  // isXUnlocked / isXUsable checks read. They never touch ownedThemes /
  // ownedSkins / ownedTrails, the UnlockedItems table or the outbox.

  Future<void> _wireTemporaryGrants() async {
    final grants = _temporaryGrants;
    if (grants == null) return;
    _grantChangesSub ??= grants.changes.listen(_projectGrants);
    _grantExpirySub ??= grants.expirations.listen((expired) {
      unawaited(
        _fallBackFromExpired(expired).catchError((Object e) {
          AppLogger.warning('Temporary unlock fallback failed: $e');
        }),
      );
    });
    // load() announces grants that ran out while the app was closed on
    // the expirations stream, so they fall back like any other expiry.
    await grants.load();
    _projectGrants(grants.ledger);
  }

  void _projectGrants(TemporaryGrantLedger ledger) {
    final grants = _temporaryGrants;
    if (grants == null || isClosed) return;
    emit(state.copyWith(temporaryUnlocks: ledger.cosmeticUnlocks(grants.now())));
  }

  /// Put back what the player had before an expired grant, or the default,
  /// for every expired cosmetic they are still wearing.
  Future<void> _fallBackFromExpired(List<TemporaryGrant> expired) async {
    final grants = _temporaryGrants;
    if (grants != null) _projectGrants(grants.ledger);
    for (final g in expired) {
      final previous = g.previousId;
      switch (g.kind) {
        case TemporaryGrantKind.skin:
          if (state.selectedSkinId != g.id || state.isSkinUsable(g.id)) break;
          final back = previous != null &&
                  (previous == 'classic' || state.isSkinUsable(previous))
              ? previous
              : 'classic';
          AppLogger.info('Temporary skin ${g.id} expired, back to $back');
          await selectSkin(back);
        case TemporaryGrantKind.trail:
          if (state.selectedTrailId != g.id || state.isTrailUsable(g.id)) {
            break;
          }
          final back = previous != null &&
                  (previous == 'none' || state.isTrailUsable(previous))
              ? previous
              : 'none';
          AppLogger.info('Temporary trail ${g.id} expired, back to $back');
          await selectTrail(back);
        case TemporaryGrantKind.theme:
          final theme = TemporaryGrant.themeFromGrantId(g.id);
          if (theme != null) await _restoreThemeAfterGrant(theme, previous);
        case TemporaryGrantKind.xpBoost:
          break;
      }
    }
  }

  Future<void> _restoreThemeAfterGrant(
    GameTheme theme,
    String? previousId,
  ) async {
    if (!getIt.isRegistered<ThemeCubit>()) return;
    final themeCubit = getIt<ThemeCubit>();
    if (!themeCubit.state.isReady) {
      // On a cold start the ThemeCubit may still be loading the (expired)
      // theme from Drift; wait for it so the fallback isn't overwritten.
      try {
        await themeCubit.stream
            .firstWhere((s) => s.isReady)
            .timeout(const Duration(seconds: 10));
      } catch (_) {
        return;
      }
    }
    if (themeCubit.state.currentTheme != theme) return;
    if (state.isThemeUnlocked(theme)) return; // bought it, or Pro
    final previous =
        previousId == null ? null : TemporaryGrant.themeFromGrantId(previousId);
    final target = previous != null && state.isThemeUnlocked(previous)
        ? previous
        : GameTheme.classic;
    AppLogger.info('Temporary theme $theme expired, back to $target');
    await themeCubit.setTheme(target);
  }

  /// The premium theme day 7 of the daily bonus lends: one the player can't
  /// use yet, rotating weekly so a long streak sees different ones. Never
  /// Miami Nights (it isn't in [PremiumContent.premiumThemes]). Null when
  /// every candidate is already unlocked (Pro, or bought them all).
  static GameTheme? pickDailyBonusTheme(PremiumState s, DateTime now) {
    final candidates = PremiumContent.premiumThemes
        .where((t) => !s.isThemeUnlocked(t))
        .toList();
    if (candidates.isEmpty) return null;
    final day = DateTime.utc(now.year, now.month, now.day)
            .millisecondsSinceEpoch ~/
        Duration.millisecondsPerDay;
    return candidates[(day ~/ 7) % candidates.length];
  }

  /// Day 7 of the daily bonus: a premium theme for 24 hours. Returns the
  /// theme, or null when there was nothing to lend.
  ///
  /// The theme is unlocked, NOT equipped (owner, 2026-12-17: switching the
  /// player's look without asking is wrong). Home asks "try it now?" once
  /// the bonus popup closes ([takeDailyBonusThemeOffer]); the player can
  /// also pick it from the theme pickers for the whole 24 hours.
  Future<GameTheme?> grantDailyBonusTheme() async {
    final grants = _temporaryGrants;
    if (grants == null || !getIt.isRegistered<ThemeCubit>()) return null;
    final now = grants.now();
    final theme = pickDailyBonusTheme(state, now);
    if (theme == null) return null;
    final themeCubit = getIt<ThemeCubit>();
    await grants.grant(TemporaryGrant(
      kind: TemporaryGrantKind.theme,
      id: TemporaryGrant.themeGrantId(theme),
      expiresAt: now.add(TemporaryGrant.duration),
      source: TemporaryGrantSource.dailyBonus,
      previousId: TemporaryGrant.themeGrantId(themeCubit.state.currentTheme),
    ));
    _projectGrants(grants.ledger);
    _pendingBonusThemeOffer = theme;
    return theme;
  }

  GameTheme? _pendingBonusThemeOffer;

  /// The theme day 7 just lent, once: Home shows the "try it now?" offer
  /// for it and nothing else does. Null when there is nothing to offer, or
  /// the loan is no longer usable (expired, or the theme was bought).
  GameTheme? takeDailyBonusThemeOffer() {
    final theme = _pendingBonusThemeOffer;
    _pendingBonusThemeOffer = null;
    if (theme == null || !state.hasTemporaryTheme(theme)) return null;
    return theme;
  }

  /// The player accepted the day-7 offer: put the lent theme on. Local
  /// only, like every temporary grant; when the loan expires the theme
  /// worn before the grant comes back.
  Future<void> tryDailyBonusTheme(GameTheme theme) async {
    if (!getIt.isRegistered<ThemeCubit>()) return;
    if (!state.isThemeUnlocked(theme)) return;
    await getIt<ThemeCubit>().setTheme(theme, pushToBackend: false);
  }

  /// The second rewarded ad of a "try it for a day" was watched: unlock
  /// [kind]/[id] for 24 hours and put it on.
  Future<void> grantCosmeticTrial(TemporaryGrantKind kind, String id) async {
    final grants = _temporaryGrants;
    if (grants == null) return;
    final now = grants.now();
    final ThemeCubit? themeCubit =
        getIt.isRegistered<ThemeCubit>() ? getIt<ThemeCubit>() : null;
    final String? previous = switch (kind) {
      TemporaryGrantKind.skin => state.selectedSkinId,
      TemporaryGrantKind.trail => state.selectedTrailId,
      TemporaryGrantKind.theme => themeCubit == null
          ? null
          : TemporaryGrant.themeGrantId(themeCubit.state.currentTheme),
      TemporaryGrantKind.xpBoost => null,
    };
    if (kind == TemporaryGrantKind.xpBoost) return;
    await grants.grant(TemporaryGrant(
      kind: kind,
      id: id,
      expiresAt: now.add(TemporaryGrant.duration),
      source: TemporaryGrantSource.adTrial,
      previousId: previous,
    ));
    _projectGrants(grants.ledger);
    switch (kind) {
      case TemporaryGrantKind.skin:
        await selectSkin(id);
      case TemporaryGrantKind.trail:
        await selectTrail(id);
      case TemporaryGrantKind.theme:
        final theme = TemporaryGrant.themeFromGrantId(id);
        if (theme != null && themeCubit != null) {
          await themeCubit.setTheme(theme, pushToBackend: false);
        }
      case TemporaryGrantKind.xpBoost:
        break;
    }
    _analytics.trackCosmeticTrial(
      stage: 'unlocked',
      cosmeticType: kind.name,
      cosmeticId: id,
    );
  }

  /// Clear error
  void clearError() {
    emit(state.copyWith(clearError: true));
  }

  /// Get purchase history
  Future<List<Map<String, dynamic>>> getPurchaseHistory() async {
    // Return purchase history from storage or service
    final purchases = _purchaseService.purchases;
    return purchases
        .map(
          (p) => {
            'productId': p.productId,
            'purchaseId': p.id,
            'transactionDate': p.transactionDate,
            'status': p.purchaseState.value,
          },
        )
        .toList();
  }

  @override
  Future<void> close() {
    _statistics?.removeListener(_onStatistics);
    _purchaseStatusSubscription?.cancel();
    _premiumStatusWatch?.cancel();
    _grantChangesSub?.cancel();
    _grantExpirySub?.cancel();
    return super.close();
  }

  /// Subscribe to the `premium_status` Drift singleton so any later
  /// write (snapshot apply on first sign-in, purchase echo, server
  /// reconcile) reactively re-projects into [state]. Emits immediately
  /// with the current row on subscribe, which is fine — that's the
  /// same data initialize() just loaded synchronously.
  void _wireDriftWatch() {
    _premiumStatusWatch?.cancel();
    _premiumStatusWatch =
        _storageService.storeDao.watchPremiumStatus().listen((_) {
      if (_reloadingFromDrift) return;
      _reloadingFromDrift = true;
      _reloadEntitlementFromDrift()
          .catchError((Object e) {
            AppLogger.error('PremiumStatus Drift-watch reload failed', e);
          })
          .whenComplete(() => _reloadingFromDrift = false);
    });
  }

  /// Re-read the Pro entitlement fields from Drift and emit a new
  /// state. Owned-items lists are intentionally NOT re-read here —
  /// those land in the UnlockedItems table, not PremiumStatus, and
  /// the snapshot apply path already calls [_storageService.setX]
  /// helpers which trigger Drift writes the screens re-read on next
  /// navigation. Keeping this method tight to the fields the watch
  /// is actually firing for.
  Future<void> _reloadEntitlementFromDrift() async {
    final isPremiumActive = await _storageService.isPremiumActive();
    final expiryDateStr = await _storageService.getPremiumExpirationDate();
    final tournamentEntries = await _storageService.getTournamentEntries();

    DateTime? expiryDate;
    if (expiryDateStr != null) {
      expiryDate = DateTime.tryParse(expiryDateStr);
    }

    final newTier = isPremiumActive ? PremiumTier.pro : PremiumTier.free;
    final entitlementChanged = state.tier != newTier ||
        state.subscriptionExpiry != expiryDate;

    if (!entitlementChanged &&
        state.bronzeTournamentEntries == (tournamentEntries['bronze'] ?? 0) &&
        state.silverTournamentEntries == (tournamentEntries['silver'] ?? 0) &&
        state.goldTournamentEntries == (tournamentEntries['gold'] ?? 0)) {
      // No-op emit — Drift wrote the same values back to disk (common
      // on echoed pushes / reseed flows).
      return;
    }

    emit(state.copyWith(
      tier: newTier,
      subscriptionExpiry: expiryDate,
      bronzeTournamentEntries: tournamentEntries['bronze'] ?? 0,
      silverTournamentEntries: tournamentEntries['silver'] ?? 0,
      goldTournamentEntries: tournamentEntries['gold'] ?? 0,
    ));
  }
}
