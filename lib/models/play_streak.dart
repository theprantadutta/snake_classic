/// How many days the player has played in a row, read from the days they
/// finished a game on ([GameStatistics.dailyPlayTime]).
///
/// Any finished game counts, and one missed day is forgiven on its own:
/// only two missed days in a row end the streak. The missed day itself is
/// not counted.
class PlayStreak {
  const PlayStreak(this.days, {required this.playedToday});

  /// Days played. 0 = no streak.
  final int days;
  final bool playedToday;

  /// [playedOn] has `y-m-d` keys without leading zeros. [countToday] adds
  /// today, for a run that is over but not written down yet.
  factory PlayStreak.of(
    Iterable<String> playedOn, {
    required DateTime now,
    bool countToday = false,
  }) {
    final played = {for (final k in playedOn) ?dayOf(k)};
    final today = DateTime.utc(now.year, now.month, now.day);
    if (countToday) played.add(today);

    var days = 0;
    var missed = 0;
    // Today is still open, so not having played yet is not a missed day.
    var day = played.contains(today)
        ? today
        : today.subtract(const Duration(days: 1));
    while (missed < 2) {
      if (played.contains(day)) {
        days++;
        missed = 0;
      } else {
        missed++;
      }
      day = day.subtract(const Duration(days: 1));
    }
    return PlayStreak(days, playedToday: played.contains(today));
  }

  /// The day a `y-m-d` key names (UTC midnight, so days subtract evenly
  /// across clock changes), or null for a broken key.
  static DateTime? dayOf(String key) {
    final parts = key.split('-').map(int.tryParse).toList();
    if (parts.length != 3 || parts.contains(null)) return null;
    return DateTime.utc(parts[0]!, parts[1]!, parts[2]!);
  }

  /// Whether a claim on [last] and one on [today] belong to one streak: the
  /// next day, or the one after it (one missed day forgiven).
  static bool carriesOn(DateTime last, DateTime today) {
    final gap = DateTime.utc(today.year, today.month, today.day)
        .difference(DateTime.utc(last.year, last.month, last.day))
        .inDays;
    return gap == 1 || gap == 2;
  }
}
