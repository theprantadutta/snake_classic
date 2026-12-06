import 'package:snake_classic/services/tuning/game_tuning.dart';

/// When the limited Sleighther winter theme exists.
///
/// Built-in window: Dec 15 2026 through Jan 1 2027, judged on the device's
/// LOCAL clock (like Miami Nights' free window). Before it the theme is
/// hidden (no teaser), inside it it is free for everyone, after it it is
/// hidden again and anyone wearing it falls back to the theme they wore
/// before.
///
/// The server can move it without a release through game tuning
/// (`sleighther_start` / `sleighther_end` as yyyymmdd, the end inclusive,
/// and `sleighther_enabled` as a kill switch). The defaults equal the
/// built-in window, so a device that never reaches the server, or reads a
/// malformed value, keeps the built-in dates.
class SleightherWindow {
  const SleightherWindow({
    required this.start,
    required this.lastDay,
    this.enabled = true,
  });

  /// Local midnight of the first day.
  final DateTime start;

  /// Local midnight of the last day (inclusive).
  final DateTime lastDay;

  /// False when tuning turned the theme off.
  final bool enabled;

  /// The built-in window, ignoring any server tuning.
  static final SleightherWindow builtIn = SleightherWindow.fromTuning(
    GameTuning.defaults,
  );

  factory SleightherWindow.fromTuning(GameTuning t) {
    // GameTuning.fromValues already validated both; the fallbacks here only
    // matter for a hand-built GameTuning.
    final start = GameTuning.dateFromYmd(t.sleightherStart) ??
        GameTuning.dateFromYmd(GameTuning.defaultSleightherStart)!;
    final last = GameTuning.dateFromYmd(t.sleightherEnd) ??
        GameTuning.dateFromYmd(GameTuning.defaultSleightherEnd)!;
    return SleightherWindow(
      start: start,
      lastDay: last,
      enabled: t.sleightherEnabled,
    );
  }

  /// The first local moment the theme is gone (midnight after [lastDay]).
  DateTime get endExclusive =>
      DateTime(lastDay.year, lastDay.month, lastDay.day + 1);

  /// Whether the theme is available at [now] (a local time).
  bool isOpen(DateTime now) =>
      enabled && !now.isBefore(start) && now.isBefore(endExclusive);

  /// Whether the window still lies ahead of [now] (a launch to announce).
  bool isUpcoming(DateTime now) =>
      enabled && now.isBefore(start) && start.isBefore(endExclusive);

  /// Whether the window is over (or was turned off) at [now].
  bool isOver(DateTime now) => !enabled || !now.isBefore(endExclusive);

  @override
  bool operator ==(Object other) =>
      other is SleightherWindow &&
      other.start == start &&
      other.lastDay == lastDay &&
      other.enabled == enabled;

  @override
  int get hashCode => Object.hash(start, lastDay, enabled);

  @override
  String toString() =>
      'SleightherWindow($start..$lastDay${enabled ? '' : ', off'})';
}
