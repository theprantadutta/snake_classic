import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/widgets/lb/lb_crash_copy.dart';

/// One line of help on game over, after a short run in a player's first ten
/// games. The crash headline is a joke; this says what to do differently.
enum RunTip {
  /// Stick players can also tap the board (`tapSteer`), and few find out.
  tapToTurn,
  turnEarlier,
  mindTheTail;

  static const int maxRunNumber = 10;
  static const int maxScore = 100;

  static RunTip? forRun({
    required int runNumber,
    required int score,
    required LBEndReason reason,
    required String controlScheme,
    required bool tournament,
  }) {
    if (tournament || runNumber > maxRunNumber || score >= maxScore) {
      return null;
    }
    return switch (reason) {
      LBEndReason.wall =>
        controlScheme == 'joystick' ? tapToTurn : turnEarlier,
      LBEndReason.self => mindTheTail,
      _ => null,
    };
  }

  String text(AppLocalizations l10n) => switch (this) {
    tapToTurn => l10n.goTipTap,
    turnEarlier => l10n.goTipWall,
    mindTheTail => l10n.goTipTail,
  };
}
