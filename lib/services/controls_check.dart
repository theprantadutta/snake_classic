import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/utils/logger.dart';

/// "How do the controls feel?" on the game-over screen: asked once per
/// install, early on, so someone who can't steer meets the other controls
/// before they give up on the game (1-star reviews, Dec 2026).
///
/// Off unless game tuning turns it on (`controls_check_enabled`).
class ControlsCheck {
  ControlsCheck._();

  static const prefsKey = 'controls_check_asked_v1';

  /// From the third game (the controls intro comes before the second), and
  /// never sprung on someone who has clearly settled in.
  static const int firstRun = 3;
  static const int lastRun = 8;

  static bool isDue({
    required bool enabled,
    required int runNumber,
    required bool tournament,
    required bool newBest,
  }) =>
      enabled &&
      !tournament &&
      // A new best has its own moment, and may ask for the reminder.
      !newBest &&
      runNumber >= firstRun &&
      runNumber <= lastRun;

  /// True the first time only.
  static Future<bool> claim() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (prefs.getBool(prefsKey) ?? false) return false;
      await prefs.setBool(prefsKey, true);
      return true;
    } catch (e) {
      AppLogger.error('ControlsCheck failed', e);
      return false;
    }
  }
}
