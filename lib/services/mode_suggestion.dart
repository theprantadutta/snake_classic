import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/utils/logger.dart';

/// "Try Power-Up Madness" on the game-over screen, for someone who only ever
/// plays Classic. Players run those modes again far more often (78% and 70%
/// against 58% for Classic, Dec 2026) but almost nobody finds them.
///
/// Quiet on purpose: two games each, and never for a mode already played.
class ModeSuggestion {
  ModeSuggestion._();

  static const _kClassicRuns = 'mode_tip_classic_runs';
  static const _kPlayed = 'mode_tip_played_';

  /// Which finished Classic runs offer which mode (after the one-time mode
  /// picker, which comes with run 3).
  static GameMode? modeForRun(int classicRuns) => switch (classicRuns) {
        5 || 6 => GameMode.powerUpMadness,
        10 || 11 => GameMode.multiFood,
        _ => null,
      };

  /// Counts a finished run in [mode]; returns the mode to suggest, if any.
  static Future<GameMode?> onRunFinished(GameMode mode) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (mode != GameMode.classic) {
        await prefs.setBool('$_kPlayed${mode.name}', true);
        return null;
      }
      final runs = (prefs.getInt(_kClassicRuns) ?? 0) + 1;
      await prefs.setInt(_kClassicRuns, runs);
      final tip = modeForRun(runs);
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
