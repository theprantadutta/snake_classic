import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:snake_classic/services/connectivity_service.dart';
import 'package:snake_classic/services/telemetry/player_feedback.dart';
import 'package:snake_classic/services/telemetry/telemetry_session_tracker.dart';
import 'package:snake_classic/services/telemetry/telemetry_uploader.dart';
import 'package:snake_classic/utils/logger.dart';

/// Wires the design-metrics telemetry to the app's lifecycle and network.
///
/// Kept out of the widget tree on purpose: an [AppLifecycleListener] owned
/// here sees every foreground/background transition no matter which screen
/// is up, and nothing in the UI has to remember to forward them.
///
///   * start → close the previous process's open session, flush.
///   * `paused` → end the session (it may continue if the app returns within
///     30 minutes), flush, stop the periodic flush.
///   * `inactive` → flush the open session as it stands (throttled), because
///     a swipe-away from Recents kills the process before `paused` comes.
///   * `resumed` → continue or begin a session, restart the periodic flush.
///   * connectivity back → flush.
class TelemetryService {
  TelemetryService({
    required this.tracker,
    required this.uploader,
    this._connectivity,
    this._playerFeedback,
  });

  final TelemetrySessionTracker tracker;
  final TelemetryUploader uploader;
  final ConnectivityService? _connectivity;

  /// Sends messages written while offline; at start and on reconnect.
  final PlayerFeedbackService? _playerFeedback;

  AppLifecycleListener? _lifecycle;
  bool _hadLink = true;
  bool _started = false;

  /// Begin tracking. Call once, after the database is open. Never throws.
  Future<void> start() async {
    if (_started) return;
    _started = true;
    try {
      await tracker.start();
      _lifecycle = AppLifecycleListener(onStateChange: _onLifecycle);
      final connectivity = _connectivity;
      if (connectivity != null) {
        _hadLink = connectivity.hasInternetAccess;
        connectivity.addListener(_onConnectivityChanged);
      }
      uploader.startPeriodic();
      unawaited(uploader.flush());
      unawaited(_playerFeedback?.flush());
    } catch (e) {
      AppLogger.error('Telemetry: start failed', e);
    }
  }

  void _onLifecycle(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        tracker.foregrounded();
        uploader.startPeriodic();
      // `paused` is the one state that means the app actually went away —
      // `inactive` also fires for a pulled-down notification shade and on
      // the way back in (see the same reasoning in main.dart). `detached`
      // follows `paused`, so it is a no-op unless `paused` never came.
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
        if (!tracker.isForeground) return;
        tracker.backgrounded();
        uploader.stopPeriodic();
        unawaited(uploader.flush());
      // `inactive` does not end the session, but it is the last state
      // Android reports when a player opens Recents and swipes the app away:
      // the process is killed before `paused` arrives, so without this the
      // session never left the phone unless the app was opened again.
      // Measured Dec 2026: ~20% of new installs only ever uploaded their
      // launch-time row (0 s, 0 runs), while GA4 showed 92% of installs
      // starting a game. Upload what the session holds now, at most once per
      // [inactiveFlushGap] (a notification shade can bounce this state).
      case AppLifecycleState.inactive:
        if (!tracker.isForeground) return;
        final now = DateTime.now();
        final last = _lastInactiveFlush;
        if (last != null && now.difference(last) < inactiveFlushGap) return;
        _lastInactiveFlush = now;
        unawaited(uploader.flush());
      case AppLifecycleState.hidden:
        break;
    }
  }

  /// Minimum time between two uploads triggered by `inactive`.
  static const Duration inactiveFlushGap = Duration(seconds: 30);
  DateTime? _lastInactiveFlush;

  void _onConnectivityChanged() {
    final hasLink = _connectivity?.hasInternetAccess ?? true;
    if (hasLink && !_hadLink) {
      unawaited(uploader.flush());
      unawaited(_playerFeedback?.flush());
    }
    _hadLink = hasLink;
  }

  void dispose() {
    _lifecycle?.dispose();
    _lifecycle = null;
    _connectivity?.removeListener(_onConnectivityChanged);
    uploader.stopPeriodic();
    tracker.dispose();
  }
}
