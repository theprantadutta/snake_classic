import 'package:snake_classic/models/coin_cosmetic.dart';

/// What the coin shop shows around a balance: this week's featured shelf,
/// what the player can afford now, and the next item to save for.
///
/// Pure: prices and the shelf come from the server (the same for every
/// player), ownership and the balance from the caller. Nothing here looks at
/// how a player plays, wins or loses; it only compares a balance with a
/// public price list.
class CoinShop {
  const CoinShop._();

  /// Players see "affordable now" and "N coins to an item" only after their
  /// first three games (the early game is under A/B test, and those games
  /// stay about the run), only when signed in (coin items are bought on the
  /// server) and never with Pro (Pro owns every cosmetic).
  static bool goalsVisible({
    required bool onboardingDone,
    required bool signedIn,
    required bool isPro,
  }) => onboardingDone && signedIn && !isPro;

  /// Offers the player could still buy: not owned per the server's flag or
  /// [isOwned] (the device's permanent ownership, which knows store buys and
  /// Season rewards the offer list may not).
  static List<CoinCosmeticOffer> buyable(
    Iterable<CoinCosmeticOffer> offers,
    bool Function(CoinCosmeticOffer offer) isOwned,
  ) => [
    for (final o in offers)
      if (!o.owned && !isOwned(o)) o,
  ];

  /// This week's shelf, in server order.
  static List<CoinCosmeticOffer> featured(Iterable<CoinCosmeticOffer> offers) =>
      [for (final o in offers) if (o.featured) o];

  /// Buyable offers priced at or under [balance].
  static List<CoinCosmeticOffer> affordable(
    Iterable<CoinCosmeticOffer> offers,
    int balance,
    bool Function(CoinCosmeticOffer offer) isOwned,
  ) => [
    for (final o in buyable(offers, isOwned))
      if (o.price <= balance) o,
  ];

  /// The one goal line for [balance]:
  /// - something affordable: the best of it (a featured item first, then the
  ///   priciest), as [CoinGoal.affordable];
  /// - else the cheapest item still out of reach (featured first on a tie),
  ///   with how many coins are missing;
  /// - null when nothing is left to buy.
  static CoinGoal? nextGoal(
    Iterable<CoinCosmeticOffer> offers,
    int balance,
    bool Function(CoinCosmeticOffer offer) isOwned,
  ) {
    final open = buyable(offers, isOwned);
    if (open.isEmpty) return null;
    final inReach = [for (final o in open) if (o.price <= balance) o];
    if (inReach.isNotEmpty) {
      inReach.sort((a, b) {
        if (a.featured != b.featured) return a.featured ? -1 : 1;
        final byPrice = b.price.compareTo(a.price);
        return byPrice != 0 ? byPrice : a.id.compareTo(b.id);
      });
      return CoinGoal(inReach.first, balance);
    }
    open.sort((a, b) {
      final byPrice = a.price.compareTo(b.price);
      if (byPrice != 0) return byPrice;
      if (a.featured != b.featured) return a.featured ? -1 : 1;
      return a.id.compareTo(b.id);
    });
    return CoinGoal(open.first, balance);
  }
}

/// An item to show next to a balance.
class CoinGoal {
  const CoinGoal(this.offer, this.balance);

  final CoinCosmeticOffer offer;
  final int balance;

  bool get affordable => balance >= offer.price;

  /// Coins still missing; 0 when [affordable].
  int get missing => affordable ? 0 : offer.price - balance;

  /// Balance as a share of the price, 0..1.
  double get progress =>
      offer.price <= 0 ? 1 : (balance / offer.price).clamp(0.0, 1.0);

  @override
  bool operator ==(Object other) =>
      other is CoinGoal && other.offer == offer && other.balance == balance;

  @override
  int get hashCode => Object.hash(offer, balance);
}
