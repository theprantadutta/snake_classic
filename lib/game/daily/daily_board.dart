import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/services/tuning/game_tuning.dart' show fnv1a32;
import 'package:snake_classic/utils/logger.dart';

/// The shared daily board: one board a day, with the same start and the same
/// food for everyone. A day runs from midnight to midnight UTC, like the
/// daily challenges and the server's rankings.
///
/// **Never change [size], [seedFor] or the food rules behind it
/// (RaceFoodOrder) without a new version in the seed text**: phones on two
/// app versions would play different boards in the same ranking.
class DailyBoard {
  const DailyBoard._();

  static const int size = 20;

  /// `2027-01-26`, the name the server knows a board by.
  static String dayOf(DateTime time) =>
      time.toUtc().toIso8601String().substring(0, 10);

  static String get today => dayOf(DateTime.now());

  static String yesterday([DateTime? now]) =>
      dayOf((now ?? DateTime.now()).toUtc().subtract(const Duration(days: 1)));

  static int seedFor(String day) =>
      fnv1a32('daily_board_v1:$day') & 0x7FFFFFFF;

  /// Of several waiting runs only the best of each day is worth sending.
  static List<Map<String, dynamic>> bestPerDay(
    List<Map<String, dynamic>> runs,
  ) {
    final best = <Object?, Map<String, dynamic>>{};
    for (final run in runs) {
      final kept = best[run['day']];
      if (kept == null || (run['score'] as int) > (kept['score'] as int)) {
        best[run['day']] = run;
      }
    }
    return best.values.toList();
  }
}

/// The player's best on today's board, kept on the phone so it shows at once
/// and offline. The server holds the one that counts (sync outbox,
/// `SyncDataType.dailyBoard`).
class DailyBoardBest {
  DailyBoardBest._();

  static final DailyBoardBest instance = DailyBoardBest._();

  static const _dayKey = 'daily_board_day_v1';
  static const _scoreKey = 'daily_board_best_v1';
  static const _triesKey = 'daily_board_tries_v1';

  String? _day;
  int _score = 0;
  int _tries = 0;

  /// 0 = not played on [day].
  int scoreOn(String day) => day == _day ? _score : 0;
  int triesOn(String day) => day == _day ? _tries : 0;

  Future<void> initialize() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _day = prefs.getString(_dayKey);
      _score = prefs.getInt(_scoreKey) ?? 0;
      _tries = prefs.getInt(_triesKey) ?? 0;
    } catch (e) {
      AppLogger.warning('DailyBoardBest load failed: $e');
    }
  }

  /// A finished run on [day]'s board.
  Future<void> offer(String day, int score) async {
    // A run that ended after a newer board was played is no longer shown.
    if (_day != null && day.compareTo(_day!) < 0) return;
    if (day != _day) {
      _score = 0;
      _tries = 0;
    }
    _day = day;
    _tries++;
    if (score > _score) _score = score;
    await _save();
  }

  /// Another account on this phone starts without it.
  Future<void> clear() async {
    _day = null;
    _score = 0;
    _tries = 0;
    await _save();
  }

  Future<void> _save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final day = _day;
      if (day == null) {
        await prefs.remove(_dayKey);
      } else {
        await prefs.setString(_dayKey, day);
      }
      await prefs.setInt(_scoreKey, _score);
      await prefs.setInt(_triesKey, _tries);
    } catch (e) {
      AppLogger.warning('DailyBoardBest save failed: $e');
    }
  }
}
