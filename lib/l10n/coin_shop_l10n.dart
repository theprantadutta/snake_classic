import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/l10n/catalog_l10n.dart';
import 'package:snake_classic/l10n/enum_l10n.dart';
import 'package:snake_classic/models/coin_cosmetic.dart';
import 'package:snake_classic/models/coin_shop.dart';
import 'package:snake_classic/models/premium_cosmetics.dart';
import 'package:snake_classic/presentation/bloc/premium/premium_state.dart';
import 'package:snake_classic/utils/constants.dart';

/// Render-time lookups for a server coin offer: the cosmetic it names, its
/// localized name and the store tab that sells it.
extension CoinCosmeticOfferL10n on CoinCosmeticOffer {
  SnakeSkinType? get skin => type == 'skin'
      ? SnakeSkinType.values.where((s) => s.id == id).firstOrNull
      : null;

  TrailEffectType? get trail => type == 'trail'
      ? TrailEffectType.values.where((t) => t.id == id).firstOrNull
      : null;

  GameTheme? get theme =>
      type == 'theme' ? PremiumContent.themeProductIds[id] : null;

  /// Whether this build can draw the item. An offer for a cosmetic added to
  /// the server after this build shipped is skipped, never shown by id.
  bool get isKnown => skin != null || trail != null || theme != null;

  String localizedName(AppLocalizations l10n) =>
      skin?.localizedName(l10n) ??
      trail?.localizedName(l10n) ??
      theme?.localizedName(l10n) ??
      id;

  /// Store tab index (Pro / Coins / Themes / Skins / Trails / Power-Ups).
  int get storeTab => switch (type) {
    'theme' => 2,
    'skin' => 3,
    'trail' => 4,
    _ => 1,
  };
}

extension CoinGoalL10n on CoinGoal {
  /// "Affordable now: Fire Snake" or "120¢ to Neon Trail".
  String line(AppLocalizations l10n, String Function(int) formatInt) =>
      affordable
      ? l10n.coinGoalAffordable(offer.localizedName(l10n))
      : l10n.coinGoalMissing(formatInt(missing), offer.localizedName(l10n));
}

/// The coin shop for [state]: the offers this build can draw, and the
/// permanent-ownership test. Shared by the store, Home and game over.
extension PremiumStateCoinShop on PremiumState {
  List<CoinCosmeticOffer> get knownCoinOffers =>
      [for (final o in coinCosmetics) if (o.isKnown) o];

  CoinGoal? coinGoal(int balance) =>
      CoinShop.nextGoal(knownCoinOffers, balance, ownsCoinOffer);

  bool canAffordCoinItem(int balance) =>
      CoinShop.affordable(knownCoinOffers, balance, ownsCoinOffer).isNotEmpty;
}
