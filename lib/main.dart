import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' as riverpod;
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:snake_classic/design/scenes/scenes.dart';
import 'package:snake_classic/services/menu_music_route_observer.dart';
import 'package:snake_classic/design/lb_tokens.dart';
import 'package:snake_classic/core/di/injection.dart';
import 'package:snake_classic/core/observability/sentry_bootstrap.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/l10n/supported_locales.dart';
import 'package:snake_classic/services/ads/ad_service.dart';
import 'package:snake_classic/data/database/app_database.dart';
import 'package:snake_classic/data/database/legacy_prefs_import.dart';
import 'package:snake_classic/presentation/bloc/auth/auth_cubit.dart';
import 'package:snake_classic/presentation/bloc/coins/coins_cubit.dart';
import 'package:snake_classic/presentation/bloc/display/display_cubit.dart';
import 'package:snake_classic/presentation/bloc/game/game_cubit.dart';
import 'package:snake_classic/presentation/bloc/multiplayer/multiplayer_cubit.dart';
import 'package:snake_classic/presentation/bloc/power_up/power_up_cubit.dart';
import 'package:snake_classic/presentation/bloc/premium/battle_pass_cubit.dart';
import 'package:snake_classic/presentation/bloc/premium/premium_cubit.dart';
import 'package:snake_classic/presentation/bloc/theme/theme_cubit.dart';
import 'package:snake_classic/launch/launch_loading_view.dart';
import 'package:snake_classic/launch/launch_look.dart';
import 'package:snake_classic/launch/launch_root.dart';
import 'package:snake_classic/launch/launch_trace.dart';
import 'package:snake_classic/router/app_router.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/analytics/analytics_route_observer.dart';
import 'package:snake_classic/services/analytics/retention_events.dart';
import 'package:snake_classic/services/api_service.dart';
import 'package:snake_classic/services/audio_service.dart';
import 'package:snake_classic/services/data_sync_service.dart';
import 'package:snake_classic/services/existing_install_probe.dart';
import 'package:snake_classic/services/first_run_service.dart';
import 'package:snake_classic/services/pickup_hints.dart';
import 'package:snake_classic/services/native_splash.dart';
import 'package:snake_classic/services/event_theme_launch_notifier.dart';
import 'package:snake_classic/services/notification_service.dart';
import 'package:snake_classic/services/purchase_service.dart';
import 'package:snake_classic/services/sync/sync_engine.dart';
import 'package:snake_classic/services/telemetry/install_identity.dart';
import 'package:snake_classic/services/tuning/tuning_service.dart';
import 'package:snake_classic/game/assist/adaptive_assist.dart';
import 'package:snake_classic/game/session/saved_run.dart';
import 'package:snake_classic/game/daily/daily_board.dart';
import 'package:snake_classic/game/step/step_best.dart';
import 'package:snake_classic/services/telemetry/telemetry_service.dart';
import 'package:snake_classic/services/unified_user_service.dart';
import 'package:snake_classic/utils/constants.dart' show GameTheme;
import 'package:snake_classic/utils/logger.dart';
import 'package:snake_classic/utils/responsive.dart';
import 'package:snake_classic/utils/typography.dart';
// import 'package:snake_classic/utils/performance_monitor.dart'; // temporarily disabled

import 'firebase_options.dart';
import 'package:snake_classic/utils/upper_case.dart';
import 'package:snake_classic/utils/formatting.dart';

/// Whether critical init succeeded. If false, show the recovery screen.
bool _initSucceeded = false;

/// Whether [appRouter] has been assigned. It is `late final`, so the real app
/// cannot be started before this is true without throwing
/// LateInitializationError on the very first build.
bool _routerReady = false;

/// Whether DI has been configured. get_it throws on re-registering an existing
/// singleton, so the retry path must not run [configureDependencies] twice.
bool _dependenciesReady = false;

/// Hard ceiling on startup.
///
/// Individual steps have their own timeouts, but a step that hangs WITHOUT
/// throwing — a socket that neither completes nor resets, a plugin that never
/// calls back, a platform channel that stalls — would otherwise block runApp
/// forever. This bounds the whole sequence so we always reach a rendered
/// frame. Generous on purpose: a slow cold start on a cheap device over 2G is
/// normal and should still complete properly. This is a backstop for
/// genuinely stuck, not merely slow.
const Duration _bootstrapBudget = Duration(seconds: 25);

/// The bootstrap that is running, or that already succeeded.
///
/// [_bootstrapBudget]'s timeout abandons the wait, not the work: a run that
/// blew the budget keeps going in the background. The recovery screen's Try
/// again used to start a SECOND run alongside it, and the two raced into
/// configureDependencies — get_it threw "already registered" and the retry
/// could never succeed (Sentry SNAKE-CLASSIC-FLUTTER-H, behind the 25 s
/// startup timeouts in SNAKE-CLASSIC-FLUTTER-B). So every caller goes through
/// [_bootstrapOnce]: a retry joins the run still in flight, reuses one that
/// finished, and only starts over after a run actually failed.
Future<void>? _bootstrapRun;

/// Firebase.initializeApp, started in [main] so it overlaps Sentry's init.
/// Consumed (and cleared) by [_bootstrap]; a retry after a failure starts a
/// fresh one there.
Future<void>? _firebaseInit;

/// [LaunchLook.load], started in [main]; awaited just before the first frame.
Future<void>? _launchLook;

/// [NativeSplash.isWarmStart], asked in [main].
Future<bool>? _warmStart;

Future<void> _startFirebaseInit() {
  final init = Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  ).then((_) {});
  // Nobody awaits this until _bootstrap reaches it. ignore() keeps an early
  // failure from surfacing as an unhandled async error in the meantime; the
  // await in _bootstrap still receives the error and reports it.
  init.ignore();
  return init;
}

/// `.env` feeds ApiService and friends; it must be loaded before they run.
Future<void> _loadEnvironment() async {
  // Load environment variables
  AppLogger.info('Loading environment variables...');
  await dotenv.load(fileName: '.env');
  AppLogger.success('Environment variables loaded');
}

Future<void> _awaitFirebase() async {
  // Initialize Firebase. Guarded on Firebase.apps because _bootstrap can run
  // a SECOND time from the recovery screen's Try again — a repeat
  // initializeApp throws [core/duplicate-app], which would make the retry
  // button permanently useless for anyone whose first attempt got this far.
  AppLogger.firebase('Initializing Firebase...');
  if (Firebase.apps.isEmpty) {
    // Usually already under way since main(); see _startFirebaseInit.
    final early = _firebaseInit;
    _firebaseInit = null;
    await (early ?? _startFirebaseInit());
    AppLogger.success('Firebase initialized successfully');
  } else {
    AppLogger.info('Firebase already initialized — reusing existing app');
  }
}

/// The DI container and the database. Registrations are lazy and only the
/// database is opened here, so this needs neither Firebase nor `.env`.
Future<void> _ensureDependencies() async {
  // Initialize dependency injection. Also guarded for the retry path —
  // get_it throws on re-registering an existing singleton.
  if (!_dependenciesReady) {
    AppLogger.info('Configuring dependencies...');
    try {
      await configureDependencies();
    } catch (_) {
      // A half-finished registration would make the retry's
      // configureDependencies throw "already registered" before it got
      // as far as the step that actually failed. Start it from empty.
      await _resetDependencies();
      rethrow;
    }
    _dependenciesReady = true;
    AppLogger.success('Dependencies configured');
  } else {
    AppLogger.info('Dependencies already configured — skipping');
  }
}

/// System bars and orientation, set before the first frame so the launch
/// cover is laid out exactly like the app that replaces it.
void _applySystemUi() {
  // Edge-to-edge mode for Android 15+ compliance. Content draws under the
  // (translucent) status + nav bars; SafeArea widgets on each screen handle
  // the inset padding. SystemUiMode.manual previously used here routed
  // through Flutter's deprecated setStatusBarColor / setNavigationBarColor
  // path which triggers Play Console's "deprecated APIs for edge-to-edge"
  // warning — see flutter/flutter#183372. The active game screen still
  // goes full-immersive via immersiveSticky (handled in GameScreen).
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    // Icon brightness only. Any bar COLOUR here (even transparent) makes
    // the engine call Window.setStatusBarColor / setNavigationBarColor /
    // setNavigationBarDividerColor, all deprecated on Android 15 and the
    // source of Play's "deprecated APIs for edge-to-edge" warning. The
    // bars are already transparent: MainActivity's enableEdgeToEdge().
    const SystemUiOverlayStyle(
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  // Set preferred orientations
  AppLogger.ui('Setting device orientation...');
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
}

Future<void> _bootstrapOnce() {
  return _bootstrapRun ??= _bootstrap().catchError((Object e, StackTrace s) {
    _bootstrapRun = null;
    Error.throwWithStackTrace(e, s);
  });
}

void main() async {
  // The native launch splash holds itself until NativeSplash.ready() (called
  // by the first screen) or its own 5 s timeout; nothing to preserve here.
  LaunchTrace.start();
  WidgetsFlutterBinding.ensureInitialized();
  registerThemeScenes();

  // Firebase's Dart-side setup (it collects every Firebase plugin's
  // constants over the platform channel; ~250 ms on a Galaxy A24) runs on a
  // background executor natively, so start it now and let it overlap
  // Sentry's init instead of following it. _bootstrap awaits this future, so
  // a failure is still thrown — and reported — there.
  _firebaseInit = _startFirebaseInit();

  // The theme and language for the first frame, read alongside.
  _launchLook = LaunchLook.load();
  _warmStart = NativeSplash.isWarmStart();

  // BEFORE SentryFlutter.init, not after.
  //
  // Sentry's FlutterErrorIntegration takes over FlutterError.onError and
  // CHAINS to whatever handler it found at install time. Setting ours first
  // therefore keeps both: Sentry reports the error, then our handler does the
  // local console work. Setting it afterwards would replace Sentry's handler
  // outright and silently stop every framework error from ever being
  // reported — the failure mode being that the dashboard simply stays empty
  // and nothing anywhere says why.
  _installLocalErrorPresenter();

  // Everything else runs inside Sentry's init, via appRunner. That gives us
  // two things the old arrangement could not:
  //
  //   1. The bootstrap itself is instrumented. Sentry is up before DI and
  //      the database, and before anything awaits Firebase (whose init
  //      starts above but is awaited in _bootstrap) — so a failure in any
  //      of them is reportable. Crashlytics could not report anything that
  //      happened before Firebase initialized, which is exactly where the
  //      worst startup crashes live.
  //   2. Unhandled async errors in the boot sequence are captured rather
  //      than lost. On mobile the SDK does this through
  //      PlatformDispatcher.onError (OnErrorIntegration), not by wrapping
  //      appRunner in a Zone — which is also why the binding can safely be
  //      initialized above, in the root zone, without tripping Flutter's
  //      "zone mismatch" check. Only the web build falls back to
  //      runZonedGuarded.
  await SentryFlutter.init(configureSentryOptions, appRunner: _startApp);
}

/// The real startup sequence, run by `SentryFlutter.init` as its `appRunner`
/// — see [main].
Future<void> _startApp() async {
  // EVERY path out of here must reach runApp().
  //
  // The native launch splash waits for NativeSplash.ready() from the first
  // screen (5 s native timeout at most). If Dart-side startup throws or hangs
  // before any screen mounts, the player is left on the plain launch colour
  // with nothing to tap. (With flutter_native_splash's preserve() this was the
  // "stuck on the splash screen" report.)
  //
  // Hence: the bootstrap is bounded by a timeout, every failure is caught,
  // and the app starts regardless of which of those happened.
  //
  // On a WARM start (process alive, new activity) the launch cover, the
  // loading screen's own picture, goes up first and the bootstrap runs behind
  // it. The first frame used to wait for all of it: over 1 s on low-end
  // phones (Sentry, 9.3.0), and Android counts a warm start as slow past 2 s.
  //
  // A cold start still bootstraps behind the native splash. The cover showed
  // its first frame 0.5 s sooner there too, but Home came ~0.1 s later, and
  // Home is what the player is waiting for (A24, 2026-12-22).
  _applySystemUi();
  await _launchLook?.timeout(const Duration(milliseconds: 500), onTimeout: () {});
  final warm = await (_warmStart ?? Future.value(false));
  final launch = LaunchController();
  final root = SentryWidget(
    child: LaunchRoot(controller: launch, cover: const _LaunchCover()),
  );
  if (warm) runApp(root);
  LaunchTrace.mark(warm ? 'warm: cover mounted' : 'cold: bootstrap starts');

  try {
    await _bootstrapOnce().timeout(_bootstrapBudget);
    _initSucceeded = true;
    LaunchTrace.mark('bootstrap done');
    AppLogger.success('Snake Classic ready to launch!');
  } on TimeoutException catch (error, stackTrace) {
    // Only if the router exists. A timeout during dependency injection —
    // before appRouter was assigned — would otherwise trade a frozen splash
    // for a LateInitializationError on the first build, which is not an
    // improvement. In that case fall through to the recovery screen, which
    // depends on nothing and offers a retry.
    _initSucceeded = _routerReady;

    // Fatal only when the timeout actually cost the user the app. Most of
    // what the bootstrap does is optional at launch (ad SDK, update check,
    // sync engine, token registration), so a timeout that still produced a
    // router means a degraded app the player can use — worth reporting, but
    // not a crash.
    await reportStartupFailure(
      error,
      stackTrace,
      reason: 'Startup exceeded ${_bootstrapBudget.inSeconds}s',
      fatal: !_initSucceeded,
    );
  } catch (error, stackTrace) {
    // The app cannot start. This IS the crash, so it is reported as one.
    await reportStartupFailure(
      error,
      stackTrace,
      reason: 'Failed to initialize Snake Classic',
      fatal: true,
    );
  }

  if (_initSucceeded) {
    // Not held until the splash mark has landed: that made the exit no
    // smoother than before and brought Home 0.4 s later (A24, 2026-12-22).
    launch.show(
      const riverpod.ProviderScope(child: SnakeClassicApp()),
      keepCover: warm,
    );
    if (!warm) runApp(root);
  } else {
    // Wrapped too. This screen is shown to a player whose app just failed to
    // start, which is the single state we most want a screenshot and a
    // replay of.
    launch.show(const _StartupFailureApp(), keepCover: false);
    if (!warm) runApp(root);
    // Drop the native splash once the recovery screen has drawn, or the
    // player waits out the native timeout looking at the launch mark. The
    // cover may have sent this already; only the first call counts.
    unawaited(NativeSplash.ready());
  }
}

/// Everything that must happen before the app can run. On a warm
/// start the launch cover is already on screen while it does.
///
/// Extracted from main() so the whole sequence can carry one timeout. The
/// locale date symbols now load in here too: they used to run OUTSIDE main()'s
/// try/catch, so a failure there killed startup before any handler could see
/// it — the frozen-splash case exactly.
Future<void> _bootstrap() async {
  AppLogger.lifecycle('Snake Classic starting up...');
  AppFormats.useLatinDigits();

  {
    // Steps that don't need each other run together. Everything after this
    // block is ordered on purpose.
    //
    // Not eagerError: a failure is thrown only once every step has settled,
    // so the recovery screen's Try again never races a step left running.
    await Future.wait([
      // Date symbols for every supported locale, so DateFormat/NumberFormat
      // in lib/utils/formatting.dart work regardless of the user's language.
      for (final l in SupportedLocales.locales)
        initializeDateFormatting(l.languageCode),
      _loadEnvironment(),
      _awaitFirebase(),
      // Install id + build facts. Before any service and before any
      // request: every API call carries them as headers, and the telemetry
      // tracker stamps them on its rows. Never throws.
      InstallIdentity.load(),
      _ensureDependencies(),
    ]);
    LaunchTrace.mark('env, firebase, identity, database');

    // No crash-reporter toggle here any more.
    //
    // Crashlytics had to be switched OFF outright in debug and profile,
    // because it has no way to separate a developer's machine from a real
    // install — which also meant the crash reporter was the one piece of the
    // app that could never be tested before shipping it. Sentry tags each
    // build with an environment instead (see sentryEnvironment), so every
    // build reports and the production dashboard stays clean by filtering.
    // It is also already running by this point, several steps earlier than
    // this line.

    // Register the bundled fonts' OFL licenses so they appear in
    // showLicensePage / AboutDialog. The .txt files shipped as assets
    // for a while with nothing reading them — this makes them count.
    LicenseRegistry.addLicense(() async* {
      for (final (pkg, f) in [
        ('JetBrains Mono', 'OFL-JetBrainsMono.txt'),
        ('Noto', 'OFL-Noto.txt'),
      ]) {
        final text = await rootBundle.loadString('assets/fonts/$f');
        yield LicenseEntryWithLineBreaks([pkg], text);
      }
    });

    // One-time SharedPrefs→Drift settings import (theme/trail/notification
    // opt-ins). Must run after the DB is up but before anything reads
    // settings — AudioService, ThemeCubit, and NotificationService all
    // hydrate from the Drift row this writes.
    await runLegacyPrefsImport(getIt<AppDatabase>());

    // First-run state (install stamp + games-started count). Must be awaited
    // BEFORE the router is built: LoadingScreen's routing decision and every
    // first-run gate downstream read its synchronous getters, and those fail
    // safe to "fully onboarded" when uninitialized — so a late init would
    // silently show veteran UI to a brand-new player. Cheap: one prefs read.
    await FirstRunService().initialize();
    unawaited(PickupHints.instance.load());

    // Classify installs that predate those preferences. Runs here because it
    // needs Drift (already up, two statements above) and must land before the
    // router builds, for the same reason initialize() must: every first-run
    // gate reads the synchronous getters. Stamps itself, so this is a single
    // indexed read on every launch after the first.
    //
    // The evidence is deliberately local and durable — a statistics row with
    // games in it, or a high score on this device. Not the network, not "is
    // signed in": a restored cloud profile proves someone played, not that
    // THIS device ever did, and first-run state describes the device.
    await FirstRunService().migrateExistingInstall(
      () => hasLocalGameplayEvidence(getIt<AppDatabase>()),
    );

    // Game tuning: the cached server document (or built-in defaults) is
    // ready before the first game; the fresh copy is fetched in the
    // background and applies from the next run. Never blocks startup.
    LaunchTrace.mark('prefs import, first-run state');
    await _initGameTuning();
    LaunchTrace.mark('game tuning');

    // Initialize router with analytics observer. `appRouter` is `late final`,
    // so this must run exactly once: SnakeClassicApp throws
    // LateInitializationError if it builds before the assignment, and the
    // assignment itself throws if repeated on a retry.
    if (!_routerReady) {
      appRouter = createAppRouter(
        observers: [
          AnalyticsRouteObserver(getIt<AnalyticsFacade>()),
          MenuMusicRouteObserver(AudioService()),
          // Names each screen for Sentry: navigation breadcrumbs, the
          // "screen where it broke" on every issue, and a transaction per
          // route so a slow screen is visible as a slow screen rather than
          // as a vague app-wide average. Every GoRoute in app_router.dart
          // carries a `name:` — which is what this reads; an unnamed route
          // would be reported as `null` and quietly lose its own timings.
          SentryNavigatorObserver(),
        ],
      );
      _routerReady = true;
    }

    // Design-metrics telemetry: closes the session a killed process left
    // open, starts this one and its uploader. Before the first analytics
    // event only so the ordering is obvious — events that beat it are kept
    // in memory and written when it starts. Never throws.
    await getIt<TelemetryService>().start();
    LaunchTrace.mark('telemetry');

    // Track app open (fire-and-forget)
    unawaited(getIt<AnalyticsFacade>().trackAppOpened());

    // Retention user properties (retention plan 2026-11, section 5), so every
    // GA4 report can be split by install cohort, onboarding and whether
    // notifications can reach the player.
    unawaited(_setRetentionUserProperties());

    // Initialize independent services in parallel for faster startup
    // Note: PurchaseService.initialize() is NOT called here because
    // PremiumCubit.initialize() already calls it. Calling it twice would
    // double-subscribe to the purchase stream.
    AppLogger.info('Initializing services...');
    // Not awaited. Starting SoLoud and loading every sound effect took
    // 300–430 ms on a Galaxy A24 and was the largest single step between
    // launch and the first screen. Nothing on the way to Home needs it:
    // every playback path is gated on AudioService being initialized, its
    // engine operations run in order through one queue, initialize() starts
    // the menu loop itself when it finishes, and GameCubit.initialize awaits
    // this same queued init before the first game.
    unawaited(
      AudioService().initialize().catchError(
            (Object e) => AppLogger.warning('Audio service init failed: $e'),
          ),
    );

    // NotificationService.initialize() is no longer called here — it
    // requests the OS notification permission as a side effect, and
    // showing that dialog before the user has seen the app would feel
    // intrusive. The call has moved to home_screen.dart's initState,
    // so the request only fires once the user has actually landed on
    // home and signed in (if applicable).
    //
    // The TOKEN, however, doesn't need any permission — so bootstrap it
    // here. Without this, token registration depended on the user
    // reaching home and keeping it mounted for 1.5s; a kill before that
    // meant the install stayed invisible to the backend for the whole
    // session. Fire-and-forget; the home-screen init repeats the fetch
    // idempotently if this loses a race.
    unawaited(NotificationService().bootstrapToken());

    // Register the FCM handlers — onMessageOpenedApp, onMessage, and the local
    // notification tap callback. `requestPermission: false` means this fires
    // NO OS dialog; the permission soft-ask is still deferred to home, after
    // the player's first game.
    //
    // This MUST NOT be gated on anything. It used to be step 3 of the home
    // screen's onboarding prompt queue, and when that queue was deferred until
    // after the first game the tap listener went with it — so a player who had
    // not yet played had no onMessageOpenedApp handler at all, and tapping a
    // notification opened the app to whatever was last on screen and did
    // nothing else. Registering handlers and asking for permission are
    // different concerns and are now wired separately.
    unawaited(
      NotificationService()
          .initialize(requestPermission: false)
          // A cold start is a return to the front too: drop a pending
          // event-theme launch notification (re-armed on the next pause).
          .then((_) => EventThemeLaunchNotifier.instance.onForeground())
          .catchError(
            (Object e) =>
                AppLogger.error('Notification handler init failed', e),
          ),
    );

    // The Play update check no longer runs here. It used to launch the
    // BLOCKING immediate flow from inside the start-up bootstrap for
    // every routine release; it now runs once Home has mounted (see
    // HomeScreen.initState) and defaults to the flexible flow.

    // Initialize ads (UMP consent + ATT + SDK). Fire-and-forget — the service
    // is mobile-only, Pro-gated, and self-disables on web/desktop or for Pro.
    //
    // Started once the native launch splash has left. The SDK's first start
    // builds WebViews and its JS engine on the main thread (~400 ms of
    // messages on a Galaxy A24), and it landed exactly on the splash exit,
    // which runs on that same thread (Flutter merges platform and UI
    // threads): the exit showed 3-6 frames with 80-250 ms stalls. Costs well
    // under a second of ad warm-up; the timeout covers a launch that never
    // reaches NativeSplash.ready().
    unawaited(
      NativeSplash.gone
          .timeout(const Duration(seconds: 8), onTimeout: () {})
          .then((_) => getIt<AdService>().initialize()),
    );

    AppLogger.success('All critical services initialized');

    // Wire up PurchaseService.setUserIdGetter so backend verification
    // includes the real user ID instead of 'anonymous_user'.
    PurchaseService().setUserIdGetter(() {
      return ApiService().currentUserId;
    });
    PurchaseService().setCredentialCheck(
      () => UnifiedUserService().hasRealCredential,
    );
    AppLogger.info('Purchase service user ID getter wired');

    // A 401 clears the JWT. Re-mint it for the same Firebase session right
    // away rather than leaving the app unauthenticated until the next resume
    // — an unauthenticated window is exactly when the push bootstrap used to
    // mistake a signed-in player for a guest. Rate-limited inside.
    ApiService().onUnauthorized = () {
      AppLogger.warning('JWT rejected — refreshing the backend session');
      unawaited(UnifiedUserService().ensureBackendSession());
    };

    // Boot the outbox drain engine. It owns the SyncQueue → backend
    // batch sync. Gated internally on auth + connectivity AND on the
    // first-sign-in restore having settled, so it's safe to fire
    // before sign-in completes — the drain stays asleep until
    // maybeRunFirstSignInPull arms it.
    unawaited(getIt<SyncEngine>().initialize(getIt<AppDatabase>()));

    // Hand the root navigator key to the engine so it can imperatively
    // insert the first-sign-in OverlayEntry above whatever route is
    // active when sign-in fires (could be a login screen, but could
    // also be ProfileScreen's "Save your progress" upgrade flow).
    getIt<SyncEngine>().attachNavigatorKey(rootNavigatorKey);

    // Set background message handler
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  }
}

/// Undoes a [configureDependencies] that threw partway, so the next attempt
/// can register everything again. The database is closed first: get_it has
/// no dispose hook for it, and the retry opens a fresh connection to the
/// same file.
/// Loads cached game tuning and run history, then refreshes tuning from the
/// backend in the background. Never throws.
Future<void> _initGameTuning() async {
  try {
    final installId = InstallIdentity.current?.installId ?? '';
    final gamesStarted = FirstRunService().gamesStarted;
    await RunHistoryStore.instance.initialize();
    await SavedRunStore.instance.initialize();
    await StepBest.instance.initialize();
    await DailyBoardBest.instance.initialize();
    await TuningService.instance.initialize(
      installId: installId,
      gamesStarted: gamesStarted,
    );
    // Baseline for the forced-ads switch (cached document), so a fresh
    // document that flips it is noticed below.
    if (getIt.isRegistered<AdService>()) {
      getIt<AdService>().onForcedAdsSettingChanged();
    }
    unawaited(
      TuningService.instance
          .refresh(
            fetch: () => ApiService().getGameTuning(),
            installId: installId,
            gamesStarted: gamesStarted,
          )
          .then((_) {
            unawaited(getIt<AnalyticsFacade>().setExperimentVariant(
              TuningService.instance.variantLabel,
            ));
            // forced_ads_ios / forced_ads_android: applies now, not at the
            // next launch (drops or re-arms banners, interstitials, App Open).
            if (getIt.isRegistered<AdService>()) {
              getIt<AdService>().onForcedAdsSettingChanged();
            }
            // The fresh document can move or switch off a limited theme's
            // window (sleighther_*): a theme that just stopped existing
            // falls back now, not on the next resume.
            // Only once PremiumCubit has loaded ownership: before that an
            // owned premium theme would read as locked. Its own init runs
            // the same check.
            if (getIt.isRegistered<PremiumCubit>() &&
                getIt<PremiumCubit>().state.isInitialized) {
              unawaited(getIt<PremiumCubit>().ensureEquippedThemeAllowed());
            }
          })
          .catchError((_) {}),
    );
  } catch (e) {
    AppLogger.warning('Game tuning init failed, using defaults: $e');
  }
}

/// `install_week`, `onboarding_done` and `notif_permission` user properties.
/// Never throws: analytics must not break startup.
Future<void> _setRetentionUserProperties() async {
  try {
    final analytics = getIt<AnalyticsFacade>();
    final firstRun = FirstRunService();
    final installedAt = firstRun.installedAt;
    if (installedAt != null) await analytics.setInstallWeek(installedAt);
    await analytics.setOnboardingDone(firstRun.hasCompletedOnboarding);
    final enabled = await NotificationService().areNotificationsEnabled();
    await analytics.setNotificationPermission(
      enabled ? 'granted' : 'denied_or_undecided',
    );
  } catch (_) {}
}

Future<void> _resetDependencies() async {
  try {
    if (getIt.isRegistered<AppDatabase>()) await getIt<AppDatabase>().close();
  } catch (_) {}
  await getIt.reset();
}

/// Local, console-side presentation of framework errors.
///
/// This is NOT the reporting path any more. Sentry's FlutterErrorIntegration
/// owns that, and it chains to whatever `FlutterError.onError` it finds when
/// it installs — which is this handler, provided it was set first. See the
/// comment in [main] for why the order is load-bearing.
///
/// What is left here is only what Sentry does not do: the AppLogger line a
/// developer reads in the console, and the red error screen. `presentError`
/// is deliberately withheld in release so a shipped build stays quiet in
/// logcat, exactly as it did before.
///
/// Note what is NOT here: the recoverable-vs-fatal classification, and the
/// PlatformDispatcher.onError hook.
///
///  * The classifier moved to [isRecoverableError] and now runs inside
///    Sentry's `beforeSend` (see sentry_bootstrap.dart), which is a better
///    place for it — it applies to every error Sentry sees, not only the ones
///    arriving through this one handler.
///  * PlatformDispatcher.onError is owned by Sentry's OnErrorIntegration,
///    which also chains. Setting it here would replace Sentry's and silently
///    drop every async error thrown outside the framework.
void _installLocalErrorPresenter() {
  FlutterError.onError = (details) {
    AppLogger.error('Flutter Error', details.exception, details.stack);
    if (!kReleaseMode) FlutterError.presentError(details);
  };
}

/// Last-resort UI when [_bootstrap] failed outright.
///
/// Deliberately depends on NOTHING the bootstrap sets up — no DI, no router,
/// no theme, no localisations. If any of those were available the real app
/// would be running instead, and a fallback that needs the thing which just
/// broke is not a fallback.
///
/// It also offers a real way forward instead of telling the user to reinstall.
/// Most startup failures are transient (a cold database file, a Firebase
/// handshake over a flaky connection), so retrying in-process usually works —
/// and costs one tap rather than a reinstall and their entire local save.
class _StartupFailureApp extends StatefulWidget {
  const _StartupFailureApp();

  @override
  State<_StartupFailureApp> createState() => _StartupFailureAppState();
}

class _StartupFailureAppState extends State<_StartupFailureApp> {
  bool _retrying = false;

  Future<void> _retry() async {
    setState(() => _retrying = true);
    try {
      await _bootstrapOnce().timeout(_bootstrapBudget);
      _initSucceeded = true;
      AppLogger.success('Startup retry succeeded — starting the app');
      // Swap the whole tree for the real app. runApp on an already-running
      // binding replaces the root widget, so this is a live recovery rather
      // than a restart and nothing stored locally is lost.
      runApp(const riverpod.ProviderScope(child: SnakeClassicApp()));
      return;
    } catch (error, stackTrace) {
      // Non-fatal on purpose: the initial failure was already reported as
      // fatal for this session, and marking every retry fatal too would let
      // one stuck user tap the button repeatedly and bury the crash-free
      // rate. The separate reason keeps retries visible as their own signal —
      // "the retry never works" is a different bug from "startup failed once".
      await reportStartupFailure(
        error,
        stackTrace,
        reason: 'Startup retry failed',
        fatal: false,
      );
    }
    if (mounted) setState(() => _retrying = false);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // Same reason as the main app below. The recovery screen is the one
      // surface that must never fail to render, so it does not get to skip
      // the delegates just because it is plain.
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, color: Colors.red, size: 64),
                const SizedBox(height: 16),
                const Text(
                  "Snake Classic couldn't start",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'This is usually temporary. Your saved games are safe.',
                  style: TextStyle(color: Colors.grey[400], fontSize: 14),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 28),
                SizedBox(
                  height: 48,
                  child: _retrying
                      ? const Center(
                          child: SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(strokeWidth: 2.5),
                          ),
                        )
                      : ElevatedButton.icon(
                          onPressed: _retry,
                          icon: const Icon(Icons.refresh),
                          label: const Text('Try again'),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 28,
                              vertical: 14,
                            ),
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The locale MaterialApp will settle on, computed before it exists.
///
/// An explicit pick from settings wins; otherwise this runs the same
/// device-language matching MaterialApp uses, so the theme's typography is
/// built for the language the user is actually about to see.
Locale _resolvedLocale(String? localeCode) =>
    SupportedLocales.fromCode(localeCode) ??
    basicLocaleListResolution(
      WidgetsBinding.instance.platformDispatcher.locales,
      SupportedLocales.locales,
    );

/// The app-wide ThemeData for [theme]. Shared by the launch cover and the
/// app so the hand-over between them is invisible.
ThemeData _appTheme(GameTheme theme, Locale locale) => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: LBPalette.of(theme).board,
    // Living Board palette for the active theme; read it with context.lb.
    extensions: [LBPalette.of(theme)],
    visualDensity: VisualDensity.adaptivePlatformDensity,
    useMaterial3: false,
    // No ink ripples anywhere in the game.
    //
    // The expanding grey circle is an Android convention for
    // documents and settings, not for games — nothing in an
    // arcade splashes when you press it, and on a themed dark
    // surface it reads as a rendering artefact rather than as
    // feedback. Set here rather than on individual widgets so a
    // new button cannot reintroduce it by default.
    //
    // Buttons, tabs and icon buttons each resolve their own
    // overlay independently of splashFactory, so every one of
    // them has to be told as well.
    splashFactory: NoSplash.splashFactory,
    splashColor: Colors.transparent,
    highlightColor: Colors.transparent,
    hoverColor: Colors.transparent,
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        splashFactory: NoSplash.splashFactory,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        splashFactory: NoSplash.splashFactory,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: ButtonStyle(
        splashFactory: NoSplash.splashFactory,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: ButtonStyle(
        splashFactory: NoSplash.splashFactory,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
      ),
    ),
    tabBarTheme: TabBarThemeData(
      splashFactory: NoSplash.splashFactory,
      overlayColor: WidgetStateProperty.all(Colors.transparent),
    ),
    textTheme: GameTypography.createTextTheme(
      color: theme.accentColor,
      // Devanagari and Arabic can't take the display letter
      // spacing the Latin styles use — see letterSpacingFor.
      // This builds the theme ABOVE MaterialApp, so there is no
      // Localizations to read yet; mirror the same resolution
      // MaterialApp is about to do so the theme and the widget
      // tree agree on the language.
      locale: locale,
    ),
  );

/// Root text scaling. The app's typography uses fixed fontSize
/// values with no scaling of its own, so we adjust the effective
/// text scale here in one place:
///  - Tablets get a modest base bump so text grows with the
///    larger UI (phones use 1.0 → unchanged).
///  - The OS accessibility factor is respected up to 1.6x. Below
///    that the layouts reflow (rows wrap, decorative labels scale
///    down, the fixed-height gameplay HUD caps its own text); above
///    it the grid-locked screens run out of room, so the largest
///    system settings read as 1.6x.
class _AppTextScale extends StatelessWidget {
  const _AppTextScale({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    // Every text below upper-cases by this language (Turkish i -> İ).
    UpperCaseLanguage.code = Localizations.localeOf(context).languageCode;
    final mediaQuery = MediaQuery.of(context);
    final baseScale = context.responsive<double>(
      phone: 1.0,
      tablet: 1.12,
      largeTablet: 1.18,
    );
    final osScale = mediaQuery.textScaler.scale(1.0).clamp(0.9, 1.6);
    return MediaQuery(
      data: mediaQuery.copyWith(
        textScaler: TextScaler.linear(baseScale * osScale),
      ),
      child: child,
    );
  }
}

/// The first frame of every launch: the loading screen's picture, drawn
/// before the bootstrap. Depends on nothing but [LaunchLook].
class _LaunchCover extends StatelessWidget {
  const _LaunchCover();

  @override
  Widget build(BuildContext context) {
    final localeCode = LaunchLook.localeCode;
    return MaterialApp(
      title: 'Snake Classic',
      debugShowCheckedModeBanner: false,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: SupportedLocales.locales,
      locale: SupportedLocales.fromCode(localeCode),
      theme: _appTheme(LaunchLook.theme, _resolvedLocale(localeCode)),
      // No home: a cover needs no Navigator, and one would answer BACK.
      builder: (context, _) => const _AppTextScale(child: LaunchLoadingView()),
    );
  }
}

class SnakeClassicApp extends StatefulWidget {
  const SnakeClassicApp({super.key});

  @override
  State<SnakeClassicApp> createState() => _SnakeClassicAppState();
}

class _SnakeClassicAppState extends State<SnakeClassicApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _setImmersiveMode();
    // A cold start is a return too, and `resumed` does not fire for one, so
    // the cancel in didChangeAppLifecycleState never ran for it: a player who
    // relaunched the app could have the Day-1 nudge pop up mid-game. Queued
    // until the (unawaited) notification init lands; re-armed on game over.
    unawaited(NotificationService().cancelDayOneReminder());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Re-apply immersive mode when app resumes
    if (state == AppLifecycleState.resumed) {
      _setImmersiveMode();
      // Android drops the window's preferred display mode when the app is
      // backgrounded, so re-assert it rather than silently sliding to 60 Hz
      // for the rest of the session.
      unawaited(getIt<DisplayCubit>().apply());
      // A silently-cancelled Play billing sheet emits no purchaseStream event,
      // so clear any stuck "Verifying…" state now that we're back in front.
      PurchaseService().notifyAppResumed();
      // Force the CANONICAL drain, then the legacy FCM queue.
      //
      // Resume used to call only DataSyncService, which no longer owns the
      // data anyone means by "sync" — so coming back to the app did not push
      // the outbox that actually held the player's scores and coins.
      unawaited(getIt<SyncEngine>().syncNow());
      DataSyncService().forceSyncNow();
      // Re-authenticate with backend if JWT expired and refresh premium state
      _refreshOnResume();
      // Show an App Open ad on a genuine return to the foreground. Self-gated:
      // skips cold start, active gameplay, purchase/consent returns, Pro, and
      // when another full-screen ad is up.
      unawaited(getIt<AdService>().maybeShowAppOpenOnResume().then((_) {
        // Then warm one for the NEXT return. Requested here, in the
        // foreground, not on pause: a load sent while the app was in the
        // background never reported back on a Galaxy A24 (Nov 2026), which
        // left App Open stuck "loading". Cold starts make no request at all,
        // which is where nearly every App Open load used to expire unshown.
        getIt<AdService>().preloadAppOpen();
      }));
      // The player came back on their own, so the pending Day-1 comeback nudge
      // has nothing left to do — firing it later would just be nagging someone
      // who already returned. Re-armed on the next game over.
      unawaited(NotificationService().cancelDayOneReminder());
      // Event-theme launch notification: never pending while the app is in
      // front (re-scheduled on the next pause), or recorded as shown.
      unawaited(EventThemeLaunchNotifier.instance.onForeground());
    }

    // When app goes to background, attempt to sync pending data
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      unawaited(getIt<SyncEngine>().syncNow());
      DataSyncService().forceSyncNow();
    }

    // Mark the background trip on `paused` ONLY -- never on `inactive`.
    //
    // Returning to the foreground fires `inactive` immediately BEFORE
    // `resumed`, so marking on `inactive` restarted the away-clock on the very
    // transition that was supposed to end it. maybeShowAppOpenOnResume then
    // measured ~0ms away, failed its three-minute gate, and returned. Every
    // time. AdMob showed the result plainly: an entire ad format that had never once served.
    //
    // `paused` is the only state that means the app actually went away, and it
    // does not occur on the way back in. A notification shade pulled down over
    // the app raises `inactive` alone, which correctly still does not count.
    if (state == AppLifecycleState.paused) {
      getIt<AdService>().markBackgrounded();
      // Sleighther's launch-day notification is only scheduled while the
      // app is away, so it can never pop up over a player in the game.
      unawaited(EventThemeLaunchNotifier.instance.onBackground());
    }
  }

  /// Ensure backend auth is fresh and sync premium/subscription status.
  Future<void> _refreshOnResume() async {
    try {
      // Network-independent first: if the locally-stored (server-authoritative)
      // subscription expiry has already passed, drop to free right now —
      // don't wait on connectivity or a successful backend round-trip.
      await getIt<PremiumCubit>().recheckLocalExpiry();
      await UnifiedUserService().ensureBackendSession();
      // A launch that started offline still owes its profile load (which is
      // what arms sync for an anonymous account). No-op otherwise.
      await UnifiedUserService().retryPendingBackendLoad();
      // Retry any pending offline purchases
      await PurchaseService().retryPendingVerifications();
      // Deliver anything the store now reports as paid that we have not
      // delivered: a deferred payment that cleared, a purchase made on
      // another device, a transaction left unfinished by a crash.
      await PurchaseService().reconcileStoreState();
      // An app kept in memory for days still shows the right prices and sale.
      unawaited(PurchaseService().refreshCatalog());
      // A declined Pro renewal sits in grace period / account hold until the
      // player fixes their card; let Play show its "fix your payment" message
      // (Android only, throttled, silent when there is nothing to fix).
      unawaited(PurchaseService().maybeShowBillingMessages());
      // Sync premium entitlements (catches subscription renewals/cancellations)
      getIt<PremiumCubit>().syncWithBackend();
    } catch (e) {
      AppLogger.error('Error refreshing on resume', e);
    }
  }

  void _setImmersiveMode() {
    // Re-apply the edge-to-edge defaults on app resume. Same rationale as
    // the bootstrap setup above — manual mode triggers the deprecated
    // setStatusBarColor path Play Console flags.
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setSystemUIOverlayStyle(
      // Icon brightness only. Any bar COLOUR here (even transparent) makes
      // the engine call Window.setStatusBarColor / setNavigationBarColor /
      // setNavigationBarDividerColor, all deprecated on Android 15 and the
      // source of Play's "deprecated APIs for edge-to-edge" warning. The
      // bars are already transparent: MainActivity's enableEdgeToEdge().
      const SystemUiOverlayStyle(
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // MultiBlocProvider for all Cubit-based state management
    return MultiBlocProvider(
      providers: [
        // Auth & User
        BlocProvider<AuthCubit>(
          create: (_) => getIt<AuthCubit>()..initialize(),
        ),
        // Theme
        BlocProvider<ThemeCubit>(
          create: (_) => getIt<ThemeCubit>()..initialize(),
        ),
        // Display — reads the stored high-refresh-rate opt-in and asks the
        // platform for it. Provided app-wide (not just on the settings
        // screen) because the opt-in has to be applied at launch.
        BlocProvider<DisplayCubit>.value(
          value: getIt<DisplayCubit>()..initialize(),
        ),
        // Game Settings & Game
        BlocProvider<GameSettingsCubit>(
          create: (_) => getIt<GameSettingsCubit>()..initialize(),
        ),
        BlocProvider<GameCubit>(
          create: (_) => getIt<GameCubit>()..initialize(),
        ),
        // Coins
        BlocProvider<CoinsCubit>(
          create: (_) => getIt<CoinsCubit>()..initialize(),
        ),
        // Multiplayer
        BlocProvider<MultiplayerCubit>(
          create: (_) => getIt<MultiplayerCubit>(),
        ),
        // Premium & Battle Pass
        BlocProvider<PremiumCubit>.value(
          value: getIt<PremiumCubit>()..initialize(),
        ),
        BlocProvider<BattlePassCubit>.value(
          value: getIt<BattlePassCubit>()..initialize(),
        ),
        // Pre-game power-up inventory (coin-purchased, server-backed)
        BlocProvider<PowerUpCubit>.value(
          value: getIt<PowerUpCubit>()..loadInventory(),
        ),
      ],
      // MultiProvider for core services that are not Cubits
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) => UnifiedUserService(),
            lazy: false,
          ),
          ChangeNotifierProvider(create: (_) => DataSyncService(), lazy: false),
        ],
        child: BlocBuilder<ThemeCubit, ThemeState>(
          builder: (context, themeState) {
            return BlocBuilder<GameSettingsCubit, GameSettingsState>(
              buildWhen: (prev, curr) => prev.localeCode != curr.localeCode,
              builder: (context, settingsState) {
                return _buildApp(context, themeState, settingsState);
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildApp(
    BuildContext context,
    ThemeState themeState,
    GameSettingsState settingsState,
  ) {
    return MaterialApp.router(
      title: 'Snake Classic',
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
      // i18n: generated from lib/l10n/*.arb (see l10n.yaml). A null
      // locale follows the device language; unsupported device
      // languages resolve to English via the default resolution.
      // The app is on package:material_ui (Flutter 3.50 deprecated
      // package:flutter/material.dart). Its MaterialLocalizations is a
      // different Dart type from the old one, so these must be material_ui's
      // delegates or every material_ui widget throws "No
      // MaterialLocalizations found". material_ui ships 80 locales, so this
      // costs no coverage. Packages still on the old Material get the old
      // types from MaterialUiCompatibilityBridge in builder below.
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: SupportedLocales.locales,
      locale: SupportedLocales.fromCode(settingsState.localeCode),
      builder: (context, child) {
        return _AppTextScale(
          // Gives widgets from packages still built on the deprecated
          // package:flutter/material.dart (dialogs, pickers, debug screens)
          // the old Theme and MaterialLocalizations they look up. It is a
          // temporary aid, deprecated on purpose; drop it once every
          // dependency has moved to material_ui.
          // ignore: deprecated_member_use
          child: MaterialUiCompatibilityBridge(
            child: child ?? const SizedBox.shrink(),
          ),
        );
      },
      theme: _appTheme(
        themeState.currentTheme,
        _resolvedLocale(settingsState.localeCode),
      ),
      // The first-sign-in cloud-restore overlay is mounted on the
      // three screens the restore can possibly be active on
      // (LoadingScreen / FirstTimeAuthScreen / EmailAuthScreen),
      // not globally — once the user lands on home, restore is
      // already done and the home tree shouldn't carry the
      // subscription.
    );
  }
}
