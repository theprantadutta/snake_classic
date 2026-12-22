import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// How the native splash leaves (Android): when its exit starts, how long it
/// runs, and whether its mark lands on the first screen's logo.
@immutable
class NativeSplashExit {
  const NativeSplashExit({
    required this.delay,
    required this.duration,
    required this.landing,
  });

  /// Until the exit starts (the rest of the splash's entrance animation).
  final Duration delay;

  /// The exit itself.
  final Duration duration;

  /// True when the splash mark flies onto the logo rect passed to
  /// [NativeSplash.ready]; false when it fades out in place.
  final bool landing;

  /// The part of the exit, as fractions of [duration], in which the first
  /// screen should fade its logo in. MainActivity's landing exit flies the
  /// splash mark onto the logo in the first 60% and fades it out from 60 to
  /// 100%, so the logo is mostly in before the mark starts to go and the
  /// crossfade never dips.
  (double, double) get logoFadeIn => landing ? (0.50, 0.80) : (0.30, 1.0);
}

/// Hands the launch over from the native splash to Flutter.
///
/// The native splash (Android: `MainActivity`, androidx core-splashscreen;
/// iOS: `NativeSplashOverlay` in `AppDelegate.swift`) stays on screen until
/// [ready] is called, or until its own 5 s safety timeout. Call [ready] from
/// the first real screen's `initState`: it waits for the end of the frame
/// that draws that screen, then tells the platform, so the splash never
/// uncovers an empty or black frame.
///
/// On Android the exit then runs on the main thread, which Flutter's UI
/// thread shares, so heavy Dart work during it shows as stalls in the
/// animation. The first screen waits for [gone] before starting such work.
///
/// Safe to call any number of times and from anywhere: only the first call
/// does anything, and a platform without the channel (web, desktop, widget
/// tests) is ignored.
abstract final class NativeSplash {
  static const MethodChannel _channel = MethodChannel('snake_classic/splash');

  /// If the native side goes quiet after `ready` (it never should), stop
  /// waiting after this: the longest real hand-over is the 760 ms entrance
  /// plus the 420 ms exit.
  static const Duration _quietTimeout = Duration(milliseconds: 2500);

  static bool _sent = false;
  static final Completer<NativeSplashExit?> _exit = Completer();
  static final Completer<void> _gone = Completer();

  /// Whether a native splash may still be covering the app and will hand
  /// over to the first screen (Android only; iOS draws its overlay on the
  /// render server, so nothing there needs to wait or hide).
  static bool get handoverPending =>
      !kIsWeb &&
      defaultTargetPlatform == TargetPlatform.android &&
      !_gone.isCompleted;

  static NativeSplashExit? _exitTiming;
  static final Stopwatch _sinceExit = Stopwatch();

  /// Whether [exit] has completed.
  static bool get exitStarted => _exit.isCompleted;

  /// What [exit] completed with; null before that, or when there was nothing
  /// to follow.
  static NativeSplashExit? get exitTiming => _exitTiming;

  /// Time since the exit started, so a screen mounted halfway through it can
  /// join at the right point.
  static Duration get sinceExit => _sinceExit.elapsed;

  /// Completes when the exit starts, with its timing, or with null when no
  /// exit is coming that the first screen could follow (the splash is
  /// already gone, or there is no native splash).
  static Future<NativeSplashExit?> get exit => _exit.future;

  /// Completes once the native splash is off screen (or can't be waited for).
  static Future<void> get gone => _gone.future;

  /// Whether Android kept the process alive and only the activity is new (a
  /// "warm start"). False on a cold start, on iOS, and when nobody answers.
  static Future<bool> isWarmStart() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return false;
    try {
      return await _channel
              .invokeMethod<bool>('isWarmStart')
              .timeout(const Duration(milliseconds: 300)) ??
          false;
    } catch (_) {
      return false;
    }
  }

  /// [landingBoard], read after the frame has drawn, gives the 7x7 board of
  /// the first screen's logo in global logical pixels; the splash mark flies
  /// onto it. Null (or no callback) makes the mark fade out in place.
  static Future<void> ready({Rect? Function()? landingBoard}) async {
    if (_sent) return;
    _sent = true;
    if (kIsWeb) {
      _finish();
      return;
    }
    try {
      await WidgetsBinding.instance.endOfFrame;
      final android = defaultTargetPlatform == TargetPlatform.android;
      if (android) _channel.setMethodCallHandler(_onNativeCall);
      final board = landingBoard?.call();
      final alreadyLeaving = await _channel.invokeMethod<bool>(
        'ready',
        board == null
            ? null
            : {
                'board': [board.left, board.top, board.width, board.height],
              },
      );
      if (!android || alreadyLeaving == true) {
        _finish();
      } else {
        Timer(_quietTimeout, _finish);
      }
    } on MissingPluginException {
      // No native splash on this platform.
      _finish();
    } on PlatformException {
      // The native side times itself out; nothing to do here.
      _finish();
    }
  }

  /// The first screen is being replaced. If the splash mark has not landed on
  /// its logo yet, it fades out instead of hovering over the next screen.
  static void firstScreenLeft() {
    if (!handoverPending) return;
    unawaited(
      _channel.invokeMethod<void>('firstScreenLeft').catchError((Object _) {}),
    );
  }

  static Future<void> _onNativeCall(MethodCall call) async {
    switch (call.method) {
      case 'exit':
        final args = (call.arguments as Map?) ?? const {};
        if (!_exit.isCompleted) {
          _sinceExit.start();
          _exit.complete(_exitTiming = NativeSplashExit(
            delay: Duration(milliseconds: (args['delayMs'] as num?)?.toInt() ?? 0),
            duration: Duration(milliseconds: (args['durationMs'] as num?)?.toInt() ?? 0),
            landing: args['landing'] == true,
          ));
        }
      case 'gone':
        _finish();
    }
  }

  static void _finish() {
    if (!_exit.isCompleted) _exit.complete(null);
    if (!_gone.isCompleted) _gone.complete();
  }
}
