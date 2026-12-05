/// A cosmetic the server sells for coins (`coin_cosmetics` in
/// premium-content, or GET /cosmetics/coin-catalog). Prices come from the
/// server only; the client never hardcodes them.
class CoinCosmeticOffer {
  const CoinCosmeticOffer({
    required this.type,
    required this.id,
    required this.price,
    required this.owned,
    int? basePrice,
    this.featured = false,
    this.featuredUntil,
  }) : basePrice = basePrice ?? price;

  /// `skin`, `trail` or `theme`.
  final String type;

  /// Stored form: skins bare (`fire`), trails prefixed (`trail_glow`).
  /// Matches [SnakeSkinType.id] / [TrailEffectType.id].
  final String id;

  /// What a buy charges right now: the featured price while the item is on
  /// this week's shelf, else its ladder price. The same for every player.
  final int price;
  final bool owned;

  /// The ladder price, without the weekly discount. Equals [price] when the
  /// item isn't featured, and for servers before the coin shop.
  final int basePrice;

  /// On this week's featured shelf (the same shelf for every player).
  final bool featured;

  /// When this week's shelf ends (Monday 00:00 UTC). Null when not featured.
  final DateTime? featuredUntil;

  /// Featured at a lower price than its ladder price.
  bool get isDiscounted => featured && basePrice > price;

  CoinCosmeticOffer copyWith({bool? owned}) => CoinCosmeticOffer(
    type: type,
    id: id,
    price: price,
    owned: owned ?? this.owned,
    basePrice: basePrice,
    featured: featured,
    featuredUntil: featuredUntil,
  );

  static CoinCosmeticOffer? tryParse(Object? raw) {
    if (raw is! Map) return null;
    final type = raw['cosmetic_type'];
    final id = raw['cosmetic_id'];
    final price = raw['coin_price'];
    if (type is! String || id is! String || price is! num || price <= 0) {
      return null;
    }
    final base = raw['base_price'];
    final until = raw['featured_until'];
    final featured = raw['featured'] == true;
    return CoinCosmeticOffer(
      type: type,
      id: id,
      price: price.toInt(),
      owned: raw['owned'] == true,
      // Older servers send no base price: the price is the ladder price.
      basePrice: base is num && base >= price ? base.toInt() : price.toInt(),
      featured: featured,
      featuredUntil: featured && until is String
          ? DateTime.tryParse(until)?.toUtc()
          : null,
    );
  }

  /// The server's wire shape, so a cached list parses back with [tryParse].
  Map<String, dynamic> toJson() => {
    'cosmetic_type': type,
    'cosmetic_id': id,
    'coin_price': price,
    'owned': owned,
    'base_price': basePrice,
    'featured': featured,
    if (featuredUntil != null)
      'featured_until': featuredUntil!.toUtc().toIso8601String(),
  };

  /// This offer as it stands at [now]: once a weekly pick's
  /// [featuredUntil] has passed, its sale is over and the ladder price
  /// applies again. Used for a cached list read back offline, so the store
  /// never shows last week's sale price as current.
  CoinCosmeticOffer asOf(DateTime now) {
    final until = featuredUntil;
    if (!featured || until == null || now.toUtc().isBefore(until)) {
      return this;
    }
    return CoinCosmeticOffer(
      type: type,
      id: id,
      price: basePrice,
      owned: owned,
      basePrice: basePrice,
    );
  }

  /// Parses a server list, dropping malformed entries. Null when [raw] is
  /// not a list at all (the field was absent: keep what we had).
  static List<CoinCosmeticOffer>? parseList(Object? raw) {
    if (raw is! List) return null;
    return raw.map(tryParse).whereType<CoinCosmeticOffer>().toList();
  }

  @override
  bool operator ==(Object other) =>
      other is CoinCosmeticOffer &&
      other.type == type &&
      other.id == id &&
      other.price == price &&
      other.owned == owned &&
      other.basePrice == basePrice &&
      other.featured == featured &&
      other.featuredUntil == featuredUntil;

  @override
  int get hashCode =>
      Object.hash(type, id, price, owned, basePrice, featured, featuredUntil);
}
