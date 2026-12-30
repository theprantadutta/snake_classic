import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/data/database/app_database.dart';
import 'package:snake_classic/services/api_service.dart';
import 'package:snake_classic/game/session/saved_run.dart';
import 'package:snake_classic/services/auth/cached_user_session.dart';
import 'package:snake_classic/services/connectivity_service.dart';
import 'package:snake_classic/services/notification_service.dart';
import 'package:snake_classic/services/storage_service.dart';
import 'package:snake_classic/services/sync/sync_engine.dart';
import 'package:snake_classic/services/username_service.dart';
import 'package:snake_classic/utils/logger.dart';

enum UserType { guest, anonymous, google }

class UnifiedUser {
  final String uid;
  final UserType userType;
  final String username;
  final String displayName;
  final String? email;
  final String? photoURL;
  final DateTime createdAt;
  final DateTime lastSeen;
  final bool isPublic;

  // Game Data
  final int highScore;
  final int totalGamesPlayed;
  final int totalScore;
  final int level;

  // Preferences
  final Map<String, dynamic> preferences;

  const UnifiedUser({
    required this.uid,
    required this.userType,
    required this.username,
    required this.displayName,
    this.email,
    this.photoURL,
    required this.createdAt,
    required this.lastSeen,
    this.isPublic = true,
    this.highScore = 0,
    this.totalGamesPlayed = 0,
    this.totalScore = 0,
    this.level = 1,
    this.preferences = const {},
  });

  /// True when the account has no identifiable credential. Purchases are
  /// gated on this — anonymous users must link a Google or email/password
  /// credential via the account-upgrade sheet before they can buy.
  bool get isAnonymous =>
      userType == UserType.anonymous || userType == UserType.guest;

  UnifiedUser copyWith({
    String? uid,
    UserType? userType,
    String? username,
    String? displayName,
    String? email,
    String? photoURL,
    DateTime? createdAt,
    DateTime? lastSeen,
    bool? isPublic,
    int? highScore,
    int? totalGamesPlayed,
    int? totalScore,
    int? level,
    Map<String, dynamic>? preferences,
  }) {
    return UnifiedUser(
      uid: uid ?? this.uid,
      userType: userType ?? this.userType,
      username: username ?? this.username,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      photoURL: photoURL ?? this.photoURL,
      createdAt: createdAt ?? this.createdAt,
      lastSeen: lastSeen ?? this.lastSeen,
      isPublic: isPublic ?? this.isPublic,
      highScore: highScore ?? this.highScore,
      totalGamesPlayed: totalGamesPlayed ?? this.totalGamesPlayed,
      totalScore: totalScore ?? this.totalScore,
      level: level ?? this.level,
      preferences: preferences ?? this.preferences,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'userType': userType.name,
      'username': username,
      'displayName': displayName,
      'email': email,
      'photoURL': photoURL,
      'createdAt': createdAt.toIso8601String(),
      'lastSeen': lastSeen.toIso8601String(),
      'isPublic': isPublic,
      'highScore': highScore,
      'totalGamesPlayed': totalGamesPlayed,
      'totalScore': totalScore,
      'level': level,
      'preferences': preferences,
    };
  }

  static UnifiedUser fromJson(Map<String, dynamic> data) {
    return UnifiedUser(
      uid: data['uid'] ?? data['id']?.toString() ?? '',
      userType: _parseUserType(data),
      username: data['username'] ?? '',
      displayName: data['displayName'] ?? data['display_name'] ?? '',
      email: data['email'],
      photoURL: data['photoURL'] ?? data['photo_url'],
      createdAt: _parseDateTime(
        data['createdAt'] ?? data['created_at'] ?? data['joined_date'],
      ),
      lastSeen: _parseDateTime(data['lastSeen'] ?? data['last_seen']),
      isPublic: data['isPublic'] ?? data['is_public'] ?? true,
      highScore: data['highScore'] ?? data['high_score'] ?? 0,
      totalGamesPlayed:
          data['totalGamesPlayed'] ?? data['total_games_played'] ?? 0,
      totalScore: data['totalScore'] ?? data['total_score'] ?? 0,
      level: data['level'] ?? 1,
      preferences: Map<String, dynamic>.from(data['preferences'] ?? {}),
    );
  }

  /// Parse user type from backend response
  static UserType _parseUserType(Map<String, dynamic> data) {
    // Check explicit userType field first
    final userType = data['userType'] ?? data['user_type'];
    if (userType != null) {
      return UserType.values.firstWhere(
        (type) => type.name == userType,
        orElse: () => UserType.anonymous,
      );
    }

    // Otherwise, derive from auth_provider/is_anonymous (backend format)
    final authProvider = data['auth_provider'] ?? data['authProvider'];
    final isAnonymous = data['is_anonymous'] ?? data['isAnonymous'];

    // If explicitly marked as anonymous
    if (isAnonymous == true) {
      return UserType.anonymous;
    }

    // If auth provider is google
    if (authProvider == 'google') {
      return UserType.google;
    }

    // If explicitly marked as not anonymous (i.e. is_anonymous == false),
    // the user is a Google user since that's the only non-anonymous option
    if (isAnonymous == false) {
      return UserType.google;
    }

    // Default to anonymous for unknown cases
    return UserType.anonymous;
  }

  static DateTime _parseDateTime(dynamic value) {
    if (value == null) return DateTime.now();
    if (value is DateTime) return value;
    if (value is String) {
      return DateTime.tryParse(value) ?? DateTime.now();
    }
    return DateTime.now();
  }
}

class UnifiedUserService extends ChangeNotifier {
  static final UnifiedUserService _instance = UnifiedUserService._internal();
  factory UnifiedUserService() => _instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  final ApiService _apiService = ApiService();

  // Storage keys for offline session persistence
  static const String _cachedUserKey = 'cached_unified_user';

  UnifiedUserService._internal() {
    // Initialize Google Sign-In with client ID
    _googleSignIn.initialize(
      serverClientId: dotenv.env['GOOGLE_WEB_CLIENT_ID'],
    );
  }

  SharedPreferences? _prefs;
  UnifiedUser? _currentUser;

  /// Firebase UID that [_currentUser] was loaded for, or null when the current
  /// identity is a pure local guest. Tracked separately because
  /// `UnifiedUser.uid` is the BACKEND account GUID for any backend-loaded
  /// profile — see [CachedUserSession].
  String? _currentFirebaseUid;
  StreamSubscription<User?>? _authSubscription;
  bool _isInitialized = false;
  bool _isLoadingUser = false; // Prevents concurrent user loading
  String? _loadingUserId; // Track which user is being loaded
  /// Future of the currently-running _loadOrCreateUser, or null when idle.
  /// Concurrent callers (auth state listener + signInWithGoogle's explicit
  /// await) coalesce onto this future so they both block until the SAME
  /// in-flight load finishes — including maybeRunFirstSignInPull. Without
  /// this, the second caller hits the dedup guard, `return`s immediately,
  /// and signInWithGoogle reports success before the cloud restore has
  /// even started — so router navigates to home BEFORE the overlay shows.
  Future<void>? _loadingFuture;
  bool _isInitializing = false; // Prevents auth listener from duplicating work during initialize()

  /// True if the most recent `_loadOrCreateUser` call corresponded to a
  /// brand-new backend account (backend's AuthResponse.IsNewUser=true).
  /// Consumed by the first-time-username flow to decide whether to show
  /// the username-setup screen. Reset to false on every consumption via
  /// [consumeJustLoadedNewUser].
  bool _justLoadedNewUser = false;

  /// Read-and-clear the new-user flag. The caller (AuthCubit after
  /// signInWithGoogle/signInAnonymously) gets exactly one chance to see
  /// it true; subsequent reads return false.
  bool consumeJustLoadedNewUser() {
    final v = _justLoadedNewUser;
    _justLoadedNewUser = false;
    return v;
  }

  // Getters
  UnifiedUser? get currentUser => _currentUser;
  bool get isInitialized => _isInitialized;
  bool get isSignedIn => _currentUser != null;
  bool get isAnonymous => _currentUser?.userType == UserType.anonymous;
  bool get isGuestUser => _currentUser?.userType == UserType.guest;
  bool get isGoogleUser => _currentUser?.userType == UserType.google;

  /// Whether a credential can be *linked* to the current session, preserving
  /// the Firebase UID (and with it the backend account and its progress).
  ///
  /// Only true for a Firebase ANONYMOUS user. An offline guest — the default
  /// identity since onboarding became play-first — has no Firebase user at
  /// all, so `linkWithCredential` has nothing to link to and the link methods
  /// bail out returning false. Those users must take a plain sign-in instead;
  /// their local Drift progress survives it because a first sign-in that
  /// registers a new backend account reports `is_new_user`, which makes
  /// SyncEngine skip the cloud pull and push local state up instead.
  ///
  /// Callers should branch on this rather than assuming the link path, or
  /// guests silently get "link failed" on every upgrade surface.
  bool get canLinkCredential => _auth.currentUser?.isAnonymous ?? false;

  /// Whether this device holds a REAL credential (Google, Apple, email) —
  /// read from the Firebase session, which owns the answer. Exposed so
  /// screens never have to import `FirebaseAuth` themselves: every auth
  /// question in the app goes through this service (via [AuthCubit]).
  bool get hasRealCredential {
    final user = _auth.currentUser;
    return user != null && !user.isAnonymous;
  }

  /// Whether a Firebase session (anonymous or real) exists, i.e. whether a
  /// backend JWT can be minted for this device at all. An offline guest has
  /// none: account-only screens should show their empty state, not an error.
  bool get hasFirebaseSession => _auth.currentUser != null;

  /// Completes once [initialize] has resolved an identity (or failed).
  /// Background identity work — the FCM bootstrap in particular — fires from
  /// `main()` BEFORE [AuthCubit] calls [initialize], and must wait here
  /// instead of deciding against a `_currentUser` that is merely not loaded
  /// yet. See [ensureBackendIdentityForPush].
  final Completer<void> _initDone = Completer<void>();

  String get displayName => _currentUser?.displayName ?? 'Player';
  String get username => _currentUser?.username ?? 'Guest';
  String? get photoURL => _currentUser?.photoURL;
  int get highScore => _currentUser?.highScore ?? 0;

  Future<void>? _initFuture;

  /// Single-flight: LoadingScreen and AuthCubit both call this at launch,
  /// concurrently. `_isInitialized` only flips at the END, so both used to
  /// run the whole body — two `authStateChanges` subscriptions and two
  /// racing profile loads. A failed attempt clears the future so a later
  /// call can retry.
  Future<void> initialize() {
    return _initFuture ??= _initialize().catchError((Object e, StackTrace s) {
      _initFuture = null;
      Error.throwWithStackTrace(e, s);
    });
  }

  Future<void> _initialize() async {
    try {
      AppLogger.user('STARTING UnifiedUserService initialization...');

      if (_isInitialized) {
        AppLogger.user('Already initialized');
        return;
      }

      AppLogger.user('Getting SharedPreferences...');
      _prefs = await SharedPreferences.getInstance();
      AppLogger.success('SharedPreferences obtained');

      // Initialize API service
      await _apiService.initialize();

      // Start listening to auth state changes
      AppLogger.user('Setting up auth state listener...');
      // ??= : a retried initialize() after a failed one must not stack a
      // second listener on the first.
      _authSubscription ??= _auth.authStateChanges().listen(
        _handleAuthStateChange,
      );
      AppLogger.success('Auth state listener set up');
      _watchConnectivityForPendingLoad();

      // Check if user is already signed in
      final currentFirebaseUser = _auth.currentUser;
      AppLogger.user(
        'Current Firebase user: ${currentFirebaseUser?.uid ?? "null"}',
      );

      if (currentFirebaseUser != null &&
          await _tryFastResume(currentFirebaseUser)) {
        // Returning player: Home opens on the cached profile now, the usual
        // backend load runs behind it (see _tryFastResume).
      } else if (currentFirebaseUser != null) {
        AppLogger.user('Found existing user: ${currentFirebaseUser.uid}');
        _isInitializing = true;
        try {
          await _loadOrCreateUser(currentFirebaseUser);
        } finally {
          _isInitializing = false;
        }
      } else {
        // No Firebase user — try cached session first, otherwise fall back
        // to a purely-local offline guest so there is always an identity to
        // render and play against.
        //
        // This method does not sign anyone in, but do NOT read that as "the
        // app never creates an anonymous account on its own": it does, just
        // not from here. [ensureBackendIdentityForPush] fires from the FCM
        // token bootstrap on every launch (main.dart → bootstrapToken →
        // NotificationService._registerTokenWithBackend), so an ONLINE
        // offline-guest is silently promoted to a Firebase anonymous account
        // — with a real backend row and JWT — within seconds of first launch.
        //
        // That is deliberate and load-bearing. Push, sync, and leaderboards
        // are all JWT-authed, and under play-first onboarding almost nobody
        // signs in explicitly, so without it the majority of players would be
        // unreachable and unbacked-up. The cost is accepted: one orphan
        // anonymous row per install that never converts, which the
        // prune-orphan-anonymous-users job cleans up.
        //
        // What it must never be is INVISIBLE to the player. Anything that
        // renders account state has to treat guest and anonymous as the same
        // "not signed in" thing — see AuthState.hasNoCredential and
        // NotBackedUpNotice. An earlier version of this comment forbade the
        // eager anonymous sign-in outright, which stopped being true once the
        // push path landed and left the next reader with the wrong model of
        // how identity actually works here.
        final cached = await _restoreOwnedCachedUser(
          null,
          reason: 'no Firebase auth',
        );
        final cachedUser = cached.user;
        if (cachedUser != null) {
          AppLogger.user('Using cached user session (no Firebase auth)');
          _currentUser = cachedUser;
          _currentFirebaseUid = null;
          _isInitialized = true; // Mark initialized with cached user
          notifyListeners();
        } else {
          AppLogger.user('No cache found, creating offline guest user immediately');
          _currentUser = await _createOfflineGuestUser();
          _currentFirebaseUid = null;
          await _cacheUserSession(_currentUser!, firebaseUid: null);
          _isInitialized = true; // Mark initialized with offline guest
          notifyListeners();
        }
      }

      _isInitialized = true;
      if (!_initDone.isCompleted) _initDone.complete();
      AppLogger.success(
        'UnifiedUserService initialization complete. Current user: ${_currentUser?.username}',
      );
    } catch (e, stackTrace) {
      if (!_initDone.isCompleted) _initDone.complete();
      AppLogger.error(
        'UnifiedUserService initialization failed',
        e,
        stackTrace,
      );

      // Last resort: try cached user
      try {
        final cachedUser = (await _restoreOwnedCachedUser(
          _auth.currentUser,
          reason: 'initialization failed',
        )).user;
        if (cachedUser != null) {
          _currentUser = cachedUser;
          _isInitialized = true;
          AppLogger.warning('Recovered with cached user after init failure');
          notifyListeners();
          return;
        }
      } catch (_) {}

      rethrow;
    }
  }

  /// True when this session's profile load fell back to the cached profile
  /// because the backend could not be reached (offline launch). That load is
  /// also what arms the sync drain for an anonymous account and refreshes the
  /// profile, so until it runs, progress made this session waited for the
  /// NEXT online launch to reach the server. Cleared by a successful load.
  bool _backendLoadPending = false;

  StreamSubscription<bool>? _onlineSubscription;

  /// Re-runs a profile load that failed for lack of a connection. Called when
  /// the device comes back online and on app resume. Never changes who is
  /// signed in: it loads the same Firebase account. No-op otherwise.
  Future<void> retryPendingBackendLoad() async {
    if (!_backendLoadPending) return;
    final firebaseUser = _auth.currentUser;
    if (firebaseUser == null) return;
    if (GetIt.I.isRegistered<ConnectivityService>() &&
        !GetIt.I<ConnectivityService>().isOnline) {
      return;
    }
    AppLogger.user('Back online: retrying the backend profile load');
    try {
      await _loadOrCreateUser(firebaseUser);
    } catch (e) {
      AppLogger.error('Pending backend load retry failed', e);
    }
  }

  void _watchConnectivityForPendingLoad() {
    if (_onlineSubscription != null ||
        !GetIt.I.isRegistered<ConnectivityService>()) {
      return;
    }
    _onlineSubscription = GetIt.I<ConnectivityService>()
        .onlineStatusStream
        .where((online) => online)
        .listen((_) => unawaited(retryPendingBackendLoad()));
  }

  /// Fast resume for a returning player (Dec 2026 startup audit).
  ///
  /// A cold start used to hold the loading screen for three sequential
  /// network calls (Firebase ID token, /auth/firebase, /auth/me), ~0.8–1.7 s
  /// from South Asia, even though the device already held everything needed
  /// to play: a JWT valid for days and the profile from the last launch.
  ///
  /// Taken ONLY when all of these hold, else the old blocking path runs:
  /// - the stored JWT is valid for 5+ more minutes ([ApiService.isAuthenticated]);
  /// - the cached session is a versioned envelope owned by THIS Firebase
  ///   account ([decideCacheRestore] says restoreCached, not legacy);
  /// - that envelope's backend id is the one the JWT was minted for.
  ///
  /// Then the cached profile is adopted at once and the normal
  /// [_loadOrCreateUser] runs in the background: it re-mints the JWT,
  /// refreshes the profile, arms sync, and notifies listeners exactly as
  /// before, just after Home is up instead of before.
  Future<bool> _tryFastResume(User firebaseUser) async {
    try {
      if (!_apiService.isAuthenticated) return false;
      final session = await _loadCachedSession();
      if (!canFastResume(
        jwtValid: _apiService.isAuthenticated,
        session: session,
        firebaseUid: firebaseUser.uid,
        jwtUserId: _apiService.currentUserId,
      )) {
        return false;
      }
      final cached = await _restoreOwnedCachedUser(
        firebaseUser,
        reason: 'fast resume',
      );
      final user = cached.user;
      if (user == null) return false;

      _currentUser = user;
      _currentFirebaseUid = firebaseUser.uid;
      AppLogger.user(
        'Fast resume: cached profile for ${user.username}; '
        'refreshing from the backend in the background',
      );
      notifyListeners();

      unawaited(
        _loadOrCreateUser(firebaseUser).catchError((Object e, StackTrace s) {
          AppLogger.error('Background profile refresh failed', e, s);
        }),
      );
      return true;
    } catch (e) {
      AppLogger.warning('Fast resume unavailable, loading normally: $e');
      return false;
    }
  }

  Future<void> _handleAuthStateChange(User? firebaseUser) async {
    if (firebaseUser != null) {
      // Skip if initialize() is already handling the first load — for THAT
      // user only. A different user arriving mid-init must still be loaded:
      // the init load will see itself superseded and drop its result, so
      // skipping here too would leave nobody loading the live session.
      if (_isInitializing && firebaseUser.uid == _loadingUserId) {
        AppLogger.user(
          'Skipping auth state change during initialization for ${firebaseUser.uid}',
        );
        return;
      }
      // Skip if this user is already loaded or currently being loaded.
      //
      // Compare against the Firebase UID we recorded for the loaded session,
      // NOT against `_currentUser.uid` — that field holds the backend account
      // GUID for any profile that came from `/auth/me`, so the old check
      // almost never matched and this dedup silently did nothing.
      if (_currentUser != null && _currentFirebaseUid == firebaseUser.uid) {
        return;
      }
      if (_isLoadingUser && _loadingUserId == firebaseUser.uid) {
        AppLogger.user(
          'User ${firebaseUser.uid} is already being loaded, skipping duplicate',
        );
        return;
      }
      await _loadOrCreateUser(firebaseUser);
    } else {
      _currentUser = null;
      _currentFirebaseUid = null;
      _currentUserIsUnverifiedRebuild = false;
      _backendLoadPending = false;
      notifyListeners();
    }
  }

  Future<void> _loadOrCreateUser(User firebaseUser) async {
    // Dedup concurrent loads of the same user by AWAITING the in-flight
    // call instead of returning immediately. Two callers race in here:
    // the Firebase auth state listener (line ~349) and signInWithGoogle's
    // explicit `await _loadOrCreateUser(...)` (line ~878). The listener
    // almost always wins by a microsecond, so the explicit caller used
    // to hit a `return;` here and signInWithGoogle would resolve before
    // the backend handoff (and especially maybeRunFirstSignInPull) had
    // run. That made AuthCubit emit authenticated and the router navigate
    // to home BEFORE the first-sign-in overlay could appear — so the
    // restore modal ended up rendering above home instead of above the
    // login screen the user came from. Awaiting the in-flight future
    // here means signInWithGoogle stays blocked until the WHOLE flow
    // (Firebase + backend + cloud restore) is complete.
    final inFlight = _loadingFuture;
    if (inFlight != null && _loadingUserId == firebaseUser.uid) {
      AppLogger.user(
        'Already loading user ${firebaseUser.uid}, awaiting in-flight',
      );
      await inFlight;
      return;
    }

    _isLoadingUser = true;
    _loadingUserId = firebaseUser.uid;
    final completer = Completer<void>();
    _loadingFuture = completer.future;

    try {
      AppLogger.user('Loading/creating user for UID: ${firebaseUser.uid}');

      // Try to get ID token - may fail if offline with expired token
      String? idToken;
      try {
        idToken = await firebaseUser.getIdToken();
      } catch (tokenError) {
        AppLogger.warning(
          'Failed to get ID token (may be offline): $tokenError',
        );
        // Continue without token - we'll try cached data
      }

      if (idToken != null) {
        // Online path - authenticate with backend
        final authResult = await _authenticateWithBackend(firebaseUser, idToken);
        if (_isSuperseded(firebaseUser)) return;

        if (authResult != null) {
          AppLogger.success('Backend authentication successful');

          // Capture the IsNewUser flag for the first-time username flow.
          // The auth response is snake-cased server-side; accept both
          // shapes for forward compatibility.
          _justLoadedNewUser =
              (authResult['is_new_user'] ?? authResult['isNewUser']) == true;

          // Load user profile from backend
          final userProfile = await _apiService.getCurrentUser();
          if (_isSuperseded(firebaseUser)) return;
          if (userProfile != null) {
            _currentUser = _withLocalCredentialTruth(
              UnifiedUser.fromJson(userProfile),
              firebaseUser,
            );
            _currentFirebaseUid = firebaseUser.uid;
            _currentUserIsUnverifiedRebuild = false;
            // Cache the session for offline use. This write is also the
            // migration: whatever format the cache was in before, it is now a
            // v2 envelope carrying both identifiers, so every later offline
            // launch can attribute it without guessing.
            await _cacheUserSession(
              _currentUser!,
              firebaseUid: firebaseUser.uid,
              backendUserId: _apiService.currentUserId,
            );
            AppLogger.success(
              'User loaded from backend: ${_currentUser?.username}',
            );
            _backendLoadPending = false;

            // Kick off the first-sign-in cloud pull. Two guards:
            //
            // 1. Skip anonymous Firebase users. Each anonymous
            //    sign-in mints a fresh uid, so the backend always
            //    treats them as is_new_user=true. If we let that
            //    set the `has_ever_signed_in` flag, a subsequent
            //    real Google/email sign-in would short-circuit with
            //    "alreadyDone" and never restore the user's actual
            //    cloud data. Anonymous accounts have no cross-
            //    install persistence anyway — there's nothing to
            //    restore.
            //
            // 2. The engine uses [isNewUser] to disambiguate "no
            //    cloud data exists yet" vs "transient pull failure
            //    that should retry next launch".
            //
            // Awaited so the SyncRestoreOverlay (inserted by SyncEngine
            // into the root navigator's Overlay during the pull/apply
            // states) stays visible above whatever route is active
            // until restore finishes. Otherwise the user could land on
            // home with empty defaults before the snapshot arrives.
            final backendUserId = _apiService.currentUserId;
            final isAnonFirebaseUser = firebaseUser.isAnonymous;
            if (backendUserId != null && !isAnonFirebaseUser) {
              try {
                final result = await GetIt.I<SyncEngine>()
                    .maybeRunFirstSignInPull(
                  userId: backendUserId,
                  isNewUser: _justLoadedNewUser,
                );
                AppLogger.network(
                  'First-sign-in pull result: ${result.name}',
                );
                // If we just restored from cloud, re-load the user
                // profile so the in-memory _currentUser reflects
                // any restored fields (high score, coins, …).
                if (result == FirstSignInResult.restored) {
                  // forceRefresh: the point of this call is to observe what
                  // the restore changed, so the copy fetched moments ago
                  // (before the restore ran) is exactly the wrong answer.
                  final refreshed =
                      await _apiService.getCurrentUser(forceRefresh: true);
                  if (refreshed != null) {
                    _currentUser = _withLocalCredentialTruth(
                      UnifiedUser.fromJson(refreshed),
                      firebaseUser,
                    );
                    await _cacheUserSession(
                      _currentUser!,
                      firebaseUid: firebaseUser.uid,
                      backendUserId: _apiService.currentUserId,
                    );
                  }
                }
              } catch (e) {
                AppLogger.error(
                  'First-sign-in pull errored, continuing with local data',
                  e,
                );
                // Even on an unexpected throw, arm the drain loop so
                // this session can still sync. The pull-failed branches
                // inside SyncEngine already do this, but a defensive
                // catch out here covers any path that bypasses them.
                GetIt.I<SyncEngine>().markFirstSignInSkipped();
              }
            } else if (isAnonFirebaseUser) {
              AppLogger.network(
                'Skipping first-sign-in pull for anonymous Firebase user '
                '(no cross-install persistence to restore)',
              );
              // Anonymous users skip restore but still need the drain
              // loop armed so any local-side syncable state (a +50
              // starting bonus enqueued during cubit init, settings
              // changes, etc.) ships to the backend.
              //
              // The backend id is recorded so that when this anonymous
              // account later LINKS a real credential — same Firebase UID,
              // same backend row — the restore recognises it as the same
              // account and keeps the local balance, instead of treating
              // this device as a guest and adopting the cloud value.
              GetIt.I<SyncEngine>()
                  .markFirstSignInSkipped(userId: backendUserId);
            } else if (backendUserId == null) {
              AppLogger.warning(
                'Skipping first-sign-in pull — backend never returned '
                'a user id. Arming drain loop anyway so this session '
                "isn't completely silent on sync.",
              );
              GetIt.I<SyncEngine>().markFirstSignInSkipped();
            }
          } else {
            // /auth/me returned null — backend was reachable for the
            // token verify but not for the profile fetch (transient).
            // Prefer the cached user over a fresh-from-Firebase rebuild
            // so we don't lose offline-accurate fields (highScore, etc).
            await _restoreFromCacheOrCreate(firebaseUser,
                reason: '/auth/me unreachable');
            _backendLoadPending = true;
          }
        } else {
          // Backend auth failed entirely. This is the common offline path
          // when Firebase still has a cached ID token (so we entered the
          // online branch) but our backend is unreachable. Before this
          // fix we'd call _createUserFromFirebase here, which rebuilds
          // _currentUser from `guest_user_data` SharedPreferences (often
          // 0 or stale) and CACHES that — wiping a previously-correct
          // cached UnifiedUser. The user then sees their high score drop
          // to 0/stale offline. Restore from cache when possible instead.
          await _restoreFromCacheOrCreate(firebaseUser,
              reason: 'backend auth failed (likely offline)');
          _backendLoadPending = true;
        }
      } else {
        // Offline path - try to load cached session
        await _restoreFromCacheOrCreate(
          firebaseUser,
          reason: 'no Firebase ID token (offline)',
        );
        _backendLoadPending = true;
      }

      notifyListeners();

      // Initialize notification backend integration after user is loaded
      _initializeNotificationIntegration();
    } catch (e, stackTrace) {
      AppLogger.user('Error loading/creating user', e, stackTrace);

      // Fallback: try to restore from cache — but only a cache this account
      // actually owns. Handing the previous account's profile to whoever hit
      // an error is exactly the confusion the envelope exists to prevent.
      final cachedUser = (await _restoreOwnedCachedUser(
        firebaseUser,
        reason: 'load threw',
      )).user;
      if (cachedUser != null) {
        _currentUser = cachedUser;
        _currentFirebaseUid = firebaseUser.uid;
        AppLogger.warning('Restored user from cache after error');
        notifyListeners();
      }
    } finally {
      // Only clear the markers if they are still ours. A load for a newer
      // session may have started while this one was awaiting; wiping its
      // markers would let ensureBackendSession race it with a second
      // /auth/firebase call.
      if (identical(_loadingFuture, completer.future)) {
        _isLoadingUser = false;
        _loadingUserId = null;
        _loadingFuture = null;
      }
      if (!completer.isCompleted) completer.complete();
    }
  }

  /// True when the Firebase session moved to a different account while a
  /// load for [firebaseUser] was awaiting the network. The late load must
  /// then drop its result: two loads share one [ApiService] JWT and one
  /// `_currentUser`, so letting the stale one land stitched one account's
  /// profile (photo included) onto another account's session — the
  /// "profile picture AND a Sign in with Google button" state.
  bool _isSuperseded(User firebaseUser) {
    final live = _auth.currentUser?.uid;
    if (live == firebaseUser.uid) return false;
    AppLogger.warning(
      'Discarding load for ${firebaseUser.uid}: Firebase session is now '
      '${live ?? "signed out"}',
    );
    return true;
  }

  /// Backend-unreachable fallback. Prefers a cached UnifiedUser this account
  /// owns (preserving highScore, gamesPlayed, level, etc. from the last good
  /// fetch) over a blank rebuild via _createUserFromFirebase, which seeds from
  /// the long-dead `guest_user_data` key and would otherwise clobber the
  /// cache. Falls through to the rebuild only when there's no usable cache.
  ///
  /// Ownership is decided by [decideCacheRestore] — see [CachedUserSession]
  /// for why comparing `UnifiedUser.uid` to the Firebase UID never worked.
  Future<void> _restoreFromCacheOrCreate(
    User firebaseUser, {
    required String reason,
  }) async {
    // Reconciled through _withLocalCredentialTruth inside the helper: the
    // cache stores whatever type was resolved last time, so a session cached
    // while the backend was misreporting would keep reporting it.
    final cached = await _restoreOwnedCachedUser(
      firebaseUser,
      reason: reason,
    );
    if (cached.user != null) {
      _currentUser = cached.user;
      _currentFirebaseUid = firebaseUser.uid;
      return;
    }

    _currentUser = await _createUserFromFirebase(firebaseUser);
    _currentFirebaseUid = firebaseUser.uid;
    _currentUserIsUnverifiedRebuild =
        cached.decision == CacheRestoreDecision.rebuildKeepCache;

    if (_currentUserIsUnverifiedRebuild) {
      // An unattributable legacy cache is still sitting there. Do not write
      // this reconstruction over it — see CacheRestoreDecision.rebuildKeepCache.
      AppLogger.warning(
        'Rebuilt a local profile (reason: $reason) but left the legacy cache '
        'untouched; it will be migrated on the next successful backend load',
      );
      return;
    }

    await _cacheUserSession(_currentUser!, firebaseUid: firebaseUser.uid);
    AppLogger.user(
      'No usable cache (reason: $reason); created fresh user from Firebase',
    );
  }

  /// Correct the account type against the Firebase session, which is the only
  /// authoritative answer to "does this device hold a real credential".
  ///
  /// The backend's `is_anonymous` is an echo of what it recorded at signup,
  /// and it has been wrong: `FirebaseAuthService` extracted `sign_in_provider`
  /// by casting the `firebase` claim to `Dictionary<String, Object>`, which the
  /// Admin SDK does not hand back, so the cast failed silently and EVERY
  /// anonymous account was stored as non-anonymous. `/auth/me` then reported
  /// `is_anonymous: false`, [UnifiedUser._parseUserType] read that as "must be
  /// a Google user", and every sign-in surface in the app hid itself behind a
  /// green "Verified Account" badge.
  ///
  /// The client never needed to ask: `firebaseUser.isAnonymous` is right here,
  /// it comes from the SDK that owns the session, and it cannot be wrong about
  /// the device it is running on. Trusting it means the UI is correct even
  /// against a backend that is still misreporting — including for the accounts
  /// already stored wrong, which would otherwise stay broken until they are
  /// repaired server-side.
  UnifiedUser _withLocalCredentialTruth(UnifiedUser user, User firebaseUser) {
    if (firebaseUser.isAnonymous) {
      if (user.userType == UserType.anonymous &&
          user.photoURL == null &&
          user.email == null) {
        return user;
      }
      AppLogger.warning(
        'Backend reported ${user.userType.name} for an ANONYMOUS Firebase '
        'session — trusting the local session and treating it as anonymous',
      );
      // An anonymous session has no photo or email of its own, so any it
      // carries came from another account's profile. Drop them rather than
      // render a Google avatar next to a "Sign in with Google" prompt.
      // (copyWith cannot null a field, hence the JSON round-trip.)
      return UnifiedUser.fromJson({
        ...user.toJson(),
        'userType': UserType.anonymous.name,
        'photoURL': null,
        'email': null,
      });
    }

    // The mirror case: a credential was linked and the backend has not caught
    // up yet. Leaving this as anonymous would nag a signed-in player to sign
    // in.
    if (user.userType != UserType.google &&
        firebaseUser.providerData.isNotEmpty) {
      AppLogger.warning(
        'Backend reported ${user.userType.name} for a CREDENTIALED Firebase '
        'session — trusting the local session',
      );
      return user.copyWith(userType: UserType.google);
    }

    return user;
  }

  Future<UnifiedUser> _createUserFromFirebase(User firebaseUser) async {
    // Determine user type
    UserType userType = UserType.anonymous;
    if (firebaseUser.providerData.any(
      (provider) => provider.providerId == 'google.com',
    )) {
      userType = UserType.google;
    }

    // Generate unique username
    final username = await _generateUniqueUsername();

    // Get default preferences
    final preferences = await _getDefaultPreferences();

    // Check if we have local guest data to migrate
    final guestData = await _getLocalGuestData();

    return UnifiedUser(
      uid: firebaseUser.uid,
      userType: userType,
      username: username,
      displayName: firebaseUser.displayName ?? username,
      email: firebaseUser.email,
      photoURL: firebaseUser.photoURL,
      createdAt: DateTime.now(),
      lastSeen: DateTime.now(),
      highScore: guestData['highScore'] ?? 0,
      totalGamesPlayed: guestData['totalGamesPlayed'] ?? 0,
      totalScore: guestData['totalScore'] ?? 0,
      level: guestData['level'] ?? 1,
      preferences: preferences,
    );
  }

  Future<String> _generateUniqueUsername() async {
    final adjectives = [
      'Swift',
      'Quick',
      'Fast',
      'Sneaky',
      'Sharp',
      'Cool',
      'Epic',
      'Super',
      'Mega',
      'Ultra',
      'Pro',
      'Elite',
      'Master',
      'Ace',
      'Clever',
      'Smart',
      'Brave',
      'Bold',
      'Wild',
      'Fierce',
      'Mighty',
      'Strong',
      'Agile',
      'Smooth',
      'Silent',
      'Shadow',
      'Golden',
      'Silver',
      'Diamond',
      'Ruby',
      'Fire',
      'Ice',
    ];

    final nouns = [
      'Snake',
      'Viper',
      'Python',
      'Cobra',
      'Serpent',
      'Player',
      'Gamer',
      'Champion',
      'Hunter',
      'Racer',
      'Striker',
      'Warrior',
      'Hero',
      'Legend',
      'Dragon',
      'Phoenix',
      'Eagle',
      'Hawk',
      'Wolf',
      'Tiger',
      'Lion',
      'Bear',
      'Fox',
      'Shark',
      'Panther',
      'Falcon',
      'Raven',
      'Knight',
      'Ninja',
      'Samurai',
    ];

    final random = Random();
    final adjective = adjectives[random.nextInt(adjectives.length)];
    final noun = nouns[random.nextInt(nouns.length)];
    return UsernameService.composeGeneratedName(
      adjective,
      noun,
      random,
    );
  }

  Future<Map<String, dynamic>> _getDefaultPreferences() async {
    return {
      'theme': 'classic',
      'soundEnabled': true,
      'musicEnabled': true,
      'trailSystemEnabled': false,
      'boardSize': {'width': 20, 'height': 20, 'name': 'Classic'},
    };
  }

  Future<Map<String, dynamic>> _getLocalGuestData() async {
    if (_prefs == null) return {};

    try {
      final guestDataJson = _prefs!.getString('guest_user_data');
      if (guestDataJson != null) {
        final data = jsonDecode(guestDataJson);
        return {
          'highScore': data['highScore'] ?? 0,
          'totalGamesPlayed': data['totalGamesPlayed'] ?? 0,
          'totalScore': data['totalScore'] ?? 0,
          'level': 1,
        };
      }
    } catch (e) {
      AppLogger.storage('Error loading local guest data', e);
    }

    return {};
  }

  // ignore: unused_element - May be useful later for guest data migration
  Future<void> _clearLocalGuestData() async {
    if (_prefs == null) return;

    await _prefs!.remove('guest_user_data');
    await _prefs!.remove('has_initialized_guest');
  }

  /// Save the user session for offline access, recording BOTH identifiers so
  /// the next launch can tell whose cache it is. See [CachedUserSession] for
  /// why the backend GUID alone was never able to answer that.
  ///
  /// The owners default to the live session, which is correct for every call
  /// site: the cache is always written for the account that is active at the
  /// moment of writing. Callers that already hold the Firebase user pass it
  /// explicitly rather than relying on `_auth.currentUser` having caught up.
  Future<void> _cacheUserSession(
    UnifiedUser user, {
    String? firebaseUid,
    String? backendUserId,
  }) async {
    if (_prefs == null) return;
    try {
      final envelope = CachedUserSession.envelope(
        userJson: user.toJson(),
        firebaseUid: firebaseUid ?? _auth.currentUser?.uid,
        backendUserId: backendUserId ?? _apiService.currentUserId,
      );
      await _prefs!.setString(_cachedUserKey, jsonEncode(envelope));
      AppLogger.user('Cached user session for offline use');
    } catch (e) {
      AppLogger.error('Failed to cache user session', e);
    }
  }

  /// Load the cached session envelope from local storage.
  ///
  /// Bumps the profile's highScore to max(cached, localDb) before returning so
  /// the offline auth state can't be stale relative to disk — the local
  /// Drift settings table is monotonic (never-decrease guard in
  /// StorageService.saveHighScore) and gets updated by both local plays
  /// and cloud syncs, so it's never lower than what we should display.
  /// Without this, a stale cached UnifiedUser persists across app launches
  /// and the home screen's max(authState, settings) workaround can't paper
  /// over the gap when settings is also stale.
  ///
  /// Returns the envelope, not just the profile: callers must consult
  /// [decideCacheRestore] before adopting it, because a cache that belongs to
  /// a different Firebase account must never be handed to this one.
  Future<CachedUserSession?> _loadCachedSession() async {
    if (_prefs == null) return null;
    try {
      final session = CachedUserSession.parse(_prefs!.getString(_cachedUserKey));
      if (session == null) return null;
      AppLogger.user(
        'Loaded cached user session (legacy=${session.isLegacy}, '
        'firebaseUid=${session.firebaseUid ?? "none"})',
      );

      var user = UnifiedUser.fromJson(session.userJson);
      try {
        final dbHighScore = await StorageService().getHighScore();
        if (dbHighScore > user.highScore) {
          AppLogger.user(
            'Cached user highScore=${user.highScore} < DB highScore=$dbHighScore, bumping cached user',
          );
          user = user.copyWith(highScore: dbHighScore);
        }
      } catch (e) {
        AppLogger.user('Failed to enrich cached user with DB highScore', e);
      }

      return CachedUserSession(
        userJson: user.toJson(),
        firebaseUid: session.firebaseUid,
        backendUserId: session.backendUserId,
        isLegacy: session.isLegacy,
      );
    } catch (e) {
      AppLogger.error('Failed to load cached user session', e);
    }
    return null;
  }

  /// Apply [decideCacheRestore] for the given Firebase session.
  ///
  /// Returns the profile to adopt (null when the caller must rebuild one) plus
  /// the decision, so the caller can honour
  /// [CacheRestoreDecision.rebuildKeepCache] — which forbids overwriting the
  /// stored cache with the rebuild.
  Future<({UnifiedUser? user, CacheRestoreDecision decision})>
      _restoreOwnedCachedUser(
    User? firebaseUser, {
    required String reason,
  }) async {
    final session = await _loadCachedSession();
    final decision = decideCacheRestore(
      session: session,
      firebaseUid: firebaseUser?.uid,
    );

    switch (decision) {
      case CacheRestoreDecision.restoreCached:
        if (session == null) {
          return (user: null, decision: CacheRestoreDecision.rebuildAndCache);
        }
        _currentUserIsUnverifiedRebuild = false;
        final user = UnifiedUser.fromJson(session.userJson);
        AppLogger.user(
          'Restored cached user (reason: $reason): highScore=${user.highScore}',
        );
        return (
          user: firebaseUser == null
              ? user
              : _withLocalCredentialTruth(user, firebaseUser),
          decision: decision,
        );

      case CacheRestoreDecision.rebuildKeepCache:
        AppLogger.warning(
          'Cached session predates the versioned envelope and cannot be '
          'attributed to this Firebase account (reason: $reason). A local '
          'profile will be used for this session and the cache KEPT — the '
          'next successful backend load migrates it.',
        );
        return (user: null, decision: decision);

      case CacheRestoreDecision.rebuildAndCache:
        return (user: null, decision: decision);
    }
  }

  /// True when [_currentUser] is a local reconstruction we could not attribute
  /// to the signed-in account (the [CacheRestoreDecision.rebuildKeepCache]
  /// path). Its game aggregates are seeded from a stale `guest_user_data` key,
  /// so they must not be pushed to the backend or written over the cache —
  /// doing either would replace a real profile with a placeholder. Cleared by
  /// the next successful backend load.
  bool _currentUserIsUnverifiedRebuild = false;

  /// Clear cached user session
  Future<void> _clearCachedUserSession() async {
    if (_prefs == null) return;
    await _prefs!.remove(_cachedUserKey);
  }

  /// Create a purely offline guest user (no Firebase auth required)
  Future<UnifiedUser> _createOfflineGuestUser() async {
    AppLogger.user('Creating offline guest user...');

    // Generate a local ID for offline guest
    final offlineId =
        'offline_${DateTime.now().millisecondsSinceEpoch}_${Random().nextInt(99999)}';
    final username = await _generateUniqueUsername();

    // Try to get data from local guest data if available
    final guestData = await _getLocalGuestData();

    return UnifiedUser(
      uid: offlineId,
      userType: UserType.guest,
      username: username,
      displayName: username,
      createdAt: DateTime.now(),
      lastSeen: DateTime.now(),
      highScore: guestData['highScore'] ?? 0,
      totalGamesPlayed: guestData['totalGamesPlayed'] ?? 0,
      totalScore: guestData['totalScore'] ?? 0,
      level: guestData['level'] ?? 1,
      preferences: await _getDefaultPreferences(),
    );
  }

  // Public methods

  Future<bool> _signInAnonymously() async {
    try {
      // Firebase's signInAnonymously SIGNS OUT whatever non-anonymous user is
      // current and replaces it. So over a real credential this must never
      // run: refresh that session's backend JWT instead. (Over an ANONYMOUS
      // user it is harmless — Firebase hands back the same user, offline
      // too — and falling through keeps the load + notifyListeners below,
      // which is what clears AuthCubit's isLoading after "Play as guest".)
      final existing = _auth.currentUser;
      if (existing != null && !existing.isAnonymous) {
        AppLogger.firebase(
          'Anonymous sign-in skipped — signed in as ${existing.uid}',
        );
        await ensureBackendSession();
        // The caller emitted isLoading and waits for a notification to clear
        // it; nothing else will send one on this path.
        notifyListeners();
        return true;
      }

      AppLogger.firebase('Attempting anonymous sign-in...');

      final result = await _auth.signInAnonymously();

      AppLogger.success('Anonymous sign-in successful: ${result.user?.uid}');

      // Directly await the backend handoff instead of relying on the
      // authStateChanges listener — the listener fires in a microtask
      // that races against the caller's routing decision (AuthCubit
      // consumes _justLoadedNewUser the instant we return, and the FE
      // routing decision happens right after). Awaiting here means the
      // backend response — including is_new_user and the real username
      // — is fully landed by the time we hand back control. The dedup
      // guard in _loadOrCreateUser (line 344-347) makes this safe even
      // when the listener fires too.
      if (result.user != null) {
        await _loadOrCreateUser(result.user!);
      }

      return true;
    } catch (e, stackTrace) {
      AppLogger.firebase('Error signing in anonymously', e, stackTrace);

      // If we can't sign in anonymously (likely offline), try to restore a
      // cached session or create an offline guest. The sign-in failed, so
      // there is no Firebase account to attribute the cache to — pass null
      // and let the guest rules apply.
      final cachedUser = (await _restoreOwnedCachedUser(
        null,
        reason: 'anonymous sign-in failed',
      )).user;
      if (cachedUser != null) {
        _currentUser = cachedUser;
        _currentFirebaseUid = null;
        AppLogger.warning(
          'Restored cached user after anonymous sign-in failed',
        );
        notifyListeners();
        return true;
      }

      // Create a purely offline guest user
      _currentUser = await _createOfflineGuestUser();
      _currentFirebaseUid = null;
      await _cacheUserSession(_currentUser!, firebaseUid: null);
      AppLogger.warning('Created offline guest user');
      notifyListeners();
      return true;
    }
  }

  /// The Google credential from the last [linkAnonymousToGoogle] attempt.
  /// When the link fails because that Google account already has its own
  /// user, [signInWithGoogle] with `reuseLinkCredential` signs in with it
  /// instead of opening the account picker a second time (2026-12-13).
  AuthCredential? _lastGoogleLinkCredential;

  Future<bool> signInWithGoogle({bool reuseLinkCredential = false}) async {
    final reused = reuseLinkCredential ? _lastGoogleLinkCredential : null;
    _lastGoogleLinkCredential = null;
    if (reused != null) {
      try {
        AppLogger.user('Google sign-in with the credential the link picked');
        final result = await _auth.signInWithCredential(reused);
        if (result.user != null) {
          await _loadOrCreateUser(result.user!);
          return true;
        }
      } on FirebaseAuthException catch (e) {
        // Token expired or refused: fall through to the normal picker.
        AppLogger.user('Reusing the link credential failed: ${e.code}');
      }
    }
    try {
      AppLogger.user('Starting Google Sign-In from UnifiedUserService...');

      // Check if authentication is supported on this platform
      if (_googleSignIn.supportsAuthenticate()) {
        // Use authenticate method for supported platforms
        final GoogleSignInAccount googleUser = await _googleSignIn
            .authenticate();

        AppLogger.user('Google user signed in: ${googleUser.email}');

        // Obtain the auth details from the request
        final GoogleSignInAuthentication googleAuth = googleUser.authentication;

        if (googleAuth.idToken == null) {
          AppLogger.user('Failed to get Google ID token');
          return false;
        }

        // Create a new credential
        final credential = GoogleAuthProvider.credential(
          idToken: googleAuth.idToken,
        );

        AppLogger.user('Creating Firebase credential...');

        // Sign in to Firebase with the credential
        final UserCredential result = await _auth.signInWithCredential(
          credential,
        );

        if (result.user != null) {
          AppLogger.success('Firebase sign-in successful: ${result.user!.uid}');

          // Directly await the backend handoff. Previously this returned
          // immediately and relied on the authStateChanges listener to
          // call _loadOrCreateUser — but the listener fires in a microtask
          // that races against the AuthCubit consumption of
          // _justLoadedNewUser and the FE routing decision. Awaiting here
          // means by the time we return, _justLoadedNewUser, _currentUser,
          // and the cubit state all reflect authoritative backend data.
          // The dedup guard in _loadOrCreateUser (line 344-347) prevents
          // double-loading when the listener still fires.
          await _loadOrCreateUser(result.user!);

          return true;
        }

        return false;
      } else {
        AppLogger.user(
          'Google Sign-In authenticate not supported on this platform',
        );
        return false;
      }
    } on FirebaseAuthException catch (e) {
      AppLogger.user(
        'Firebase Auth error during Google Sign-In: ${e.code} - ${e.message}',
      );
      return false;
    } catch (e, stackTrace) {
      AppLogger.user('Error signing in with Google', e, stackTrace);
      return false;
    }
  }

  /// Public wrapper for anonymous sign-in
  Future<bool> signInAnonymously() async {
    return _signInAnonymously();
  }

  bool _ensuringPushIdentity = false;

  /// Ensure this device has a backend identity (JWT) so server-driven
  /// features — specifically push notifications — can target it.
  ///
  /// Most users never sign in and live as purely-local offline guests with no
  /// backend account, so the backend has nothing to push to (this was the
  /// "200 DAU but ~5 FCM tokens" registration funnel: `/users/register-token`
  /// is JWT-authed, and a guest has no JWT). When such a guest is online, this
  /// silently upgrades them to a Firebase ANONYMOUS account, which yields a
  /// backend JWT and lets their FCM token register.
  ///
  /// Safe by construction:
  ///  * No-op when already authenticated (Google / email / anonymous).
  ///  * Only upgrades a `guest`; never disturbs a real signed-in session and
  ///    never re-anons an existing anonymous user whose JWT is just refreshing.
  ///  * Online-gated — offline guests keep playing and this retries on the next
  ///    online launch, so offline play is never blocked.
  ///  * Progress-safe — the anonymous path skips the first-sign-in cloud pull
  ///    (no overwrite) and there is NO local wipe on sign-in (the only
  ///    `clearAllData()` is in [signOut]). The guest's local Drift progress is
  ///    preserved and synced UP under the new identity.
  ///
  /// This is the call that makes [initialize]'s "no Firebase user" branch
  /// temporary in practice: see the note there. It creates an account the
  /// player never asked for and cannot recover, so every account-facing
  /// surface must keep describing them as not signed in
  /// (`AuthState.hasNoCredential`) until they attach a real credential.
  ///
  /// It used to be the reason Google users got "signed out after a while".
  /// It fires from `main()` before [initialize] has loaded anyone, and the
  /// backend JWT lasts 7 days: once it had expired, `isAuthenticated` was
  /// false, `_currentUser` was still null mid-load, the old `user != null`
  /// check let that through, and `signInAnonymously()` replaced the Google
  /// session with a fresh anonymous one. So now it (1) waits for
  /// [initialize], (2) refreshes an existing Firebase session instead of
  /// replacing it, and (3) only ever upgrades a user that IS a local guest.
  Future<bool> ensureBackendIdentityForPush() async {
    if (_apiService.isAuthenticated) return true;
    if (_ensuringPushIdentity) return false;

    try {
      await _initDone.future.timeout(const Duration(seconds: 30));
    } on TimeoutException {
      // Nothing has initialized us yet; decide next launch, not blind.
      return false;
    }
    if (_apiService.isAuthenticated) return true;

    // A Firebase session exists: its JWT has merely expired. Re-mint it for
    // THE SAME account.
    if (_auth.currentUser != null) return ensureBackendSession();

    // Only a local guest is upgraded. A null user means someone just signed
    // out, and signOut() promises not to auto-create an account behind them.
    final user = _currentUser;
    if (user == null || user.userType != UserType.guest) return false;

    if (GetIt.I.isRegistered<ConnectivityService>() &&
        !GetIt.I<ConnectivityService>().isOnline) {
      return false;
    }

    // Re-checked here, not only at the top: every caller that arrived while
    // initialize() was running resumes from the same wait, and without this
    // each of them would start its own anonymous sign-in.
    if (_ensuringPushIdentity) return false;
    _ensuringPushIdentity = true;
    try {
      AppLogger.user(
        'Upgrading offline guest → anonymous identity so push can reach this user',
      );
      await _signInAnonymously();
      return _apiService.isAuthenticated;
    } finally {
      _ensuringPushIdentity = false;
    }
  }

  Future<bool>? _sessionRefresh;
  DateTime? _lastSessionRefreshAt;

  /// Make sure the backend JWT is valid for the CURRENT Firebase session,
  /// re-minting it from a fresh Firebase ID token when it has expired or was
  /// cleared by a 401. Never changes who is signed in.
  ///
  /// Called on app resume, after a 401, and by the push bootstrap. Concurrent
  /// callers share one refresh, and a refresh that just ran is not repeated
  /// within a minute, so a backend that keeps answering 401 cannot turn the
  /// unauthorized hook into a request loop.
  Future<bool> ensureBackendSession() async {
    if (_apiService.isAuthenticated) return true;
    if (_auth.currentUser == null) return false;

    // A profile load is already authenticating this session.
    final loading = _loadingFuture;
    if (loading != null) {
      await loading;
      return _apiService.isAuthenticated;
    }

    final inFlight = _sessionRefresh;
    if (inFlight != null) return inFlight;

    final last = _lastSessionRefreshAt;
    if (last != null &&
        DateTime.now().difference(last) < const Duration(minutes: 1)) {
      return false;
    }
    _lastSessionRefreshAt = DateTime.now();

    final future = _refreshBackendSession();
    _sessionRefresh = future;
    try {
      return await future;
    } finally {
      _sessionRefresh = null;
    }
  }

  /// POST /auth/firebase with [idToken]; if the backend refuses it, once more
  /// with a FORCE-refreshed ID token.
  ///
  /// The Firebase SDK judges its cached token's expiry by the device clock. A
  /// token minted while the clock was set ahead (a player chasing a daily
  /// reward, or our own date tests) still looks fresh after the clock goes
  /// back, so `getIdToken()` keeps returning it and the server keeps
  /// answering "Firebase ID token expired": the backend session could never
  /// be re-minted until the device clock caught up (seen on the A24,
  /// 2026-12-11, five days after its clock test).
  Future<Map<String, dynamic>?> _authenticateWithBackend(
    User firebaseUser,
    String idToken,
  ) async {
    final result = await _apiService.authenticateWithFirebase(idToken);
    if (result != null) return result;
    String? fresh;
    try {
      fresh = await firebaseUser.getIdToken(true);
    } catch (e) {
      return null; // offline: nothing better to send
    }
    if (fresh == null || fresh == idToken) return null;
    AppLogger.network('Backend refused the cached ID token; retrying fresh');
    return _apiService.authenticateWithFirebase(fresh);
  }

  Future<bool> _refreshBackendSession() async {
    final firebaseUser = _auth.currentUser;
    if (firebaseUser == null) return false;
    try {
      final idToken = await firebaseUser.getIdToken();
      if (idToken == null) return false;
      final result = await _authenticateWithBackend(firebaseUser, idToken);
      if (result == null) return false;
      AppLogger.success('Backend session refreshed for ${firebaseUser.uid}');
      return true;
    } catch (e) {
      AppLogger.warning('Backend session refresh failed: $e');
      return false;
    }
  }

  /// Sign in with an existing email/password account.
  Future<bool> signInWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      AppLogger.user('Email sign-in: $email');
      final result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (result.user != null) {
        AppLogger.success('Email sign-in OK: ${result.user!.uid}');
        await _loadOrCreateUser(result.user!);
        return true;
      }
      return false;
    } catch (e, stackTrace) {
      AppLogger.user('Error signing in with email/password', e, stackTrace);
      rethrow;
    }
  }

  /// Create a new email/password account.
  Future<bool> createAccountWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      AppLogger.user('Creating email/password account: $email');
      final result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (result.user != null) {
        AppLogger.success('Email account created: ${result.user!.uid}');
        try {
          await result.user!.sendEmailVerification();
        } catch (e) {
          AppLogger.user('Failed to send verification email (non-fatal)', e);
        }
        await _loadOrCreateUser(result.user!);
        return true;
      }
      return false;
    } catch (e, stackTrace) {
      AppLogger.user('Error creating email/password account', e, stackTrace);
      rethrow;
    }
  }

  /// Promote the current anonymous account to email/password. Firebase
  /// keeps the same UID, so the backend user record (progress, coins,
  /// cosmetics) is preserved — the next /auth/firebase call updates
  /// AuthProvider/Email/IsAnonymous on the existing row.
  Future<bool> linkAnonymousToEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      final user = _auth.currentUser;
      if (user == null || !user.isAnonymous) {
        AppLogger.user('linkAnonymousToEmailPassword called without anon user');
        return false;
      }
      final credential = EmailAuthProvider.credential(
        email: email,
        password: password,
      );
      final result = await user.linkWithCredential(credential);
      AppLogger.success('Linked anon → email: ${result.user?.uid}');
      try {
        await result.user?.sendEmailVerification();
      } catch (e) {
        AppLogger.user('Failed to send verification email after link', e);
      }
      if (result.user != null) {
        await _loadOrCreateUser(result.user!);
      }
      return true;
    } catch (e, stackTrace) {
      AppLogger.user('Error linking anon → email', e, stackTrace);
      rethrow;
    }
  }

  /// Promote the current anonymous account to a Google sign-in.
  Future<bool> linkAnonymousToGoogle() async {
    try {
      final user = _auth.currentUser;
      if (user == null || !user.isAnonymous) {
        AppLogger.user('linkAnonymousToGoogle called without anon user');
        return false;
      }
      if (!_googleSignIn.supportsAuthenticate()) {
        AppLogger.user('Google sign-in unsupported on this platform');
        return false;
      }
      final googleUser = await _googleSignIn.authenticate();
      final googleAuth = googleUser.authentication;
      if (googleAuth.idToken == null) {
        AppLogger.user('Failed to obtain Google ID token');
        return false;
      }
      final credential = GoogleAuthProvider.credential(idToken: googleAuth.idToken);
      _lastGoogleLinkCredential = credential;
      final result = await user.linkWithCredential(credential);
      _lastGoogleLinkCredential = null;
      AppLogger.success('Linked anon → Google: ${result.user?.uid}');
      if (result.user != null) {
        await _loadOrCreateUser(result.user!);
      }
      return true;
    } catch (e, stackTrace) {
      AppLogger.user('Error linking anon → Google', e, stackTrace);
      rethrow;
    }
  }

  /// Sign in with Apple (iOS/macOS). Uses firebase_auth's native provider
  /// flow — no extra plugin needed; Firebase presents the system
  /// ASAuthorization sheet and returns a credential.
  Future<bool> signInWithApple() async {
    try {
      AppLogger.user('Starting Apple Sign-In from UnifiedUserService...');
      final appleProvider = AppleAuthProvider()
        ..addScope('email')
        ..addScope('name');
      final UserCredential result =
          await _auth.signInWithProvider(appleProvider);

      if (result.user != null) {
        AppLogger.success('Apple sign-in successful: ${result.user!.uid}');
        // Same rationale as signInWithGoogle: await the backend handoff so
        // _justLoadedNewUser / _currentUser are authoritative on return.
        await _loadOrCreateUser(result.user!);
        return true;
      }
      return false;
    } on FirebaseAuthException catch (e) {
      // The system sheet's Cancel button surfaces as an exception — treat
      // it as a normal "no" rather than an error.
      if (e.code == 'canceled' ||
          e.code == 'user-cancelled' ||
          e.code == 'web-context-canceled') {
        AppLogger.user('Apple Sign-In cancelled by user');
        return false;
      }
      AppLogger.user('Apple Sign-In failed: ${e.code}', e);
      return false;
    } catch (e, stackTrace) {
      AppLogger.user('Error signing in with Apple', e, stackTrace);
      return false;
    }
  }

  /// Promote the current anonymous account to an Apple sign-in.
  Future<bool> linkAnonymousToApple() async {
    try {
      final user = _auth.currentUser;
      if (user == null || !user.isAnonymous) {
        AppLogger.user('linkAnonymousToApple called without anon user');
        return false;
      }
      final appleProvider = AppleAuthProvider()
        ..addScope('email')
        ..addScope('name');
      final result = await user.linkWithProvider(appleProvider);
      AppLogger.success('Linked anon → Apple: ${result.user?.uid}');
      if (result.user != null) {
        await _loadOrCreateUser(result.user!);
      }
      return true;
    } catch (e, stackTrace) {
      AppLogger.user('Error linking anon → Apple', e, stackTrace);
      rethrow;
    }
  }

  /// Best-effort password reset. Errors bubble up.
  Future<void> sendPasswordResetEmail(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  Future<bool> updateUsername(String newUsername) async {
    if (_currentUser == null) return false;
    // Validate BEFORE the round trip. Both username screens only ran the
    // format check after the server had already refused, so every space,
    // umlaut or hyphen a player typed went to the API and came back as a
    // validation failure (SNAKE-CLASSIC-API-10). The callers re-run
    // validateUsername on a false return to show the specific reason.
    if (!UsernameService().validateUsername(newUsername).isValid) return false;

    try {
      // Update via backend API
      final result = await _apiService.setUsername(newUsername);
      if (result == null) return false;

      // Update local user
      _currentUser = _currentUser!.copyWith(username: newUsername);

      notifyListeners();
      return true;
    } catch (e, stackTrace) {
      AppLogger.user('Error updating username', e, stackTrace);
      return false;
    }
  }

  /// Update username for guest users (local only)
  Future<bool> updateGuestUsername(String newUsername) async {
    if (_currentUser == null) return false;
    if (_currentUser!.userType != UserType.guest &&
        _currentUser!.userType != UserType.anonymous) {
      return false;
    }
    // Same rules as the server, so a guest never holds a name their
    // account would be refused once it has a backend identity.
    if (!UsernameService().validateUsername(newUsername).isValid) return false;

    try {
      _currentUser = _currentUser!.copyWith(
        username: newUsername,
        displayName: newUsername,
      );
      await _cacheUserSession(_currentUser!);
      notifyListeners();
      return true;
    } catch (e, stackTrace) {
      AppLogger.user('Error updating guest username', e, stackTrace);
      return false;
    }
  }

  /// Pull the latest user profile from the backend and overlay it onto
  /// the local `_currentUser`. Useful when the cached UnifiedUser is
  /// known to be stale — e.g. right after the backend backfilled a
  /// previously-NULL username, or after any server-side admin edit.
  /// No-op for guest users (no backend identity).
  Future<bool> refreshFromBackend() async {
    if (_currentUser == null) return false;
    if (_currentUser!.userType == UserType.guest) return false;
    if (!_apiService.isAuthenticated) return false;

    try {
      // forceRefresh: this method exists to pull data that is known to be
      // stale (a backend backfill, an admin edit), so a cached copy defeats
      // the entire call.
      final fresh = await _apiService.getCurrentUser(forceRefresh: true);
      if (fresh == null) return false;

      // Update the in-memory user with the freshly-fetched fields. Keep
      // the local userType (Firebase/auth provider) since the backend
      // doesn't return it in a form we map; everything else is overlay.
      //
      // High score / cumulative-aggregate fields use max(server, local) so
      // a stale server response can't regress local data. This matters when
      // an offline-earned high score has been recorded locally but the
      // score-submit queue hasn't drained to the server yet — without the
      // max guard, refreshFromBackend would clobber the fresh local high
      // score with the older server value until the next score-submit
      // brought them back in sync.
      final serverHighScore = (fresh['high_score'] ?? fresh['highScore'] ?? 0) as int;
      final serverGames = (fresh['total_games_played'] ?? fresh['totalGamesPlayed'] ?? 0) as int;
      final serverTotal = (fresh['total_score'] ?? fresh['totalScore'] ?? 0) as int;

      _currentUser = _currentUser!.copyWith(
        username: fresh['username'] ?? _currentUser!.username,
        displayName: fresh['display_name'] ?? fresh['displayName'] ?? _currentUser!.displayName,
        photoURL: fresh['photo_url'] ?? fresh['photoURL'] ?? _currentUser!.photoURL,
        email: fresh['email'] ?? _currentUser!.email,
        highScore: max(serverHighScore, _currentUser!.highScore),
        totalGamesPlayed: max(serverGames, _currentUser!.totalGamesPlayed),
        totalScore: max(serverTotal, _currentUser!.totalScore),
        level: fresh['level'] ?? _currentUser!.level,
      );
      await _cacheUserSession(_currentUser!);
      notifyListeners();
      return true;
    } catch (e, stackTrace) {
      AppLogger.user('Error refreshing user from backend', e, stackTrace);
      return false;
    }
  }

  /// Update username for authenticated users (via backend)
  Future<bool> updateAuthenticatedUsername(String newUsername) async {
    if (_currentUser == null) return false;
    // Gate on "has a backend account", not "is a Google user". A Firebase
    // ANONYMOUS user has a real backend row and a JWT, so PUT
    // /users/username works fine for them — but the old `!= google` check
    // rejected them before the call was ever made, and the caller reported
    // a generic failure. Only the offline guest (no backend identity at
    // all) has to stay on the local-only path.
    if (_currentUser!.userType == UserType.guest) return false;

    return updateUsername(newUsername);
  }

  Future<void> updateGameStats({
    int? newHighScore,
    int? gamesPlayed,
    int? totalScore,
    int? level,
  }) async {
    if (_currentUser == null) return;

    // High score is strictly monotonic — only accept upward moves.
    final updatedHighScore = newHighScore != null
        ? max(newHighScore, _currentUser!.highScore)
        : _currentUser!.highScore;

    _currentUser = _currentUser!.copyWith(
      highScore: updatedHighScore,
      totalGamesPlayed: (_currentUser!.totalGamesPlayed + (gamesPlayed ?? 0)),
      totalScore: (_currentUser!.totalScore + (totalScore ?? 0)),
      level: level ?? _currentUser!.level,
    );

    // Update via backend API. high_score is omitted intentionally — the
    // backend's UpdateProfileCommand DTO doesn't accept it (it's mutated
    // server-side only via SubmitScoreCommandHandler's GREATEST clause),
    // so sending it was a no-op that risked confusing future maintainers.
    //
    // These totals are cumulative and computed from _currentUser, so pushing
    // them while _currentUser is an unattributed local reconstruction would
    // overwrite the real account's aggregates with numbers seeded from a
    // stale `guest_user_data` key. Hold them locally until a successful
    // backend load establishes what the account actually has.
    if (_apiService.isAuthenticated && !_currentUserIsUnverifiedRebuild) {
      await _apiService.updateProfile({
        'total_games_played': _currentUser!.totalGamesPlayed,
        'total_score': _currentUser!.totalScore,
        'level': _currentUser!.level,
      });
    }

    notifyListeners();
  }

  Future<void> updatePreferences(Map<String, dynamic> newPreferences) async {
    if (_currentUser == null) return;

    final updatedPrefs = Map<String, dynamic>.from(_currentUser!.preferences);
    updatedPrefs.addAll(newPreferences);

    _currentUser = _currentUser!.copyWith(preferences: updatedPrefs);

    // Update via backend API. Same reasoning as updateGameStats: an
    // unattributed reconstruction carries default preferences, and pushing
    // those would overwrite the account's real ones.
    if (_apiService.isAuthenticated && !_currentUserIsUnverifiedRebuild) {
      await _apiService.updateProfile({'preferences': updatedPrefs});
    }

    notifyListeners();
  }

  Future<void> signOut() async {
    try {
      // Logout from backend (clears JWT). Keep going even on failure so
      // local state still gets cleared.
      try {
        await _apiService.logout();
      } catch (e) {
        AppLogger.user('Backend logout failed (continuing)', e);
      }

      // Wipe local sync state so the *next* user — whether the same
      // account on the same device or a different one — starts from a
      // clean slate. Without this:
      //   * The previous user's Drift tables (settings, stats, coins,
      //     achievements, unlocked items, battle pass, daily challenge
      //     claims, replays, sync queue) stay populated.
      //   * The `sync_engine_has_ever_signed_in` SharedPref stays true,
      //     so `maybeRunFirstSignInPull` short-circuits with
      //     `alreadyDone` for the next sign-in.
      //   * Pending outbox rows from user A drain under user B's JWT,
      //     leaking A's data onto B's backend account.
      // Best-effort — failures here don't block the rest of sign-out.
      try {
        await _wipeLocalSyncState();
      } catch (e) {
        AppLogger.user('Local sync-state wipe failed (continuing)', e);
      }

      // Sign out from Google + Firebase. The Firebase auth listener will
      // fire with firebaseUser=null and clear _currentUser; we also clear
      // it explicitly to handle the edge case where the listener is slow.
      await _googleSignIn.signOut();
      await _auth.signOut();
      _currentUser = null;
      _currentFirebaseUid = null;
      _currentUserIsUnverifiedRebuild = false;

      // Clear cached session so a stale UnifiedUser doesn't get restored
      // on next launch.
      await _clearCachedUserSession();

      // Notify listeners so AuthCubit emits unauthenticated and the UI
      // can route the user to the sign-in screen. Do NOT auto-create an
      // anonymous account here — the user explicitly asked to sign out
      // and should be the one to choose how to continue (guest vs Google).
      notifyListeners();
    } catch (e) {
      AppLogger.user('Error signing out', e);
      // Even on failure, ensure local state reflects signed-out so the UI
      // can route to the sign-in screen instead of getting stuck.
      _currentUser = null;
      _currentFirebaseUid = null;
      _currentUserIsUnverifiedRebuild = false;
      notifyListeners();
    }
  }

  /// Permanently delete the user's account (App Store Guideline 5.1.1(v)).
  ///
  /// Online-only by design: the backend DELETE is the act of record — it
  /// purges every server-side table via FK cascade AND deletes the Firebase
  /// identity through the Admin SDK (so no client-side recent-login
  /// reauthentication is needed). Only after the server confirms do we tear
  /// down local state, exactly like [signOut]. Returns false and leaves the
  /// session fully intact if the backend call fails, so the user can retry.
  ///
  /// This is deliberately a direct API call, not a sync-outbox item:
  /// "delete my account" cannot be queued for later while the app keeps
  /// running offline.
  Future<bool> deleteAccount() async {
    final deleted = await _apiService.deleteAccount();
    if (!deleted) {
      AppLogger.user('Account deletion failed — keeping session intact');
      return false;
    }

    // Server-side data and Firebase identity are gone. Local teardown
    // mirrors signOut(); each step is best-effort so one failure can't
    // strand the UI in a deleted-but-signed-in state.
    try {
      await _wipeLocalSyncState();
    } catch (e) {
      AppLogger.user('Local sync-state wipe failed (continuing)', e);
    }

    try {
      await _googleSignIn.signOut();
      // The Firebase user no longer exists server-side; signOut() just
      // discards the now-orphaned local session.
      await _auth.signOut();
    } catch (e) {
      AppLogger.user('Firebase sign-out after deletion failed (continuing)', e);
    }

    _currentUser = null;
    _currentFirebaseUid = null;
    _currentUserIsUnverifiedRebuild = false;
    await _clearCachedUserSession();
    notifyListeners();
    AppLogger.success('Account permanently deleted');
    return true;
  }

  /// Reset every device-local store that's scoped to the authenticated
  /// user, so the next sign-in (any account) runs through a clean
  /// first-sign-in flow.
  Future<void> _wipeLocalSyncState() async {
    // Drift: deletes every synced table + the outbox, then reinstalls
    // the singleton defaults so subsequent loads find a usable row.
    if (GetIt.I.isRegistered<AppDatabase>()) {
      await GetIt.I<AppDatabase>().clearAllData();
    }
    // The half-played run belongs to the account that is leaving.
    await SavedRunStore.instance.clear();

    // SharedPrefs: the SyncEngine reads this to decide whether to run
    // the first-sign-in pull. Clearing forces the next sign-in through
    // the welcoming / restore flow.
    if (_prefs != null) {
      await _prefs!.remove('sync_engine_has_ever_signed_in');
      // Also forget WHICH account we last synced under. Leaving it behind
      // would make the next sign-in to a different account look like a
      // same-account restore, and a same-account restore keeps local data
      // that now belongs to nobody.
      await _prefs!.remove('sync_engine_last_synced_user_id');
    }
  }

  /// Initialize notification backend integration
  Future<void> _initializeNotificationIntegration() async {
    try {
      // Use a brief delay to ensure notification service is fully initialized
      await Future.delayed(const Duration(seconds: 1));

      // Initialize backend integration (FCM token register + topic subscribe)
      await NotificationService().initializeBackendIntegration();

      // Daily reminder scheduling lives in the backend now — the Hangfire
      // job `send-daily-reminder` evaluates each user's local 20:00 anchor
      // against their stored timezone offset and pushes via FCM. The local
      // OS scheduler isn't reliable enough for this on OEM Android (Doze,
      // Samsung alarm cap, etc.). RegisterFcmTokenCommandHandler keeps the
      // timezone offset fresh on every token register, which is the only
      // device → backend handoff we still need here.
    } catch (e) {
      AppLogger.user('Error initializing notification integration', e);
    }
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    _onlineSubscription?.cancel();
    super.dispose();
  }
}
