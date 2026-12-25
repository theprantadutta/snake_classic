import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/game/engine/tick_result.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/models/food.dart';
import 'package:snake_classic/models/power_up.dart';
import 'package:snake_classic/utils/logger.dart';

/// One short line under the board that says what a pickup just did, the
/// first [timesShown] times the player gets each one. After that the effect
/// on the snake speaks for itself.
///
/// Device-only state (like FirstRunService): a new phone explains again.
class PickupHints {
  PickupHints._();
  static final PickupHints instance = PickupHints._();

  static const int timesShown = 3;
  static const _prefix = 'pickup_hint_';

  SharedPreferences? _prefs;

  Future<void> load() async {
    try {
      _prefs ??= await SharedPreferences.getInstance();
    } catch (e) {
      AppLogger.error('PickupHints load failed', e);
    }
  }

  /// The line for [event], or null when there is nothing (more) to say.
  /// Counts it as shown.
  String? take(TickEvent event, AppLocalizations l10n) {
    final (String id, String text)? hint = switch (event) {
      FoodEatenEvent(:final food, :final shrunkBy) => switch (food.type) {
          FoodType.normal => null,
          FoodType.bonus => ('bonus', l10n.hintBonus),
          FoodType.special => ('special', l10n.hintSpecial),
          FoodType.goldenApple => ('golden', l10n.hintGolden),
          // The line says 3, so only when it really took 3.
          FoodType.dietBerry => shrunkBy == Food.dietBerryShrink
              ? ('berry', l10n.hintBerry)
              : null,
        },
      PowerUpCollectedEvent(:final powerUp) => switch (powerUp.type) {
          PowerUpType.speedBoost => ('speed', l10n.hintSpeed),
          PowerUpType.invincibility => ('shield', l10n.hintShield),
          PowerUpType.scoreMultiplier => ('score', l10n.hintScore),
          PowerUpType.slowMotion => ('slow', l10n.hintSlow),
          PowerUpType.magnet => ('magnet', l10n.hintMagnet),
          PowerUpType.rewind => ('rewind', l10n.hintRewind),
        },
      _ => null,
    };
    final prefs = _prefs;
    if (hint == null || prefs == null) return null;
    final seen = prefs.getInt('$_prefix${hint.$1}') ?? 0;
    if (seen >= timesShown) return null;
    prefs.setInt('$_prefix${hint.$1}', seen + 1).ignore();
    return hint.$2;
  }
}
