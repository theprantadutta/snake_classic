import 'package:flutter_inapp_purchase/flutter_inapp_purchase.dart';

/// A running sale on one Pro plan: it costs [percent] less until [endsAt].
///
/// Read from tags on the Google Play base plan (docs/PRO_SALES.md), set in
/// Play Console in the same save as the sale price and removed with it. So
/// the app never announces a discount the store isn't giving, and a sale
/// needs no release and no backend. After [endsAt] the label goes by itself,
/// even when the price is put back late.
///
/// `<who>-<percent>-<end>`, the end as `yyMMddHHmm` in UTC:
/// - `sale-40-2701031500`: everyone.
/// - `in-40-2711011830`: only players whose Play country is India. It wins
///   over `sale-`.
/// - `mx-0-2711300800`: no sale in Mexico, while `sale-` runs elsewhere.
///
/// Play shows every tag to every country, whatever the price there, which is
/// why the country is in the tag. The percent must be true everywhere the tag
/// applies (Play rounds local prices): use the smallest real discount.
/// Android only: Apple has no such tag.
class ProSale {
  const ProSale({required this.percent, required this.endsAt});

  final int percent;

  /// UTC.
  final DateTime endsAt;

  static const _everyone = 'sale';
  static final _tag = RegExp(r'^(sale|[a-z]{2})-(\d{1,2})-(\d{10})$');

  /// Who a tag is for and its sale, or null when it isn't a valid sale tag.
  static ({String who, ProSale sale})? _parse(String tag) {
    final match = _tag.firstMatch(tag);
    if (match == null) return null;
    final who = match.group(1)!;
    final percent = int.parse(match.group(2)!);
    final optOut = percent == 0 && who != _everyone;
    if (!optOut && (percent < 5 || percent > 90)) return null;
    final end = match.group(3)!;
    int part(int i) => int.parse(end.substring(i * 2, i * 2 + 2));
    final (month, day, hour, minute) = (part(1), part(2), part(3), part(4));
    final endsAt = DateTime.utc(2000 + part(0), month, day, hour, minute);
    // DateTime rolls month 13 or Feb 31 over; a mistyped tag shows nothing.
    if (endsAt.month != month ||
        endsAt.day != day ||
        endsAt.hour != hour ||
        endsAt.minute != minute) {
      return null;
    }
    return (who: who, sale: ProSale(percent: percent, endsAt: endsAt));
  }

  /// The sale [tags] give a player in [country] (Play's two-letter code) at
  /// [now], or null.
  static ProSale? fromTags(
    Iterable<String> tags, {
    required String? country,
    DateTime? now,
  }) {
    final at = now ?? DateTime.now();
    final here = country?.toLowerCase();
    ProSale? everyone;
    ProSale? local;
    var anyLocal = false;
    for (final tag in tags) {
      final parsed = _parse(tag);
      if (parsed == null || !at.isBefore(parsed.sale.endsAt)) continue;
      if (parsed.who == _everyone) {
        everyone ??= parsed.sale;
      } else {
        anyLocal = true;
        if (parsed.who == here) local ??= parsed.sale;
      }
    }
    if (local != null) return local.percent == 0 ? null : local;
    // Country unknown while some countries differ: this could be one of them.
    if (here == null && anyLocal) return null;
    return everyone;
  }

  /// The sale running on [plan] for a player in [country], or null. Each plan
  /// carries its own tags, so a sale can cover one plan or both.
  static ProSale? runningOn(
    ProductCommon? plan, {
    required String? country,
    DateTime? now,
  }) {
    if (plan is! ProductSubscriptionAndroid) return null;
    return fromTags(
      {
        for (final offer in plan.subscriptionOffers)
          ...?offer.offerTagsAndroid,
      },
      country: country,
      now: now,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is ProSale && other.percent == percent && other.endsAt == endsAt;

  @override
  int get hashCode => Object.hash(percent, endsAt);
}
