import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/utils/logger.dart';

/// "Try Power-Up Madness" on the game-over screen, for someone who only ever
/// plays Classic. Players run those modes again far more often (78% and 70%
/// against 58% for Classic, Dec 2026) but almost nobody finds them.
///
/// Someone who keeps hitting walls with a low best is offered Zen, which has
/// none (9.5.5).
///
/// Quiet on purpose: two games each, and never for a mode already played.
class ModeSuggestion {
  ModeSuggestion._();

  static const _kClassicRuns = 'mode_tip_classic_runs';
  static const _kPlayed = 'mode_tip_played_';

  /// Which finished Classic runs offer which mode (after the one-time mode
  /// picker, which comes with run 3).
  static GameMode? modeForRun(int classicRuns, {bool wallTrouble = false}) =>
      switch (classicRuns) {
        4 || 8 when wallTrouble => GameMode.zen,
        5 || 6 => GameMode.powerUpMadness,
        10 || 11 => GameMode.multiFood,
        _ => null,
      };

  /// A best score under this, and a wall at the end of the run, is what
  /// brings up Zen.
  static const int wallTroubleBest = 300;

  static const _kBestDay = 'mode_tip_best_day';
  static const _kBestNext = 'mode_tip_best_next';

  /// Modes offered after a new best, in turn.
  static const afterBest = [
    GameMode.timeAttack,
    GameMode.powerUpMadness,
    GameMode.multiFood,
  ];

  /// A new best is hard to follow with the same game again, so once a day
  /// it is followed by a different one. Null when today had its offer.
  static Future<GameMode?> afterNewBest(GameMode mode, DateTime now) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final today = '${now.year}-${now.month}-${now.day}';
      if (prefs.getString(_kBestDay) == today) return null;
      final modes = [for (final m in afterBest) if (m != mode) m];
      final next = prefs.getInt(_kBestNext) ?? 0;
      await prefs.setString(_kBestDay, today);
      await prefs.setInt(_kBestNext, next + 1);
      return modes[next % modes.length];
    } catch (e) {
      AppLogger.error('ModeSuggestion failed', e);
      return null;
    }
  }

  /// Counts a finished run in [mode]; returns the mode to suggest, if any.
  static Future<GameMode?> onRunFinished(
    GameMode mode, {
    bool wallTrouble = false,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (mode != GameMode.classic) {
        await prefs.setBool('$_kPlayed${mode.name}', true);
        return null;
      }
      final runs = (prefs.getInt(_kClassicRuns) ?? 0) + 1;
      await prefs.setInt(_kClassicRuns, runs);
      final tip = modeForRun(runs, wallTrouble: wallTrouble);
      if (tip == null || (prefs.getBool('$_kPlayed${tip.name}') ?? false)) {
        return null;
      }
      return tip;
    } catch (e) {
      AppLogger.error('ModeSuggestion failed', e);
      return null;
    }
  }
}
