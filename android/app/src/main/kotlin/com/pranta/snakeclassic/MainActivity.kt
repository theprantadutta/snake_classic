package com.pranta.snakeclassic

import android.animation.Animator
import android.animation.AnimatorListenerAdapter
import android.animation.ValueAnimator
import android.app.NotificationChannel
import android.app.NotificationManager
import android.content.Context
import android.content.Intent
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.os.Process
import android.os.SystemClock
import android.provider.Settings
import android.util.Log
import android.view.SurfaceView
import android.view.View
import android.view.ViewGroup
import android.view.animation.LinearInterpolator
import androidx.activity.enableEdgeToEdge
import androidx.core.content.ContextCompat
import androidx.core.splashscreen.SplashScreen
import androidx.core.splashscreen.SplashScreen.Companion.installSplashScreen
import androidx.core.splashscreen.SplashScreenViewProvider
import androidx.core.view.WindowInsetsCompat
import androidx.core.view.WindowInsetsControllerCompat
import androidx.core.view.animation.PathInterpolatorCompat
import io.flutter.embedding.android.FlutterFragment
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.android.FlutterView
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterFragmentActivity() {
    // Two things happen here, both required for Android 15+ (SDK 35)
    // compliance and to match the original "status bar hidden, nav bar
    // visible" look the app shipped with:
    //
    //   1. enableEdgeToEdge() (androidx.activity) — the explicit edge-to-edge
    //      opt-in for EVERY Android version, and the exact call Play Console's
    //      "Edge-to-edge may not display for all users" check looks for. It
    //      sets decorFitsSystemWindows=false, transparent status/navigation
    //      bars and theme-appropriate icon contrast, the same things the
    //      LaunchTheme XML already declares. We used to call the
    //      androidx.core WindowCompat.enableEdgeToEdge(window) variant, which
    //      does the same job but Play kept flagging the release; the
    //      ComponentActivity extension is the one Play documents.
    //
    //   2. WindowInsetsController.hide(statusBars()) — the modern, non-
    //      deprecated way to hide ONLY the status bar app-wide. Pre-Android
    //      15 we used SystemUiMode.manual with [SystemUiOverlay.bottom] in
    //      Dart, but that path routes through setStatusBarColor() which is
    //      what triggers Play Console's "deprecated APIs for edge-to-edge"
    //      warning. WindowInsetsController is the Android-native
    //      replacement and doesn't trigger any deprecation flags.
    //
    //      BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE lets users swipe down
    //      from the top to peek at notifications momentarily, then the
    //      bar auto-hides — same pattern most games use.
    //
    // See flutter/flutter#183372 for the deprecated-API thread that
    // motivated this.
    //
    // enableEdgeToEdge() is an extension on ComponentActivity, which plain
    // FlutterActivity (an android.app.Activity) is not. That is why this is a
    // FlutterFragmentActivity: it extends FragmentActivity -> ComponentActivity
    // and exposes getInitialRoute and configureFlutterEngine. It has no
    // getFlutterShellArgs, see createFlutterFragment below.
    //
    // Android 10 renders with Skia, not Impeller.
    //
    // Play Console vitals, v6.1.0+47: SIGSEGV inside the GPU vendor drivers --
    // libIMGegl.so IMGeglMakeCurrent (4 users), libGLESv2_mtk.so,
    // libGLESv2_POWERVR_ROGUE.so, plus an "Unresponsive GPU" ANR. The largest
    // of those was 100% Android 10 (SDK 29) across four different budget
    // handsets: positivo S518, Infinix X680B, Lenovo 8505F, Redmi angelica.
    //
    // SDK 29 is not an arbitrary line. It is exactly
    // kMinimumAndroidApiLevelForImpeller in the engine
    // (shell/platform/android/flutter_main.cc), the floor at which Flutter
    // starts handing devices to Impeller at all. One API level lower and these
    // same phones would get kSkiaOpenGLES and never see this crash. They are
    // sitting on the boundary, running the least-exercised renderer on the
    // oldest drivers.
    //
    // This costs no Vulkan. Impeller's autoselect already tries Vulkan first
    // and already rejects Huawei, MediaTek below vendor SDK 32, known-bad
    // SOCs, and anything that fails a real context validation
    // (android_context_dynamic_impeller.cc). These devices had ALREADY failed
    // that and fallen through to Impeller's OpenGL ES path -- which is why the
    // crashes are in GLES drivers. So the phones moved to Skia here are
    // precisely the ones that were never getting Vulkan in the first place.
    // Every device that can run Vulkan keeps Impeller and keeps Vulkan.
    //
    // Done through engine flags rather than the manifest because the manifest
    // meta-data is static and would disable Impeller for everyone.
    // EnableImpeller is explicitly "settable via the command line and
    // manifest" and allowedInRelease=true (FlutterEngineFlags.java).
    //
    // How the flag gets in: FlutterFragmentActivity has no getFlutterShellArgs()
    // hook (only FlutterActivity does), and intent extras are ignored in release
    // builds (release FlutterEngineFlagsProviderImpl returns an empty list). The
    // FlutterFragment it creates reads its engine flags from the fragment
    // arguments' "initialization_args" string array
    // (FlutterFragment.ARG_FLUTTER_INITIALIZATION_ARGS, getFlutterEngineFlags),
    // so we append the flag there before the fragment is attached. A fragment
    // restored after process death keeps its arguments, flag included.
    //
    // Note: the ImpellerBackend manifest key is NOT an alternative here. Its
    // handling in flutter_main.cc sits inside `#ifndef FLUTTER_RELEASE`, so it
    // does nothing in a production build despite what its javadoc implies.
    override fun createFlutterFragment(): FlutterFragment {
        val fragment = super.createFlutterFragment()
        if (Build.VERSION.SDK_INT == Build.VERSION_CODES.Q) {
            val bundle = fragment.arguments ?: Bundle().also { fragment.arguments = it }
            val existing = bundle.getStringArray(INITIALIZATION_ARGS) ?: emptyArray()
            bundle.putStringArray(INITIALIZATION_ARGS, existing + DISABLE_IMPELLER)
        }
        return fragment
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        // Before super.onCreate(): it swaps LaunchTheme for NormalTheme.
        activityCreatedInProcess = true
        val splashScreen = installSplashScreen()
        enableEdgeToEdge()
        installBackToBackground()
        super.onCreate(savedInstanceState)
        installNativeSplash(splashScreen)

        val controller = WindowInsetsControllerCompat(window, window.decorView)
        controller.hide(WindowInsetsCompat.Type.statusBars())
        controller.systemBarsBehavior =
            WindowInsetsControllerCompat.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE

        createNotificationChannel()
    }

    // BACK on Home sends the app to the background instead of finishing the
    // activity (most games do this).
    //
    // Why: with HCPP on (EnableHcpp in the manifest, for gameplay banner FPS),
    // tearing the activity down crashed the process on the Galaxy A24 in 5 of
    // 6 BACK exits (2026-12-05): SIGSEGV in libflutter.so from
    // ASurfaceTransaction_setOnComplete -> onTransactionCompleted, followed by
    // Samsung's "app keeps stopping" dialog. 0 of 6 with HCPP off. Not
    // finishing on BACK skips that teardown entirely, and the next launch is a
    // hot start.
    //
    // How: this callback is registered BEFORE super.onCreate(), so it sits
    // below FlutterFragment's own back callback (the dispatcher runs the most
    // recently added enabled callback first). While Flutter has a route to
    // pop, its callback is enabled and handles BACK. At the root, Flutter
    // disables it and re-dispatches (FlutterFragment.popSystemNavigator), and
    // the press falls through to here.
    private fun installBackToBackground() {
        onBackPressedDispatcher.addCallback(
            object : androidx.activity.OnBackPressedCallback(true) {
                override fun handleOnBackPressed() {
                    if (!moveTaskToBack(true)) {
                        // Not the task root (shouldn't happen): normal back.
                        isEnabled = false
                        onBackPressedDispatcher.onBackPressed()
                        isEnabled = true
                    }
                }
            },
        )
    }

    // NEVER let the launch Intent choose Flutter's initial route.
    //
    // FlutterActivity.getInitialRoute() reads the String extra literally named
    // "route" (FlutterActivityLaunchConfigs.EXTRA_INITIAL_ROUTE) and hands it
    // to Dart as PlatformDispatcher.defaultRouteName. FCM, meanwhile, copies
    // EVERY key of a push's data payload onto the launch Intent as a String
    // extra — and every push this app sends carries ["route"] = "home" /
    // "game" / "daily_challenge" as its deep-link discriminator.
    //
    // So tapping ANY notification launched the app with defaultRouteName set
    // to a bare word like "home". go_router treats a non-"/" platform default
    // as the initial location, "home" matches no route (it isn't even a valid
    // path — no leading slash), and the router settles on nothing: no screen
    // mounts, LoadingScreen.initState never runs, so the
    // FlutterNativeSplash.remove() that lives there never fires and the native
    // launch image — a flat #0F380F green — stays on screen forever. The app
    // was fully alive behind it (services initialising, logs flowing); it just
    // had no route to draw. Launching from the icon carries no extras and so
    // was never affected.
    //
    // Returning null makes the delegate fall back to "/", which is what
    // go_router's own initialLocation is keyed to. The notification's
    // deep-link target is unaffected: it is read from the FCM message data in
    // NotificationService, not from the Intent, and is applied after the app
    // has reached home (see markAppReady).
    override fun getInitialRoute(): String? = null

    // Deep link straight to THIS app's system notification settings.
    // Needed by the in-app permission primer: once POST_NOTIFICATIONS has
    // been permanently denied, Android never re-shows the OS prompt — the
    // settings page is the only way a user can turn notifications back on.
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        splashEngine = flutterEngine
        splashChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            SPLASH_CHANNEL
        ).also { channel ->
            channel.setMethodCallHandler { call, result ->
                if (call.method == "ready") {
                    if (!splashDartReady) {
                        splashDartReady = true
                        splashLanding = runCatching { call.argument<List<Number>>("board") }
                            .getOrNull()
                            ?.takeIf { it.size == 4 }
                            ?.let { b -> FloatArray(4) { b[it].toFloat() } }
                        Log.i(SPLASH_TAG, "Dart ready after ${SystemClock.uptimeMillis() - splashStartedAt} ms")
                    }
                    // true = the splash has already started leaving (the
                    // timeout beat Dart): no exit message will follow.
                    result.success(splashExitStarted)
                } else if (call.method == "firstScreenLeft") {
                    // The logo the mark was going to land on is gone.
                    splashLanding = null
                    splashLogoGone = true
                    result.success(null)
                } else if (call.method == "isWarmStart") {
                    result.success(warmStart)
                } else {
                    result.notImplemented()
                }
            }
        }

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "snake_classic/notification_settings"
        ).setMethodCallHandler { call, result ->
            if (call.method == "open") {
                val intent = Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS).apply {
                    putExtra(Settings.EXTRA_APP_PACKAGE, packageName)
                    addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                }
                startActivity(intent)
                result.success(true)
            } else {
                result.notImplemented()
            }
        }

        // 60 Hz by default (owner, 2026-11-19): the game is built and tuned
        // for 60, and a higher rate is the player's opt-in in Settings.
        // Leaving the choice to the system ran it at 90 Hz on Samsung's
        // default "adaptive" setting, and Surface.setFrameRate(60) hints
        // (the refresh_rate plugin's matchContent) did not move it. Picking
        // the 60 Hz display mode for the window does. DisplayCubit calls
        // this on every apply(), including resume, because Android drops
        // window display preferences when the app is backgrounded.
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "snake_classic/display"
        ).setMethodCallHandler { call, result ->
            if (call.method == "cap60") {
                val cap = call.arguments as? Boolean ?: true
                // Remembered natively so onResume re-applies it before any
                // Dart runs; 60 Hz is the default for a fresh install.
                getSharedPreferences(DISPLAY_PREFS, MODE_PRIVATE).edit()
                    .putBoolean(KEY_CAP60, cap).apply()
                result.success(applyCap60(cap))
            } else {
                result.notImplemented()
            }
        }
    }

    // ---------------------------------------------------------------------
    // Native launch splash
    //
    // The splash (LaunchTheme, androidx core-splashscreen) stays on screen
    // until BOTH:
    //   1. Dart has called snake_classic/splash "ready" (NativeSplash.ready(),
    //      sent after the end of the frame that first draws a real screen),
    //   2. the engine reports it is displaying Flutter UI (first frame
    //      rasterised into the surface),
    // or until SPLASH_TIMEOUT_MS has passed, so a Dart path that never calls
    // ready can't freeze the launch. Without (1), the splash could leave on
    // Flutter's first frame, whatever that frame is; without (2) the
    // SurfaceView could be uncovered before it holds a buffer, which shows as
    // a black frame. Behind the splash, the window and the FlutterView
    // backgrounds are splash green too, so no gap can flash white or black.
    //
    // The keep-on-screen condition is polled on every pre-draw (a cancelled
    // draw schedules the next traversal), so flags flipping is enough.
    //
    // The exit (playSplashExit) lands the splash mark on the LoadingScreen
    // logo: Dart sends that logo's board rect with `ready`, the mark flies
    // and shrinks onto it while the green fades, and the LoadingScreen fades
    // its own logo in underneath (it hides it until then). Dart is told when
    // the exit starts ("exit": delay + duration) and when the splash is gone
    // ("gone"); LoadingScreen holds its startup work until "gone", because
    // this animation runs on the main thread, which Flutter's UI thread
    // shares, and that work used to stall it for 150-260 ms at a time.
    // ---------------------------------------------------------------------
    // The process was already alive when this activity was created (Android's
    // "warm start"): an earlier activity ran in it, or something else, such
    // as a push, started it a while ago.
    private val warmStart: Boolean =
        activityCreatedInProcess ||
            SystemClock.elapsedRealtime() - android.os.Process.getStartElapsedRealtime() > 10_000

    private var splashEngine: FlutterEngine? = null
    private var splashChannel: MethodChannel? = null
    /** LoadingScreen logo board (left, top, width, height), logical px in FlutterView coordinates. */
    private var splashLanding: FloatArray? = null

    // Dart left the LoadingScreen, so the mark has nothing to land on: it
    // fades out in place, or at once where it is if it was already flying.
    private var splashLogoGone = false
    private var splashExitStarted = false
    private var splashExitAnimator: ValueAnimator? = null
    private var splashDartReady = false
    private var splashTimedOut = false
    private var splashStartedAt = 0L
    private val splashHandler = Handler(Looper.getMainLooper())
    private val splashTimeout = Runnable {
        if (!splashMayLeave()) {
            Log.w(SPLASH_TAG, "released by the ${SPLASH_TIMEOUT_MS} ms timeout " +
                "(dartReady=$splashDartReady, flutterUi=${flutterUiDisplayed()})")
        }
        splashTimedOut = true
    }

    private fun installNativeSplash(splashScreen: SplashScreen) {
        splashStartedAt = SystemClock.uptimeMillis()
        splashScreen.setKeepOnScreenCondition { !splashMayLeave() }
        splashScreen.setOnExitAnimationListener { provider -> playSplashExit(provider) }
        splashHandler.postDelayed(splashTimeout, SPLASH_TIMEOUT_MS)
    }

    private fun flutterUiDisplayed(): Boolean =
        splashEngine?.renderer?.isDisplayingFlutterUi == true

    private fun splashMayLeave(): Boolean =
        splashTimedOut || (splashDartReady && flutterUiDisplayed())

    /**
     * Lets the snake finish drawing (Android 12+ only, at most the entrance
     * length), then hands over to the LoadingScreen: the mark flies onto the
     * LoadingScreen logo while the green fades (or, without a landing spot,
     * fades out in place, faster than the green).
     */
    private fun playSplashExit(provider: SplashScreenViewProvider) {
        splashHandler.removeCallbacks(splashTimeout)
        splashExitStarted = true
        // iconAnimationStartMillis is wall-clock (Instant.toEpochMilli() of
        // the platform's SplashScreenView.iconAnimationStart), NOT uptime.
        // Comparing it with SystemClock.uptimeMillis() always came out
        // ~50 years ahead, so every exit waited the full 760 ms entrance
        // again on top of the launch.
        val remaining = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S &&
            provider.iconAnimationStartMillis > 0L
        ) {
            (provider.iconAnimationStartMillis + provider.iconAnimationDurationMillis -
                System.currentTimeMillis()).coerceIn(0L, SPLASH_ENTRANCE_MS)
        } else {
            0L
        }
        val icon = runCatching { provider.iconView }.getOrNull()
        val landing = icon?.let { landingFor(it) }
        val duration = if (landing != null) SPLASH_LAND_MS else SPLASH_EXIT_MS
        Log.i(SPLASH_TAG, "exit after ${SystemClock.uptimeMillis() - splashStartedAt} ms" +
            " (+${remaining} ms to finish the entrance, " +
            (landing?.let { "landing dx=${it.dx.toInt()} dy=${it.dy.toInt()} scale=${"%.2f".format(it.scale)}" }
                ?: "in place") + ")")
        if (splashDartReady) {
            runCatching {
                splashChannel?.invokeMethod("exit", mapOf(
                    "delayMs" to remaining,
                    "durationMs" to duration,
                    "landing" to (landing != null),
                ))
            }
        }
        // The icon fades on its own as well as with the splash view. On
        // Android 12+ an animated icon is drawn into a SurfaceView inside
        // the SplashScreenView, and a parent's alpha never reaches a
        // SurfaceView's surface: with only the parent fading, the snake
        // stayed fully opaque over the first Flutter frame (a double logo)
        // and then vanished in one frame when the view was removed.
        // On the A24 / Tab A9+ (Android 16) iconView IS the SurfaceView; if
        // a platform nests it inside a container instead, fade it as well.
        val nested = icon?.let { surfaceViewsIn(it) }?.filter { it !== icon }.orEmpty()
        val standard = PathInterpolatorCompat.create(0.4f, 0f, 0.2f, 1f)
        // Emphasized decelerate: most of the flight happens early, so the
        // mark is all but in place before the crossfade with the
        // LoadingScreen logo starts.
        val flight = PathInterpolatorCompat.create(0.05f, 0.7f, 0.1f, 1f)
        val view = provider.view
        var goneAt = -1f
        // One animator drives every property, so the flight, both fades and
        // the removal share one clock.
        splashExitAnimator = ValueAnimator.ofFloat(0f, 1f).apply {
            this.duration = duration
            startDelay = remaining
            interpolator = LinearInterpolator()
            addUpdateListener { animator ->
                val t = animator.animatedValue as Float
                val iconAlpha: Float
                val scale: Float
                if (landing != null) {
                    // Flies in the first 60%, then sits exactly on the
                    // LoadingScreen logo, which fades in from 50 to 80%
                    // (NativeSplashExit.logoFadeIn) while the mark fades out
                    // from 60%: the crossfade only starts once both are
                    // in the same place, and never dips.
                    val m = flight.getInterpolation(segment(t, 0f, 0.6f))
                    icon?.translationX = landing.dx * m
                    icon?.translationY = landing.dy * m
                    scale = 1f + (landing.scale - 1f) * m
                    iconAlpha = 1f - standard.getInterpolation(segment(t, 0.6f, 1f))
                    view.alpha = 1f - standard.getInterpolation(segment(t, 0f, 0.5f))
                } else {
                    scale = 1f + (SPLASH_EXIT_SCALE - 1f) * standard.getInterpolation(t)
                    iconAlpha = 1f - standard.getInterpolation(segment(t, 0f, 0.6f))
                    view.alpha = 1f - standard.getInterpolation(t)
                }
                if (landing != null && splashLogoGone && goneAt < 0f) goneAt = t
                val alpha = if (goneAt < 0f) iconAlpha
                    else minOf(iconAlpha, 1f - segment(t, goneAt, goneAt + 0.25f))
                icon?.scaleX = scale
                icon?.scaleY = scale
                icon?.alpha = alpha
                nested.forEach { it.alpha = alpha }
            }
            addListener(object : AnimatorListenerAdapter() {
                private var done = false
                override fun onAnimationEnd(animation: Animator) {
                    if (done) return
                    done = true
                    splashExitAnimator = null
                    provider.remove()
                    if (splashDartReady && splashEngine != null) {
                        runCatching { splashChannel?.invokeMethod("gone", null) }
                    }
                }
            })
            start()
        }
    }

    private class SplashLanding(val dx: Float, val dy: Float, val scale: Float)

    /**
     * Where the splash mark has to go to sit exactly on the LoadingScreen
     * logo, or null to fade out in place: no rect from Dart, or an icon that
     * is not a SurfaceView. A plain View icon (Android 7-11) inherits the
     * splash view's alpha, so it can't outlive the green fade.
     */
    private fun landingFor(icon: View): SplashLanding? {
        val board = splashLanding ?: return null
        if (icon !is SurfaceView || icon.width <= 0 || icon.height <= 0) return null
        val flutter = findFlutterView(window.decorView) ?: return null
        val density = resources.displayMetrics.density
        val f = IntArray(2).also { flutter.getLocationOnScreen(it) }
        val i = IntArray(2).also { icon.getLocationOnScreen(it) }
        val targetX = f[0] + (board[0] + board[2] / 2f) * density
        val targetY = f[1] + (board[1] + board[3] / 2f) * density
        val scale = board[2] * density / (icon.width * SPLASH_BOARD_FRACTION)
        if (scale !in 0.3f..3f) return null
        return SplashLanding(
            dx = targetX - (i[0] + icon.width / 2f),
            dy = targetY - (i[1] + icon.height / 2f),
            scale = scale,
        )
    }

    private fun segment(t: Float, from: Float, to: Float): Float =
        ((t - from) / (to - from)).coerceIn(0f, 1f)

    private fun surfaceViewsIn(view: View): List<SurfaceView> {
        if (view is SurfaceView) return listOf(view)
        if (view !is ViewGroup) return emptyList()
        return (0 until view.childCount).flatMap { surfaceViewsIn(view.getChildAt(it)) }
    }

    // Splash green behind Flutter's surface too. Not on the SurfaceView
    // itself: a SurfaceView background is drawn OVER its content.
    override fun onStart() {
        super.onStart()
        findFlutterView(window.decorView)
            ?.setBackgroundColor(ContextCompat.getColor(this, R.color.splash_background))
    }

    private fun findFlutterView(view: View): FlutterView? {
        if (view is FlutterView) return view
        if (view is ViewGroup) {
            for (i in 0 until view.childCount) {
                findFlutterView(view.getChildAt(i))?.let { return it }
            }
        }
        return null
    }

    override fun onDestroy() {
        splashHandler.removeCallbacks(splashTimeout)
        // Ends it at once: the end listener removes the splash view.
        splashExitAnimator?.end()
        splashEngine = null
        splashChannel = null
        endProcessBeforeEngineTeardown()
        super.onDestroy()
    }

    /**
     * The game was swiped out of recent apps: end the process here instead of
     * letting super.onDestroy() take the Flutter engine apart. That teardown
     * aborts inside the Mali graphics driver ("pthread_mutex_lock called on a
     * destroyed mutex"), which Play counts as a crash and Samsung shows as
     * "keeps stopping". Dart stops at this very point either way.
     *
     * Fixed in Flutter by flutter/flutter#196902 (commit 9424ac4a). REMOVE
     * this once the app is built with a stable release that contains it.
     *
     * Not when Android only rebuilds the activity (rotation, low memory): the
     * player is coming back then.
     */
    private fun endProcessBeforeEngineTeardown() {
        if (!isFinishing || isChangingConfigurations) return
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.UPSIDE_DOWN_CAKE) return
        // The database writes on its own thread: let a save that is already
        // under way finish. Nothing is on screen any more.
        SystemClock.sleep(TEARDOWN_GRACE_MS)
        Process.killProcess(Process.myPid())
    }

    // Android drops the window's display preference while backgrounded, and
    // the Dart side may not run before the first frames, so the 60 Hz
    // default is asserted here on every resume.
    override fun onResume() {
        super.onResume()
        applyCap60(getSharedPreferences(DISPLAY_PREFS, MODE_PRIVATE).getBoolean(KEY_CAP60, true))
    }

    /** Returns the refresh rate of the mode now preferred (0 = system's choice). */
    private fun applyCap60(cap: Boolean): Double {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.M) return 0.0
        val display = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            display
        } else {
            @Suppress("DEPRECATION")
            windowManager.defaultDisplay
        } ?: return 0.0
        val params = window.attributes
        if (!cap) {
            params.preferredDisplayModeId = 0
            params.preferredRefreshRate = 0f
            window.attributes = params
            android.util.Log.i("SnakeDisplay", "cap60: released")
            return 0.0
        }
        val current = display.mode
        val sixty = display.supportedModes
            .filter {
                it.physicalWidth == current.physicalWidth &&
                    it.physicalHeight == current.physicalHeight &&
                    it.refreshRate in 59.0f..61.0f
            }
            .firstOrNull()
        // Some builds (Samsung One UI on the A24) list only the active mode
        // to apps, so a mode id isn't always available. preferredRefreshRate
        // asks for 60 without needing the list; set both when we can.
        params.preferredRefreshRate = 60f
        if (sixty == null) {
            window.attributes = params
            android.util.Log.i("SnakeDisplay", "cap60: preferredRefreshRate=60 (modes seen: " +
                display.supportedModes.joinToString { "${it.modeId}:${it.refreshRate}" } + ")")
            return 60.0
        }
        params.preferredDisplayModeId = sixty.modeId
        window.attributes = params
        android.util.Log.i("SnakeDisplay", "cap60: preferring mode ${sixty.modeId} (${sixty.refreshRate} Hz)")
        return sixty.refreshRate.toDouble()
    }

    // https://github.com/firebase/flutterfire/issues/1327#issuecomment-623399564
    // Create the high-importance notification channel NATIVELY, on every
    // launch, before any Dart code runs. The Dart side
    // (NotificationService._initializeLocalNotifications) also creates this
    // channel — but only once the user reaches the home screen and init
    // completes. Until then a fresh install (or cleared-data / new device)
    // has NO channel, and an FCM push that targets
    // "snake_classic_notifications" on Android 8+ is silently dropped or
    // demoted by the system. Creating it here guarantees the channel exists
    // from the first millisecond of app life. createNotificationChannel is
    // idempotent (same id → no-op), so the later Dart creation is harmless.
    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channelId = getString(R.string.default_notification_channel_id)
            val name = getString(R.string.default_notification_channel_name)
            val descriptionText = getString(R.string.default_notification_channel_desc)
            val importance = NotificationManager.IMPORTANCE_HIGH
            val channel = NotificationChannel(channelId, name, importance).apply {
                description = descriptionText
                enableVibration(true)
            }
            val notificationManager: NotificationManager =
                getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            notificationManager.createNotificationChannel(channel)
        }
    }

    private companion object {
        private const val TEARDOWN_GRACE_MS = 200L
        private var activityCreatedInProcess = false

        // FlutterFragment.ARG_FLUTTER_INITIALIZATION_ARGS (protected in Java).
        const val INITIALIZATION_ARGS = "initialization_args"
        // FlutterShellArgs.ARG_DISABLE_IMPELLER.
        const val DISABLE_IMPELLER = "--enable-impeller=false"
        const val DISPLAY_PREFS = "snake_display"
        const val KEY_CAP60 = "cap60"

        const val SPLASH_CHANNEL = "snake_classic/splash"
        const val SPLASH_TAG = "SnakeSplash"
        // Never hold the launch longer than this, whatever Dart does.
        const val SPLASH_TIMEOUT_MS = 5_000L
        // windowSplashScreenAnimationDuration in values/styles.xml.
        const val SPLASH_ENTRANCE_MS = 760L
        // In-place exit (no landing spot): fade + slight growth.
        const val SPLASH_EXIT_MS = 280L
        const val SPLASH_EXIT_SCALE = 1.08f
        // Landing exit: the mark flies onto the LoadingScreen logo.
        // lib/services/native_splash.dart mirrors the crossfade window.
        const val SPLASH_LAND_MS = 420L
        // The 7x7 board's share of the icon view: 7 cells at an 18 dp pitch
        // (126 dp, tools/gen_native_splash.py). The system draws the 288 dp
        // icon masked to its 192 dp circle, and iconView is that circle
        // (540 px = 192 dp on the A24, measured).
        const val SPLASH_BOARD_FRACTION = 126f / 192f
    }
}
