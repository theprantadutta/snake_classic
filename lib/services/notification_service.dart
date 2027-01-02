import 'dart:async';
import 'package:snake_classic/core/di/injection.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/analytics/retention_events.dart';
import 'dart:convert';
import 'dart:ui' show Color, Locale, PlatformDispatcher;

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/data/database/app_database.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/utils/formatting.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;
import '../utils/logger.dart';
import 'api_service.dart';
import 'data_sync_service.dart';
import 'navigation_service.dart';
import 'notification_policy.dart';
import 'storage_service.dart';
import 'unified_user_service.dart';

// NotificationType lives in notification_policy.dart (pure, testable);
// re-exported so existing imports of this file keep working.
export 'notification_policy.dart' show NotificationType;

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  static const String _channelId = 'snake_classic_notifications';
  static const String _channelName = 'Snake Classic Notifications';
  static const String _channelDescription =
      'Notifications for Snake Classic game events';

  /// Status-bar icon, as a bare drawable name.
  ///
  /// The plugin resolves this with `getIdentifier(name, "drawable", pkg)`, so
  /// it must name a drawable — a mipmap will not be found. The asset is a
  /// white-on-transparent glyph because Android discards a small icon's
  /// colours and renders it from its alpha alone.
  static const String _smallIcon = 'ic_notification';

  /// Tint Android applies to [_smallIcon] and the app name in the shade.
  /// Without it the system falls back to its own grey.
  static const Color _brandColor = Color(0xFF9BBD0F);

  // SharedPreferences key for the Hangfire job id of a pending backend-
  // scheduled test push. Persisted by scheduleTestNotificationAt so
  // cancelScheduledTestNotification can DELETE it after an app restart.
  static const String _scheduledTestJobIdKey = 'dev_scheduled_test_job_id';

  // SharedPreferences key for the FCM token we last *confirmed* with the
  // backend. Device-only state (re-derived per install), so SharedPreferences
  // is the right home per the offline-first storage rules. Lets us detect a
  // Play Store / FCM token rotation across launches and log it.
  static const String _lastRegisteredTokenKey = 'fcm_last_registered_token';

  late FlutterLocalNotificationsPlugin _localNotifications;
  late FirebaseMessaging _firebaseMessaging;

  String? _fcmToken;
  bool _initialized = false;
  bool _backendIntegrationDone = false;
  // Set when initializeBackendIntegration() runs before getToken() has
  // resolved. Instead of bailing forever (the old behavior), we arm this
  // and let the token-arrival path complete the registration — closing the
  // first-launch race where auth is ready but the token isn't yet.
  bool _registrationPendingTokenArrival = false;

  // Notification preferences — in-memory mirror of the Drift settings row's
  // per-category notify columns (synced to the backend). Hydrated and kept
  // current by _loadNotificationPreferences.
  final Map<NotificationType, bool> _notificationPreferences = {
    NotificationType.tournament: true,
    NotificationType.social: true,
    NotificationType.achievement: true,
    NotificationType.dailyReminder: true,
    NotificationType.specialEvent: true,
  };

  // Keeps the map in lock-step with Drift writes that don't come through
  // setNotificationEnabled — first-sign-in snapshot restore, settings
  // synced from another device.
  StreamSubscription<GameSetting?>? _settingsWatchSubscription;

  String? get fcmToken => _fcmToken;
  bool get initialized => _initialized;

  /// Initialize the notification stack.
  ///
  /// [requestPermission] controls whether the OS permission prompt is fired
  /// during init. Pass `false` to set up plugins, channels, listeners and the
  /// FCM token WITHOUT prompting — the caller then shows a pre-permission
  /// priming modal ("soft ask") and only triggers the real OS prompt via
  /// [requestPermissionFlow] once the user opts in. Token registration is
  /// permission-independent, so deferring the prompt doesn't affect the
  /// backend token funnel.
  Future<void> initialize({bool requestPermission = true}) async {
    try {
      AppLogger.info('🔔 Initializing notification service');

      _firebaseMessaging = FirebaseMessaging.instance;
      _localNotifications = FlutterLocalNotificationsPlugin();

      // Required before any zonedSchedule call (see scheduleDayOneReminder).
      // We deliberately do NOT resolve the device's IANA zone name — that
      // needs an extra plugin, and the only thing scheduled locally is a
      // relative one-shot whose absolute instant tz.TZDateTime.from preserves
      // regardless of which location tz.local happens to be.
      tzdata.initializeTimeZones();

      await _initializeLocalNotifications(requestPermission: requestPermission);
      await _initializeFirebaseMessaging(requestPermission: requestPermission)
          .timeout(
        const Duration(seconds: 5),
        onTimeout: () {
          AppLogger.warning(
            'Firebase messaging init timed out — continuing without FCM',
          );
        },
      );
      await _loadNotificationPreferences();

      // Leave the retired broadcast topics older builds subscribed to.
      await _retireBroadcastTopics();

      _initialized = true;
      AppLogger.success('Notification service initialized successfully');

      // A cold start asked to cancel the Day-1 reminder before the plugin
      // was ready (see cancelDayOneReminder). Apply it now.
      if (_dayOneCancelPending) {
        await cancelDayOneReminder();
      }
    } catch (e) {
      AppLogger.error('Failed to initialize notification service', e);
      // Don't rethrow — notification failure shouldn't crash the app
    }
  }

  // Set once bootstrapToken() has completed a token fetch, so the full
  // initialize() and the bootstrap never race a duplicate registration.
  bool _tokenBootstrapDone = false;

  // ---- Cold-start deep-link plumbing ----
  //
  // When the app is launched by TAPPING a notification from the terminated
  // state, the router boots at the loading screen and runs a full async
  // init before reaching home. Navigating the moment getInitialMessage()
  // resolves fires a push() against a router that's still on /loading (or
  // mid loading→home transition) — which wedged the app on the splash.
  //
  // Fix: stash the tapped route as PENDING and only act on it once home
  // signals readiness via markAppReady(). Cold-start deep links then
  // resolve as home→target (deterministic back stack); taps while the app
  // is already running navigate immediately (see _routeFromMessage).
  bool _appReady = false;
  String? _pendingRoute;
  Map<String, dynamic>? _pendingRouteData;
  // Guard so the same launch notification isn't handled twice (once from
  // bootstrapToken's getInitialMessage, once from initialize's).
  bool _initialMessageConsumed = false;

  /// Called by the home screen once its widget tree is mounted and the
  /// router is on a real route. Flushes any deep link captured during the
  /// cold-start window.
  void markAppReady() {
    _appReady = true;
    final route = _pendingRoute;
    if (route != null) {
      _pendingRoute = null;
      final data = _pendingRouteData ?? const {};
      _pendingRouteData = null;
      AppLogger.info('🧭 Flushing pending notification route: $route');
      // markAppReady fires from home's initState, so home is already the
      // current route — a plain push yields a clean home→target back
      // stack. (clearStack/go would leave the target with no home behind
      // it, so back would exit the app.)
      NavigationService().navigateFromNotification(route: route, params: data);
    }
  }

  // Native channel for jumping straight to this app's system notification
  // settings page (the only recovery path once POST_NOTIFICATIONS has been
  // permanently denied — Android won't show the OS prompt again). Handler
  // lives in MainActivity.kt.
  static const MethodChannel _settingsChannel =
      MethodChannel('snake_classic/notification_settings');

  /// Whether the OS will actually DISPLAY notifications for this app.
  ///
  /// Token registration is deliberately permission-independent, so a user
  /// can be fully registered on the backend (and counted in the dashboard
  /// funnel) while seeing nothing — every send to them reports FCM success
  /// and silently displays nothing. This is the display-side check that
  /// gap hides behind. Non-Android platforms report true (Android-only app;
  /// debug runs on desktop shouldn't trip the primer).
  Future<bool> areNotificationsEnabled() async {
    if (defaultTargetPlatform != TargetPlatform.android) return true;
    try {
      // Fresh plugin instance: this can be called before initialize() has
      // populated the late _localNotifications field.
      final androidPlugin = FlutterLocalNotificationsPlugin()
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      return await androidPlugin?.areNotificationsEnabled() ?? false;
    } catch (e) {
      AppLogger.error('areNotificationsEnabled check failed', e);
      return false;
    }
  }

  /// Re-fire the OS notification permission prompt. Returns whether the
  /// permission is granted afterwards. On Android 13+, once the user has
  /// hard-denied, this silently resolves false without showing anything —
  /// callers should then fall back to [openSystemNotificationSettings].
  Future<bool> requestNotificationsPermission() async {
    if (defaultTargetPlatform != TargetPlatform.android) return true;
    try {
      final androidPlugin = FlutterLocalNotificationsPlugin()
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      return await androidPlugin?.requestNotificationsPermission() ?? false;
    } catch (e) {
      AppLogger.error('requestNotificationsPermission failed', e);
      return false;
    }
  }

  /// Fire the real OS permission prompt after the user opts in via the
  /// pre-permission soft-ask. Cross-platform: on Android this goes through the
  /// local-notifications plugin (the reliable Android 13+ path); on iOS it
  /// goes through FCM's requestPermission. Returns whether the permission is
  /// granted. On grant, (re)fetches and registers the FCM token — important on
  /// iOS, where the APNS token only becomes available once permission is set.
  Future<bool> requestPermissionFlow() async {
    try {
      if (defaultTargetPlatform == TargetPlatform.android) {
        return await requestNotificationsPermission();
      }

      final settings = await FirebaseMessaging.instance.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );
      final status = settings.authorizationStatus;
      final granted = status == AuthorizationStatus.authorized ||
          status == AuthorizationStatus.provisional;
      AppLogger.info('🔔 Soft-ask permission result: $status');

      if (granted) {
        // Now that iOS has an APNS token, (re)fetch + register the FCM token.
        // The backend and every installed version send to FCM tokens.
        // ignore: deprecated_member_use
        final token = await FirebaseMessaging.instance.getToken();
        if (token != null) {
          _fcmToken = token;
          unawaited(_registerTokenWithBackend(token));
        }
      }
      return granted;
    } catch (e) {
      AppLogger.error('requestPermissionFlow failed', e);
      return false;
    }
  }

  /// Open the system notification-settings page for this app.
  Future<void> openSystemNotificationSettings() async {
    try {
      await _settingsChannel.invokeMethod<void>('open');
    } catch (e) {
      AppLogger.error('Could not open system notification settings', e);
    }
  }

  /// Silent token bootstrap — fetch + register the FCM token and leave the
  /// retired broadcast topics WITHOUT touching the OS notification
  /// permission. Called from app bootstrap (main.dart) so token
  /// registration no longer depends on the user reaching the home screen
  /// and keeping it mounted for 1.5s (the full initialize() stays on home
  /// because IT owns the permission prompt, which would feel intrusive
  /// before the user has seen the app).
  ///
  /// An FCM token is valid on Android without POST_NOTIFICATIONS, so this
  /// gets every fresh install into the backend's token table on the very
  /// first frame of app life — display ability catches up whenever the
  /// user grants the prompt.
  Future<void> bootstrapToken() async {
    if (_initialized || _tokenBootstrapDone) return;
    try {
      _firebaseMessaging = FirebaseMessaging.instance;

      // Capture a terminated-state launch notification AS EARLY AS
      // possible and stash it as a pending deep link. This runs from
      // main() before the loading screen even starts its async init, so
      // the deep link survives even if the home-screen initialize() is
      // slow or stalls — markAppReady() flushes it once home mounts.
      // _initialMessageConsumed guards initialize() from double-handling.
      if (!_initialMessageConsumed) {
        try {
          final initialMessage = await _firebaseMessaging.getInitialMessage();
          if (initialMessage != null) {
            _initialMessageConsumed = true;
            _trackPushOpened(initialMessage.data, coldStart: true);
            _routeFromData(initialMessage.data, deferIfNotReady: true);
          }
        } catch (e) {
          AppLogger.warning('getInitialMessage in bootstrap failed: $e');
        }
      }

      // ignore: deprecated_member_use
      _fcmToken = await _firebaseMessaging.getToken().timeout(
        const Duration(seconds: 8),
      );
      if (_fcmToken == null) return;
      _tokenBootstrapDone = true;
      AppLogger.info('🎫 FCM token bootstrapped pre-home');
      // Load preferences so foreground pushes respect a returning user's
      // opt-outs from the first frame. Defaults are all-true for a fresh
      // install, matching the full init.
      await _loadNotificationPreferences();
      unawaited(_registerTokenWithBackend(_fcmToken!));
      unawaited(_retireBroadcastTopics());
    } catch (e) {
      // Leave _tokenBootstrapDone false — the full initialize() from the
      // home screen repeats the token fetch and registration anyway.
      AppLogger.warning(
        'FCM token bootstrap failed — home-screen init will retry: $e',
      );
    }
  }

  Future<void> _initializeLocalNotifications({bool requestPermission = true}) async {
    // Android initialization settings.
    //
    // The small icon must be [_smallIcon], never the launcher icon: Android
    // throws away a status-bar icon's colours and keeps only its alpha, so
    // the full-colour mascot arrives as a featureless white blob (and on
    // API 26+ @mipmap/ic_launcher resolves to the adaptive-icon XML, which
    // flattens to a solid white square).
    const androidInit = AndroidInitializationSettings(_smallIcon);

    // iOS initialization settings. The three request flags make the plugin
    // fire the OS permission prompt from initialize(), so they follow
    // [requestPermission] exactly like Android does: with a soft-ask in
    // front, the only prompt comes from requestPermissionFlow(). (They were
    // hardcoded to true, so every iOS install was prompted at launch.)
    final iosInit = DarwinInitializationSettings(
      requestAlertPermission: requestPermission,
      requestBadgePermission: requestPermission,
      requestSoundPermission: requestPermission,
    );

    final initSettings = InitializationSettings(
      android: androidInit,
      iOS: iosInit,
    );

    await _localNotifications.initialize(
      settings: initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    // A tap on a LOCAL notification (the day-1 reminder, the event-theme
    // launch) that started the app from scratch never reaches
    // onDidReceiveNotificationResponse: the plugin only reports it here.
    // Route it like a cold-start push (stashed until Home is ready).
    try {
      final launch = await _localNotifications.getNotificationAppLaunchDetails();
      final response = launch?.notificationResponse;
      if (launch?.didNotificationLaunchApp == true &&
          response != null &&
          !_localLaunchConsumed) {
        _localLaunchConsumed = true;
        _onNotificationTapped(response, coldStart: true);
      }
    } catch (e) {
      AppLogger.warning('Local notification launch details unavailable: $e');
    }

    // Create notification channel for Android, then explicitly request
    // POST_NOTIFICATIONS at runtime via flutter_local_notifications.
    //
    // Why not rely on firebase_messaging.requestPermission for this?
    // Per the FlutterFire team's tracking issue, FCM's requestPermission
    // does NOT reliably trigger the Android 13+ system dialog — on a
    // newly-installed device targeting API 33+ the user is silently in
    // a "denied" state and every subsequent notification is dropped
    // without any error log. Going through the local-notifications
    // plugin's own request is the documented Android path and is
    // idempotent (returns immediately if already granted/denied).
    if (defaultTargetPlatform == TargetPlatform.android) {
      const channel = AndroidNotificationChannel(
        _channelId,
        _channelName,
        description: _channelDescription,
        importance: Importance.high,
        playSound: true,
        enableVibration: true,
      );

      final androidPlugin = _localNotifications
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      await androidPlugin?.createNotificationChannel(channel);

      // Only fire the OS permission prompt here when asked. When the caller
      // is showing a pre-permission soft-ask first, this is skipped so the
      // Android 13+ one-shot prompt is preserved for requestPermissionFlow().
      if (requestPermission) {
        final granted = await androidPlugin?.requestNotificationsPermission();
        AppLogger.info(
          '🔔 Android notifications permission requested. Granted: $granted',
        );
      }
    }
  }

  Future<void> _initializeFirebaseMessaging({bool requestPermission = true}) async {
    // Request permission for iOS — only when asked. When a pre-permission
    // soft-ask is being shown first, this is skipped so the iOS system prompt
    // (which Apple only ever shows once) is preserved for
    // requestPermissionFlow(). The FCM token below is fetched regardless, so
    // the backend token funnel is unaffected.
    if (requestPermission) {
      final settings = await _firebaseMessaging.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );

      AppLogger.info(
        '🔔 Notification permission: ${settings.authorizationStatus}',
      );
    }

    // Permission governs DISPLAY only — an FCM token is valid regardless of
    // whether the user granted the notification prompt. Always fetch + register
    // it so EVERY logged-in user lands in the backend's token table (and can be
    // reached the instant they later enable notifications), not just those who
    // accepted the prompt. (Android-only app: getToken() does not require
    // POST_NOTIFICATIONS; the permission value above is kept for logging.)
    {
      // Get FCM token
      // ignore: deprecated_member_use
      _fcmToken = await _firebaseMessaging.getToken();
      AppLogger.info('🎫 FCM Token: $_fcmToken');

      // Development-only: Print FCM token for Firebase Console testing
      if (kDebugMode && _fcmToken != null) {
        debugPrint('');
        debugPrint('🔥 ============ FIREBASE TESTING ============');
        debugPrint('📱 FCM Token for Firebase Console:');
        debugPrint(_fcmToken!);
        debugPrint('🧪 Copy this token to Firebase Console > Cloud Messaging');
        debugPrint('🔥 =========================================');
        debugPrint('');
      }

      // Race fix: if the initial getToken() resolves AFTER
      // _initializeNotificationIntegration() has already run, the backend
      // integration call would previously have bailed with "no token" and
      // never retried. Now it arms _registrationPendingTokenArrival instead,
      // so here we complete that deferred integration (which sets the success
      // latch + persists the token). When integration wasn't pending we still
      // register directly — treating first-token arrival like a refresh.
      // _registerTokenWithBackend queues via DataSyncService if auth isn't
      // ready yet. Anonymous + Google users both benefit.
      if (_fcmToken != null) {
        if (_registrationPendingTokenArrival) {
          _registrationPendingTokenArrival = false;
          unawaited(initializeBackendIntegration());
        } else {
          unawaited(_registerTokenWithBackend(_fcmToken!));
        }
        // Late token (resolved after initialize()'s pass, or after the 5s
        // FCM-init timeout) — leave the retired topics now. Once per token.
        unawaited(_retireBroadcastTopics());
      }

      // Subscribe to token refresh
      // ignore: deprecated_member_use
      _firebaseMessaging.onTokenRefresh.listen((token) {
        _fcmToken = token;
        AppLogger.info('🔄 FCM Token refreshed: $token');

        // Development-only: Print refreshed token
        if (kDebugMode) {
          debugPrint('');
          debugPrint('🔄 ========= FCM TOKEN REFRESHED =========');
          debugPrint('📱 New FCM Token: $token');
          debugPrint('🔄 ===================================');
          debugPrint('');
        }

        _onTokenRefresh(token);
        // A rotated token has no topic subscriptions, so nothing to retire.
      });

      // Handle foreground messages
      FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

      // Handle background message taps
      FirebaseMessaging.onMessageOpenedApp.listen(_handleMessageOpenedApp);

      // Handle initial message when app is opened from terminated state.
      // DEFER it: at this point the user is mid cold-start and may still be
      // on the loading screen — stash and let markAppReady() flush it once
      // home is mounted. Guard against double-handling (bootstrapToken may
      // have already captured the same launch message).
      if (!_initialMessageConsumed) {
        final initialMessage = await _firebaseMessaging.getInitialMessage();
        if (initialMessage != null) {
          _initialMessageConsumed = true;
          _trackPushOpened(initialMessage.data, coldStart: true);
          _routeFromData(initialMessage.data, deferIfNotReady: true);
        }
      }
    }
  }

  Future<void> _handleForegroundMessage(RemoteMessage message) async {
    AppLogger.info('📨 Received foreground message: ${message.messageId}');

    final type = NotificationPolicy.categoryForPushType(message.data['type']);

    // Reminder-class pushes are never shown while the app is open: the
    // player is already here, so "come play" can only interrupt them (this
    // also covers stale reminders FCM flushes at launch — yesterday's 20:00
    // "Can you beat your best?" used to pop up as the app opened). Other
    // categories follow their toggle. See NotificationPolicy.showInForeground.
    if (!NotificationPolicy.showInForeground(
      category: type,
      categoryEnabled: type == null || (_notificationPreferences[type] ?? true),
    )) {
      AppLogger.info(
        '🔕 Foreground push not shown (type=${message.data['type']}, '
        'sent_at=${message.data['sent_at']})',
      );
      return;
    }

    // Show local notification for foreground messages. Passing the type
    // routes it through the per-category preference gate in
    // _showLocalNotification — previously foreground messages skipped it.
    await _showLocalNotification(
      title: message.notification?.title ?? 'Snake Classic',
      body: message.notification?.body ??
          (await _resolveL10n()).nsNewNotification,
      type: type,
      payload: jsonEncode(message.data),
    );
  }

  Future<void> _handleMessageOpenedApp(RemoteMessage message) async {
    AppLogger.info('👆 App opened from notification: ${message.messageId}');
    // Tap while the app is already running (background→foreground): the
    // router is on a real route, so route immediately.
    _trackPushOpened(message.data, coldStart: false);
    _routeFromData(message.data, deferIfNotReady: false);
  }

  /// `push_opened`, with the payload's own `type`, so open rate can be read
  /// per push type. Never throws: analytics must not block a deep link.
  void _trackPushOpened(
    Map<String, dynamic> data, {
    required bool coldStart,
  }) {
    try {
      if (!getIt.isRegistered<AnalyticsFacade>()) return;
      final type = data['type'];
      final sentAt = data['sent_at'] is String
          ? DateTime.tryParse(data['sent_at'] as String)
          : null;
      final age = sentAt == null
          ? -1
          : DateTime.now().toUtc().difference(sentAt.toUtc()).inMinutes;
      unawaited(getIt<AnalyticsFacade>().trackPushOpened(
        type: type is String && type.isNotEmpty ? type : 'unknown',
        coldStart: coldStart,
        ageMinutes: age < 0 ? -1 : age,
      ));
    } catch (e) {
      AppLogger.warning('push_opened tracking failed: $e');
    }
  }

  /// Route from a notification's data map. When [deferIfNotReady] and the
  /// app hasn't signalled readiness yet (cold-start window), the route is
  /// STASHED and flushed by markAppReady() instead of pushing against a
  /// still-loading router — the fix for the launch-from-notification splash
  /// hang.
  void _routeFromData(
    Map<String, dynamic> data, {
    required bool deferIfNotReady,
  }) {
    // `nav_route`, with `route` as the legacy fallback — see
    // NavigationService.resolveDeepLinkRoute for why `route` is a reserved
    // key on Android and what sending it used to do to cold starts.
    final route = NavigationService.resolveDeepLinkRoute(data);
    if (route == null) return;

    if (deferIfNotReady && !_appReady) {
      _pendingRoute = route;
      _pendingRouteData = data;
      AppLogger.info('🧭 Stashed notification route until app ready: $route');
      return;
    }
    _navigateToScreen(route, data);
  }

  void _onTokenRefresh(String token) {
    // A rotated token is effectively a new device registration (the old one
    // is now dead and will be UNREGISTERED-pruned server-side). Reset the
    // success latch so this re-confirms with the backend and re-persists the
    // new token. _registerTokenWithBackend queues via DataSyncService if auth
    // isn't ready yet.
    _backendIntegrationDone = false;
    unawaited(_registerTokenWithBackend(token));
  }

  /// Guards the cold-start local tap from being handled twice (initialize
  /// can run more than once).
  bool _localLaunchConsumed = false;

  void _onNotificationTapped(
    NotificationResponse response, {
    bool coldStart = false,
  }) {
    AppLogger.info('👆 Local notification tapped: ${response.id}');

    if (response.payload != null) {
      try {
        final data = Map<String, dynamic>.from(jsonDecode(response.payload!));
        // A server push shown while the app was in the foreground, or a
        // local one (day-1 reminder, event-theme launch): all carry a `type`.
        if (data['type'] != null) {
          _trackPushOpened(data, coldStart: coldStart);
        }
        // Defer if not ready: a local-notification tap can also cold-start
        // the app (e.g. a foreground message shown while the app was then
        // killed), so route through the same pending-aware path.
        _routeFromData(data, deferIfNotReady: true);
      } catch (e) {
        AppLogger.error('Error parsing notification payload', e);
      }
    }
  }

  void _navigateToScreen(String route, Map<String, dynamic> data) {
    AppLogger.info('🧭 Navigating to: $route with data: $data');

    try {
      // Use the navigation service to handle deep linking
      NavigationService().navigateFromNotification(route: route, params: data);
    } catch (e) {
      AppLogger.error('Navigation failed', e);
      // Fallback to home screen
      NavigationService().navigateToHome();
    }
  }

  Future<void> _showLocalNotification({
    required String title,
    required String body,
    String? payload,
    NotificationType? type,
  }) async {
    // Check if notifications are enabled for this type
    if (type != null && !(_notificationPreferences[type] ?? true)) {
      AppLogger.info(
        '🔕 Notification blocked by user preferences: ${type.key}',
      );
      return;
    }

    const androidDetails = AndroidNotificationDetails(
      _channelId,
      _channelName,
      channelDescription: _channelDescription,
      importance: Importance.high,
      priority: Priority.high,
      ticker: 'Snake Classic',
      icon: _smallIcon,
      color: _brandColor,
      playSound: true,
      enableVibration: true,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    try {
      await _localNotifications.show(
        id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
        title: title,
        body: body,
        notificationDetails: details,
        payload: payload,
      );
    } on PlatformException catch (e) {
      // iOS refuses to post when the player has turned notifications off
      // (UNErrorDomain 2003, "Source is not authorized"). That is their
      // choice, not a failure: skip the banner quietly instead of throwing
      // out of whatever triggered it (Sentry SNAKE-CLASSIC-FLUTTER-P).
      AppLogger.warning('Local notification not shown: ${e.message}');
    }
  }

  // Topic subscription methods
  Future<void> subscribeToTopic(String topic) async {
    try {
      await _firebaseMessaging.subscribeToTopic(topic);
      AppLogger.info('📢 Subscribed to topic: $topic');
    } catch (e) {
      AppLogger.error('Failed to subscribe to topic $topic', e);
    }
  }

  Future<void> unsubscribeFromTopic(String topic) async {
    try {
      await _firebaseMessaging.unsubscribeFromTopic(topic);
      AppLogger.info('🔕 Unsubscribed from topic: $topic');
    } catch (e) {
      AppLogger.error('Failed to unsubscribe from topic $topic', e);
    }
  }

  // SharedPreferences (device-only by design): the language suffix this
  // token last subscribed broadcast topics under, written by builds before
  // the topics were retired.
  static const String _topicLangKey = 'fcmTopicLang';
  // Token the broadcast topics were last cleared for. Topic subscriptions
  // are bound to the token, so a rotated token starts clean and needs no
  // second pass.
  static const String _topicsRetiredForTokenKey = 'fcmTopicsRetiredForToken';

  /// Leaves the FCM broadcast topics this device subscribed to in older
  /// builds (`tournaments*`, `leaderboard_updates*`).
  ///
  /// Until Dec 2026 the backend broadcast the weekly leaderboard and
  /// "tournament started" to those topics. A topic send reaches every
  /// subscribed device, including players gone for months, and can't be
  /// counted against the per-player weekly push cap, so the backend now
  /// sends the tournament announcement per player through the FCM token and
  /// dropped the leaderboard push. Leaving the topics makes sure nothing
  /// broadcast to them (an old backend, a Firebase console campaign) can
  /// bypass the cap again. Runs once per token; no-op until a token exists.
  Future<void> _retireBroadcastTopics() async {
    final token = _fcmToken;
    if (token == null) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      if (prefs.getString(_topicsRetiredForTokenKey) == token) return;

      final topics = NotificationPolicy.topicsToRetire(
        lastSubscribedLang: prefs.getString(_topicLangKey),
        currentLang: await _resolveLang(),
      );
      for (final topic in topics) {
        await unsubscribeFromTopic(topic);
      }
      await prefs.setString(_topicsRetiredForTokenKey, token);
      await prefs.remove(_topicLangKey);
    } catch (e) {
      // Retried on the next launch; nothing depends on it.
      AppLogger.warning('Could not leave broadcast topics: $e');
    }
  }

  // Notification preference methods
  bool isNotificationEnabled(NotificationType type) {
    return _notificationPreferences[type] ?? true;
  }

  Future<void> setNotificationEnabled(
    NotificationType type,
    bool enabled,
  ) async {
    _notificationPreferences[type] = enabled;
    AppLogger.info(
      '⚙️ ${type.key} notifications ${enabled ? 'enabled' : 'disabled'}',
    );

    // Persist through Drift (+ sync outbox). The backend's per-user push
    // jobs (daily reminder / win-back / morning announcement on
    // notify_daily_reminder, social pushes on notify_social) gate on the
    // synced UserGameSettings columns, so this write is what actually
    // stops/starts those pings in the wild — the local map only gates
    // foreground rendering. Offline-safe: the outbox drains when
    // connectivity returns.
    try {
      await StorageService().setNotificationPref(type.key, enabled);
    } catch (e) {
      AppLogger.error('Failed to save notification preference: $e');
    }
    // Tournament and special-event pushes are per-player server sends now
    // (no FCM topics), gated on the same synced columns as the rest.
  }

  Map<NotificationType, bool> get notificationPreferences =>
      Map.from(_notificationPreferences);

  static const Set<String> _supportedLangs = {
    'en', 'hi', 'pt', 'es', 'fr', 'ru', 'pl', 'ar', 'it',
    'de', 'tr', 'nl', 'id', 'ro', 'hu', 'uk', 'vi', 'cs', 'uz', 'fa',
  };

  /// The user's effective language code (Settings pick, else device locale),
  /// collapsed to the supported set with an English fallback. Drives both
  /// service-built notification text and the retired topic names to leave.
  Future<String> _resolveLang() async {
    String? code;
    try {
      code = await StorageService().getLocaleCode();
    } catch (_) {
      // Drift unavailable this early — fall through to the device locale.
    }
    final lang = (code ?? PlatformDispatcher.instance.locale.languageCode)
        .split(RegExp('[-_]'))
        .first
        .toLowerCase();
    return _supportedLangs.contains(lang) ? lang : 'en';
  }

  /// Context-free AppLocalizations for service-built notification text.
  Future<AppLocalizations> _resolveL10n() async =>
      lookupAppLocalizations(Locale(await _resolveLang()));

  // Game-specific notification methods
  Future<void> showAchievementNotification(String achievementName) async {
    await _showLocalNotification(
      title: (await _resolveL10n()).nsAchievementUnlocked,
      body: achievementName,
      type: NotificationType.achievement,
      payload: jsonEncode({
        'route': 'achievements',
        'achievement': achievementName,
      }),
    );
  }

  Future<void> showTournamentNotification(
    String title,
    String body, {
    String? tournamentId,
  }) async {
    await _showLocalNotification(
      title: '🏆 $title',
      body: body,
      type: NotificationType.tournament,
      payload: jsonEncode({
        'route': 'tournament_detail',
        'tournament_id': tournamentId,
      }),
    );
  }

  Future<void> showSocialNotification(
    String title,
    String body, {
    String? userId,
  }) async {
    await _showLocalNotification(
      title: '👥 $title',
      body: body,
      type: NotificationType.social,
      payload: jsonEncode({'route': 'friends_screen', 'user_id': userId}),
    );
  }

  Future<void> showDailyReminderNotification() async {
    final l10n = await _resolveL10n();
    await _showLocalNotification(
      title: l10n.nsDailyReminderTitle,
      body: l10n.nsDailyReminderBody,
      type: NotificationType.dailyReminder,
      payload: jsonEncode({'route': 'home'}),
    );
  }

  /// Schedule a one-shot test notification to fire at [fireAt] (a wall-
  /// clock local time on the device). Hands the moment to the backend's
  /// POST /test/schedule endpoint, which uses Hangfire.BackgroundJob.Schedule
  /// to fire an FCM push at that instant. The returned Hangfire job id is
  /// persisted in SharedPreferences so [cancelScheduledTestNotification]
  /// can DELETE it later — even across app restarts.
  ///
  /// Debug-only feature; called by the Settings test panel. Single stored
  /// id means a subsequent call overwrites the cancel handle for any prior
  /// pending test (the previous backend job is implicitly orphaned, which
  /// is fine — Hangfire fires it on schedule and the user sees the test
  /// they intended to overwrite plus the new one).
  ///
  /// Returns true on confirmed schedule (jobId persisted), false otherwise.
  Future<bool> scheduleTestNotificationAt(DateTime fireAt) async {
    final fireAtUtc = fireAt.toUtc();
    final jobId = await ApiService().scheduleTestNotification(
      fireAtUtc: fireAtUtc,
      title: '⏰ Scheduled test fired',
      body: 'If you\'re seeing this, Hangfire BackgroundJob.Schedule + FCM end-to-end work.',
    );
    if (jobId == null) {
      AppLogger.error('Backend rejected scheduled test request');
      return false;
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_scheduledTestJobIdKey, jobId);
    AppLogger.info(
      '⏰ Test notification scheduled via backend (jobId=$jobId, fireAt=$fireAt)',
    );
    return true;
  }

  /// Cancel a pending backend-scheduled test notification. Reads the
  /// Hangfire jobId from SharedPreferences (persisted by
  /// [scheduleTestNotificationAt]) and DELETEs it via the backend.
  /// No-op if nothing is on file.
  Future<bool> cancelScheduledTestNotification() async {
    final prefs = await SharedPreferences.getInstance();
    final jobId = prefs.getString(_scheduledTestJobIdKey);
    if (jobId == null) {
      AppLogger.info('🔕 No scheduled test on file to cancel');
      return true;
    }
    final ok = await ApiService().cancelScheduledTestNotification(jobId);
    await prefs.remove(_scheduledTestJobIdKey);
    AppLogger.info(
      ok
          ? '🔕 Scheduled test notification cancelled (jobId=$jobId)'
          : '⚠️ Backend cancel returned non-200 for jobId=$jobId — cleared local handle anyway',
    );
    return ok;
  }

  // ---------------------------------------------------------------------
  // Daily reminder: server-driven.
  //
  // Scheduling of the daily player ping lives in the .NET backend's
  // Hangfire job `send-daily-reminder` (DailyChallengeJobService.
  // SendDailyReminder, registered in Program.cs). The backend evaluates
  // each user's local time against the 20:00 anchor using their stored
  // `users.time_zone_offset_minutes` and pushes via FCM.
  //
  // Why not local? `flutter_local_notifications`' own README warns that
  // OEM battery optimizations kill backgrounded apps (Xiaomi/Huawei),
  // Samsung caps ~500 pending alarms, and iOS holds only 64 — none of
  // those constraints apply to FCM. The local scheduler also drifts in
  // Doze mode (`inexactAllowWhileIdle` is documented to delay up to
  // ~15 min; exact mode requires SCHEDULE_EXACT_ALARM which the manifest
  // intentionally omits per Play policy).
  //
  // The PREVIEW DAILY REMINDER button in Settings now calls the backend
  // (POST /test/preview-daily-reminder) which reads streak / challenge /
  // high-score state from the DB and sends an FCM with the exact variant
  // a real tick would deliver — see previewDailyReminder() above.
  // ---------------------------------------------------------------------

  /// Fire the daily-reminder content NOW with the exact message variant
  /// this user would receive on the next applicable tick of the backend's
  /// send-daily-reminder Hangfire job. Debug-only — used by the Settings
  /// test panel to preview without waiting for the actual 20:00 local
  /// fire.
  ///
  /// Reads streak / challenge / high-score state from the backend DB
  /// (not local app state) so the previewed variant matches exactly what
  /// the wild user would see. Returns the variant key
  /// (streak_at_risk / daily_challenge / high_score_nudge) or null when
  /// no variant applies / user has no FCM tokens.
  Future<String?> previewDailyReminder() async {
    AppLogger.info('🧪 Requesting daily-reminder preview via backend');
    final variant = await ApiService().previewDailyReminderViaBackend();
    if (variant == null) {
      AppLogger.warning(
        'Backend daily-reminder preview returned no variant '
        '(no FCM token, or no streak / challenge / high-score yet)',
      );
    } else {
      AppLogger.success('Backend daily-reminder preview fired (variant=$variant)');
    }
    return variant;
  }

  Future<void> cancelScheduledNotification(int id) async {
    await _localNotifications.cancel(id: id);
  }

  Future<void> cancelAllScheduledNotifications() async {
    await _localNotifications.cancelAll();
  }

  // ---------------------------------------------------------------------
  // DAY-1 COMEBACK REMINDER  (local, one-shot)
  //
  // The block above explains why the RECURRING daily ping lives in the
  // backend's Hangfire job rather than in flutter_local_notifications, and
  // that reasoning still stands. This is the one case its objections do not
  // cover, for two reasons:
  //
  //   1. REACH. The backend job requires `u.FcmTokens.Any()`, and a token
  //      registration requires a JWT. Under play-first onboarding the typical
  //      new player is an offline guest with no Firebase user and no backend
  //      account at all, so the server literally cannot address them. A local
  //      notification is the ONLY channel that reaches the exact population
  //      most at risk of never coming back.
  //
  //   2. TOLERANCE. The objections — Doze drift of ~15 min, inexact alarms,
  //      pending-alarm caps — matter for a ping anchored to 20:00 sharp. They
  //      are irrelevant for a single "come back and beat your score" nudge
  //      roughly a day out, and we schedule exactly ONE, so no cap is neared.
  //
  // Deliberately narrow so it never competes with the server job: scheduled
  // only for devices with NO authenticated backend session (precisely the
  // users `send-daily-reminder` skips), only after the player's first game,
  // and cancelled the moment they come back on their own.
  // ---------------------------------------------------------------------

  /// Fixed id so scheduling is idempotent and cancellation is exact.
  static const int _dayOneReminderId = 90001;

  /// Hours after the first game at which the nudge fires. Lands the reminder
  /// inside the Day-1 retention window (which is measured from install), with
  /// enough distance that it reads as "come back tomorrow" rather than
  /// "you just put me down".
  static const int _dayOneDelayHours = 20;

  /// Set when [cancelDayOneReminder] ran before [initialize] finished;
  /// [initialize] applies it once the plugin can cancel.
  bool _dayOneCancelPending = false;

  @visibleForTesting
  bool get dayOneCancelPending => _dayOneCancelPending;

  /// iOS foreground presentation for the Day-1 reminder: all off. These
  /// flags only govern a notification that arrives while the app is in the
  /// foreground (iOS still shows it normally when the app is in the
  /// background), so the reminder can never pop over a player who is already
  /// in the game — the same rule [NotificationPolicy.showInForeground]
  /// applies to the server's reminder pushes. Android has no per-notification
  /// equivalent for a scheduled local notification; there the reminder is
  /// cancelled whenever the app comes to the front (cold start or resume).
  @visibleForTesting
  static const DarwinNotificationDetails dayOneIosDetails =
      DarwinNotificationDetails(
    presentAlert: false,
    presentBanner: false,
    presentList: false,
    presentSound: false,
    presentBadge: false,
  );

  /// Schedules the one-shot Day-1 comeback reminder.
  ///
  /// [highScore] personalises the copy — a specific number to beat converts
  /// far better than a generic "come play". Callers should pass the score the
  /// player actually just set.
  ///
  /// Safe to call repeatedly: the fixed notification id means a later call
  /// replaces the pending one rather than stacking.
  Future<void> scheduleDayOneReminder({
    required int highScore,
    required AppLocalizations l10n,
  }) async {
    if (!_initialized) return;
    final analytics = getIt.isRegistered<AnalyticsFacade>()
        ? getIt<AnalyticsFacade>()
        : null;

    // Day 1 always belongs to this local reminder. It used to be skipped
    // whenever a backend session existed, on the theory that the server's
    // send-daily-reminder covered those players, but most online new players
    // get a silent anonymous session within seconds, so almost nobody got a
    // day-1 nudge. The server job now leaves accounts younger than 48 h
    // alone (backend DailyChallengeJobService, suppressedNewAccount), so the
    // two never double up (retention plan 2026-11, D2).

    if (!(_notificationPreferences[NotificationType.dailyReminder] ?? true)) {
      AppLogger.info('🔕 Day-1 reminder blocked by user preferences');
      unawaited(analytics?.trackDayOneReminder(result: 'skipped_pref'));
      return;
    }

    // Android 13+ drops a notification posted without the permission, with
    // no error. Don't pretend to schedule one; ReminderAskRow re-arms it the
    // moment the player grants it.
    if (!await areNotificationsEnabled()) {
      AppLogger.info('🔕 Day-1 reminder skipped — notifications are off');
      unawaited(
        analytics?.trackDayOneReminder(result: 'skipped_no_permission'),
      );
      return;
    }

    try {
      final fireAt = _dayOneFireTime();

      const androidDetails = AndroidNotificationDetails(
        _channelId,
        _channelName,
        channelDescription: _channelDescription,
        importance: Importance.high,
        priority: Priority.high,
        icon: _smallIcon,
        color: _brandColor,
      );
      const details = NotificationDetails(
        android: androidDetails,
        iOS: dayOneIosDetails,
      );

      // Arming a new reminder supersedes any cancel still queued from the
      // cold start: this one is for 20 h after the game that just ended.
      _dayOneCancelPending = false;
      await _localNotifications.zonedSchedule(
        id: _dayOneReminderId,
        title: l10n.dayOneReminderTitle,
        body: highScore > 0
            ? l10n.dayOneReminderBodyScore(highScore)
            : l10n.dayOneReminderBodyNoScore,
        scheduledDate: fireAt,
        notificationDetails: details,
        // Exact alarms are stripped from the manifest on purpose (Play
        // restricts them to Calendar/Alarm/Health apps), so inexact is the
        // only option — and entirely adequate here, see the note above.
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        // `route` is REQUIRED, not decoration: _routeFromData bails out early
        // when it is missing, so a payload without one produces a notification
        // that opens the app and then goes nowhere.
        payload: jsonEncode({
          'type': 'day_one_reminder',
          'route': 'game',
        }),
      );

      AppLogger.success('⏰ Day-1 reminder scheduled for $fireAt');
      unawaited(analytics?.trackDayOneReminder(result: 'scheduled'));
    } catch (e, st) {
      // Never let a scheduling failure surface to the player — this runs off
      // the game-over screen.
      AppLogger.error('Failed to schedule Day-1 reminder', e, st);
      unawaited(analytics?.trackDayOneReminder(result: 'failed'));
    }
  }

  /// Resolves when the Day-1 nudge should fire, shifted out of sleeping hours.
  ///
  /// Plain [DateTime] arithmetic first because Dart's DateTime is already
  /// device-local, which is what the quiet-hours clamp needs to reason about.
  /// The result is then converted with [tz.TZDateTime.from], which preserves
  /// the absolute instant — so the schedule is correct even though we never
  /// resolve the device's IANA zone name (that would need another dependency,
  /// and a relative one-shot does not require it).
  tz.TZDateTime _dayOneFireTime() {
    var target = DateTime.now().add(
      const Duration(hours: _dayOneDelayHours),
    );

    // A notification that wakes someone at 04:00 is worse than none at all.
    // Push anything landing in the quiet window forward to mid-morning.
    const quietStartHour = 22;
    const quietEndHour = 9;
    if (target.hour >= quietStartHour) {
      target = DateTime(target.year, target.month, target.day + 1, 10);
    } else if (target.hour < quietEndHour) {
      target = DateTime(target.year, target.month, target.day, 10);
    }

    return tz.TZDateTime.from(target, tz.local);
  }

  /// Cancels a pending Day-1 reminder. Called when the player returns on their
  /// own — they retained themselves, so the nudge has no job left to do and
  /// firing it anyway would read as nagging.
  ///
  /// Also called on a cold start, before the plugin is necessarily up (the
  /// bootstrap initializes it unawaited). That call used to return early on
  /// `!_initialized`, so a player who reopened the app from scratch — rather
  /// than resuming it — kept the pending reminder, and it could then fire
  /// while they were playing. The request is now remembered and applied by
  /// [initialize] the moment the plugin is ready.
  Future<void> cancelDayOneReminder() async {
    if (!_initialized) {
      _dayOneCancelPending = true;
      return;
    }
    _dayOneCancelPending = false;
    try {
      await _localNotifications.cancel(id: _dayOneReminderId);
    } catch (e) {
      AppLogger.error('Failed to cancel Day-1 reminder', e);
    }
  }

  // ---------------------------------------------------------------------
  // Event-theme launch notification (Sleighther, Dec 2026)
  // ---------------------------------------------------------------------
  // A LOCAL one-shot, not a server push: only builds that contain the theme
  // can show it, and a push would also reach older versions. The schedule /
  // cancel decisions live in EventThemeLaunchNotifier; this is the plugin
  // side.

  /// Fixed id so a re-schedule replaces and a cancel is exact.
  static const int eventThemeLaunchId = 90002;

  /// Analytics / payload type of the launch notification (`push_opened`).
  static const String eventThemeLaunchType = 'event_theme_launch';

  /// Whether the launch notification may be shown at all: the plugin is up,
  /// the special-events category is on and the OS lets the app notify (the
  /// app-wide switch). Never prompts for permission.
  Future<bool> canNotifySpecialEvent() async {
    if (!_initialized) return false;
    if (!(_notificationPreferences[NotificationType.specialEvent] ?? true)) {
      return false;
    }
    return areNotificationsEnabled();
  }

  /// Schedules the launch-day notification for [fireAt] (local time).
  /// [lastFreeDay] goes into the body ("only until Jan 1"). Returns whether
  /// it was handed to the OS.
  Future<bool> scheduleEventThemeLaunch({
    required DateTime fireAt,
    required DateTime lastFreeDay,
  }) async {
    if (!_initialized) return false;
    try {
      final lang = await _resolveLang();
      final l10n = lookupAppLocalizations(Locale(lang));
      const androidDetails = AndroidNotificationDetails(
        _channelId,
        _channelName,
        channelDescription: _channelDescription,
        importance: Importance.high,
        priority: Priority.high,
        icon: _smallIcon,
        color: _brandColor,
      );
      // Never over a player who is in the app: iOS hides it in the
      // foreground (as the day-1 reminder does); on Android the notifier
      // only keeps it scheduled while the app is in the background.
      const details = NotificationDetails(
        android: androidDetails,
        iOS: dayOneIosDetails,
      );
      await _localNotifications.zonedSchedule(
        id: eventThemeLaunchId,
        title: l10n.sleightherNotifTitle,
        body: l10n.sleightherNotifBody(
          AppFormats.monthDay(lastFreeDay, Locale(lang)),
        ),
        scheduledDate: tz.TZDateTime.from(fireAt, tz.local),
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        // `nav_route`, never `route` (see NavigationService
        // .resolveDeepLinkRoute): Store -> Themes.
        payload: jsonEncode({
          'type': eventThemeLaunchType,
          'nav_route': 'store_themes',
        }),
      );
      AppLogger.info('Event theme launch notification scheduled for $fireAt');
      return true;
    } catch (e, st) {
      AppLogger.error('Failed to schedule the event theme notification', e, st);
      return false;
    }
  }

  /// Cancels a pending launch notification (no-op when there is none).
  Future<void> cancelEventThemeLaunch() async {
    if (!_initialized) return;
    try {
      await _localNotifications.cancel(id: eventThemeLaunchId);
    } catch (e) {
      AppLogger.error('Failed to cancel the event theme notification', e);
    }
  }

  // Backend integration methods

  /// Real device platform reported with FCM token registrations:
  /// 'ios' / 'android' (or 'web', 'macos', … on non-mobile builds).
  /// Was the constant 'flutter', which made it impossible to tell
  /// APNs-routed tokens from Android ones when debugging delivery —
  /// the backend maps that legacy value to 'android', since only
  /// Android builds ever shipped with it.
  static String get devicePlatform =>
      kIsWeb ? 'web' : defaultTargetPlatform.name.toLowerCase();

  /// Register the FCM token with the backend. Returns true on confirmed
  /// success, false on failure. When auth isn't ready yet (common during
  /// first-launch race with FirebaseAuth) the call is queued via
  /// DataSyncService so it retries automatically when auth + connectivity
  /// catch up. Previously this method silently dropped the call.
  /// `token|platform|tzOffset` of the last registration this process
  /// confirmed, and the request currently in flight for it.
  ///
  /// Three independent paths register the SAME token on every launch:
  /// `bootstrapToken()` from main(), `initialize()`'s token branch, and
  /// `initializeBackendIntegration()` from UnifiedUserService after its 1s
  /// delay. The existing `_backendIntegrationDone` latch only guards the
  /// third — the other two call this method directly and never set it — so
  /// the server saw three identical POST /users/register-token per launch.
  ///
  /// De-duplicating HERE rather than untangling the three callers keeps the
  /// paths that legitimately need to register (a genuine token refresh, a
  /// timezone change, a re-register after sign-out) working unchanged: they
  /// produce a different signature and go through.
  String? _registeredSignature;
  String? _inFlightSignature;
  Future<bool>? _registrationInFlight;

  /// The identity is part of the signature on purpose. The FCM token survives
  /// an account switch, but the backend row it belongs to does not — and a
  /// switch does NOT always route through [resetBackendIntegration] (signing
  /// into a different Google account from Profile never signs out first). Key
  /// on the user id and an identity change re-registers on its own.
  String _tokenSignature(String token, int tzOffsetMinutes) =>
      '$token|$devicePlatform|$tzOffsetMinutes|'
      '${ApiService().currentUserId ?? "unauthenticated"}';

  Future<bool> _registerTokenWithBackend(String token) async {
    final tzOffsetMinutes = DateTime.now().timeZoneOffset.inMinutes;
    final signature = _tokenSignature(token, tzOffsetMinutes);

    if (_registeredSignature == signature) {
      AppLogger.info(
        'FCM token already registered this session — skipping duplicate',
      );
      return true;
    }

    // Collapse the concurrent launch calls onto one request instead of
    // racing three identical POSTs.
    final inFlight = _registrationInFlight;
    if (inFlight != null && _inFlightSignature == signature) {
      AppLogger.info('FCM token registration already in flight — joining it');
      return inFlight;
    }

    final future = _performTokenRegistration(token, tzOffsetMinutes);
    _inFlightSignature = signature;
    _registrationInFlight = future;
    try {
      final ok = await future;
      // Recomputed, not reused: _performTokenRegistration may have upgraded a
      // guest to an anonymous identity along the way, so the signature that
      // describes what actually landed on the server is the one built AFTER
      // the call.
      if (ok) _registeredSignature = _tokenSignature(token, tzOffsetMinutes);
      return ok;
    } finally {
      _registrationInFlight = null;
      _inFlightSignature = null;
    }
  }

  Future<bool> _performTokenRegistration(
    String token,
    int tzOffsetMinutes,
  ) async {
    try {
      final apiService = ApiService();

      // EVERY user must be reachable by push — including the offline guests
      // who never sign in and therefore have no backend JWT. Registration is
      // JWT-authed, so before giving up we try to establish a (silent,
      // anonymous) backend identity. This is online-gated and progress-safe
      // inside UnifiedUserService; if it can't complete (offline) we fall
      // through to the queue below and retry on the next online launch —
      // offline play is never blocked.
      if (!apiService.isAuthenticated) {
        await UnifiedUserService().ensureBackendIdentityForPush();
      }

      if (!apiService.isAuthenticated) {
        AppLogger.warning(
          'No backend identity yet — queueing FCM token registration for later',
        );
        await DataSyncService().queueSync(
          'fcm_token_register',
          {
            'fcmToken': token,
            'platform': devicePlatform,
            'timezoneOffsetMinutes': tzOffsetMinutes,
          },
          priority: SyncPriority.high,
        );
        return false;
      }

      final success = await apiService.registerFcmToken(
        fcmToken: token,
        platform: devicePlatform,
        timezoneOffsetMinutes: tzOffsetMinutes,
      );

      if (success) {
        AppLogger.network('FCM token registered with backend successfully');
        await _persistRegisteredToken(token);
        return true;
      } else {
        AppLogger.error(
          'Failed to register FCM token with backend — queueing for retry',
        );
        await DataSyncService().queueSync(
          'fcm_token_register',
          {
            'fcmToken': token,
            'platform': devicePlatform,
            'timezoneOffsetMinutes': tzOffsetMinutes,
          },
          priority: SyncPriority.high,
        );
        return false;
      }
    } catch (e) {
      AppLogger.error('Error registering token with backend', e);
      // Same recovery as the failure branches above: queue for retry.
      // Previously an exception here (transient network blip mid-call,
      // unexpected state) silently dropped the token — the ONLY path in
      // this method with no second chance.
      try {
        await DataSyncService().queueSync(
          'fcm_token_register',
          {
            'fcmToken': token,
            'platform': devicePlatform,
            'timezoneOffsetMinutes': tzOffsetMinutes,
          },
          priority: SyncPriority.high,
        );
      } catch (queueError) {
        AppLogger.error('Failed to queue FCM token registration', queueError);
      }
      return false;
    }
  }

  /// Initialize backend integration after user authentication.
  ///
  /// Idempotent — safe to call multiple times. The `_backendIntegrationDone`
  /// latch only flips to true on **confirmed** registration success. Earlier
  /// versions flipped it unconditionally after the call, which permanently
  /// blocked retries when the first attempt failed (auth not ready, offline,
  /// 5xx, etc.) — the symptom the user described as "offline functionality
  /// silently killing notifications."
  Future<void> initializeBackendIntegration() async {
    try {
      if (_backendIntegrationDone) {
        AppLogger.info('Backend integration already completed, skipping');
        return;
      }

      if (_fcmToken == null) {
        // Token not ready yet (getToken() still in flight, or init hit the
        // 5s timeout before it resolved). Don't give up permanently — arm a
        // flag so the token-arrival path completes this registration. Auth is
        // already ready by the time this method runs post-sign-in, so once the
        // token lands it registers directly without even needing the queue.
        _registrationPendingTokenArrival = true;
        AppLogger.info(
          'Backend integration deferred: FCM token not ready yet — '
          'will complete on token arrival',
        );
        return;
      }
      _registrationPendingTokenArrival = false;

      AppLogger.info('🔗 Initializing backend integration');

      if (kDebugMode) {
        debugPrint('');
        debugPrint('🔗 ======== BACKEND INTEGRATION ========');
        debugPrint('📱 FCM Token being registered with backend:');
        debugPrint(_fcmToken!);
        debugPrint('🔗 =====================================');
        debugPrint('');
      }

      // Register token with backend. _registerTokenWithBackend now queues
      // on auth-not-ready / failure, so we don't need to gate on
      // ApiService.isAuthenticated here.
      final success = await _registerTokenWithBackend(_fcmToken!);

      // CRITICAL: only set the latch on real success. A failed attempt
      // gets retried via the DataSyncService queue OR on the next
      // initializeBackendIntegration() call.
      if (success) {
        _backendIntegrationDone = true;
        AppLogger.info('✅ Backend integration initialized');
      } else {
        AppLogger.warning(
          '⚠️ Backend integration deferred (queued for retry)',
        );
      }
    } catch (e) {
      AppLogger.error('Failed to initialize backend integration', e);
    }
  }

  /// Reset the integration latch so a subsequent login / re-init can
  /// re-register the token. Call from auth flow on logout.
  void resetBackendIntegration() {
    _backendIntegrationDone = false;
    _registrationPendingTokenArrival = false;
    // The FCM token doesn't change on sign-out, but the USER it is registered
    // against does. Without clearing this the de-dup would suppress the
    // re-registration under the next identity and push would keep targeting
    // the previous account.
    _registeredSignature = null;
  }

  /// Remember the token we last *confirmed* with the backend. Device-only
  /// state, so SharedPreferences per the offline-first storage rules. Used to
  /// surface a Play Store / FCM token rotation across launches — the dominant
  /// suspected cause of registered-then-pruned token churn.
  Future<void> _persistRegisteredToken(String token) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final previous = prefs.getString(_lastRegisteredTokenKey);
      if (previous != null && previous != token) {
        AppLogger.info(
          '🔄 FCM token rotated since last confirmed registration — re-registered',
        );
      }
      await prefs.setString(_lastRegisteredTokenKey, token);
    } catch (e) {
      AppLogger.warning('Could not persist last-registered FCM token: $e');
    }
  }

  /// Fire an achievement notification locally. Pre-refactor this went
  /// through the backend; post-refactor every notification is fired by
  /// the device itself.
  Future<void> triggerAchievementNotification(
    String achievementName,
    String achievementId,
  ) async {
    await showAchievementNotification(achievementName);
  }

  /// No-op in the offline-first build — friends/social features are
  /// disabled. Kept so existing call sites compile until the social
  /// code is cleaned up.
  Future<void> triggerFriendRequestNotification({
    required String targetUserId,
    required String targetFcmToken,
    required String senderName,
    required String senderId,
  }) async {}

  /// Sends an FCM push to every device this user is signed in on, via
  /// the backend's POST /test/send-to-me endpoint. Tests the full
  /// production push path (backend → FCM → device). Returns true on
  /// confirmed 200 from the backend.
  ///
  /// Distinct from [sendTestLocalNotification], which only renders an OS
  /// notification locally and never leaves the device — useful to isolate
  /// "is OS delivery working?" from "is FCM working?" when triaging.
  Future<bool> sendTestNotificationViaBackend() async {
    AppLogger.info('🧪 Requesting test push via backend');
    final ok = await ApiService().sendTestPushToMe(
      title: '🧪 Test push from backend',
      body: 'If you\'re seeing this, FCM delivery + your token registration both work.',
    );
    if (ok) {
      AppLogger.success('Backend test push request acknowledged');
    } else {
      AppLogger.error('Backend test push request failed');
    }
    return ok;
  }

  /// Load notification preferences from the Drift settings row (synced to
  /// the backend; the legacy SharedPreferences values were imported once at
  /// startup — see legacy_prefs_import.dart). Also subscribes to settings
  /// changes so a first-sign-in snapshot restore or a toggle synced from
  /// another device updates the in-memory map.
  Future<void> _loadNotificationPreferences() async {
    try {
      _applyNotificationPrefs(await StorageService().getNotificationPrefs());

      _settingsWatchSubscription ??=
          StorageService().watchSettings().listen((row) {
        if (row == null) return;

        final incoming = {
          'daily_reminder': row.notifyDailyReminder,
          'tournament': row.notifyTournament,
          'achievement': row.notifyAchievement,
          'social': row.notifySocial,
          'special_event': row.notifySpecialEvent,
        };
        final current = {
          for (final t in NotificationType.values)
            t.key: _notificationPreferences[t] ?? true,
        };
        if (mapEquals(incoming, current)) return;
        _applyNotificationPrefs(incoming);
      });

      AppLogger.info('📱 Notification preferences loaded');
    } catch (e) {
      AppLogger.error('Error loading notification preferences', e);
    }
  }

  void _applyNotificationPrefs(Map<String, bool> prefs) {
    for (final type in NotificationType.values) {
      _notificationPreferences[type] = prefs[type.key] ?? true;
    }
  }

  /// Fire a local notification immediately for end-to-end testing of the
  /// permission + channel + display pipeline. Used by the "Send Local
  /// Test" button on the settings screen. If this is invisible, the
  /// problem is local (permission denied, OS blocked the channel, or
  /// notifications disabled in system settings) — no FCM / backend
  /// involvement at all.
  Future<void> sendTestLocalNotification() async {
    AppLogger.info('🧪 Firing test local notification');
    await _showLocalNotification(
      title: '🐍 Snake Classic Test',
      body: 'If you see this, local notifications work end-to-end.',
      payload: jsonEncode({'route': 'home', 'source': 'test'}),
    );
  }

  /// Development-only method to print FCM token for Firebase Console testing
  void printFcmTokenForTesting() {
    if (kDebugMode && _fcmToken != null) {
      debugPrint('');
      debugPrint('🔥 ============ FIREBASE TESTING ============');
      debugPrint('📱 Current FCM Token:');
      debugPrint(_fcmToken!);
      debugPrint('🧪 Steps to test:');
      debugPrint('  1. Copy the token above');
      debugPrint('  2. Go to Firebase Console > Cloud Messaging');
      debugPrint('  3. Create a new notification');
      debugPrint('  4. Paste token in "Send test message" field');
      debugPrint('🔥 =========================================');
      debugPrint('');
    } else if (kDebugMode) {
      debugPrint('⚠️ FCM Token not available for testing');
    }
  }

  // Cleanup
  void dispose() {
    // Clean up resources if needed
    AppLogger.info('🧹 Notification service disposed');
  }
}

// Background message handler - must be top-level function
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  AppLogger.info('📨 Background message received: ${message.messageId}');

  // Handle background message
  // Note: Limited functionality in background mode
}
