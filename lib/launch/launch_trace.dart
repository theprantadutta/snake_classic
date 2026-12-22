import 'package:flutter/foundation.dart';

/// Prints how long each launch step took, in debug and profile builds only:
/// `adb logcat -s flutter | grep LAUNCH`.
abstract final class LaunchTrace {
  static final Stopwatch _clock = Stopwatch();
  static int _last = 0;

  static void start() {
    if (!kReleaseMode) _clock.start();
  }

  /// [step] just finished.
  static void mark(String step) {
    if (kReleaseMode) return;
    final now = _clock.elapsedMilliseconds;
    // Not debugPrint: Sentry replaces it outside debug builds and turns the
    // line into a breadcrumb.
    // ignore: avoid_print
    print('LAUNCH +${now - _last} ms (at $now ms) $step');
    _last = now;
  }
}
