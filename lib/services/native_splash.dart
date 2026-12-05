import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Hands the launch over from the native splash to Flutter.
///
/// The native splash (Android: `MainActivity`, androidx core-splashscreen;
/// iOS: `NativeSplashOverlay` in `AppDelegate.swift`) stays on screen until
/// [ready] is called, or until its own 5 s safety timeout. Call [ready] from
/// the first real screen's `initState`: it waits for the end of the frame
/// that draws that screen, then tells the platform, so the splash never
/// uncovers an empty or black frame.
///
/// Safe to call any number of times and from anywhere: only the first call
/// does anything, and a platform without the channel (web, desktop, widget
/// tests) is ignored.
abstract final class NativeSplash {
  static const MethodChannel _channel = MethodChannel('snake_classic/splash');

  static bool _sent = false;

  static Future<void> ready() async {
    if (_sent) return;
    _sent = true;
    if (kIsWeb) return;
    try {
      await WidgetsBinding.instance.endOfFrame;
      await _channel.invokeMethod<void>('ready');
    } on MissingPluginException {
      // No native splash on this platform.
    } on PlatformException {
      // The native side times itself out; nothing to do here.
    }
  }
}
