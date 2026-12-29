import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/models/premium_cosmetics.dart';
import 'package:snake_classic/presentation/bloc/premium/premium_state.dart'
    show PremiumContent;
import 'package:snake_classic/services/connectivity_service.dart';
import 'package:snake_classic/services/purchase_service.dart';
import 'package:snake_classic/services/purchases/pro_plan_pricing.dart';
import 'package:snake_classic/services/purchases/pro_sale.dart';
import 'package:snake_classic/widgets/arcade_snackbar.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/widgets/lb_screens/store/store_parts.dart';
import 'package:snake_classic/utils/upper_case.dart';

/// The Pro pitch pieces shared by the store's PRO tab and the premium
/// benefits screen (screen 14), so both say the same thing the same way.

/// What Pro actually grants, in COPY.md's words. The counts come from the
/// catalogue, so adding a skin or theme updates the pitch. Board sizes and
/// the premium power-up bundle are deliberately absent: every board is free,
/// and the bundle's power-ups do nothing in play yet.
List<String> lbProPerks(AppLocalizations l10n) {
  final skins = SnakeSkinType.values.where((s) => s.isPremium).length;
  final trails = TrailEffectType.values.where((t) => t.isPremium).length;
  return [
    l10n.lbProPerkNoAds,
    l10n.lbProPerkRevive,
    l10n.lbProPerkThemes('${PremiumContent.allPremiumThemes.length}'),
    l10n.lbProPerkCosmetics('$skins', '$trails'),
    l10n.lbProPerkCoins,
  ];
}

/// Purchases stay with the Snake Classic account that bought them. Shown
/// when the store hands us one bought on a different account — a restore
/// after signing in another way, or "already subscribed" on the Go Pro sheet
/// — so the player knows which account to sign in with.
Future<void> showPurchaseOnOtherAccountDialog(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  return showLBDialog<void>(
    context: context,
    title: l10n.purchaseOtherAccountTitle,
    body: l10n.purchaseOtherAccountBody,
    primaryLabel: l10n.commonClose,
    onPrimary: () => Navigator.of(context, rootNavigator: true).pop(),
  );
}

/// Restore purchases with the same feedback Settings gives: "restoring",
/// then restored / failed. The purchase stream does the actual granting.
Future<void> lbRestorePurchases(BuildContext context) async {
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  final purchases = PurchaseService();
  // Offline (or no store connection) a restore can't reach the store; it
  // used to report "Purchases restored successfully!" anyway.
  if (ConnectivityService().snapshot.link == LinkState.none ||
      !purchases.isAvailable) {
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        arcadeSnackBar(
          context,
          message: l10n.storePurchaseNeedsConnection,
          tone: ArcadeSnackTone.warning,
        ),
      );
    return;
  }
  try {
    messenger.showSnackBar(
      arcadeSnackBar(context, message: l10n.settingsRestoring),
    );
    final otherAccount = await purchases.restorePurchases();
    if (!context.mounted) return;
    if (otherAccount) {
      messenger.hideCurrentSnackBar();
      await showPurchaseOnOtherAccountDialog(context);
      return;
    }
    if (purchases.lastRestoreFailed) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          arcadeSnackBar(
            context,
            message: l10n.settingsRestoreFailed,
            tone: ArcadeSnackTone.error,
          ),
        );
      return;
    }
    if (context.mounted) {
      messenger.showSnackBar(
        arcadeSnackBar(
          context,
          message: l10n.settingsRestored,
          tone: ArcadeSnackTone.success,
        ),
      );
    }
  } catch (e) {
    if (context.mounted) {
      messenger.showSnackBar(
        arcadeSnackBar(
          context,
          message: l10n.settingsRestoreFailed,
          tone: ArcadeSnackTone.error,
        ),
      );
    }
  }
}

/// One perk: a lime check cell and the line.
class StorePerkLine extends StatelessWidget {
  const StorePerkLine(this.text, {super.key, this.detail});

  final String text;

  /// Optional second line (premium screen's extra perks).
  final String? detail;

  @override
  Widget build(BuildContext context) {
    final p = context.lb;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 3),
            child: LBPixelIcon(LBIcon.check, cell: 3, color: p.lime),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(text, style: LBText.body(p, color: p.ink, size: 12.5)),
                if (detail != null)
                  Text(detail!, style: LBText.body(p, size: 11)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The Pro card: Cell S mark, "PRO" in gold cells, SNAKE CLASSIC PRO, and
/// the perk list.
class StoreProCard extends StatelessWidget {
  const StoreProCard({
    super.key,
    required this.perks,
    this.extra,
    this.expand = false,
    this.rating,
  });

  final List<String> perks;

  /// "4.6 ★ on Google Play" under the name: only when the owner has set a
  /// rating of 4.3+ in game tuning (`GameTuning.proRatingShownOn`).
  final String? rating;

  /// Appended under the perks (premium screen's ALSO INCLUDED rows).
  final Widget? extra;

  /// Set when the card is given a bounded height (inside [Expanded] in a
  /// [StoreFillScroll]): the perks spread over the spare height instead of
  /// leaving it empty under the card.
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final s = context.uiScale;
    final perkLines = [for (final perk in perks) StorePerkLine(perk)];
    return LBBlock(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              LBCellSMark(size: 54 * s),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LBCellText(l10n.lbPro, cell: 8 * s, color: LB.gold, glow: true),
                    const SizedBox(height: 8),
                    Text(
                      l10n.lbProName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: LBText.label(p).copyWith(fontSize: 10.5),
                    ),
                    // Google Play's count, so Android only.
                    if (defaultTargetPlatform == TargetPlatform.android) ...[
                      const SizedBox(height: 6),
                      Text(
                        l10n.storeProDownloads,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: LBText.body(p, color: LB.gold, size: 11.5),
                      ),
                    ],
                    if (rating != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        rating!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: LBText.label(p, color: LB.gold)
                            .copyWith(fontSize: 10.5),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (expand)
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: perkLines,
              ),
            )
          else
            ...perkLines,
          ?extra,
        ],
      ),
    );
  }
}

/// MONTHLY / YEARLY price block. The selected plan is the lime fill.
class StorePlanBlock extends StatelessWidget {
  const StorePlanBlock({
    super.key,
    required this.label,
    required this.price,
    required this.line,
    required this.selected,
    this.trialLabel,
    this.saveLabel,
    this.onTap,
  });

  /// "SAVE 16%" on the yearly block, when the saving is known; "40% OFF" on
  /// both blocks during a sale.
  final String? saveLabel;

  final String label;

  /// Always the store's price string.
  final String price;
  final String line;
  final bool selected;

  /// Free-trial badge text, when the store offers one on this plan.
  final String? trialLabel;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.lb;
    final kind = selected ? LBBlockKind.fill : LBBlockKind.outline;
    final fg = LBBlock.foregroundOf(kind, p);
    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: LBBlock(
        kind: kind,
        onTap: onTap,
        padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    label.upper,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: LBText.label(p, color: fg.withValues(alpha: .75))
                        .copyWith(fontSize: 10.5),
                  ),
                ),
                if (saveLabel != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: selected ? fg : LB.gold,
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: Text(
                      saveLabel!,
                      maxLines: 1,
                      style: LBText.button(
                        p,
                        // Selected: dark chip on the lime fill, lime text.
                        color: selected
                            ? p.lime
                            : LBBlock.foregroundOf(LBBlockKind.goldFill, p),
                        size: 9.5,
                      ).copyWith(letterSpacing: .4),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                price,
                maxLines: 1,
                style: LBText.value(p, color: fg, size: 24),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              line,
              style: LBText.body(p, color: fg.withValues(alpha: .72), size: 11),
            ),
            if (trialLabel != null) ...[
              const SizedBox(height: 6),
              Text(
                trialLabel!,
                style: LBText.button(p, color: selected ? fg : LB.gold, size: 10.5)
                    .copyWith(letterSpacing: .6),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Two plan blocks side by side at equal height.
class StorePlanRow extends StatelessWidget {
  const StorePlanRow({super.key, required this.monthly, required this.yearly});

  final Widget monthly;
  final Widget yearly;

  @override
  Widget build(BuildContext context) => IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [Expanded(child: monthly), Expanded(child: yearly)],
        ),
      );
}

/// The gold GO PRO button. When the selected plan has a free trial the
/// label says so instead (the stores expect "Start free trial" there).
class StoreGoProButton extends StatelessWidget {
  const StoreGoProButton({
    super.key,
    required this.onTap,
    this.trialLabel,
    this.busyLabel,
  });

  final VoidCallback? onTap;
  final String? trialLabel;

  /// Non-null = a purchase is verifying: spinner + this label, disabled.
  final String? busyLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final fg = LBBlock.foregroundOf(LBBlockKind.goldFill, p);
    final s = context.uiScale;
    final Widget child;
    if (busyLabel != null) {
      child = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          StoreSpinner(color: fg, size: 16),
          const SizedBox(width: 10),
          Text(busyLabel!, style: LBText.button(p, color: fg, size: 14)),
        ],
      );
    } else if (trialLabel != null) {
      child = Text(
        trialLabel!.upper,
        textAlign: TextAlign.center,
        maxLines: 2,
        style: LBText.button(p, color: fg, size: 16),
      );
    } else {
      child = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          LBPixelIcon(LBIcon.crown, cell: 4.4 * s, color: fg),
          const SizedBox(width: 14),
          Flexible(child: LBCellText(l10n.lbGoPro, cell: 6.5 * s, color: fg)),
        ],
      );
    }
    return LBBlock(
      kind: LBBlockKind.goldFill,
      height: context.lbCell * 3.5,
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      // The store sheet is the feedback.
      feedback: false,
      onTap: busyLabel != null ? null : onTap,
      child: child,
    );
  }
}

/// MONTHLY / YEARLY blocks from one [ProPlanPricing]: each plan's store
/// price and trial, and on the yearly block its monthly equivalent and a
/// SAVE badge. A plan on sale carries "40% OFF" instead, and a gold strip
/// above says how much and until when; the SAVE badge is left out while
/// either plan is on sale (two different percents would confuse). Shared by
/// the Store's Pro tab and the Pro screen.
class StoreProPlans extends StatelessWidget {
  const StoreProPlans({
    super.key,
    required this.pricing,
    required this.yearly,
    required this.onSelect,
  });

  final ProPlanPricing pricing;

  /// Whether the yearly plan is the selected one.
  final bool yearly;

  /// Null while a purchase is verifying: the blocks don't take taps.
  final ValueChanged<bool>? onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final monthlyTrial = pricing.monthlyTrialDays;
    final yearlyTrial = pricing.yearlyTrialDays;
    final perMonth = pricing.yearlyPerMonth;
    final save = pricing.yearlySavePercent;
    final monthlySale = pricing.monthlySale;
    final yearlySale = pricing.yearlySale;
    final onSale = monthlySale != null || yearlySale != null;
    final plans = StorePlanRow(
      monthly: StorePlanBlock(
        label: l10n.lbMonthly,
        price: pricing.monthlyPrice,
        line: l10n.lbPerMonth,
        saveLabel: monthlySale != null
            ? l10n.storeSaleChip(monthlySale.percent)
            : null,
        selected: !yearly,
        trialLabel: monthlyTrial != null
            ? l10n.storeFreeTrialBadge(monthlyTrial)
            : null,
        onTap: onSelect == null ? null : () => onSelect!(false),
      ),
      yearly: StorePlanBlock(
        label: l10n.lbYearly,
        price: pricing.yearlyPrice,
        line: perMonth != null
            ? l10n.lbPerYearPerMonth(perMonth)
            : l10n.lbPerYearBestValue,
        saveLabel: yearlySale != null
            ? l10n.storeSaleChip(yearlySale.percent)
            : save != null && !onSale
            ? l10n.storeSavePercent(save)
            : null,
        selected: yearly,
        trialLabel: yearlyTrial != null
            ? l10n.storeFreeTrialBadge(yearlyTrial)
            : null,
        onTap: onSelect == null ? null : () => onSelect!(true),
      ),
    );
    if (!onSale) return plans;
    // One strip when both plans share the sale; otherwise each names its plan.
    final both = monthlySale == yearlySale;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (monthlySale != null && !both)
          StoreSaleStrip(sale: monthlySale, plan: l10n.lbMonthly),
        if (yearlySale != null)
          StoreSaleStrip(sale: yearlySale, plan: both ? null : l10n.lbYearly),
        plans,
      ],
    );
  }
}

/// Gold strip over the plan blocks while a Pro plan is on sale: how much off, the
/// end in the player's own date and time, and what happens on renewal.
class StoreSaleStrip extends StatelessWidget {
  const StoreSaleStrip({super.key, required this.sale, this.plan});

  final ProSale sale;

  /// The plan the sale covers ("YEARLY"), or null when it covers both.
  final String? plan;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final ends = DateFormat.MMMd(locale).add_jm().format(sale.endsAt.toLocal());
    return LBBlock(
      // Outlined, not filled: a gold fill is the buy button's look, and this
      // isn't tappable.
      kind: LBBlockKind.gold,
      padding: const EdgeInsets.fromLTRB(14, 9, 14, 9),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            plan == null
                ? l10n.storeSaleTitle(sale.percent)
                : '$plan: ${l10n.storeSaleChip(sale.percent)}',
            style: LBText.button(p, color: LB.gold, size: 15),
          ),
          const SizedBox(height: 2),
          Text(
            l10n.storeSaleEnds(ends),
            style: LBText.body(p, color: p.ink, size: 11.5),
          ),
        ],
      ),
    );
  }
}

/// One plain line under GO PRO saying what the selected plan costs and
/// when: with a trial, the price that follows it and that cancelling before
/// it ends costs nothing; without, the price and that it renews. Both
/// stores want the post-trial price right where the player commits.
class StorePlanTerms extends StatelessWidget {
  const StorePlanTerms({
    super.key,
    required this.pricing,
    required this.yearly,
  });

  final ProPlanPricing pricing;
  final bool yearly;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final price = pricing.priceOf(yearly: yearly);
    final period = yearly ? l10n.storePerYear : l10n.storePerMonth;
    final trial = pricing.trialOf(yearly: yearly);
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Text(
        trial != null
            ? l10n.storePlanTermsTrial(trial, price, period)
            : l10n.storePlanTermsRenew(price, period),
        textAlign: TextAlign.center,
        style: LBText.body(p, color: p.inkMuted, size: 11),
      ),
    );
  }
}

/// "You have Pro" status block: crown, title in cells, detail lines, and an
/// optional chip / action.
class StoreProActiveBlock extends StatelessWidget {
  const StoreProActiveBlock({
    super.key,
    required this.title,
    required this.line,
    this.detail,
    this.chip,
    this.action,
  });

  final String title;
  final String line;
  final String? detail;
  final Widget? chip;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final p = context.lb;
    return LBBlock(
      kind: LBBlockKind.gold,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              LBPixelIcon(LBIcon.crown, cell: 5 * context.uiScale, color: LB.gold),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LBCellText(
                      title,
                      cell: 4.5 * context.uiScale,
                      color: LB.gold,
                      glow: true,
                    ),
                    if (chip != null) ...[const SizedBox(height: 8), chip!],
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(line, style: LBText.body(p, color: p.ink, size: 12)),
          if (detail != null) ...[
            const SizedBox(height: 3),
            Text(detail!, style: LBText.body(p, size: 11.5)),
          ],
          if (action != null) ...[const SizedBox(height: 12), action!],
        ],
      ),
    );
  }
}

/// Footer: "Prices come from your app store." and RESTORE PURCHASES.
class StoreFooter extends StatelessWidget {
  const StoreFooter({super.key, required this.onRestore});

  final VoidCallback onRestore;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          l10n.lbStoreFooter,
          textAlign: TextAlign.center,
          style: LBText.body(p, color: p.inkDim, size: 11),
        ),
        Semantics(
          button: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              LBFeedback.tap();
              onRestore();
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Text(
                l10n.lbRestorePurchases,
                style: LBText.button(p, color: p.lime, size: 12).copyWith(
                  letterSpacing: 2,
                  decoration: TextDecoration.underline,
                  decorationColor: p.lime,
                  decorationThickness: 1.6,
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            l10n.lbRestoreAccountHint,
            textAlign: TextAlign.center,
            style: LBText.body(p, color: p.inkDim, size: 11),
          ),
        ),
      ],
    );
  }
}
