import 'package:snake_classic/services/ads/ad_service.dart';

/// The floor on the "watch an ad to double it" coin rewards (game-over 2×,
/// daily bonus 2×, daily challenges 2×, weekly quest 2×).
///
/// Coin economy review 2026-12 (Option C): those rewards doubled 1–10 coins,
/// so almost nobody watched. The floor makes the bonus at least the same 25
/// coins as the store's "watch for coins" ad. Ad revenue per view is
/// unchanged; only the reward is worth a tap. The same for every player.
///
/// Not applied during a player's first three games (the early game is under
/// A/B test): callers pass [floorEnabled] = onboarding done.
class AdRewardFloor {
  const AdRewardFloor._();

  /// Equal to the store ad, so every coin ad pays at least the same.
  static const int coins = AdService.freeCoinsPerAd;

  /// The bonus a 2× ad grants on top of [base] coins: [base], raised to
  /// [coins] when [floorEnabled]. 0 stays 0 (nothing to double, no button).
  static int doubledBonus(int base, {required bool floorEnabled}) {
    if (base <= 0) return 0;
    if (!floorEnabled) return base;
    return base < coins ? coins : base;
  }
}
