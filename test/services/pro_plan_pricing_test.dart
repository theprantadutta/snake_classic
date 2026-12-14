import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/services/purchases/pro_plan_pricing.dart';

void main() {
  ProPlanPricing price({
    ({double amount, String currency})? monthly,
    ({double amount, String currency})? yearly,
    String localeTag = 'en_US',
  }) => ProPlanPricing.from(
    monthlyPrice: 'm',
    yearlyPrice: 'y',
    monthlyAmount: monthly,
    yearlyAmount: yearly,
    localeTag: localeTag,
  );

  test('store prices: monthly equivalent rounds up, saving rounds down', () {
    final p = price(
      monthly: (amount: 4.99, currency: 'USD'),
      yearly: (amount: 49.99, currency: 'USD'),
    );
    // 49.99 / 12 = 4.1658 -> never shown below the real cost.
    expect(p.yearlyPerMonth, r'$4.17');
    // 1 - 49.99 / 59.88 = 16.5% -> never overstated.
    expect(p.yearlySavePercent, 16);
  });

  test('zero-decimal currency rounds up to a whole unit', () {
    final p = price(
      monthly: (amount: 700, currency: 'JPY'),
      yearly: (amount: 7000, currency: 'JPY'),
      localeTag: 'ja_JP',
    );
    expect(p.yearlyPerMonth, contains('584'));
    expect(p.yearlySavePercent, 16);
  });

  test('neither price from the store: built-in USD, marked approximate', () {
    final p = price();
    expect(p.yearlyPerMonth, r'≈ $4.17');
    expect(p.yearlySavePercent, 16);
  });

  test('only one plan from the store: no made-up numbers', () {
    final p = price(monthly: (amount: 130, currency: 'INR'));
    expect(p.yearlyPerMonth, isNull);
    expect(p.yearlySavePercent, isNull);
  });

  test('different currencies: no numbers', () {
    final p = price(
      monthly: (amount: 4.99, currency: 'USD'),
      yearly: (amount: 45.99, currency: 'EUR'),
    );
    expect(p.yearlyPerMonth, isNull);
    expect(p.yearlySavePercent, isNull);
  });

  group('per-month in the store\'s own style', () {
    String? f(String t, double a, [int d = 2]) =>
        ProPlanPricing.formatLikeStore(t, a, d);

    test('currency code prefix (Play, Bangladesh)', () {
      expect(f('BDT 2,900.00', 241.67), 'BDT 241.67');
      expect(f('BDT 2,900.00', 2416.67), 'BDT 2,416.67');
    });
    test('symbol prefix', () => expect(f(r'$49.99', 4.17), r'$4.17'));
    test('comma decimals, suffix symbol', () {
      expect(f('49,99 €', 4.17), '4,17 €');
      expect(f('1.234,56 €', 1234.5), '1.234,50 €');
    });
    test('zero-decimal currency', () {
      expect(f('¥7,000', 584, 0), '¥584');
    });
    test('no number in the template', () => expect(f('Free', 1), isNull));

    test('used by from() when the store priced both plans', () {
      final p = ProPlanPricing.from(
        monthlyPrice: 'BDT 290.00',
        yearlyPrice: 'BDT 2,900.00',
        monthlyAmount: (amount: 290, currency: 'BDT'),
        yearlyAmount: (amount: 2900, currency: 'BDT'),
      );
      expect(p.yearlyPerMonth, 'BDT 241.67');
      expect(p.yearlySavePercent, 16);
    });
  });

  test('a saving under 5% gets no badge', () {
    final p = price(
      monthly: (amount: 4.99, currency: 'USD'),
      yearly: (amount: 58.99, currency: 'USD'),
    );
    expect(p.yearlySavePercent, isNull);
    expect(p.yearlyPerMonth, isNotNull);
  });
}
