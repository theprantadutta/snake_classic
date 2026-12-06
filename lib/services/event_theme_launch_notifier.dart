import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/models/sleighther_window.dart';
import 'package:snake_classic/presentation/bloc/premium/premium_state.dart';
import 'package:snake_classic/services/notification_service.dart';
import 'package:snake_classic/utils/logger.dart';

/// The plugin side the notifier drives (NotificationService in the app, a
/// fake in tests).
abstract class EventThemeLaunchScheduler {
  /// Special-events category on, OS permission granted. Never prompts.
  Future<bool> canNotify();
  Future<bool> schedule({required DateTime fireAt, required DateTime lastFreeDay});
  Future<void> cancel();
}

class _NotificationServiceScheduler implements EventThemeLaunchScheduler {
  const _NotificationServiceScheduler();

  @override
  Future<bool> canNotify() => NotificationService().canNotifySpecialEvent();

  @override
  Future<bool> schedule({
    required DateTime fireAt,
    required DateTime lastFreeDay,
  }) =>
      NotificationService()
          .scheduleEventThemeLaunch(fireAt: fireAt, lastFreeDay: lastFreeDay);

  @override
  Future<void> cancel() => NotificationService().cancelEventThemeLaunch();
}

/// The one local notification that announces Sleighther on its first day,
/// at [fireHour]:00 local time.
///
/// Rules (owner, 2026-12-06):
/// - LOCAL, never a server push: only builds with the theme can show it.
/// - Fires once per install ([doneKey], SharedPreferences, device-only).
/// - Follows the effective window, so a server-moved start moves it, and a
///   theme turned off, a start already passed or a window already over
///   schedules nothing.
/// - Respects the special-events toggle and the OS permission; never asks.
/// - Never shows over a player who is in the app: it is only kept scheduled
///   while the app is in the BACKGROUND. [onBackground] (app paused)
///   schedules it; [onForeground] (cold start, resume) cancels it, or, when
///   its time has already passed while the app was away, records it as
///   shown.
class EventThemeLaunchNotifier {
  EventThemeLaunchNotifier({
    EventThemeLaunchScheduler? scheduler,
    Future<SharedPreferences> Function()? prefs,
    DateTime Function()? clock,
    SleightherWindow Function()? window,
  })  : _scheduler = scheduler ?? const _NotificationServiceScheduler(),
        _prefs = prefs ?? SharedPreferences.getInstance,
        _clock = clock ?? DateTime.now,
        _window = window ?? (() => PremiumContent.sleightherWindow);

  static EventThemeLaunchNotifier instance = EventThemeLaunchNotifier();

  final EventThemeLaunchScheduler _scheduler;
  final Future<SharedPreferences> Function() _prefs;
  final DateTime Function() _clock;
  final SleightherWindow Function() _window;

  /// Local hour the notification fires on the first day.
  static const int fireHour = 18;

  /// Epoch ms of the pending notification's fire time, while one is
  /// scheduled.
  @visibleForTesting
  static const String scheduledKey = 'event_theme_launch_at_v1';

  /// Set once the notification has fired (or was tapped): never again.
  @visibleForTesting
  static const String doneKey = 'event_theme_launch_done_v1';

  /// When the launch notification fires for [w]: 18:00 local on its first
  /// day.
  static DateTime fireTimeFor(SleightherWindow w) =>
      DateTime(w.start.year, w.start.month, w.start.day, fireHour);

  /// Whether a notification should be scheduled at [now] for [w]: the
  /// theme is on, its fire time is still ahead and inside the window.
  static bool shouldSchedule(SleightherWindow w, DateTime now) {
    if (!w.enabled) return false;
    final fireAt = fireTimeFor(w);
    return now.isBefore(fireAt) && fireAt.isBefore(w.endExclusive);
  }

  Future<void>? _busy;

  /// The app came to the front (cold start after the plugin is up, or a
  /// resume). Never throws.
  Future<void> onForeground() => _serial(_foreground);

  /// The app went to the background. Never throws.
  Future<void> onBackground() => _serial(_background);

  Future<void> _serial(Future<void> Function() step) {
    final previous = _busy ?? Future<void>.value();
    final next = previous.then((_) => step()).catchError((Object e) {
      AppLogger.warning('Event theme launch notifier: $e');
    });
    _busy = next;
    return next;
  }

  Future<void> _foreground() async {
    final prefs = await _prefs();
    final at = prefs.getInt(scheduledKey);
    if (at == null) return;
    await prefs.remove(scheduledKey);
    if (!_clock().isBefore(DateTime.fromMillisecondsSinceEpoch(at))) {
      // Its time came while the app was away: it was shown.
      await prefs.setBool(doneKey, true);
      return;
    }
    // Still ahead: never let it fire over a player in the app. The next
    // trip to the background schedules it again.
    await _scheduler.cancel();
  }

  Future<void> _background() async {
    final prefs = await _prefs();
    if (prefs.getBool(doneKey) ?? false) return;
    final w = _window();
    final now = _clock();
    if (!shouldSchedule(w, now)) {
      if (prefs.getInt(scheduledKey) != null) {
        await prefs.remove(scheduledKey);
        await _scheduler.cancel();
      }
      return;
    }
    if (!await _scheduler.canNotify()) return;
    final fireAt = fireTimeFor(w);
    if (await _scheduler.schedule(fireAt: fireAt, lastFreeDay: w.lastDay)) {
      await prefs.setInt(scheduledKey, fireAt.millisecondsSinceEpoch);
    }
  }
}
