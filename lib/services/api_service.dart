import 'dart:convert';
import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'api_result.dart';
import 'connectivity_service.dart';
import 'telemetry/install_identity.dart';
import '../utils/logger.dart';

/// Outcome of a `/sync/*` POST. The SyncEngine uses this to route
/// outbox rows correctly: `success` evicts them, `transient` leaves
/// them pending without bumping retry, `permanent` bumps retry and
/// eventually marks the rows failed.
enum SyncOutcomeKind { success, transient, permanent }

class SyncOutcome {
  final SyncOutcomeKind kind;
  final Map<String, dynamic>? body;
  final int? statusCode;

  const SyncOutcome._(this.kind, this.body, this.statusCode);

  factory SyncOutcome.success([Map<String, dynamic>? body]) =>
      SyncOutcome._(SyncOutcomeKind.success, body, null);
  factory SyncOutcome.transient({int? statusCode}) =>
      SyncOutcome._(SyncOutcomeKind.transient, null, statusCode);
  factory SyncOutcome.permanent({int? statusCode}) =>
      SyncOutcome._(SyncOutcomeKind.permanent, null, statusCode);

  bool get isSuccess => kind == SyncOutcomeKind.success;
}

/// HTTP gateway to the backend. After the offline-first refactor this
/// is a narrow surface: only auth (Firebase ↔ JWT exchange, profile,
/// username) and purchase/premium (IAP receipt verification, premium
/// content, equipped cosmetics). Everything else — leaderboards,
/// tournaments, social, scores, achievements, daily challenges, weekly
/// quests, daily bonus, power-ups, battle pass — has been removed from
/// the network surface and now lives in Drift. Multiplayer is the one
/// deliberate exception: a live 1v1 match is inherently online, so its
/// room create/join REST calls + the SignalR hub URL live here.
class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  /// One client for the whole app, so requests reuse open connections.
  /// The top-level `http.get` / `http.post` build a client per call and close
  /// it, which made every request pay a fresh TCP + TLS handshake (two extra
  /// round trips) — on a cold start that is six sequential waves of it.
  static final http.Client _http =
      kDebugMode ? _DebugTimingClient(http.Client()) : http.Client();

  static const String _tokenKey = 'jwt_access_token';
  static const String _userIdKey = 'backend_user_id';

  String? _accessToken;
  String? _userId;

  VoidCallback? onUnauthorized;

  static const String _prodFallbackUrl = 'https://snakeclassic.pranta.dev';

  static String get baseUrl {
    final String backendUrl;
    // Test override: `--dart-define=API_BASE_URL=https://...` points a
    // hot-reload debug run at another backend (e.g. production) without
    // touching .env. Ignored in release builds.
    const override = String.fromEnvironment('API_BASE_URL');
    if (!kReleaseMode && override.isNotEmpty) {
      backendUrl = override;
    } else if (kDebugMode) {
      if (dotenv.env['DEV_API_BACKEND_URL'] == null) {
        throw Exception('DEV_API_BACKEND_URL not set in .env');
      }
      backendUrl = dotenv.env['DEV_API_BACKEND_URL']!;
    } else {
      backendUrl = dotenv.env['PROD_API_BACKEND_URL'] ?? _prodFallbackUrl;
    }
    return '$backendUrl/api/v1';
  }

  static const Duration _timeout = Duration(seconds: 15);

  Future<void> initialize() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _accessToken = prefs.getString(_tokenKey);
      _userId = prefs.getString(_userIdKey);
      if (_accessToken != null) {
        if (isTokenExpiredOrExpiring) {
          AppLogger.network('Stored JWT is expired — clearing on init');
          await clearToken();
        } else {
          AppLogger.network('Loaded stored JWT token');
        }
      }
    } catch (e) {
      AppLogger.error('Error loading stored token', e);
    }
  }

  /// True when a usable JWT is in memory. Strict: also requires the
  /// JWT to not be expired/expiring, so callers don't fire requests
  /// that are about to eat a 401.
  bool get isAuthenticated =>
      _accessToken != null && !isTokenExpiredOrExpiring;

  String? get currentUserId => _userId;

  /// Raw JWT for transports that can't use [_authHeaders] — the SignalR
  /// hub connection passes it via accessTokenFactory (query-string auth
  /// is configured server-side for the WebSocket upgrade).
  String? get accessToken => _accessToken;

  bool get isTokenExpiredOrExpiring {
    if (_accessToken == null) return true;
    try {
      final parts = _accessToken!.split('.');
      if (parts.length != 3) return true;

      String payload = parts[1];
      switch (payload.length % 4) {
        case 2:
          payload += '==';
          break;
        case 3:
          payload += '=';
          break;
      }
      final decoded = utf8.decode(base64Url.decode(payload));
      final claims = jsonDecode(decoded) as Map<String, dynamic>;

      final exp = claims['exp'] as int?;
      if (exp == null) return true;

      final expiry = DateTime.fromMillisecondsSinceEpoch(exp * 1000);
      return DateTime.now().isAfter(
        expiry.subtract(const Duration(minutes: 5)),
      );
    } catch (e) {
      return true;
    }
  }

  /// Drops the stored JWT after a 401, but only if [response] answered a
  /// request sent WITH that JWT. A request still in flight from before a
  /// re-mint comes back 401 after the fresh token is stored; clearing then
  /// threw the fresh token away and failed the profile load right behind it
  /// (seen on fast resume, Dec 2026). Unknown request: clear, as before.
  void _clearTokenIfSentWith(http.BaseResponse response) {
    final sent = response.request?.headers['Authorization'];
    final current = _accessToken;
    if (current != null && sent != null && sent != 'Bearer $current') {
      AppLogger.network('401 for a replaced JWT — keeping the current one');
      return;
    }
    if (current != null && sent == null && response.request != null) {
      return; // sent before there was a token; nothing to invalidate
    }
    clearToken();
  }

  Future<void> _storeToken(String token, String userId) async {
    _accessToken = token;
    _userId = userId;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_tokenKey, token);
      await prefs.setString(_userIdKey, userId);
    } catch (e) {
      AppLogger.error('Error storing token', e);
    }
  }

  Future<void> clearToken() async {
    _accessToken = null;
    _userId = null;
    // The cached profile belongs to the session being torn down.
    invalidateCurrentUserCache();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_tokenKey);
      await prefs.remove(_userIdKey);
    } catch (e) {
      AppLogger.error('Error clearing token', e);
    }
  }

  Map<String, String> get _authHeaders => {
    'Content-Type': 'application/json',
    ...InstallIdentity.clientHeaders,
    if (_accessToken != null) 'Authorization': 'Bearer $_accessToken',
  };

  /// Record what a REAL request just proved about backend reachability.
  ///
  /// This is the authority the old 30-second `/health/status` poll was
  /// pretending to be. Every HTTP response — including a 401 or a 422 —
  /// proves the backend is there and answering; only a transport failure,
  /// a timeout or a 5xx says otherwise.
  void _observe(ApiResult<Object?> result) {
    final connectivity = ConnectivityService();
    if (result.indicatesBackendUnreachable) {
      connectivity.recordBackendFailure();
    } else if (result.indicatesBackendReachable) {
      connectivity.recordBackendSuccess();
    }
  }

  /// Perform an interactive request and report a typed outcome.
  ///
  /// Interactive callers used to receive `null` for everything: offline, a
  /// timeout, an expired session, a validation conflict, rate limiting and a
  /// backend 5xx were indistinguishable, so the UI could only ever say
  /// "failed" and support could not tell them apart afterwards.
  ///
  /// Bodies are never logged. They carry player data, and a status code plus
  /// a correlation id is enough to match a report to a server log.
  Future<ApiResult<Map<String, dynamic>>> sendJson({
    required String method,
    required String path,
    Object? body,
    Map<String, String>? headers,
    Duration? timeout,
    bool authenticated = true,
  }) async {
    final uri = Uri.parse('$baseUrl$path');
    final requestHeaders = <String, String>{
      'Content-Type': 'application/json',
      // On every request, signed in or not — see InstallIdentity.
      ...InstallIdentity.clientHeaders,
      if (authenticated) ..._authHeaders,
      ...?headers,
    };

    try {
      final future = switch (method.toUpperCase()) {
        'POST' => _http.post(uri,
            headers: requestHeaders,
            body: body == null ? null : jsonEncode(body)),
        'PUT' => _http.put(uri,
            headers: requestHeaders,
            body: body == null ? null : jsonEncode(body)),
        'DELETE' => _http.delete(uri, headers: requestHeaders),
        _ => _http.get(uri, headers: requestHeaders),
      };

      final response = await future.timeout(timeout ?? _timeout);
      final result = ApiFailureClassifier.decodeObject(response);
      _observe(result);

      // The existing session-expiry hook still fires, so nothing that
      // depended on it changes.
      if (result.failure == ApiFailure.unauthorized) {
        AppLogger.error('Unauthorized on $path - token may be expired');
        _clearTokenIfSentWith(response);
        onUnauthorized?.call();
      } else if (!result.isSuccess) {
        AppLogger.error(
          'API $method $path failed: ${result.failure!.name} '
          '(status ${result.statusCode})',
        );
      }
      return result;
    } catch (e) {
      final failure = ApiFailureClassifier.forError(e);
      final result = ApiResult<Map<String, dynamic>>.failed(failure);
      _observe(result);
      AppLogger.error('API $method $path failed: ${failure.name}');
      return result;
    }
  }

  Map<String, dynamic>? _handleResponse(http.Response response) {
    // A response of ANY status proves the backend answered. This is what
    // replaces the periodic health probe for the many legacy callers that
    // still return a bare nullable map.
    ConnectivityService().recordBackendSuccess();

    if (response.statusCode == 401) {
      AppLogger.error('Unauthorized - token may be expired');
      _clearTokenIfSentWith(response);
      onUnauthorized?.call();
      return null;
    }

    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isEmpty) return {};
      final decoded = jsonDecode(response.body);
      if (decoded is Map) {
        return Map<String, dynamic>.from(decoded);
      }
      return {'data': decoded};
    }

    AppLogger.error(
      'API error: ${response.statusCode} from ${response.request?.url}',
      response.body,
    );
    return null;
  }

  /// Same contract as [_handleResponse] for endpoints that return a bare JSON
  /// array. `_handleResponse` wraps those under a 'data' key, which every
  /// caller then has to unwrap by hand.
  List<dynamic>? _handleResponseList(http.Response response) {
    final body = _handleResponse(response);
    if (body == null) return null;
    final data = body['data'];
    if (data is List) return data;
    return const <dynamic>[];
  }

  // ==================== Authentication ====================

  Future<Map<String, dynamic>?> authenticateWithFirebase(
    String firebaseIdToken,
  ) async {
    try {
      AppLogger.network('Authenticating with backend using Firebase token');

      // Any cached /auth/me belongs to whoever was signed in before this
      // call. A guest→account upgrade or an account switch would otherwise
      // read the previous user's profile straight out of the cache.
      invalidateCurrentUserCache();

      // Send the device's current UTC offset at signup so brand-new
      // accounts get a real local-time anchor immediately, without
      // depending on the FCM-token-register path (which never runs for
      // users who deny notification permission). Backend backfills
      // existing users with NULL offsets too — see
      // AuthenticateWithFirebaseCommandHandler.
      final tzOffsetMinutes = DateTime.now().timeZoneOffset.inMinutes;

      final response = await _http
          .post(
            Uri.parse('$baseUrl/auth/firebase'),
            headers: {
              'Content-Type': 'application/json',
              ...InstallIdentity.clientHeaders,
            },
            body: jsonEncode({
              'firebase_token': firebaseIdToken,
              'time_zone_offset_minutes': tzOffsetMinutes,
            }),
          )
          .timeout(_timeout);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final token = data['access_token'] as String?;
        final userId = data['user_id'] as String?;

        if (token != null && userId != null) {
          await _storeToken(token, userId);
          // Servers from Dec 2026 return the /auth/me profile here too. Seed
          // the /auth/me cache with it so the getCurrentUser() that follows
          // every sign-in is answered without a second round trip. An older
          // server sends no `user`, and getCurrentUser() fetches as before.
          final user = data['user'];
          if (user is Map<String, dynamic> && user['id'] != null) {
            _cachedCurrentUser = user;
            _cachedCurrentUserAt = DateTime.now();
            _currentUserToken = _accessToken;
          }
          AppLogger.success('Backend authentication successful');
          return data;
        }
      }

      AppLogger.error(
        'Backend authentication failed: ${response.statusCode}',
        response.body,
      );
      return null;
    } catch (e) {
      AppLogger.error('Error authenticating with backend', e);
      return null;
    }
  }

  Map<String, dynamic>? _cachedCurrentUser;
  DateTime? _cachedCurrentUserAt;
  Future<Map<String, dynamic>?>? _currentUserInFlight;

  /// The JWT the cached profile and the in-flight request were made with.
  /// Both are reused only under that same token: invalidating on sign-in was
  /// not enough, because a request already in flight for the previous account
  /// could still be JOINED — or land in the cache — after the switch.
  String? _currentUserToken;

  /// How long a fetched `/auth/me` payload is reused.
  ///
  /// Sized for the sign-in burst, not for freshness: three independent callers
  /// hit this endpoint within ~300ms of every launch — the profile load in
  /// UnifiedUserService._loadOrCreateUser, plus CoinsCubit.syncWithBackend and
  /// GameSettingsCubit.syncWithBackend from AuthCubit._firePostAuthSyncs, each
  /// wanting a single field (`coins`, `high_score`) out of the same document
  /// that was just downloaded. Anything that genuinely needs current data
  /// passes `forceRefresh`.
  static const Duration _currentUserCacheTtl = Duration(seconds: 15);

  /// GET /auth/me, coalesced.
  ///
  /// Concurrent callers share one request and callers within
  /// [_currentUserCacheTtl] share its result. [forceRefresh] bypasses both —
  /// use it whenever the point of the call is to observe a change (after a
  /// cloud restore, after a profile edit, on an explicit pull-to-refresh).
  Future<Map<String, dynamic>?> getCurrentUser({bool forceRefresh = false}) async {
    if (_currentUserToken != _accessToken) {
      invalidateCurrentUserCache();
    }
    if (!forceRefresh) {
      final cachedAt = _cachedCurrentUserAt;
      if (_cachedCurrentUser != null &&
          cachedAt != null &&
          DateTime.now().difference(cachedAt) < _currentUserCacheTtl) {
        return _cachedCurrentUser;
      }
      // Share an already-running request rather than opening a second one.
      final inFlight = _currentUserInFlight;
      if (inFlight != null) return inFlight;
    }

    final token = _accessToken;
    final future = _fetchCurrentUser(token);
    _currentUserInFlight = future;
    _currentUserToken = token;
    try {
      return await future;
    } finally {
      if (identical(_currentUserInFlight, future)) _currentUserInFlight = null;
    }
  }

  Future<Map<String, dynamic>?> _fetchCurrentUser(String? token) async {
    try {
      final response = await _http
          .get(Uri.parse('$baseUrl/auth/me'), headers: _authHeaders)
          .timeout(_timeout);

      final data = _handleResponse(response);
      // Only cache what still describes the live session.
      if (data != null && token == _accessToken) {
        _cachedCurrentUser = data;
        _cachedCurrentUserAt = DateTime.now();
      }
      return data;
    } catch (e) {
      AppLogger.error('Error getting current user', e);
      return null;
    }
  }

  /// Drop the cached profile. Called wherever the server copy is known to
  /// have changed (a write we just made) or to belong to somebody else (an
  /// auth transition) — serving a stale document across an identity change
  /// would be far worse than an extra request.
  void invalidateCurrentUserCache() {
    _cachedCurrentUser = null;
    _cachedCurrentUserAt = null;
    _currentUserInFlight = null;
    _currentUserToken = null;
  }

  Future<bool> logout() async {
    try {
      await _http
          .post(Uri.parse('$baseUrl/auth/logout'), headers: _authHeaders)
          .timeout(_timeout);

      await clearToken();
      return true;
    } catch (e) {
      AppLogger.error('Error logging out', e);
      await clearToken();
      return false;
    }
  }

  /// Permanently delete the authenticated account. The backend purges the
  /// user row (everything user-owned cascades) and the Firebase identity.
  /// Unlike [logout], the token is only cleared on SUCCESS — a failed
  /// deletion must leave the session intact so the user can retry.
  Future<bool> deleteAccount() async {
    try {
      final response = await _http
          .delete(Uri.parse('$baseUrl/users/me'), headers: _authHeaders)
          .timeout(_timeout);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        await clearToken();
        return true;
      }
      AppLogger.error(
        'Delete account failed: ${response.statusCode} ${response.body}',
      );
      return false;
    } catch (e) {
      AppLogger.error('Error deleting account', e);
      return false;
    }
  }

  // ==================== Users ====================

  Future<Map<String, dynamic>?> getUserProfile(String userId) async {
    try {
      final response = await _http
          .get(Uri.parse('$baseUrl/users/$userId'), headers: _authHeaders)
          .timeout(_timeout);

      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error getting user profile', e);
      return null;
    }
  }

  Future<Map<String, dynamic>?> updateProfile(Map<String, dynamic> data) async {
    try {
      final response = await _http
          .put(
            Uri.parse('$baseUrl/users/me'),
            headers: _authHeaders,
            body: jsonEncode(data),
          )
          .timeout(_timeout);

      // We just changed the server copy — don't hand back the pre-edit one.
      invalidateCurrentUserCache();
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error updating profile', e);
      return null;
    }
  }

  Future<Map<String, dynamic>?> checkUsername(String username) async {
    try {
      final response = await _http
          .post(
            Uri.parse('$baseUrl/users/username/check'),
            headers: _authHeaders,
            body: jsonEncode({'username': username}),
          )
          .timeout(_timeout);

      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error checking username', e);
      return null;
    }
  }

  Future<List<String>?> suggestUsernames(
    String desiredUsername, {
    int count = 5,
  }) async {
    try {
      final response = await _http
          .post(
            Uri.parse('$baseUrl/users/username/suggest'),
            headers: _authHeaders,
            body: jsonEncode({
              'desired_username': desiredUsername,
              'count': count,
            }),
          )
          .timeout(_timeout);

      final result = _handleResponse(response);
      if (result != null && result['suggestions'] != null) {
        return List<String>.from(result['suggestions']);
      }
      return null;
    } catch (e) {
      AppLogger.error('Error suggesting usernames', e);
      return null;
    }
  }

  Future<Map<String, dynamic>?> setUsername(String username) async {
    try {
      final response = await _http
          .put(
            Uri.parse('$baseUrl/users/username'),
            headers: _authHeaders,
            body: jsonEncode({'username': username}),
          )
          .timeout(_timeout);

      invalidateCurrentUserCache();
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error setting username', e);
      return null;
    }
  }

  // ==================== Purchases ====================

  Future<Map<String, dynamic>?> verifyPurchase({
    required String platform,
    required String receiptData,
    required String productId,
    required String transactionId,
    String? purchaseToken,
  }) async {
    try {
      final response = await _http
          .post(
            Uri.parse('$baseUrl/purchases/verify'),
            headers: _authHeaders,
            body: jsonEncode({
              'purchase_data': {
                'product_id': productId,
                'transaction_id': transactionId,
                'receipt_data': receiptData,
                'purchase_token': purchaseToken,
              },
              'platform': platform,
            }),
          )
          .timeout(_timeout);

      // A 400 from /purchases/verify carries a stable error code (see
      // VerifyPurchaseCommandHandler) that decides whether the receipt is
      // retried later or refused for good. _handleResponse would flatten
      // it to null, which reads as "try again later" whatever the reason.
      if (response.statusCode == 400) {
        ConnectivityService().recordBackendSuccess();
        final decoded = jsonDecode(response.body);
        final error = decoded is Map ? decoded['error']?.toString() : null;
        AppLogger.warning(
          'Purchase verification refused: ${error ?? response.body}',
        );
        return {'is_valid': false, 'error': ?error};
      }

      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error verifying purchase', e);
      return null;
    }
  }

  Future<Map<String, dynamic>?> batchVerifyPurchases(
    List<Map<String, dynamic>> purchases,
  ) async {
    try {
      final response = await _http
          .post(
            Uri.parse('$baseUrl/purchases/verify-batch'),
            headers: _authHeaders,
            body: jsonEncode({'purchases': purchases}),
          )
          .timeout(const Duration(seconds: 30));

      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error batch verifying purchases', e);
      return null;
    }
  }

  Future<Map<String, dynamic>?> getPremiumContent() async {
    try {
      final response = await _http
          .get(
            Uri.parse('$baseUrl/purchases/premium-content'),
            headers: _authHeaders,
          )
          .timeout(_timeout);

      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error getting premium content', e);
      return null;
    }
  }

  /// POST /cosmetics/buy-with-coins. Returns the status and decoded body
  /// for every answer, including 400/409 (their `error` code matters to
  /// the caller), and a null status when the request never reached the
  /// server. Interpreted by CoinCosmeticPurchaser.
  Future<({int? statusCode, Map<String, dynamic>? body})>
  buyCosmeticWithCoins({
    required String cosmeticType,
    required String cosmeticId,
    int? expectedPrice,
  }) async {
    try {
      final response = await _http
          .post(
            Uri.parse('$baseUrl/cosmetics/buy-with-coins'),
            headers: _authHeaders,
            body: jsonEncode({
              'cosmetic_type': cosmeticType,
              'cosmetic_id': cosmeticId,
              // The price the player confirmed: the server refuses with
              // price_changed rather than charge more (weekly sale ended).
              'expected_price': ?expectedPrice,
            }),
          )
          .timeout(_timeout);
      ConnectivityService().recordBackendSuccess();
      if (response.statusCode == 401) {
        _clearTokenIfSentWith(response);
        onUnauthorized?.call();
      }
      Map<String, dynamic>? body;
      if (response.body.isNotEmpty) {
        try {
          final decoded = jsonDecode(response.body);
          if (decoded is Map) body = Map<String, dynamic>.from(decoded);
        } catch (_) {}
      }
      return (statusCode: response.statusCode, body: body);
    } catch (e) {
      AppLogger.warning('Coin cosmetic purchase did not reach the server: $e');
      return (statusCode: null, body: null);
    }
  }

  /// Persist the user's equipped cosmetic IDs so they survive reinstall
  /// and device-switch. Backend uses JsonNamingPolicy.SnakeCaseLower —
  /// keys must be snake_case or they bind to null silently.
  Future<Map<String, dynamic>?> setEquippedCosmetics({
    String? skinId,
    String? trailId,
    String? themeId,
  }) async {
    try {
      final response = await _http
          .put(
            Uri.parse('$baseUrl/purchases/equipped-cosmetics'),
            headers: _authHeaders,
            body: jsonEncode({
              'skin_id': ?skinId,
              'trail_id': ?trailId,
              'theme_id': ?themeId,
            }),
          )
          .timeout(_timeout);

      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error setting equipped cosmetics', e);
      return null;
    }
  }

  // ==================== Sync ====================
  //
  // These endpoints back the SyncEngine's outbox drain. The handlers
  // are batch-aware on the backend side — singletons (settings,
  // statistics, coin_balance, premium_status) take the payload
  // directly; lists (achievements, coin_transactions, unlocked_items,
  // battle_pass, daily_challenge_claims) wrap the array in
  // `{"items": [...]}` to match `SyncBatchRequest<T>`.

  Future<SyncOutcome> syncSettings(Map<String, dynamic> payload) =>
      _postSync('settings', payload);

  Future<SyncOutcome> syncStatistics(Map<String, dynamic> payload) =>
      _postSync('statistics', payload);

  Future<SyncOutcome> syncCoinBalance(Map<String, dynamic> payload) =>
      _postSync('coins/balance', payload);

  Future<SyncOutcome> syncPremiumStatus(Map<String, dynamic> payload) =>
      _postSync('premium-status', payload);

  Future<SyncOutcome> syncPlayerProgress(Map<String, dynamic> payload) =>
      _postSync('player-progress', payload);

  Future<SyncOutcome> syncAchievements(List<Map<String, dynamic>> items) =>
      _postSync('achievements', {'items': items});

  Future<SyncOutcome> syncCoinTransactions(
    List<Map<String, dynamic>> items,
  ) =>
      _postSync('coins/transactions', {'items': items});

  Future<SyncOutcome> syncUnlockedItems(List<Map<String, dynamic>> items) =>
      _postSync('unlocked-items', {'items': items});

  /// Push finished games to `POST /scores/batch`.
  ///
  /// Not a `/sync/*` endpoint — the scores controller predates that surface
  /// — but it is the right target anyway: it is idempotent on
  /// `idempotency_key`, validates each item independently so one bad row
  /// cannot drop the batch, and updates `users.high_score`,
  /// `total_games_played`, `total_score` and `last_active_at` atomically.
  /// The wrapper key is `scores`, matching BatchSubmitScoresRequest.
  Future<SyncOutcome> syncScores(List<Map<String, dynamic>> items) =>
      _postForSync('scores/batch', {'scores': items});

  /// Push runs on the shared daily board. The server keeps each day's best.
  Future<SyncOutcome> syncDailyBoard(List<Map<String, dynamic>> items) =>
      _postForSync('daily-board/scores', {'scores': items});

  Future<SyncOutcome> syncBattlePass(List<Map<String, dynamic>> items) =>
      _postSync('battle-pass', {'items': items});

  Future<SyncOutcome> syncDailyChallengeClaims(
    List<Map<String, dynamic>> items,
  ) =>
      _postSync('daily-challenge-claims', {'items': items});

  Future<SyncOutcome> syncWeeklyQuestClaims(
    List<Map<String, dynamic>> items,
  ) =>
      _postSync('weekly-quests', {'items': items});

  /// Push the per-user daily-bonus snapshot to the backend's absorbing-
  /// merge handler at `/sync/daily-bonus`. Payload includes:
  ///   `last_claim_utc` (ISO instant, nullable),
  ///   `last_claim_tz_offset_minutes` (int, nullable),
  ///   `current_streak`, `total_claims`,
  ///   `weekly_claims` (map),
  ///   `updated_at`.
  Future<SyncOutcome> syncDailyBonusClaim(Map<String, dynamic> payload) =>
      _postSync('daily-bonus', payload);

  /// Push the pre-game power-up inventory snapshot to the backend's
  /// last-write-wins mirror at `/sync/power-up-inventory`. Payload
  /// includes:
  ///   `inventory` (map of inventory-key → owned count),
  ///   `updated_at`.
  Future<SyncOutcome> syncPowerUpInventory(Map<String, dynamic> payload) =>
      _postSync('power-up-inventory', payload);

  // ==================== Weekly Quests ====================

  /// Fetch the current week's quests with the user's progress.
  /// Backend route shape mirrors daily-challenges.
  Future<Map<String, dynamic>?> getCurrentWeeklyQuestsRemote() async {
    try {
      final response = await _http
          .get(
            Uri.parse('$baseUrl/weekly-quests/current'),
            headers: _authHeaders,
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error GET /weekly-quests/current', e);
      return null;
    }
  }

  /// Batch progress reports — backend takes a raw JSON array of
  /// `{ type, increment_by, game_mode? }`. Used from GameCubit's
  /// post-game flow so a single round can credit multiple weekly-quest
  /// types in one round-trip.
  Future<Map<String, dynamic>?> updateWeeklyQuestProgressBatch(
    List<Map<String, dynamic>> updates,
  ) async {
    try {
      final response = await _http
          .post(
            Uri.parse('$baseUrl/weekly-quests/progress/batch'),
            headers: _authHeaders,
            body: jsonEncode(updates),
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error POST /weekly-quests/progress/batch', e);
      return null;
    }
  }

  /// Claim a completed weekly quest. Returns `{ success, coinReward,
  /// battlePassXp, balance? }` on 200. Server is the authority on the
  /// reward grant; the client UI optimistically credits the local
  /// CoinsCubit before this returns and reconciles afterwards.
  Future<Map<String, dynamic>?> claimWeeklyQuestRewardRemote(String questId) async {
    try {
      final response = await _http
          .post(
            Uri.parse('$baseUrl/weekly-quests/claim/$questId'),
            headers: _authHeaders,
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error POST /weekly-quests/claim', e);
      return null;
    }
  }

  // ==================== Daily Challenges ====================

  /// Fetch today's daily challenges with the user's progress. Backend
  /// returns `{ challenges: [...], completed_count, total_count,
  /// all_completed, bonus_coins }`. The DailyChallengeService feeds
  /// `challenges` through `setChallengesFromBackend` after a refresh.
  Future<Map<String, dynamic>?> getTodaysChallengesRemote() async {
    try {
      final response = await _http
          .get(
            Uri.parse('$baseUrl/daily-challenges'),
            headers: _authHeaders,
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error GET /daily-challenges', e);
      return null;
    }
  }

  // ==================== Social / Friends ====================
  //
  // Friend graph + friend requests. Drift-cached by SocialService;
  // mutations are live API calls (we don't want a friend request to
  // get queued for hours and then surface as "accepted by user who
  // already removed you").

  Future<Map<String, dynamic>?> getFriendsList() async {
    try {
      final response = await _http
          .get(
            Uri.parse('$baseUrl/social/friends'),
            headers: _authHeaders,
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error GET /social/friends', e);
      return null;
    }
  }

  Future<Map<String, dynamic>?> getFriendRequestsList() async {
    try {
      final response = await _http
          .get(
            Uri.parse('$baseUrl/social/requests'),
            headers: _authHeaders,
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error GET /social/requests', e);
      return null;
    }
  }

  /// Send a friend request. Accepts either the recipient's user id
  /// OR their username — the backend resolves whichever is provided.
  Future<Map<String, dynamic>?> sendFriendRequestRemote({
    String? friendUserId,
    String? friendUsername,
  }) async {
    if (friendUserId == null && friendUsername == null) return null;
    try {
      final response = await _http
          .post(
            Uri.parse('$baseUrl/social/friends/request'),
            headers: _authHeaders,
            body: jsonEncode({
              'friend_user_id': ?friendUserId,
              'friend_username': ?friendUsername,
            }),
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error POST /social/friends/request', e);
      return null;
    }
  }

  Future<Map<String, dynamic>?> acceptFriendRequestRemote(
    String requestId,
  ) async {
    try {
      final response = await _http
          .post(
            Uri.parse('$baseUrl/social/friends/accept/$requestId'),
            headers: _authHeaders,
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error POST /social/friends/accept/$requestId', e);
      return null;
    }
  }

  Future<Map<String, dynamic>?> rejectFriendRequestRemote(
    String requestId,
  ) async {
    try {
      final response = await _http
          .post(
            Uri.parse('$baseUrl/social/friends/reject/$requestId'),
            headers: _authHeaders,
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error POST /social/friends/reject/$requestId', e);
      return null;
    }
  }

  Future<Map<String, dynamic>?> removeFriendRemote(String friendUserId) async {
    try {
      final response = await _http
          .delete(
            Uri.parse('$baseUrl/social/friends/$friendUserId'),
            headers: _authHeaders,
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error DELETE /social/friends/$friendUserId', e);
      return null;
    }
  }

  /// Withdraw a pending friend request the current user SENT.
  Future<Map<String, dynamic>?> cancelFriendRequestRemote(
    String requestId,
  ) async {
    try {
      final response = await _http
          .delete(
            Uri.parse('$baseUrl/social/friends/request/$requestId'),
            headers: _authHeaders,
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error DELETE /social/friends/request/$requestId', e);
      return null;
    }
  }

  /// "Wanna play?" push to an accepted friend. [roomCode] rides along
  /// when pinging from a multiplayer lobby so the friend's tap lands
  /// them in the room. Backend enforces a 10-minute per-friend cooldown.
  Future<Map<String, dynamic>?> pingFriendForMatchRemote(
    String friendUserId, {
    String? roomCode,
  }) async {
    try {
      final response = await _http
          .post(
            Uri.parse('$baseUrl/social/friends/$friendUserId/ping'),
            headers: _authHeaders,
            body: jsonEncode({'room_code': ?roomCode}),
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error POST /social/friends/$friendUserId/ping', e);
      return null;
    }
  }

  Future<Map<String, dynamic>?> getBlockedUsersRemote() async {
    try {
      final response = await _http
          .get(Uri.parse('$baseUrl/social/blocked'), headers: _authHeaders)
          .timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error GET /social/blocked', e);
      return null;
    }
  }

  Future<Map<String, dynamic>?> blockUserRemote(String userId) async {
    try {
      final response = await _http
          .post(
            Uri.parse('$baseUrl/social/block/$userId'),
            headers: _authHeaders,
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error POST /social/block/$userId', e);
      return null;
    }
  }

  Future<Map<String, dynamic>?> unblockUserRemote(String userId) async {
    try {
      final response = await _http
          .delete(
            Uri.parse('$baseUrl/social/block/$userId'),
            headers: _authHeaders,
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error DELETE /social/block/$userId', e);
      return null;
    }
  }

  /// User search lives on /users/search (not /social/...) — kept in
  /// the social section here because the only consumer is the
  /// friends screen's "Add Friend" flow.
  Future<Map<String, dynamic>?> searchUsersRemote(
    String query, {
    int limit = 20,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl/users/search').replace(
        queryParameters: {
          'query': query,
          'limit': '$limit',
        },
      );
      final response =
          await _http.get(uri, headers: _authHeaders).timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error GET /users/search', e);
      return null;
    }
  }

  // ==================== Tournaments ====================
  //
  // Server-rendered tournament metadata + per-tournament leaderboards.
  // TournamentService drift-caches the GET responses; join + submit
  // are live calls (can't be outbox-deferred: entry quota + final
  // score ranking are server-validated in real time).

  /// The store-release policy for a platform ("ios" / "android").
  ///
  /// Deliberately unauthenticated and short-timeout. It runs at launch, and
  /// the player who most needs the answer may be on a build old enough that
  /// its auth no longer works — gating this behind a token would silence
  /// the message in exactly the case it exists for. A failure returns null
  /// and the caller says nothing.
  Future<Map<String, dynamic>?> getAppRelease(String platform) async {
    try {
      final response = await _http
          .get(
            Uri.parse('$baseUrl/app-release/$platform'),
            headers: {
              'Accept': 'application/json',
              ...InstallIdentity.clientHeaders,
            },
          )
          .timeout(const Duration(seconds: 5));
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error GET /app-release/$platform', e);
      return null;
    }
  }

  /// The server game-tuning document (pacing, assist, ad cadence, A/B
  /// experiments). Unauthenticated, like [getAppRelease]: guests have no
  /// token and the caller falls back to its cache or built-in defaults on
  /// null.
  Future<Map<String, dynamic>?> getGameTuning() async {
    try {
      final response = await _http
          .get(
            Uri.parse('$baseUrl/game-tuning'),
            headers: {
              'Accept': 'application/json',
              ...InstallIdentity.clientHeaders,
            },
          )
          .timeout(const Duration(seconds: 5));
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error GET /game-tuning', e);
      return null;
    }
  }

  /// The signed-in player's tournament record (My Stats tab). Null on any
  /// failure, including a backend that predates the endpoint (404).
  Future<Map<String, dynamic>?> getMyTournamentStats() async {
    try {
      final response = await _http
          .get(
            Uri.parse('$baseUrl/tournaments/me/stats'),
            headers: _authHeaders,
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error GET /tournaments/me/stats', e);
      return null;
    }
  }

  Future<Map<String, dynamic>?> getActiveTournaments() async {
    try {
      final response = await _http
          .get(
            Uri.parse('$baseUrl/tournaments/active'),
            headers: _authHeaders,
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error GET /tournaments/active', e);
      return null;
    }
  }

  Future<Map<String, dynamic>?> getTournamentsList({
    bool activeOnly = false,
    String? status,
    String? type,
  }) async {
    try {
      final query = <String, String>{
        'activeOnly': '$activeOnly',
        'status': ?status,
        'type': ?type,
      };
      final uri = Uri.parse('$baseUrl/tournaments')
          .replace(queryParameters: query);
      final response =
          await _http.get(uri, headers: _authHeaders).timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error GET /tournaments', e);
      return null;
    }
  }

  Future<Map<String, dynamic>?> getTournament(String id) async {
    try {
      final response = await _http
          .get(
            Uri.parse('$baseUrl/tournaments/$id'),
            headers: _authHeaders,
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error GET /tournaments/$id', e);
      return null;
    }
  }

  Future<Map<String, dynamic>?> getTournamentLeaderboardRemote(
    String id, {
    int limit = 100,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl/tournaments/$id/leaderboard')
          .replace(queryParameters: {'limit': '$limit'});
      final response =
          await _http.get(uri, headers: _authHeaders).timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error GET /tournaments/$id/leaderboard', e);
      return null;
    }
  }

  /// Live join — server validates entry quota / level / status. Returns
  /// the updated tournament DTO on 2xx, null on failure.
  Future<Map<String, dynamic>?> joinTournamentRemote(String id) async {
    try {
      final response = await _http
          .post(
            Uri.parse('$baseUrl/tournaments/$id/join'),
            headers: _authHeaders,
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error POST /tournaments/$id/join', e);
      return null;
    }
  }

  /// Live score submission. [idempotencyKey] should be a UUID minted by
  /// the caller so duplicate retries de-dupe server-side.
  Future<Map<String, dynamic>?> submitTournamentScoreRemote({
    required String tournamentId,
    required int score,
    int gameDurationSeconds = 0,
    int foodsEaten = 0,
    String? idempotencyKey,
  }) async {
    try {
      final response = await _http
          .post(
            Uri.parse('$baseUrl/tournaments/$tournamentId/score'),
            headers: _authHeaders,
            body: jsonEncode({
              'score': score,
              'game_duration_seconds': gameDurationSeconds,
              'foods_eaten': foodsEaten,
              'idempotency_key': ?idempotencyKey,
            }),
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error(
        'Error POST /tournaments/$tournamentId/score',
        e,
      );
      return null;
    }
  }

  // ==================== Multiplayer ====================
  //
  // Live 1v1 rooms. Create/join are the REST half of the flow (the hub
  // requires a MultiplayerPlayers row to exist before JoinRoom); the
  // match itself runs entirely over SignalR (see MultiplayerService).

  /// Create a multiplayer room. Returns `{game_id, room_code}`.
  Future<Map<String, dynamic>?> createMultiplayerGame({
    String mode = 'classic',
    int maxPlayers = 2,
  }) async {
    try {
      final response = await _http
          .post(
            Uri.parse('$baseUrl/multiplayer/create'),
            headers: _authHeaders,
            body: jsonEncode({'mode': mode, 'max_players': maxPlayers}),
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error POST /multiplayer/create', e);
      return null;
    }
  }

  /// Join a room by code. Returns `{game_id, player_index, players}`.
  Future<Map<String, dynamic>?> joinMultiplayerGame(String roomCode) async {
    try {
      final response = await _http
          .post(
            Uri.parse('$baseUrl/multiplayer/join'),
            headers: _authHeaders,
            body: jsonEncode({'room_code': roomCode}),
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error POST /multiplayer/join', e);
      return null;
    }
  }

  /// The room this user is currently in (waiting/countdown/playing),
  /// or null. Used to rediscover the room code after an app restart
  /// before attempting a hub Reconnect.
  Future<Map<String, dynamic>?> getCurrentMultiplayerGame() async {
    try {
      final response = await _http
          .get(Uri.parse('$baseUrl/multiplayer/current'), headers: _authHeaders)
          .timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error GET /multiplayer/current', e);
      return null;
    }
  }

  /// Lifetime multiplayer record `{wins, losses, draws, rating}` —
  /// server-authoritative (written only by the match engine). Display
  /// only; not part of the sync surface.
  Future<Map<String, dynamic>?> getMultiplayerRecord() async {
    try {
      final response = await _http
          .get(Uri.parse('$baseUrl/multiplayer/record'), headers: _authHeaders)
          .timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error GET /multiplayer/record', e);
      return null;
    }
  }

  /// Match rewards the server says this player is owed and has not applied.
  ///
  /// The repair path for a result that never reached the client: rewards used
  /// to be credited purely as a reaction to the GameEnded broadcast, so a
  /// socket that died at the wrong instant lost them silently.
  Future<List<Map<String, dynamic>>?> getPendingMultiplayerSettlements() async {
    try {
      final response = await _http
          .get(
            Uri.parse('$baseUrl/multiplayer/settlements/pending'),
            headers: _authHeaders,
          )
          .timeout(_timeout);
      final body = _handleResponseList(response);
      if (body == null) return null;
      return body.whereType<Map<String, dynamic>>().toList();
    } catch (e) {
      AppLogger.error('Error GET /multiplayer/settlements/pending', e);
      return null;
    }
  }

  /// Where the caller's quick-match request stands, straight from the server.
  ///
  /// The client polls this while queued instead of running its own deadline.
  /// MatchFound is a SignalR push from whichever backend process ran the
  /// matchmaking pass, addressed to a specific connection; with no backplane
  /// it is simply dropped when the socket lives in a different process. That
  /// was observed: a match created 34 seconds after queueing while the app
  /// searched on to its own timeout and gave up. Asking cannot miss.
  ///
  /// Returns null ONLY when the server could not be reached — which is the
  /// one condition that should surface to the player as an error. An empty
  /// queue is not an error and never returns null.
  Future<Map<String, dynamic>?> getMatchmakingQueueStatus() async {
    try {
      final response = await _http
          .get(
            Uri.parse('$baseUrl/multiplayer/queue/status'),
            headers: _authHeaders,
          )
          .timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error GET /multiplayer/queue/status', e);
      return null;
    }
  }

  /// Daily-challenge rewards this account has earned and not yet confirmed
  /// applying. The server decides what is owed; the device only applies it.
  Future<List<Map<String, dynamic>>?> getPendingDailyChallengeSettlements() async {
    try {
      final response = await _http
          .get(
            Uri.parse('$baseUrl/daily-challenges/settlements/pending'),
            headers: _authHeaders,
          )
          .timeout(_timeout);
      final body = _handleResponseList(response);
      if (body == null) return null;
      return body.whereType<Map<String, dynamic>>().toList();
    } catch (e) {
      AppLogger.error('Error GET /daily-challenges/settlements/pending', e);
      return null;
    }
  }

  /// Confirm daily-challenge settlements have been applied locally.
  /// Idempotent server-side; safe to retry.
  Future<bool> ackDailyChallengeSettlements(List<String> settlementIds) async {
    if (settlementIds.isEmpty) return true;
    try {
      final response = await _http
          .post(
            Uri.parse('$baseUrl/daily-challenges/settlements/ack'),
            headers: _authHeaders,
            body: jsonEncode({'settlement_ids': settlementIds}),
          )
          .timeout(_timeout);
      return response.statusCode >= 200 && response.statusCode < 300;
    } catch (e) {
      AppLogger.error('Error POST /daily-challenges/settlements/ack', e);
      return false;
    }
  }

  /// Confirm settlements have been applied locally. Idempotent server-side.
  Future<bool> ackMultiplayerSettlements(List<String> settlementIds) async {
    if (settlementIds.isEmpty) return true;
    try {
      final response = await _http
          .post(
            Uri.parse('$baseUrl/multiplayer/settlements/ack'),
            headers: _authHeaders,
            body: jsonEncode({'settlement_ids': settlementIds}),
          )
          .timeout(_timeout);
      return response.statusCode >= 200 && response.statusCode < 300;
    } catch (e) {
      AppLogger.error('Error POST /multiplayer/settlements/ack', e);
      return false;
    }
  }

  /// SignalR hub endpoint (no /api/v1 prefix — hubs are mapped at root).
  String getSignalRHubUrl() => getSignalRHubUrls().first;

  /// Match hub URLs in the order to try them. Live matches go to a direct,
  /// DNS-only host first: through the Cloudflare proxy the socket picked up
  /// 0.3-2 s spikes on top of the ~190 ms trip to the server, which made
  /// Versus unplayable. The API host stays as the fallback, so a problem
  /// with the direct host can never take Versus down. `MP_HUB_BASE_URL` in
  /// .env overrides the direct host (e.g. empty for local development).
  List<String> getSignalRHubUrls() {
    final apiHost = baseUrl.replaceFirst('/api/v1', '');
    final direct = _directMatchHost(apiHost);
    return [
      if (direct != null && direct != apiHost) '$direct/hubs/game',
      '$apiHost/hubs/game',
    ];
  }

  static String? _directMatchHost(String apiHost) {
    final configured = dotenv.isInitialized ? dotenv.env['MP_HUB_BASE_URL'] : null;
    if (configured != null) return configured.isEmpty ? null : configured;
    final uri = Uri.tryParse(apiHost);
    if (uri == null || uri.host != 'snakeclassic.pranta.dev') return null;
    return '${uri.scheme}://mp.${uri.host}';
  }

  // ==================== Leaderboards ====================
  //
  // Server-rendered views of OTHER users' scores. Drift-cached client-
  // side via LeaderboardService — these methods only refresh the
  // cache, they're not part of the SyncEngine outbox.

  /// Fetch the global leaderboard. Backend returns
  /// `{ entries: [...], current_user_rank: int?, total_players: int }`.
  Future<Map<String, dynamic>?> getGlobalLeaderboardPage({
    int page = 1,
    int pageSize = 100,
    String? gameMode,
    String? difficulty,
  }) =>
      _getLeaderboard('global',
          page: page,
          pageSize: pageSize,
          gameMode: gameMode,
          difficulty: difficulty);

  Future<Map<String, dynamic>?> getWeeklyLeaderboardPage({
    int page = 1,
    int pageSize = 100,
    String? gameMode,
    String? difficulty,
  }) =>
      _getLeaderboard('weekly',
          page: page,
          pageSize: pageSize,
          gameMode: gameMode,
          difficulty: difficulty);

  Future<Map<String, dynamic>?> getDailyLeaderboardPage({
    int page = 1,
    int pageSize = 100,
    String? gameMode,
    String? difficulty,
  }) =>
      _getLeaderboard('daily',
          page: page,
          pageSize: pageSize,
          gameMode: gameMode,
          difficulty: difficulty);

  /// The shared daily board's ranking: `{day, entries, current_user_rank,
  /// current_user_score, total_players}`. [day] is a UTC day, `2027-01-26`.
  /// Null when offline or on a server without it.
  Future<Map<String, dynamic>?> getDailyBoard(String day) async {
    try {
      final uri = Uri.parse('$baseUrl/daily-board')
          .replace(queryParameters: {'day': day, 'limit': '50'});
      final response =
          await _http.get(uri, headers: _authHeaders).timeout(_timeout);
      if (response.statusCode != 200) return null;
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error GET /daily-board', e);
      return null;
    }
  }

  /// Friends leaderboard is gated on auth (the others allow anonymous),
  /// so callers should only invoke it when [isAuthenticated] is true.
  Future<Map<String, dynamic>?> getFriendsLeaderboardPage({
    int page = 1,
    int pageSize = 50,
    String? gameMode,
    String? difficulty,
  }) =>
      _getLeaderboard('friends',
          page: page,
          pageSize: pageSize,
          gameMode: gameMode,
          difficulty: difficulty);

  /// The caller's own position on a board: `{period, rank, score,
  /// top_score, gap, total_players}` (rank/score/gap null without a
  /// qualifying score). Null when signed out, offline, or on a backend
  /// that predates the endpoint (404) — callers fall back to the cached
  /// `current_user_rank`.
  Future<Map<String, dynamic>?> getMyLeaderboardPosition(String period) async {
    if (!isAuthenticated) return null;
    try {
      final uri = Uri.parse('$baseUrl/leaderboard/me')
          .replace(queryParameters: {'period': period});
      final response =
          await _http.get(uri, headers: _authHeaders).timeout(_timeout);
      if (response.statusCode != 200) return null;
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error GET /leaderboard/me', e);
      return null;
    }
  }

  Future<Map<String, dynamic>?> _getLeaderboard(
    String boardPath, {
    required int page,
    required int pageSize,
    String? gameMode,
    String? difficulty,
  }) async {
    try {
      final query = <String, String>{
        'page': '$page',
        'page_size': '$pageSize',
        'game_mode': ?gameMode,
        'difficulty': ?difficulty,
      };
      final uri =
          Uri.parse('$baseUrl/leaderboard/$boardPath').replace(queryParameters: query);
      final response =
          await _http.get(uri, headers: _authHeaders).timeout(_timeout);
      return _handleResponse(response);
    } catch (e) {
      AppLogger.error('Error GET /leaderboard/$boardPath', e);
      return null;
    }
  }

  /// First-sign-in pull. Returns the cloud snapshot, or null when the
  /// user has no synced data yet (SyncEngine treats null as "fresh
  /// user, push local"). Network / 5xx errors also return null so
  /// the engine retries later.
  Future<Map<String, dynamic>?> pullSyncSnapshot() async {
    try {
      final response = await _http
          .get(Uri.parse('$baseUrl/sync/pull'), headers: _authHeaders)
          .timeout(_timeout);

      AppLogger.network(
        'GET $baseUrl/sync/pull → ${response.statusCode} '
        '(body length: ${response.body.length})',
      );
      // Debug-only body preview, capped at 200 chars. The full
      // snapshot can include cosmetic IDs / claim history; we don't
      // want production talker logs persisting that breadth.
      if (kDebugMode) {
        final preview = response.body.length > 200
            ? '${response.body.substring(0, 200)}… [truncated, '
                '${response.body.length} bytes total]'
            : response.body;
        AppLogger.network('  body: $preview');
      }

      final body = _handleResponse(response);
      if (body == null) return null;
      // Backend wraps a null payload in `{"data": null}` for 200 OK;
      // unwrap that so the SyncEngine sees the same shape regardless.
      if (body.containsKey('data') && body['data'] == null) return null;
      return body;
    } catch (e) {
      AppLogger.error('Error pulling sync snapshot', e);
      return null;
    }
  }

  /// Shared POST helper for every /sync/* endpoint. Maps HTTP outcomes
  /// to the SyncEngine's three-state dispatch result:
  ///   * 2xx                              → [SyncOutcome.success]
  ///   * 5xx, network errors, timeouts    → [SyncOutcome.transient]
  ///   * 401                              → transient (token is cleared
  ///     as a side effect; the next drain will block on `isAuthenticated`
  ///     and re-auth happens on app resume).
  ///   * other 4xx, JSON decode failures  → [SyncOutcome.permanent]
  ///     so the SyncEngine bumps retry count and eventually marks the
  ///     row failed — without this split, a permanent 400 (schema
  ///     mismatch, missing validator, payload too large) would wedge
  ///     the queue forever.
  /// Sync-family POST for the `/sync/*` endpoints.
  Future<SyncOutcome> _postSync(String path, Map<String, dynamic> body) =>
      _postForSync('sync/$path', body);

  /// Same request/outcome handling as [_postSync] but for an endpoint that
  /// is NOT under `/sync`. Scores go to `POST /scores/batch`, which predates
  /// the sync surface and lives on its own controller — but it is drained by
  /// the SyncEngine like everything else, so it needs the identical
  /// transient-vs-permanent classification. Sharing the body here is what
  /// keeps a 500 retryable and a 400 not, for scores as for the rest.
  Future<SyncOutcome> _postForSync(
    String path,
    Map<String, dynamic> body,
  ) async {
    http.Response response;
    try {
      response = await _http
          .post(
            Uri.parse('$baseUrl/$path'),
            headers: _authHeaders,
            body: jsonEncode(body),
          )
          .timeout(_timeout);
    } catch (e) {
      AppLogger.error('Error POST /$path', e);
      return SyncOutcome.transient();
    }

    final code = response.statusCode;

    if (code == 401) {
      AppLogger.error('Unauthorized POST /$path - token may be expired');
      _clearTokenIfSentWith(response);
      onUnauthorized?.call();
      return SyncOutcome.transient(statusCode: code);
    }

    if (code >= 200 && code < 300) {
      try {
        if (response.body.isEmpty) return SyncOutcome.success({});
        final decoded = jsonDecode(response.body);
        return SyncOutcome.success(
          decoded is Map ? Map<String, dynamic>.from(decoded) : {'data': decoded},
        );
      } catch (e) {
        AppLogger.error(
          'POST /$path returned 2xx with undecodable body',
          e,
        );
        // Body is malformed but status was 2xx — treat as a permanent
        // failure rather than retrying forever against a server that
        // thinks it succeeded.
        return SyncOutcome.permanent(statusCode: code);
      }
    }

    if (code >= 500) {
      AppLogger.error('POST /$path failed with $code (transient)', response.body);
      return SyncOutcome.transient(statusCode: code);
    }

    // Remaining 4xx — bad request, validation error, payload too large,
    // etc. Bumping retries and eventually marking failed is the right
    // call; retrying forever just spams the backend.
    AppLogger.error('POST /$path failed with $code (permanent)', response.body);
    return SyncOutcome.permanent(statusCode: code);
  }

  // ==================== Telemetry ====================

  /// `POST /telemetry/batch` — design-metrics sessions and feedback answers
  /// (docs/design-metrics/CONTRACT.md). Called only by TelemetryUploader.
  ///
  /// The endpoint is anonymous: guests have to be counted too. A JWT is
  /// attached only when it is still good, so the server can link the install
  /// to an account; an expiring one is left off rather than risk a 401
  /// clearing the session over a telemetry upload.
  Future<ApiResult<Map<String, dynamic>>> postTelemetryBatch(
    Map<String, dynamic> body,
  ) {
    return sendJson(
      method: 'POST',
      path: '/telemetry/batch',
      body: body,
      authenticated: isAuthenticated,
    );
  }

  /// `POST /telemetry/player-feedback`: one message from "Tell us what's
  /// wrong". Anonymous like [postTelemetryBatch]; called only by
  /// PlayerFeedbackService.
  Future<ApiResult<Map<String, dynamic>>> postPlayerFeedback(
    Map<String, dynamic> body,
  ) {
    return sendJson(
      method: 'POST',
      path: '/telemetry/player-feedback',
      body: body,
      authenticated: isAuthenticated,
    );
  }

  // ==================== Notifications ====================

  /// Register FCM token. Forwards the device's UTC offset so the backend
  /// can land daily notifications at each user's local 20:00 (see Hangfire
  /// send-daily-reminder job + DailyChallengeJobService.SendDailyReminder).
  ///
  /// [platform] must be the real device platform ('ios' / 'android' — see
  /// NotificationService.devicePlatform), not the old constant 'flutter';
  /// it's required so no call site silently falls back to the legacy value.
  Future<bool> registerFcmToken({
    required String fcmToken,
    required String platform,
    int? timezoneOffsetMinutes,
  }) async {
    try {
      final body = <String, dynamic>{
        'fcm_token': fcmToken,
        'platform': platform,
      };
      if (timezoneOffsetMinutes != null) {
        body['time_zone_offset_minutes'] = timezoneOffsetMinutes;
      }

      final response = await _http
          .post(
            Uri.parse('$baseUrl/users/register-token'),
            headers: _authHeaders,
            body: jsonEncode(body),
          )
          .timeout(_timeout);

      return response.statusCode == 200;
    } catch (e) {
      AppLogger.error('Error registering FCM token', e);
      return false;
    }
  }

  // ==================== Dev-only test notifications ====================
  //
  // All four endpoints below back the kDebugMode test panel in
  // settings_screen.dart. They mirror the real production push path
  // (backend → FCM → device) so the dev panel verifies end-to-end
  // delivery, not just OS-local rendering.

  /// POST /test/send-to-me — immediate FCM push to every token the
  /// backend has on file for the caller. Returns true on success.
  Future<bool> sendTestPushToMe({String? title, String? body}) async {
    try {
      final response = await _http
          .post(
            Uri.parse('$baseUrl/test/send-to-me'),
            headers: _authHeaders,
            body: jsonEncode({
              'title': ?title,
              'body': ?body,
            }),
          )
          .timeout(_timeout);
      return response.statusCode == 200;
    } catch (e) {
      AppLogger.error('Error sending test push via backend', e);
      return false;
    }
  }

  /// POST /test/preview-daily-reminder — fires the EXACT variant the
  /// daily reminder would send to this user on the next applicable tick.
  /// Returns the variant name (streak_at_risk / daily_challenge /
  /// high_score_nudge) or null when no variant applies / user has no tokens.
  Future<String?> previewDailyReminderViaBackend() async {
    try {
      final response = await _http
          .post(
            Uri.parse('$baseUrl/test/preview-daily-reminder'),
            headers: _authHeaders,
          )
          .timeout(_timeout);
      final parsed = _handleResponse(response);
      if (parsed == null) return null;
      if (parsed['success'] == true) {
        return parsed['variant']?.toString();
      }
      return null;
    } catch (e) {
      AppLogger.error('Error previewing daily reminder via backend', e);
      return null;
    }
  }

  /// POST /test/schedule — schedules a one-off FCM push at the given UTC
  /// moment using Hangfire.BackgroundJob.Schedule. Returns the Hangfire
  /// job id so the caller can cancel later. Returns null on failure.
  Future<String?> scheduleTestNotification({
    required DateTime fireAtUtc,
    String? title,
    String? body,
  }) async {
    try {
      final response = await _http
          .post(
            Uri.parse('$baseUrl/test/schedule'),
            headers: _authHeaders,
            body: jsonEncode({
              'fire_at_utc': fireAtUtc.toUtc().toIso8601String(),
              'title': ?title,
              'body': ?body,
            }),
          )
          .timeout(_timeout);
      final parsed = _handleResponse(response);
      if (parsed == null) return null;
      return parsed['job_id']?.toString();
    } catch (e) {
      AppLogger.error('Error scheduling test notification via backend', e);
      return null;
    }
  }

  /// DELETE /test/schedule/{jobId} — cancel a previously scheduled one-off.
  /// Idempotent on the backend side; returns true on HTTP 200 regardless
  /// of whether the job still existed (i.e., already-cancelled / fired
  /// jobs return true too — the caller's "clear pending test" UX expects
  /// that).
  Future<bool> cancelScheduledTestNotification(String jobId) async {
    try {
      final response = await _http
          .delete(
            Uri.parse('$baseUrl/test/schedule/$jobId'),
            headers: _authHeaders,
          )
          .timeout(_timeout);
      return response.statusCode == 200;
    } catch (e) {
      AppLogger.error('Error cancelling scheduled test via backend', e);
      return false;
    }
  }
}

/// Debug builds only: logs every API request with its status and time, so a
/// device run shows the real request waterfall (duplicates, sequential
/// waves). Release builds use the plain client.
class _DebugTimingClient extends http.BaseClient {
  _DebugTimingClient(this._inner);

  final http.Client _inner;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    final sw = Stopwatch()..start();
    final path = request.url.path.replaceFirst('/api/v1', '');
    try {
      final response = await _inner.send(request);
      AppLogger.network(
        'HTTP ${request.method} $path → ${response.statusCode} '
        '${sw.elapsedMilliseconds} ms',
      );
      return response;
    } catch (e) {
      AppLogger.network(
        'HTTP ${request.method} $path ✗ ${sw.elapsedMilliseconds} ms ($e)',
      );
      rethrow;
    }
  }

  @override
  void close() => _inner.close();
}
