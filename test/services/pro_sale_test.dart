import 'package:flutter_inapp_purchase/flutter_inapp_purchase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/services/purchases/pro_sale.dart';

ProductSubscriptionAndroid _plan(String id, List<String>? tags) =>
    ProductSubscriptionAndroid(
      currency: 'USD',
      description: '',
      displayPrice: r'$2.99',
      id: id,
      nameAndroid: 'Pro',
      title: 'Pro',
      subscriptionOffers: [
        SubscriptionOffer(
          id: id,
          basePlanIdAndroid: id,
          displayPrice: r'$2.99',
          price: 2.99,
          type: DiscountOfferType.Introductory,
          offerTagsAndroid: tags,
        ),
      ],
    );

void main() {
  const tag = 'sale-40-2701031500';
  final before = DateTime.utc(2027, 1, 3, 14, 59);
  ProSale? sale(List<String> tags, {String? country = 'US', DateTime? now}) =>
      ProSale.fromTags(tags, country: country, now: now ?? before);

  test("reads percent and UTC end from the tag; it fits Play's limit", () {
    expect(tag.length, lessThanOrEqualTo(20));
    expect(sale([tag])!.percent, 40);
    expect(sale([tag])!.endsAt, DateTime.utc(2027, 1, 3, 15));
  });

  test('anything that is not a clean sale tag is no sale', () {
    for (final bad in [
      '', 'sale', 'sale-40', 'sale-40-270103', 'sale-0-2701031500',
      'sale-95-2701031500', 'sale-40-2713031500', 'sale-40-2702311500',
      'sale-40-2701032500', 'SALE-40-2701031500', 'free-trial',
      'usa-40-2701031500', 'us-3-2701031500',
    ]) {
      expect(sale([bad]), isNull, reason: bad);
    }
  });

  test('a country tag is only for that country', () {
    const india = ['in-30-2701031500'];
    expect(sale(india, country: 'IN')?.percent, 30);
    expect(sale(india, country: 'BR'), isNull);
    expect(sale(india, country: null), isNull);
  });

  test('a country tag beats the one for everyone, in any order', () {
    const tags = [tag, 'in-30-2701031500', 'mx-0-2701031500'];
    for (final order in [tags, tags.reversed.toList()]) {
      expect(sale(order, country: 'IN')?.percent, 30);
      expect(sale(order, country: 'MX'), isNull);
      expect(sale(order, country: 'US')?.percent, 40);
      // Unknown country: it could be Mexico, so nothing is promised.
      expect(sale(order, country: null), isNull);
    }
    expect(sale([tag], country: null)?.percent, 40);
  });

  test('a country tag that has ended no longer counts', () {
    expect(sale([tag, 'mx-0-2611010000'], country: 'MX')?.percent, 40);
  });

  test('runs on a tagged plan until the end time, then goes by itself', () {
    final plan = _plan('m', ['x', tag]);
    ProSale? on(ProductCommon? p, [DateTime? now]) =>
        ProSale.runningOn(p, country: 'US', now: now ?? before);
    expect(on(plan)?.percent, 40);
    expect(on(plan, DateTime.utc(2027, 1, 3, 15)), isNull);
    expect(on(_plan('y', null)), isNull);
    expect(on(null), isNull);
    // Both plans on the same sale compare equal; different ones don't.
    expect(on(plan), on(_plan('y', [tag])));
    expect(on(plan), isNot(on(_plan('y', ['sale-30-2701031500']))));
  });
}
