import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/models/sleighther_window.dart';
import 'package:snake_classic/services/event_theme_launch_notifier.dart';
import 'package:snake_classic/services/navigation_service.dart';
import 'package:snake_classic/services/tuning/game_tuning.dart';

class _FakeScheduler implements EventThemeLaunchScheduler {
  bool allowed = true;
  final scheduled = <DateTime>[];
  DateTime? lastFreeDay;
  int cancels = 0;

  @override
  Future<bool> canNotify() async => allowed;

  @override
  Future<bool> schedule({
    required DateTime fireAt,
    required DateTime lastFreeDay,
  }) async {
    scheduled.add(fireAt);
    this.lastFreeDay = lastFreeDay;
    return true;
  }

  @override
  Future<void> cancel() async => cancels++;
}

/// Sleighther's launch-day notification: local, 18:00 on the first day of
/// the EFFECTIVE window, once per install, only while the app is in the
/// background, never without permission or with special events off.
void main() {
  late _FakeScheduler scheduler;
  late DateTime now;
  late SleightherWindow window;

  EventThemeLaunchNotifier notifier() => EventThemeLaunchNotifier(
        scheduler: scheduler,
        clock: () => now,
        window: () => window,
      );

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    scheduler = _FakeScheduler();
    now = DateTime(2026, 12, 10, 12);
    window = SleightherWindow.builtIn;
  });

  test('fire time is 18:00 local on the first day', () {
    expect(EventThemeLaunchNotifier.fireTimeFor(SleightherWindow.builtIn),
        DateTime(2026, 12, 15, 18));
    final moved = SleightherWindow.fromTuning(
        GameTuning.fromValues(const {'sleighther_start': 20261220}));
    expect(EventThemeLaunchNotifier.fireTimeFor(moved),
        DateTime(2026, 12, 20, 18));
  });

  test('going to the background before the launch schedules it', () async {
    await notifier().onBackground();
    expect(scheduler.scheduled, [DateTime(2026, 12, 15, 18)]);
    expect(scheduler.lastFreeDay, DateTime(2027, 1, 1));
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt(EventThemeLaunchNotifier.scheduledKey),
        DateTime(2026, 12, 15, 18).millisecondsSinceEpoch);
  });

  test('coming back before it fires cancels it (never over a player in the '
      'app); the next pause schedules it again', () async {
    final n = notifier();
    await n.onBackground();
    await n.onForeground();
    expect(scheduler.cancels, 1);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt(EventThemeLaunchNotifier.scheduledKey), isNull);
    expect(prefs.getBool(EventThemeLaunchNotifier.doneKey), isNull);
    await n.onBackground();
    expect(scheduler.scheduled.length, 2);
  });

  test('coming back after its time records it as shown: never again',
      () async {
    final n = notifier();
    await n.onBackground();
    now = DateTime(2026, 12, 15, 18, 30);
    await n.onForeground();
    expect(scheduler.cancels, 0);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool(EventThemeLaunchNotifier.doneKey), isTrue);

    // Even if the server later moves the start into the future.
    window = SleightherWindow.fromTuning(
        GameTuning.fromValues(const {'sleighther_start': 20261220}));
    await n.onBackground();
    expect(scheduler.scheduled.length, 1);
  });

  test('a moved start reschedules at the new time', () async {
    final n = notifier();
    await n.onBackground();
    await n.onForeground();
    window = SleightherWindow.fromTuning(
        GameTuning.fromValues(const {'sleighther_start': 20261218}));
    await n.onBackground();
    expect(scheduler.scheduled.last, DateTime(2026, 12, 18, 18));
  });

  test('forced off, start passed or window over: nothing scheduled, a '
      'pending one cancelled', () async {
    final n = notifier();
    await n.onBackground();
    expect(scheduler.scheduled.length, 1);

    // Forced off while the app is open again later.
    window = SleightherWindow.fromTuning(
        GameTuning.fromValues(const {'sleighther_enabled': false}));
    await n.onBackground();
    expect(scheduler.scheduled.length, 1);
    expect(scheduler.cancels, 1);

    window = SleightherWindow.builtIn;
    for (final t in [
      DateTime(2026, 12, 15, 18), // its minute has come
      DateTime(2026, 12, 20), // start passed
      DateTime(2027, 1, 3), // window over
    ]) {
      now = t;
      await n.onBackground();
    }
    expect(scheduler.scheduled.length, 1);
  });

  test('no permission or special events off: skipped, no prompt', () async {
    scheduler.allowed = false;
    await notifier().onBackground();
    expect(scheduler.scheduled, isEmpty);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt(EventThemeLaunchNotifier.scheduledKey), isNull);
  });

  test('the tap opens Store -> Themes', () {
    expect(NavigationService.resolveRoutePath('store_themes'), '/store?tab=2');
  });

  test('shouldSchedule only before the fire time and inside the window', () {
    final w = SleightherWindow.builtIn;
    expect(EventThemeLaunchNotifier.shouldSchedule(w, DateTime(2026, 12, 15, 17, 59)),
        isTrue);
    expect(EventThemeLaunchNotifier.shouldSchedule(w, DateTime(2026, 12, 15, 18)),
        isFalse);
    final broken = SleightherWindow.fromTuning(GameTuning.fromValues(const {
      'sleighther_start': 20261220,
      'sleighther_end': 20261219,
    }));
    expect(EventThemeLaunchNotifier.shouldSchedule(broken, DateTime(2026, 12, 1)),
        isFalse);
  });
}
