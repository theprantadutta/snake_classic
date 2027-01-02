import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart' show kDebugMode, visibleForTesting;
import 'package:flutter_inapp_purchase/flutter_inapp_purchase.dart';
import 'package:get_it/get_it.dart';
import 'package:snake_classic/presentation/bloc/power_up/power_up_cubit.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/logger.dart';
import 'ads/ad_service.dart';
import 'analytics/analytics_facade.dart';
import 'api_service.dart';
import 'connectivity_service.dart';
import 'purchases/pro_sale.dart';
import 'purchases/product_ids.dart';
import 'purchases/purchase_mapping.dart' as mapping;
import 'purchases/purchase_mapping.dart' show OwnedSubscription, VerifyOutcome;

export 'purchases/product_ids.dart';
export 'purchases/purchase_mapping.dart' show OwnedSubscription, VerifyOutcome;

/// What became of a purchase, as far as the store is concerned.
enum PurchaseResult {
  /// Paid. Delivery follows once our backend has checked it.
  bought,

  /// A plan change that starts when the paid period ends.
  scheduled,

  /// Ordered, not paid yet (cash, carrier billing, parental approval).
  pending,

  /// The player backed out.
  canceled,

  /// Refused; reported on [PurchaseService.purchaseStatusStream].
  failed,

  /// Another purchase is still open; this tap did nothing.
  busy,

  /// The store can't be reached, or there is nothing to buy.
  unavailable;

  bool get isAccepted => this == bought || this == scheduled;
}

/// One purchase, from the tap to the store's answer.
class _PurchaseFlow {
  _PurchaseFlow(this.productId);

  final String productId;
  final Completer<PurchaseResult> _done = Completer<PurchaseResult>();

  Future<PurchaseResult> get result => _done.future;
  bool get isDone => _done.isCompleted;

  void finish(PurchaseResult result) {
    if (!_done.isCompleted) _done.complete(result);
  }
}

/// Store purchases on top of flutter_inapp_purchase (OpenIAP): Play Billing
/// Library 9.1 on Android, StoreKit 2 on iOS.
///
/// The flow, in the order OpenIAP prescribes:
///
///  1. listeners are attached, THEN the store connection is opened;
///  2. products are fetched;
///  3. a purchase is requested — the outcome arrives on the listeners, never
///     as a return value;
///  4. every purchase the store reports as paid is verified by our backend
///     (Google Play Developer API / Apple's signed transaction) before
///     anything is delivered;
///  5. only then is the store transaction finished: consumed for coin packs
///     and tournament entries, acknowledged for everything else. Play
///     refunds anything left unacknowledged for three days, which is the
///     right end for a purchase we could not verify.
///
/// A purchase the store reports as PENDING (cash, carrier billing, parental
/// approval) is neither delivered nor finished; the store re-reports it as
/// paid once the money clears and [reconcileStoreState] picks it up.
class PurchaseService {
  static final PurchaseService _instance = PurchaseService._internal();
  factory PurchaseService() => _instance;
  PurchaseService._internal() : _iap = FlutterInappPurchase.instance;

  /// A service on a stand-in store.
  @visibleForTesting
  PurchaseService.forTest(this._iap);

  final FlutterInappPurchase _iap;
  StreamSubscription<Purchase>? _purchaseSub;
  StreamSubscription<PurchaseError>? _errorSub;

  bool _isAvailable = false;
  bool _isInitialized = false;
  List<ProductCommon> _products = [];
  final List<Purchase> _purchases = [];
  bool _purchasePending = false;
  String? _queryProductError;
  bool _reconciling = false;

  /// The purchase whose store sheet is open, or null. The stores take one at
  /// a time. Play normally reports a backed-out sheet as a user-cancelled
  /// error, but not always; app-resume (see [notifyAppResumed]) is the safety
  /// net that ends a stuck one.
  _PurchaseFlow? _flow;

  /// The product last asked for, for a store error that names none and
  /// arrives after its flow has ended.
  String? _lastFlowProductId;
  Timer? _resumeCancelWatchdog;

  /// Grace window after the app resumes from the billing sheet — a genuine
  /// purchase often delivers its event a beat after resume, so we wait this
  /// long for a real terminal event before treating a still-in-flight
  /// product as a silent cancel.
  static const Duration _resumeCancelGrace = Duration(seconds: 3);

  /// SharedPreferences key for persisted pending verifications.
  static const String _pendingVerificationsKey =
      'pending_purchase_verifications';

  /// SharedPreferences key for delivered purchase IDs (deduplication).
  /// Prevents double-delivery if the app crashes between delivery and
  /// finishing the transaction, and stops store replays (StoreKit replays
  /// unfinished transactions every launch; Play reports every owned item on
  /// every query) from delivering twice.
  static const String _deliveredPurchaseIdsKey = 'delivered_purchase_ids';

  /// In-memory set of already-delivered purchase IDs.
  final Set<String> _deliveredPurchaseIds = {};

  /// Purchases the backend refused this session. Left unfinished on Android
  /// so Play refunds them, they would otherwise be re-verified on every
  /// reconcile until then.
  final Set<String> _rejectedThisSession = {};

  /// Of those, the ones the backend refused because a different Snake
  /// Classic account bought them, and how many the current restore has met
  /// (see [restorePurchases]).
  final Set<String> _otherAccountThisSession = {};
  int _otherAccountHits = 0;

  /// Purchases being verified right now, by identity. The purchase-stream
  /// event and the app-resume reconcile both see a fresh purchase within
  /// the same second (the billing sheet closing IS the resume), and without
  /// this both would verify it, both would deliver it, and the backend
  /// would see the same receipt twice at once.
  final Set<String> _fulfilling = {};

  // Getters
  bool get isAvailable => _isAvailable;
  List<ProductCommon> get products => _products;
  List<Purchase> get purchases => _purchases;
  bool get purchasePending => _purchasePending;
  String? get queryProductError => _queryProductError;

  // Stream controllers for UI updates
  final StreamController<bool> _purchasePendingController =
      StreamController<bool>.broadcast();
  final StreamController<List<ProductCommon>> _productsController =
      StreamController<List<ProductCommon>>.broadcast();
  final StreamController<String> _purchaseStatusController =
      StreamController<String>.broadcast();

  /// Lazily resolve [AnalyticsFacade] from GetIt — null-safe so the service
  /// stays usable in tests / before DI bootstrap completes.
  AnalyticsFacade? get _analytics {
    if (!GetIt.I.isRegistered<AnalyticsFacade>()) return null;
    return GetIt.I<AnalyticsFacade>();
  }

  /// Categorise a product ID for analytics. Falls back to "other" so we never
  /// drop an event because of a product ID we forgot to map.
  String _productTypeFor(String productId) {
    final id = ProductIds.stripPrefix(productId);
    if (ProductIds.subscriptionIds.any(
      (s) => ProductIds.stripPrefix(s) == id,
    )) {
      return 'subscription';
    }
    if (id.startsWith('coin_pack_')) return 'coins';
    if (id.startsWith('skin_')) return 'skin';
    if (id.startsWith('trail_')) return 'trail';
    if (id.endsWith('_theme') || id == 'premium_themes_bundle') return 'theme';
    if (id.contains('tournament')) return 'tournament_entry';
    if (id == 'remove_ads') return 'remove_ads';
    return 'other';
  }

  Stream<bool> get purchasePendingStream => _purchasePendingController.stream;
  Stream<List<ProductCommon>> get productsStream => _productsController.stream;
  Stream<String> get purchaseStatusStream => _purchaseStatusController.stream;

  // ==================== Catalog state (local prices) ====================
  //
  // Local prices ("BDT 290") come from the store's product details, which
  // Play Billing / StoreKit fetch over the network. Started offline, the app
  // has none, and every price falls back to the built-in USD amount. The
  // store screen tells the player so, and the catalog is fetched again as
  // soon as a connection is back (see [refreshCatalog]).

  final StreamController<void> _catalogController =
      StreamController<void>.broadcast();
  bool _loadingProducts = false;
  bool _refreshingCatalog = false;
  StreamSubscription<ConnectivitySnapshot>? _linkSub;
  LinkState? _lastLink;

  /// Fires when the product list, its loading state or billing availability
  /// changes.
  Stream<void> get catalogChanges => _catalogController.stream;

  /// True while product details are being fetched from the store.
  bool get isLoadingProducts => _loadingProducts || _refreshingCatalog;

  /// True once the store has returned product details, so prices are the
  /// store's local ones rather than the built-in USD fallbacks.
  bool get hasStorePrices => _products.isNotEmpty;

  void _emitCatalog() {
    if (!_catalogController.isClosed) _catalogController.add(null);
  }

  /// Prices older than this are fetched again. An app can stay in memory for
  /// days; without this it would miss a sale starting, or keep showing the
  /// sale price after it ended.
  static const Duration catalogMaxAge = Duration(hours: 6);
  DateTime? _catalogLoadedAt;

  bool get _catalogFresh {
    final at = _catalogLoadedAt;
    if (at == null || _products.isEmpty) return false;
    final age = DateTime.now().difference(at);
    return !age.isNegative && age < catalogMaxAge;
  }

  /// Fetch the store catalog again when it's missing (billing never
  /// connected, or an offline cold start) or older than [catalogMaxAge].
  /// Cheap and silent when prices are fresh; never throws, and a failed
  /// fetch keeps the prices already loaded.
  Future<void> refreshCatalog() async {
    if (!_isInitialized || _refreshingCatalog) return;
    if (_isAvailable && _catalogFresh) return;
    _refreshingCatalog = true;
    _emitCatalog();
    try {
      if (!_isAvailable) {
        if (!await _ensureConnected()) return;
      }
      await loadProducts().timeout(
        const Duration(seconds: 10),
        onTimeout: () => AppLogger.warning('Catalog refresh timed out'),
      );
    } catch (e) {
      AppLogger.warning('Catalog refresh failed: $e');
    } finally {
      _refreshingCatalog = false;
      _emitCatalog();
    }
  }

  /// Re-fetch the catalog whenever the device gets a network link back, so
  /// local prices replace the USD fallbacks without an app restart.
  void _watchConnectivity() {
    _linkSub ??= ConnectivityService().snapshots.listen((s) {
      final previous = _lastLink;
      _lastLink = s.link;
      if (s.link == LinkState.available && previous != LinkState.available) {
        unawaited(refreshCatalog());
      }
    });
  }

  /// Getter for the backend user id (a Guid string), wired from main.dart.
  String? Function()? _userIdGetter;

  /// Set a getter for the backend user id. Every purchase is tagged with it:
  /// on Android as the Play Billing obfuscatedAccountId, which Google echoes
  /// back to our RTDN webhook as obfuscatedExternalAccountId; on iOS as the
  /// StoreKit appAccountToken. That lets the backend map a cleared deferred
  /// payment (PENDING → paid) back to this user even if the app never
  /// reopens to re-verify. User identity is still carried via JWT on verify.
  void setUserIdGetter(String? Function() getUserId) {
    _userIdGetter = getUserId;
  }

  /// Whether the signed-in account holds a real credential (not anonymous).
  /// The backend refuses purchases for anonymous accounts
  /// (ANONYMOUS_ACCOUNT_PURCHASE_BLOCKED), so a pending verification is kept
  /// but not re-sent until this turns true, i.e. until the player signs in.
  /// Unset (tests, early start) counts as "yes", the old behaviour.
  bool Function()? _hasRealCredential;

  void setCredentialCheck(bool Function() hasRealCredential) {
    _hasRealCredential = hasRealCredential;
  }

  Future<void>? _retryInFlight;

  @visibleForTesting
  void listenToStore() {
    _purchaseSub = _iap.purchaseUpdatedListener.listen(
      (purchase) => unawaited(_onPurchaseUpdated(purchase)),
      onError: (Object e) => AppLogger.error('Purchase stream error', e),
    );
    _errorSub = _iap.purchaseErrorListener.listen(
      _onPurchaseError,
      onError: (Object e) =>
          AppLogger.error('Purchase error stream error', e),
    );
  }

  Future<void> initialize() async {
    // Idempotency guard — prevent double initialization when called from
    // both main.dart and PremiumCubit.initialize().
    if (_isInitialized) return;
    _isInitialized = true;

    try {
      AppLogger.info('Initializing Purchase Service...');

      // Load previously delivered purchase IDs for deduplication
      await _loadDeliveredPurchaseIds();

      // Listeners BEFORE the connection: StoreKit replays unfinished
      // transactions the moment the connection is up, and an event with
      // nobody listening is a purchase nobody delivers.
      listenToStore();

      _isAvailable = await _iap.initConnection().timeout(
        const Duration(seconds: 10),
      );
      if (!_isAvailable) {
        AppLogger.error('In-app purchases not available on this device');
        return;
      }

      await loadProducts().timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          AppLogger.warning(
            'loadProducts timed out — continuing without product data',
          );
        },
      );
      // The store's own inventory is deliberately NOT reconciled here.
      // Every owned item would be run through backend verification, and
      // the user isn't authenticated yet, so every call would 401 and the
      // purchases would pile up in the pending-verification queue. The
      // reconcile is triggered by AuthCubit once it transitions to
      // authenticated (see runPostAuthRestore below).

      AppLogger.info(
        'Purchase Service initialized successfully (post-auth reconcile pending)',
      );
      unawaited(maybeShowBillingMessages());
    } catch (e) {
      _isAvailable = false;
      AppLogger.error('Error initializing Purchase Service', e);
    } finally {
      // Also when billing didn't connect or the products didn't load: a
      // later network link retries both.
      _emitCatalog();
      _watchConnectivity();
    }
  }

  /// Connect to the store again when the connection was lost; returns at once
  /// when it is up. Google's billing service can drop at any time (Play
  /// updating itself is enough), and from then on the plugin refuses every
  /// call until it is asked to connect again.
  Future<bool> _ensureConnected() async {
    try {
      _isAvailable = await _iap.initConnection().timeout(
        const Duration(seconds: 10),
      );
    } catch (e) {
      _isAvailable = false;
      AppLogger.warning('Store connection failed: $e');
    }
    return _isAvailable;
  }

  Future<void> loadProducts() async {
    if (!_isAvailable || !await _ensureConnected()) return;
    _loadingProducts = true;
    _emitCatalog();
    try {
      AppLogger.info('Loading products...');

      final country = _loadStoreCountry();

      // One-time products and subscriptions are separate store queries.
      final oneTime = await _iap.fetchProducts<Product>(
        skus: ProductIds.oneTimeProductIds,
        type: ProductQueryType.InApp,
      );
      final subscriptions = await _iap.fetchProducts<ProductSubscription>(
        skus: ProductIds.subscriptionIds,
        type: ProductQueryType.Subs,
      );
      final loaded = <ProductCommon>[...oneTime, ...subscriptions];

      final found = loaded.map((p) => p.id).toSet();
      final missing = ProductIds.allProductIds
          .where((id) => !found.contains(id))
          .toList();
      if (missing.isNotEmpty) {
        AppLogger.warning('Products not found: $missing');
      }

      // An empty answer never replaces prices that are already loaded.
      if (loaded.isEmpty && _products.isNotEmpty) return;

      await _checkIntroEligibility(loaded);
      await country;
      _products = loaded;
      _catalogLoadedAt = DateTime.now();
      _queryProductError = null;
      _productsController.add(_products);

      AppLogger.info('Loaded ${_products.length} products successfully');
    } catch (e) {
      AppLogger.error('Error loading products', e);
      _queryProductError = e.toString();
    } finally {
      _loadingProducts = false;
      _emitCatalog();
    }
  }

  /// Buy [product].
  ///
  /// Pass [replacing] to SWITCH an existing subscription rather than start a
  /// new one. Play treats a plan change as a replacement, not a purchase: buy
  /// the yearly SKU while the monthly one is active without naming the old
  /// purchase and the store rejects it as "already owned". [replacementMode]
  /// decides the money — see [switchSubscription].
  ///
  /// Completes when the store is done with the purchase, with what became of
  /// it. Delivery is separate and arrives on [purchaseStatusStream].
  ///
  /// The plugin's own call also ends normally when the player backs out of
  /// the sheet, so the result comes from the store events, never from that
  /// call returning.
  Future<PurchaseResult> buyProduct(
    ProductCommon product, {
    OwnedSubscription? replacing,
    SubscriptionReplacementModeAndroid? replacementMode,
  }) async {
    final productId = product.id;
    if (_flow != null) {
      // A double tap. The purchase already open goes on undisturbed.
      AppLogger.info('Purchase already open, ignoring the tap on $productId');
      return PurchaseResult.busy;
    }
    final flow = _PurchaseFlow(productId);
    _flow = flow;
    _lastFlowProductId = productId;
    _resumeCancelWatchdog?.cancel();
    _setPurchasePending(true);

    try {
      if (!await _ensureConnected()) {
        _setPurchasePending(false);
        _purchaseStatusController.add('purchase_failed:$productId');
        _purchaseStatusController.add('In-app purchases not available');
        return PurchaseResult.unavailable;
      }

      AppLogger.info('Initiating purchase for: $productId');

      // Funnel event — fired BEFORE the IAP sheet opens. Combined with
      // item_purchased / purchase_cancelled / purchase_failed, this gives
      // us the IAP-sheet abandonment rate.
      _analytics?.trackPurchaseInitiated(
        productId: productId,
        productType: _productTypeFor(productId),
      );

      // The billing sheet backgrounds the app; suppress the App Open ad that
      // would otherwise fire when the user returns from it.
      if (GetIt.I.isRegistered<AdService>()) {
        GetIt.I<AdService>().suppressNextAppOpen();
      }

      final request = mapping.buildPurchaseRequest(
        product: product,
        accountId: _userIdGetter?.call(),
        replacing: replacing,
        replacementMode: replacementMode,
      );

      // Whichever ends first: on a silent cancel the plugin's call can stay
      // open for minutes, and notifyAppResumed ends the flow instead.
      await Future.any([_iap.requestPurchase(request), flow.result]);
      return await flow.result.timeout(
        _resumeCancelGrace,
        onTimeout: () {
          _setPurchasePending(false);
          // A change that waits for the end of the paid period can finish
          // without any event. Anything else without one was backed out of.
          if (replacementMode == SubscriptionReplacementModeAndroid.Deferred) {
            return PurchaseResult.scheduled;
          }
          _purchaseStatusController.add('purchase_canceled:$productId');
          return PurchaseResult.canceled;
        },
      );
    } on PurchaseError catch (e) {
      // A synchronous refusal: billing not ready, missing offer, or the
      // store already knows the answer.
      _setPurchasePending(false);
      if (e.code == ErrorCode.PurchaseInProgress) {
        AppLogger.info('The store still has a purchase open');
        return PurchaseResult.busy;
      }
      _reportPurchaseError(e, fallbackProductId: productId);
      return _resultOf(e);
    } catch (e) {
      AppLogger.error('Error buying product', e);
      _setPurchasePending(false);
      _purchaseStatusController.add('purchase_failed:$productId');
      _purchaseStatusController.add('Purchase failed: ${e.toString()}');
      _analytics?.trackPurchaseFailed(
        productId: productId,
        errorCode: 'exception',
      );
      return PurchaseResult.failed;
    } finally {
      if (identical(_flow, flow)) _flow = null;
    }
  }

  void _setPurchasePending(bool pending) {
    _purchasePending = pending;
    _purchasePendingController.add(pending);
  }

  static PurchaseResult _resultOf(PurchaseError error) => switch (error.code) {
        ErrorCode.UserCancelled => PurchaseResult.canceled,
        ErrorCode.DeferredPayment || ErrorCode.Pending => PurchaseResult.pending,
        _ => PurchaseResult.failed,
      };

  /// Called when the app returns to the foreground (wired from main.dart's
  /// lifecycle observer). Detects a SILENT cancel of the store billing sheet:
  /// backing out of the Play purchase sheet sometimes emits no event at all,
  /// which would otherwise leave `_purchasePending` (and every "Verifying…"
  /// UI bound to it) stuck forever. After a short grace window — so a real
  /// `purchased` event that lands just after resume wins — a purchase still
  /// open is treated as cancelled: we broadcast a product-scoped cancel so
  /// cards drop their spinner, and reset the global pending flag. A late
  /// event arriving afterwards is still processed normally by the listener,
  /// so nothing is lost.
  void notifyAppResumed() {
    final flow = _flow;
    if (flow == null) return;
    _resumeCancelWatchdog?.cancel();
    _resumeCancelWatchdog = Timer(_resumeCancelGrace, () {
      if (!identical(_flow, flow) || flow.isDone) return;
      AppLogger.info(
        'Billing sheet returned with no event for ${flow.productId} — treating as cancelled',
      );
      _purchaseStatusController.add('purchase_canceled:${flow.productId}');
      _setPurchasePending(false);
      flow.finish(PurchaseResult.canceled);
    });
  }

  // ==================== Store events ====================

  Future<void> _onPurchaseUpdated(Purchase purchase) async {
    final productId = purchase.productId;
    // The store has answered the open purchase. An event for another product
    // (an old payment clearing) leaves the open one alone.
    final flow = _flow;
    final answersFlow = flow != null && flow.productId == productId;
    if (answersFlow) {
      flow.finish(switch (purchase.purchaseState) {
        PurchaseState.Purchased => PurchaseResult.bought,
        PurchaseState.Pending => PurchaseResult.pending,
        PurchaseState.Unknown => PurchaseResult.failed,
      });
    }

    try {
      switch (purchase.purchaseState) {
        case PurchaseState.Pending:
          // A deferred payment: the store has not charged yet, so nothing
          // is delivered and the transaction is left open. Play re-reports
          // it as purchased when the money clears (or drops it if it never
          // does), and reconcileStoreState picks it up from there.
          AppLogger.info('Purchase pending for $productId (deferred payment)');
          _purchaseStatusController.add('purchase_pending:$productId');
          _purchaseStatusController.add('Purchase pending...');
        case PurchaseState.Purchased:
          await _fulfil(purchase);
        case PurchaseState.Unknown:
          AppLogger.warning(
            'Purchase for $productId in an unknown state — not delivered',
          );
          _purchaseStatusController.add('purchase_failed:$productId');
          _purchaseStatusController.add('Purchase failed');
      }
    } catch (e, stack) {
      AppLogger.error('Error handling purchase update for $productId', e, stack);
    } finally {
      if (answersFlow || _flow == null) _setPurchasePending(false);
    }
  }

  void _onPurchaseError(PurchaseError error) {
    if (error.code == ErrorCode.PurchaseInProgress) {
      // The store refused a second request while a purchase is open. That
      // purchase goes on, so nothing is cleared and nothing has failed.
      AppLogger.info('The store refused a second purchase request');
      return;
    }
    // Play does not always name the product on an error. Fall back to what
    // we launched, so the right card drops its spinner.
    final flow = _flow;
    final productId = error.productId ?? flow?.productId ?? _lastFlowProductId;
    _reportPurchaseError(error, fallbackProductId: productId);
    if (flow == null || flow.productId == productId) {
      _setPurchasePending(false);
      flow?.finish(_resultOf(error));
    }
  }

  /// The last error reported, so the same error arriving twice is reported
  /// once. On iOS a refused purchase (a cancel, a failure) both throws from
  /// requestPurchase and arrives on purchaseErrorListener, in either order.
  String? _lastReportedErrorKey;
  DateTime? _lastReportedErrorAt;
  static const Duration _duplicateErrorWindow = Duration(seconds: 2);

  void _reportPurchaseError(
    PurchaseError error, {
    required String? fallbackProductId,
  }) {
    final productId = error.productId ?? fallbackProductId ?? '';
    final key = '$productId|${error.code?.value}';
    final now = DateTime.now();
    final lastAt = _lastReportedErrorAt;
    if (key == _lastReportedErrorKey &&
        lastAt != null &&
        now.difference(lastAt) < _duplicateErrorWindow) {
      return;
    }
    _lastReportedErrorKey = key;
    _lastReportedErrorAt = now;

    switch (error.code) {
      case ErrorCode.UserCancelled:
        AppLogger.info('Purchase canceled by user: $productId');
        // Clear the spinner the moment the user backs out of the store
        // sheet, rather than leaving the card stuck on "Verifying…".
        _purchaseStatusController.add('purchase_canceled:$productId');
        _analytics?.trackPurchaseCancelled(productId: productId);
      case ErrorCode.DeferredPayment:
      case ErrorCode.Pending:
        AppLogger.info('Purchase deferred for $productId: ${error.message}');
        _purchaseStatusController.add('purchase_pending:$productId');
      case ErrorCode.AlreadyOwned:
        // The store says they have it and we do not know about it: pick it
        // up from the store's inventory rather than leaving them stuck
        // with a card they can neither buy nor use.
        AppLogger.warning('Already owned: $productId — reconciling');
        _purchaseStatusController.add('purchase_failed:$productId');
        _analytics?.trackPurchaseFailed(
          productId: productId,
          errorCode: error.code?.value ?? 'unknown',
        );
        unawaited(reconcileStoreState());
      default:
        AppLogger.error(
          'Purchase error for $productId: ${error.code?.value ?? 'unknown'} ${error.message}'
          '${error.debugMessage == null ? '' : ' (${error.debugMessage})'}',
        );
        // Product-scoped terminal event FIRST so the store UI can drop this
        // item's "Verifying…" spinner the instant the payment fails (wrong
        // card, declined, etc.) instead of waiting out the 45s safety
        // timeout. The generic message follows for any plain listeners.
        _purchaseStatusController.add('purchase_failed:$productId');
        _purchaseStatusController.add('Purchase failed');
        _analytics?.trackPurchaseFailed(
          productId: productId,
          errorCode: error.code?.value ?? 'unknown',
        );
    }
  }

  // ==================== Delivery ====================

  /// Verify → deliver → finish, for one purchase the store reports as paid.
  /// Safe to call for the same purchase any number of times: a purchase
  /// already delivered is only (re)finished.
  Future<void> _fulfil(Purchase purchase) async {
    final identity = mapping.purchaseIdentity(purchase);
    if (identity != null && !_fulfilling.add(identity)) {
      AppLogger.info(
        'Purchase ${purchase.productId} is already being verified — skipping',
      );
      return;
    }
    try {
      await _fulfilUnguarded(purchase, identity);
    } finally {
      if (identity != null) _fulfilling.remove(identity);
    }
  }

  Future<void> _fulfilUnguarded(Purchase purchase, String? identity) async {
    final productId = purchase.productId;
    final consumable = ProductIds.isConsumable(productId);

    if (identity != null && _deliveredPurchaseIds.contains(identity)) {
      AppLogger.info(
        'Skipping already-delivered purchase: $identity ($productId)',
      );
      // A delivered purchase the store still reports as unfinished (crash
      // between delivery and finish) gets finished now.
      await _finish(purchase, consumable: consumable);
      return;
    }
    if (identity != null && _rejectedThisSession.contains(identity)) {
      if (_otherAccountThisSession.contains(identity)) _otherAccountHits++;
      return;
    }

    final payload = mapping.backendPayloadFor(purchase);
    final outcome = payload == null
        ? VerifyOutcome.rejected
        : await _verifyWithBackend(payload);

    // Cache the store's subscription object regardless of backend verdict:
    // a plan switch needs it, and a transient verification failure should
    // not cost the user the ability to change plans.
    _rememberSubscription(purchase);

    switch (outcome) {
      case VerifyOutcome.granted:
        _purchases.add(purchase);
        // Broadcast for PremiumCubit to handle content delivery
        _purchaseStatusController.add('purchase_completed:$productId');
        _purchaseStatusController.add('Purchase successful!');
      case VerifyOutcome.transient:
        // The store has charged them; our backend could not confirm it
        // right now. Deliver locally so the player is not left staring at
        // a paid-for nothing, and keep the receipt queued until the backend
        // accepts it.
        if (payload != null) await _queuePendingVerification(payload);
        _purchases.add(purchase);
        _purchaseStatusController.add('purchase_completed:$productId');
        _purchaseStatusController.add(
          'Purchase delivered (backend sync pending)',
        );
      case VerifyOutcome.otherAccount:
        // Paid for, but by this store account while signed in to another
        // Snake Classic account, which keeps it. Nothing is delivered here;
        // the UI tells the player to sign in with the account that bought
        // it. Finished on iOS like a refusal; on Android it was acknowledged
        // when its owner got it.
        AppLogger.info(
          'Purchase ${identity ?? '?'} ($productId) belongs to another account',
        );
        if (identity != null) {
          _rejectedThisSession.add(identity);
          _otherAccountThisSession.add(identity);
        }
        _otherAccountHits++;
        _purchaseStatusController.add('purchase_other_account:$productId');
        _analytics?.trackPurchaseFailed(
          productId: productId,
          errorCode: 'other_account',
        );
        if (Platform.isIOS || Platform.isMacOS) {
          await _finish(purchase, consumable: consumable);
        }
        return;
      case VerifyOutcome.rejected:
        // The backend looked at the receipt and said no. Nothing is
        // delivered. On Android the purchase is left unacknowledged so Play
        // refunds it within three days; on iOS it is finished so StoreKit
        // stops replaying it on every launch.
        AppLogger.warning(
          'Backend rejected purchase ${identity ?? '?'} ($productId)',
        );
        if (identity != null) _rejectedThisSession.add(identity);
        _purchaseStatusController.add('purchase_failed:$productId');
        _purchaseStatusController.add('Purchase failed');
        _analytics?.trackPurchaseFailed(
          productId: productId,
          errorCode: 'backend_rejected',
        );
        if (Platform.isIOS || Platform.isMacOS) {
          await _finish(purchase, consumable: consumable);
        }
        return;
    }

    // Mark as delivered AFTER broadcasting so PremiumCubit processes it
    if (identity != null) await _markAsDelivered(identity);

    await _finish(purchase, consumable: consumable);

    // Funnel terminal event — fires once per fulfilled purchase (replays
    // hit the dedup branch above and don't double-log).
    _analytics?.trackItemPurchased(
      itemId: productId,
      itemType: _productTypeFor(productId),
      price: getProduct(productId)?.displayPrice ?? 'unknown',
      value: getProduct(productId)?.price,
      currency: getProduct(productId)?.currency,
    );
  }

  /// Consume (consumables) or acknowledge (everything else) with the store.
  Future<void> _finish(Purchase purchase, {required bool consumable}) async {
    if (!consumable &&
        purchase is PurchaseAndroid &&
        purchase.isAcknowledgedAndroid == true) {
      return;
    }
    try {
      await _iap.finishTransaction(
        purchase: purchase,
        isConsumable: consumable,
      );
    } catch (e) {
      // Not fatal: an unfinished purchase comes back on the next reconcile
      // and is finished then (Android gives us three days).
      AppLogger.error('Failed to finish transaction for ${purchase.productId}', e);
    }
  }

  // ==================== Backend Verification (via ApiService) ====================

  Future<VerifyOutcome> _verifyWithBackend(
    mapping.BackendPurchasePayload payload,
  ) async {
    try {
      final result = await ApiService().verifyPurchase(
        platform: payload.platform,
        receiptData: payload.receiptData,
        productId: payload.productId,
        transactionId: payload.transactionId,
        purchaseToken: payload.purchaseToken,
      );
      final outcome = mapping.classifyVerifyResponse(result);
      switch (outcome) {
        case VerifyOutcome.granted:
          AppLogger.info('Purchase verified by backend: ${payload.productId}');
          _applyLocalGrants(result);
        case VerifyOutcome.transient:
          AppLogger.warning(
            'Backend verification unavailable for ${payload.productId}: '
            '${result?['error'] ?? result?['message'] ?? 'no response'}',
          );
        case VerifyOutcome.otherAccount:
          AppLogger.info(
            'Backend: ${payload.productId} belongs to another account',
          );
        case VerifyOutcome.rejected:
          AppLogger.error(
            'Backend verification rejected ${payload.productId}: '
            '${result?['error'] ?? result?['message'] ?? 'invalid'}',
          );
      }
      return outcome;
    } catch (e) {
      AppLogger.error('Error verifying purchase with backend', e);
      return VerifyOutcome.transient;
    }
  }

  /// Mirror server-side grants that only the server knows about into local
  /// state. The Pro purchase grants power-ups server-side; the server also
  /// writes them to the inventory mirror, but this device's next inventory
  /// push (client-owned, last-write-wins) would overwrite that, so the same
  /// grant is added locally and the push carries it. Only fires when the
  /// server says it granted them on this verify, so a duplicate verify
  /// never adds them twice.
  void _applyLocalGrants(Map<String, dynamic>? result) {
    final unlocked = result?['unlocked_content'] ?? result?['unlockedContent'];
    if (unlocked is List && unlocked.contains('premium_power_ups')) {
      if (GetIt.I.isRegistered<PowerUpCubit>()) {
        unawaited(GetIt.I<PowerUpCubit>().grantProBundle());
      }
    }
  }

  // ==================== Offline Retry Queue ====================

  /// Persist a failed verification so it can be retried later.
  Future<void> _queuePendingVerification(
    mapping.BackendPurchasePayload payload,
  ) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final existing = prefs.getStringList(_pendingVerificationsKey) ?? [];
      final entry = jsonEncode({
        ...payload.toJson(),
        'queued_at': DateTime.now().toIso8601String(),
      });
      existing.add(entry);
      await prefs.setStringList(_pendingVerificationsKey, existing);
      AppLogger.info('Queued pending verification for ${payload.productId}');
    } catch (e) {
      AppLogger.error('Error queuing pending verification', e);
    }
  }

  /// Retry all pending verifications. Called on app resume and connectivity
  /// restore. Uses the batch endpoint when several are pending.
  Future<void> retryPendingVerifications() {
    // Single-flight: the post-auth drain and the resume hook both call this
    // at launch, and each used to send the same verify.
    return _retryInFlight ??= _retryPendingVerifications()
        .whenComplete(() => _retryInFlight = null);
  }

  Future<void> _retryPendingVerifications() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final pending = prefs.getStringList(_pendingVerificationsKey) ?? [];
      if (pending.isEmpty) return;

      AppLogger.info(
        'Retrying ${pending.length} pending purchase verifications',
      );
      final apiService = ApiService();
      if (!apiService.isAuthenticated) return;
      if (!(_hasRealCredential?.call() ?? true)) {
        // Kept, not dropped: it is credited the moment the player signs in
        // (the new account fires the post-auth drain again).
        AppLogger.info(
          'Pending verifications wait for sign-in (anonymous account)',
        );
        return;
      }

      // Parse all pending entries. Anything unparseable is dropped: it can
      // never be sent, so keeping it would only pin the queue.
      final entries = <mapping.BackendPurchasePayload>[];
      for (final entryJson in pending) {
        try {
          final decoded = jsonDecode(entryJson);
          if (decoded is Map<String, dynamic>) {
            final payload = mapping.BackendPurchasePayload.fromJson(decoded);
            if (payload != null) entries.add(payload);
          }
        } catch (_) {}
      }
      if (entries.isEmpty) {
        await prefs.setStringList(_pendingVerificationsKey, const []);
        return;
      }

      // A verdict per entry: keep only what is still transient.
      final remaining = <mapping.BackendPurchasePayload>[];

      // Use batch endpoint if multiple pending, individual for single
      List<VerifyOutcome>? outcomes;
      if (entries.length >= 2) {
        final result = await apiService.batchVerifyPurchases(
          entries.map((e) => e.toBatchEntry()).toList(),
        );
        final results = result?['results'];
        if (results is List) {
          outcomes = List<VerifyOutcome>.generate(entries.length, (i) {
            if (i >= results.length) return VerifyOutcome.transient;
            final r = results[i];
            return mapping.classifyVerifyResponse(
              r is Map ? Map<String, dynamic>.from(r) : null,
            );
          });
        }
      }

      // Fallback: individual verification (single pending or batch failed)
      outcomes ??= [
        for (final entry in entries) await _verifyWithBackend(entry),
      ];

      for (var i = 0; i < entries.length; i++) {
        final entry = entries[i];
        switch (outcomes[i]) {
          case VerifyOutcome.granted:
            AppLogger.info(
              'Pending verification succeeded: ${entry.productId}',
            );
          case VerifyOutcome.transient:
            remaining.add(entry);
          case VerifyOutcome.otherAccount:
          case VerifyOutcome.rejected:
            // Already delivered locally when it was queued; the backend's
            // entitlement sync is what reconciles that. Retrying forever
            // would not change the answer.
            AppLogger.warning(
              'Pending verification rejected, dropping: ${entry.productId}',
            );
        }
      }

      await prefs.setStringList(
        _pendingVerificationsKey,
        remaining.map((e) => jsonEncode(e.toJson())).toList(),
      );
      if (remaining.isEmpty) {
        AppLogger.info('All pending verifications completed');
      } else {
        AppLogger.warning('${remaining.length} verifications still pending');
      }
    } catch (e) {
      AppLogger.error('Error retrying pending verifications', e);
    }
  }

  // ==================== Deduplication ====================

  /// Load previously delivered purchase IDs from SharedPreferences.
  Future<void> _loadDeliveredPurchaseIds() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final ids = prefs.getStringList(_deliveredPurchaseIdsKey) ?? [];
      _deliveredPurchaseIds.addAll(ids);
      if (ids.isNotEmpty) {
        AppLogger.info('Loaded ${ids.length} delivered purchase IDs for dedup');
      }
    } catch (e) {
      AppLogger.error('Error loading delivered purchase IDs', e);
    }
  }

  /// Record a purchase ID as delivered so it won't be double-credited
  /// if the store reports it again (replay, reconcile, crash).
  Future<void> _markAsDelivered(String purchaseId) async {
    _deliveredPurchaseIds.add(purchaseId);
    try {
      final prefs = await SharedPreferences.getInstance();
      // Keep only the last 500 IDs to avoid unbounded growth
      final ids = _deliveredPurchaseIds.toList();
      if (ids.length > 500) {
        final trimmed = ids.sublist(ids.length - 500);
        _deliveredPurchaseIds
          ..clear()
          ..addAll(trimmed);
      }
      await prefs.setStringList(
        _deliveredPurchaseIdsKey,
        _deliveredPurchaseIds.toList(),
      );
    } catch (e) {
      AppLogger.error('Error persisting delivered purchase ID', e);
    }
  }

  // ==================== Restore & reconcile ====================

  /// Restore purchases: ask the store to sync (on iOS this may show the App
  /// Store sign-in), then run everything it reports through delivery.
  ///
  /// Returns true when the store reported purchases that belong to a
  /// different Snake Classic account, so the caller can tell the player
  /// which account to sign in with rather than "restored".
  Future<bool> restorePurchases() async {
    _lastRestoreFailed = false;
    if (!await _ensureConnected()) {
      _lastRestoreFailed = true;
      _purchaseStatusController.add('In-app purchases not available');
      return false;
    }
    _otherAccountHits = 0;
    try {
      AppLogger.info('Restoring purchases...');
      await _iap.restorePurchases();
      await reconcileStoreState();
      AppLogger.info('Purchases restored successfully');
    } catch (e) {
      _lastRestoreFailed = true;
      AppLogger.error('Error restoring purchases', e);
      _purchaseStatusController.add('Failed to restore purchases');
    }
    return _otherAccountHits > 0;
  }

  /// The last [restorePurchases] never reached the store (unavailable or it
  /// threw). Callers must not show "restored" then.
  bool get lastRestoreFailed => _lastRestoreFailed;
  bool _lastRestoreFailed = false;

  /// Run every purchase the store still reports through the delivery
  /// pipeline. Covers restores, purchases completed while we were away (a
  /// cleared deferred payment, a purchase made on another device) and
  /// anything left unfinished by a crash. Cheap when nothing is new:
  /// delivered purchases are skipped by identity, and a purchase the store
  /// still calls pending stays with the store.
  Future<void> reconcileStoreState() async {
    if (!_isAvailable || _reconciling) return;
    _reconciling = true;
    try {
      if (!await _ensureConnected()) return;
      final available = await _iap.getAvailablePurchases();
      AppLogger.info('Store reports ${available.length} owned purchase(s)');
      for (final purchase in available) {
        _rememberSubscription(purchase);
        if (purchase.purchaseState != PurchaseState.Purchased) continue;
        await _fulfil(purchase);
      }
    } catch (e) {
      AppLogger.error('Error reconciling store purchases', e);
    } finally {
      _reconciling = false;
    }
  }

  // ==================== Play payment-issue messages ====================

  DateTime? _lastBillingMessageCheck;
  static const _billingMessageInterval = Duration(hours: 6);

  /// Let Google Play show its own "fix your payment" snackbar (Android only).
  ///
  /// When a Pro renewal is declined the subscription drops into grace period
  /// or account hold while Google retries the card. Play Billing can show the
  /// player a message to update their payment method, but only if the app
  /// asks (showInAppMessages). It appears only for a signed-in Play account
  /// that actually has a subscription in grace/hold; for everyone else Play
  /// does nothing, so calling it for free players is harmless. Throttled to
  /// once every 6 hours across cold start and resumes.
  ///
  /// If the player fixes their payment, Play reports
  /// SubscriptionStatusUpdated and the store inventory is reconciled through
  /// the normal delivery pipeline, so Pro comes back without waiting for the
  /// RTDN to reach the backend. Never throws: it runs from the resume handler.
  Future<void> maybeShowBillingMessages() async {
    if (!Platform.isAndroid || !_isAvailable) return;
    final now = DateTime.now();
    final last = _lastBillingMessageCheck;
    if (last != null && now.difference(last) < _billingMessageInterval) return;
    _lastBillingMessageCheck = now;
    try {
      if (!await _ensureConnected()) return;
      final result = await _iap.showInAppMessagesAndroid(
        const InAppMessageParamsAndroid(),
      );
      if (result.responseCode ==
          InAppMessageResponseCodeAndroid.SubscriptionStatusUpdated) {
        AppLogger.info(
          'Play reports a subscription status update from its in-app message; reconciling',
        );
        await reconcileStoreState();
      }
    } catch (e) {
      AppLogger.warning('Play in-app billing message check failed: $e');
    }
  }

  /// One-shot post-authentication setup. Triggered from AuthCubit when it
  /// transitions to authenticated. Reconciles the store's inventory through
  /// the delivery pipeline (which now has a valid JWT for backend verify)
  /// AND drains any purchases that 401'd in a previous unauth session.
  /// Idempotent and safe to call multiple times.
  bool _postAuthRestoreDone = false;
  Future<void> runPostAuthRestore() async {
    if (_postAuthRestoreDone) {
      // Subsequent re-auths just drain the pending queue; no need to
      // re-walk the whole store inventory.
      await retryPendingVerifications();
      return;
    }
    _postAuthRestoreDone = true;
    try {
      AppLogger.info('Running post-auth purchase reconcile + verification drain');
      await reconcileStoreState().timeout(
        const Duration(seconds: 15),
        onTimeout: () =>
            AppLogger.warning('Post-auth store reconcile timed out'),
      );
      await retryPendingVerifications();
    } catch (e) {
      AppLogger.error('Error during post-auth purchase restore', e);
    }
  }

  // ==================== Product queries ====================

  ProductCommon? getProduct(String productId) {
    for (final product in _products) {
      if (product.id == productId) return product;
    }
    return null;
  }

  /// Display price for a product, handling the Google Play **subscription**
  /// quirk: a subscription's headline price is derived from its first
  /// pricing phase, which reads as "Free" whenever a free-trial phase comes
  /// first, even though the real recurring price exists in a later phase.
  /// For Android subs we dig out the recurring (non-zero) phase's formatted
  /// price; otherwise the store's own display price is right.
  String? _displayPrice(ProductCommon? product) {
    if (product == null) return null;
    if (product is ProductSubscriptionAndroid) {
      final recurring =
          mapping.recurringPriceFromOffers(product.subscriptionOffers);
      if (recurring != null && recurring.isNotEmpty) return recurring;
    }
    final price = product.displayPrice;
    if (price.isEmpty) return null;
    return price;
  }

  /// Length of the free trial a subscription actually offers, in days, or
  /// null when the store reports none. See [mapping.freeTrialDays].
  int? getFreeTrialDays(String productId) {
    final product = getProduct(productId);
    if (product == null) return null;
    // iOS lists the intro offer on the product for EVERYONE; whether this
    // Apple ID can still get it is a separate question per subscription
    // group (one trial per group, ever). Android needs no check: Play only
    // returns the offers the player is eligible for.
    if (product is ProductSubscriptionIOS) {
      final group = product.subscriptionGroupIdIOS;
      if (group == null || _introEligibleByGroup[group] != true) return null;
    }
    return mapping.freeTrialDays(product);
  }

  /// Apple's answer per subscription group: can this Apple ID still get the
  /// intro offer (free trial)? Missing = not asked or the check failed, and
  /// [getFreeTrialDays] then shows no trial: advertising one Apple won't
  /// grant would charge a returning player on the spot.
  final Map<String, bool> _introEligibleByGroup = {};

  Future<void> _checkIntroEligibility(List<ProductCommon> products) async {
    if (!Platform.isIOS) return;
    final groups = <String>{
      for (final p in products)
        if (p is ProductSubscriptionIOS && p.subscriptionGroupIdIOS != null)
          p.subscriptionGroupIdIOS!,
    };
    for (final group in groups) {
      try {
        _introEligibleByGroup[group] = await _iap
            .isEligibleForIntroOfferIOS(group)
            .timeout(const Duration(seconds: 5));
      } catch (e) {
        _introEligibleByGroup.remove(group);
        AppLogger.warning('Intro offer eligibility check failed: $e');
      }
    }
  }

  /// The sale running right now on a Pro plan, from the store's own tag on
  /// it, or null. Debug builds can fake one on both plans with
  /// `--dart-define=LB_FAKE_PRO_SALE=<tag,tag>` (e.g. `sale-40-2701031500`);
  /// prices stay the store's.
  ProSale? proSale({required bool yearly}) {
    const fake = String.fromEnvironment('LB_FAKE_PRO_SALE');
    if (kDebugMode && fake.isNotEmpty) {
      return ProSale.fromTags(fake.split(','), country: _storeCountry);
    }
    return ProSale.runningOn(
      getProduct(
        yearly
            ? ProductIds.snakeClassicProYearly
            : ProductIds.snakeClassicProMonthly,
      ),
      country: _storeCountry,
    );
  }

  /// The player's Google Play country ("IN"), which decides the price they
  /// get and so which sale is theirs. Null until the store has told us.
  String? _storeCountry;

  /// Before the products, so a sale is never shown for the wrong country. A
  /// failure keeps the last known one. Android only: only sales use it.
  Future<void> _loadStoreCountry() async {
    if (!Platform.isAndroid) return;
    try {
      _storeCountry = await _iap.getStorefront().timeout(
        const Duration(seconds: 3),
      );
      AppLogger.info('Play country: $_storeCountry');
    } catch (e) {
      AppLogger.warning('Play country lookup failed: $e');
    }
  }

  /// The recurring price as a number with its currency code, or null when
  /// the product hasn't been loaded. See [mapping.recurringAmount].
  ({double amount, String currency})? getStoreAmount(String productId) {
    final product = getProduct(productId);
    if (product == null) return null;
    return mapping.recurringAmount(product);
  }

  /// Days in an ISO-8601 period such as "P3D", "P1W", "P1M" — the shape
  /// Google Play reports a billing period in.
  @visibleForTesting
  static int? iso8601PeriodInDays(String period) =>
      mapping.iso8601PeriodInDays(period);

  /// Get the store-formatted price for a product (e.g. "$1.99").
  /// Returns null if the product hasn't been loaded from the store.
  String? getStorePrice(String productId) =>
      _displayPrice(getProduct(productId));

  /// Get the store price, falling back to a formatted default.
  ///
  /// The fallback is a USD amount; pass [localeTag] (e.g.
  /// `Localizations.localeOf(context).toLanguageTag()`) so the currency
  /// symbol/separators render for the user's locale. See [fallbackPriceLabel].
  String getStorePriceOrDefault(
    String productId,
    double fallbackPrice, {
    String? localeTag,
  }) {
    return _displayPrice(getProduct(productId)) ??
        fallbackPriceLabel(fallbackPrice, localeTag: localeTag);
  }

  /// A built-in USD price, shown when the store hasn't returned the local
  /// one (offline, billing unavailable). Marked "≈" because the player will
  /// be charged the store's local price, which can differ.
  @visibleForTesting
  static String fallbackPriceLabel(double price, {String? localeTag}) {
    final usd = NumberFormat.simpleCurrency(
      locale: localeTag ?? 'en_US',
      name: 'USD',
    ).format(price);
    return '≈ $usd';
  }

  Future<PurchaseResult> purchaseProduct(String productId) async {
    final product = getProduct(productId);
    if (product == null) {
      throw Exception('Product $productId not found');
    }
    return await buyProduct(product);
  }

  // ==================== Subscription plan switching ====================

  /// The live subscription, as last seen from the store.
  OwnedSubscription? _ownedSubscription;

  void _rememberSubscription(Purchase purchase) {
    if (!ProductIds.isSubscription(purchase.productId)) return;
    _ownedSubscription = OwnedSubscription(
      productId: purchase.productId,
      purchaseToken: purchase.purchaseToken,
    );
  }

  /// The subscription this account currently holds, or null.
  ///
  /// Asks the store when nothing has come through the listener yet: on a
  /// cold start nothing has been bought or replayed, so the cache is empty
  /// even for a long-standing subscriber — and a switch attempted with no
  /// old purchase degrades into a plain buy, which Play rejects as "already
  /// owned".
  Future<OwnedSubscription?> currentSubscription() async {
    if (_ownedSubscription != null) return _ownedSubscription;
    if (!_isAvailable) return null;
    try {
      if (!await _ensureConnected()) return null;
      final active = await _iap.getActiveSubscriptions(
        ProductIds.subscriptionIds,
      );
      ActiveSubscription? live;
      for (final s in active) {
        if (s.isActive) {
          live = s;
          break;
        }
      }
      live ??= active.isEmpty ? null : active.first;
      if (live != null) {
        _ownedSubscription = OwnedSubscription(
          productId: live.productId,
          purchaseToken: live.purchaseTokenAndroid ?? live.purchaseToken,
        );
      }
    } catch (e) {
      AppLogger.warning('Could not read the current subscription: $e');
    }
    return _ownedSubscription;
  }

  /// The product id of the active subscription, or null when there isn't one.
  String? get activeSubscriptionId => _ownedSubscription?.productId;

  /// Open the store's own subscription management surface.
  ///
  /// Cancelling, changing payment method and viewing the renewal date all
  /// belong to Play / the App Store — both stores require it, and neither
  /// exposes an in-app API for them. Deep-linking to the specific SKU lands
  /// the user on this subscription rather than a list of everything they own.
  Future<void> openManageSubscription({String? productId}) async {
    await _iap.deepLinkToSubscriptions(
      skuAndroid: productId,
      packageNameAndroid: 'com.pranta.snakeclassic',
    );
  }

  /// Move an existing subscription to [targetProductId].
  ///
  /// The replacement mode is chosen by direction, and the choice is about
  /// money rather than mechanics:
  ///
  /// * **Upgrade** (monthly → yearly) charges the prorated price —
  ///   effective immediately, the unused remainder of the month is credited
  ///   against the year. The user gets what they just paid for, and Pro never
  ///   lapses across the switch.
  /// * **Downgrade** (yearly → monthly) is deferred — the period already paid
  ///   for runs to its end and monthly starts after it. Switching immediately
  ///   would mean refunding the remainder of a year, and nobody expects a
  ///   downgrade to move money toward them.
  ///
  /// Say "switched" only when the result is [PurchaseResult.isAccepted]: the
  /// player can still back out of the store sheet.
  Future<PurchaseResult> switchSubscription(String targetProductId) async {
    if (!ProductIds.isSubscription(targetProductId)) {
      throw ArgumentError('$targetProductId is not a subscription');
    }

    final target = getProduct(targetProductId);
    if (target == null) {
      throw Exception('Product $targetProductId not found');
    }

    final replacing = await currentSubscription();
    if (replacing == null) {
      // Nothing to replace — treat it as a first-time subscribe rather than
      // failing, so a user whose purchase we simply could not read still gets
      // a working buy button.
      AppLogger.warning(
        'switchSubscription($targetProductId): no active subscription found, '
        'falling back to a plain purchase',
      );
      return buyProduct(target);
    }

    if (replacing.productId == targetProductId) {
      AppLogger.info('Already on $targetProductId — nothing to switch');
      return PurchaseResult.unavailable;
    }

    final isUpgrade = targetProductId == ProductIds.snakeClassicProYearly;
    return buyProduct(
      target,
      replacing: replacing,
      replacementMode: isUpgrade
          ? SubscriptionReplacementModeAndroid.ChargeProratedPrice
          : SubscriptionReplacementModeAndroid.Deferred,
    );
  }

  bool isPurchased(String productId) {
    return _purchases.any(
      (purchase) =>
          purchase.productId == productId &&
          purchase.purchaseState == PurchaseState.Purchased,
    );
  }

  bool hasActiveSubscription(String subscriptionId) {
    for (final purchase in _purchases) {
      if (purchase.productId == subscriptionId) {
        return purchase.purchaseState == PurchaseState.Purchased;
      }
    }
    return false;
  }

  void dispose() {
    _resumeCancelWatchdog?.cancel();
    _purchaseSub?.cancel();
    _errorSub?.cancel();
    unawaited(_iap.endConnection().catchError((_) => false));
    _purchasePendingController.close();
    _productsController.close();
    _purchaseStatusController.close();
  }
}
