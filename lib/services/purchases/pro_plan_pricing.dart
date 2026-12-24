import 'package:intl/intl.dart';

import 'package:snake_classic/services/purchase_service.dart';
import 'package:snake_classic/services/purchases/pro_sale.dart';

/// What the Pro plan blocks show: each plan's price, its trial, and for the
/// yearly plan its monthly equivalent and its saving against paying monthly.
///
/// One source for the Store's Pro tab and the Pro screen, so the two can't
/// disagree (they once had different fallback prices).
class ProPlanPricing {
  const ProPlanPricing({
    required this.monthlyPrice,
    required this.yearlyPrice,
    this.monthlyTrialDays,
    this.yearlyTrialDays,
    this.yearlyPerMonth,
    this.yearlySavePercent,
    this.monthlySale,
    this.yearlySale,
  });

  /// The real base prices (STORE_SETUP.md), shown with "≈" only while the
  /// store hasn't returned the local ones.
  static const double monthlyFallbackUsd = 4.99;
  static const double yearlyFallbackUsd = 49.99;

  /// A saving smaller than this isn't worth a badge.
  static const int minSavePercent = 5;

  final String monthlyPrice;
  final String yearlyPrice;
  final int? monthlyTrialDays;
  final int? yearlyTrialDays;

  /// The yearly price spread over 12 months ("$4.17"), or null when it can't
  /// be worked out honestly.
  final String? yearlyPerMonth;

  /// Whole percent saved by paying yearly, rounded DOWN so the badge never
  /// overstates it; null below [minSavePercent] or when unknown.
  final int? yearlySavePercent;

  /// The running sale each price above already includes, or null.
  final ProSale? monthlySale;
  final ProSale? yearlySale;

  String priceOf({required bool yearly}) => yearly ? yearlyPrice : monthlyPrice;
  int? trialOf({required bool yearly}) =>
      yearly ? yearlyTrialDays : monthlyTrialDays;

  /// Reads the store's prices for this player.
  factory ProPlanPricing.load({String? localeTag}) {
    final store = PurchaseService();
    return ProPlanPricing.from(
      monthlyPrice: store.getStorePriceOrDefault(
        ProductIds.snakeClassicProMonthly,
        monthlyFallbackUsd,
        localeTag: localeTag,
      ),
      yearlyPrice: store.getStorePriceOrDefault(
        ProductIds.snakeClassicProYearly,
        yearlyFallbackUsd,
        localeTag: localeTag,
      ),
      monthlyAmount: store.getStoreAmount(ProductIds.snakeClassicProMonthly),
      yearlyAmount: store.getStoreAmount(ProductIds.snakeClassicProYearly),
      monthlyTrialDays: store.getFreeTrialDays(
        ProductIds.snakeClassicProMonthly,
      ),
      yearlyTrialDays: store.getFreeTrialDays(ProductIds.snakeClassicProYearly),
      monthlySale: store.proSale(yearly: false),
      yearlySale: store.proSale(yearly: true),
      localeTag: localeTag,
    );
  }

  /// The math, without the store. Per-month and saving come from the store's
  /// amounts when it reported BOTH plans in the same currency, from the
  /// built-in USD prices when it reported neither (marked "≈" like the
  /// prices), and are left out when it reported only one: mixing a local
  /// price with a USD one would make up a number.
  factory ProPlanPricing.from({
    required String monthlyPrice,
    required String yearlyPrice,
    ({double amount, String currency})? monthlyAmount,
    ({double amount, String currency})? yearlyAmount,
    int? monthlyTrialDays,
    int? yearlyTrialDays,
    ProSale? monthlySale,
    ProSale? yearlySale,
    String? localeTag,
  }) {
    double? monthly;
    double? yearly;
    String? currency;
    var approximate = false;
    if (monthlyAmount != null && yearlyAmount != null) {
      if (monthlyAmount.currency == yearlyAmount.currency) {
        monthly = monthlyAmount.amount;
        yearly = yearlyAmount.amount;
        currency = monthlyAmount.currency;
      }
    } else if (monthlyAmount == null && yearlyAmount == null) {
      monthly = monthlyFallbackUsd;
      yearly = yearlyFallbackUsd;
      currency = 'USD';
      approximate = true;
    }

    String? perMonth;
    int? save;
    if (monthly != null && yearly != null && currency != null && yearly > 0) {
      final format = NumberFormat.simpleCurrency(
        locale: localeTag ?? 'en_US',
        name: currency,
      );
      // Rounded UP to the currency's smallest unit: the per-month figure
      // may overstate the cost by a fraction of a cent, never understate it.
      final digits = format.decimalDigits ?? 2;
      final unit = _pow10(digits);
      final perMonthAmount = (yearly / 12 * unit).ceil() / unit;
      // In the store's own style ("BDT 241.67" next to "BDT 2,900.00", not
      // "৳241.67"); our own formatting only when the store gave no price.
      perMonth = approximate
          ? '≈ ${format.format(perMonthAmount)}'
          : formatLikeStore(yearlyPrice, perMonthAmount, digits) ??
                format.format(perMonthAmount);
      if (monthly > 0) {
        final pct = ((1 - yearly / (monthly * 12)) * 100).floor();
        if (pct >= minSavePercent) save = pct;
      }
    }

    return ProPlanPricing(
      monthlyPrice: monthlyPrice,
      yearlyPrice: yearlyPrice,
      monthlyTrialDays: monthlyTrialDays,
      yearlyTrialDays: yearlyTrialDays,
      yearlyPerMonth: perMonth,
      yearlySavePercent: save,
      monthlySale: monthlySale,
      yearlySale: yearlySale,
    );
  }

  /// [amount] written the way the store wrote [template]: its currency text
  /// before and after the number, its decimal and grouping separators.
  /// Null when [template] has no number in it.
  static String? formatLikeStore(String template, double amount, int digits) {
    final match = RegExp(
      r'\d(?:[\d.,\s  ]*\d)?',
    ).firstMatch(template);
    if (match == null) return null;
    final run = match.group(0)!;

    // The decimal separator is the last '.' or ',' followed by exactly the
    // currency's decimal digits; anything else in the run is grouping.
    var decimalSep = '.';
    var groupSep = ',';
    final tail = RegExp(r'([.,])(\d+)$').firstMatch(run);
    final hasDecimals =
        digits > 0 && tail != null && tail.group(2)!.length == digits;
    if (hasDecimals) {
      decimalSep = tail.group(1)!;
      final head = run.substring(0, run.length - tail.group(0)!.length);
      final g = RegExp(r'[.,\s  ]').firstMatch(head);
      groupSep = g?.group(0) ?? (decimalSep == '.' ? ',' : '.');
    } else {
      final g = RegExp(r'[.,\s  ]').firstMatch(run);
      if (g != null) groupSep = g.group(0)!;
    }

    final fixed = amount.toStringAsFixed(hasDecimals ? digits : 0);
    final parts = fixed.split('.');
    final whole = parts[0];
    final grouped = StringBuffer();
    for (var i = 0; i < whole.length; i++) {
      if (i > 0 && (whole.length - i) % 3 == 0) grouped.write(groupSep);
      grouped.write(whole[i]);
    }
    final number = hasDecimals
        ? '$grouped$decimalSep${parts[1]}'
        : grouped.toString();
    return template.replaceRange(match.start, match.end, number);
  }

  static int _pow10(int digits) {
    var v = 1;
    for (var i = 0; i < digits; i++) {
      v *= 10;
    }
    return v;
  }
}
