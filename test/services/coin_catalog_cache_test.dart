import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/models/coin_cosmetic.dart';
import 'package:snake_classic/services/coin_catalog_cache.dart';

void main() {
  final until = DateTime.utc(2026, 12, 14);
  final offers = [
    const CoinCosmeticOffer(
      type: 'trail',
      id: 'trail_glow',
      price: 300,
      owned: true,
    ),
    CoinCosmeticOffer(
      type: 'skin',
      id: 'ice',
      price: 960,
      owned: false,
      basePrice: 1200,
      featured: true,
      featuredUntil: until,
    ),
  ];

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('nothing cached reads back as null', () async {
    expect(await CoinCatalogCache().load(), isNull);
  });

  test('round-trips prices and the weekly shelf, without ownership', () async {
    final cache = CoinCatalogCache();
    await cache.save(offers);
    final back = await cache.load(now: DateTime.utc(2026, 12, 10));
    expect(back, [
      const CoinCosmeticOffer(
        type: 'trail',
        id: 'trail_glow',
        price: 300,
        owned: false,
      ),
      offers[1],
    ]);
  });

  test(
    'a weekly pick read back after its week is at the ladder price',
    () async {
      final cache = CoinCatalogCache();
      await cache.save(offers);
      final back = (await cache.load(now: until))!;
      final ice = back.firstWhere((o) => o.id == 'ice');
      expect(ice.price, 1200);
      expect(ice.featured, isFalse);
      expect(ice.isDiscounted, isFalse);
    },
  );

  test('a corrupt entry reads back as null, never throws', () async {
    SharedPreferences.setMockInitialValues({CoinCatalogCache.key: '{nope'});
    expect(await CoinCatalogCache().load(), isNull);
  });

  test('toJson parses back through tryParse', () {
    for (final o in offers) {
      expect(CoinCosmeticOffer.tryParse(o.toJson()), o);
    }
  });
}
