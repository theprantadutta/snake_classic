import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/utils/logger.dart';

/// What the launch screen has to know before the database is open: the theme
/// and language this device last showed.
///
/// Drift stays the owner of both (GameSettings row, via ThemeCubit and
/// GameSettingsCubit). This is a device-only copy in SharedPreferences, there
/// so the first frame, drawn before the bootstrap, already wears the right
/// colours instead of flashing Classic in the device language. A stale copy
/// costs one repaint: the cubits load the real values moments later.
abstract final class LaunchLook {
  static const String themeKey = 'launch_look_theme_v1';
  static const String localeKey = 'launch_look_locale_v1';

  static GameTheme _theme = GameTheme.classic;
  static String? _localeCode;

  // False until this process has read or written the stored copy, so a
  // failed load can never be mistaken for "already stored".
  static bool _themeKnown = false;
  static bool _localeKnown = false;

  /// The theme to draw the first frame in. Classic until [load] ran.
  static GameTheme get theme => _theme;

  /// The player's language override; null follows the device.
  static String? get localeCode => _localeCode;

  /// Never throws: any failure leaves the defaults.
  static Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      // A cubit may have reported the real value while this was reading.
      if (!_themeKnown) {
        final id = prefs.getString(themeKey);
        for (final t in GameTheme.values) {
          if (EnumName(t).name == id) _theme = t;
        }
        _themeKnown = id != null;
      }
      if (!_localeKnown) {
        _localeCode = prefs.getString(localeKey);
        _localeKnown = true;
      }
    } catch (e) {
      AppLogger.warning('Launch look unreadable, using defaults: $e');
    }
  }

  static Future<void> rememberTheme(GameTheme theme) async {
    if (_themeKnown && theme == _theme) return;
    _theme = theme;
    _themeKnown = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(themeKey, EnumName(theme).name);
    } catch (e) {
      AppLogger.warning('Could not store the launch theme: $e');
    }
  }

  static Future<void> rememberLocale(String? code) async {
    if (_localeKnown && code == _localeCode) return;
    _localeCode = code;
    _localeKnown = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      if (code == null) {
        await prefs.remove(localeKey);
      } else {
        await prefs.setString(localeKey, code);
      }
    } catch (e) {
      AppLogger.warning('Could not store the launch language: $e');
    }
  }

  /// Forget everything held in memory (tests).
  static void resetForTest() {
    _theme = GameTheme.classic;
    _localeCode = null;
    _themeKnown = false;
    _localeKnown = false;
  }
}
