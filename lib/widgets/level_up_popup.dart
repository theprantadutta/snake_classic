import 'package:material_ui/material_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:snake_classic/core/di/injection.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/models/snake_coins.dart';
import 'package:snake_classic/presentation/bloc/coins/coins_cubit.dart';
import 'package:snake_classic/services/ads/ad_service.dart';
import 'package:snake_classic/services/progression_service.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/utils/upper_case.dart';

/// Celebratory dialog shown when the player crosses a level threshold.
/// Shows the coin reward that ProgressionService credited for the level, and
/// for players who see ads an opt-in "2× COINS · AD" that pays the level's
/// coins once more after a rewarded ad (the daily bonus / game-over pattern).
class LevelUpPopup extends StatefulWidget {
  final GameTheme theme;
  final int level;

  const LevelUpPopup({super.key, required this.theme, required this.level});

  static Future<void> show({
    required BuildContext context,
    required GameTheme theme,
    required int level,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withValues(alpha: 0.8),
      builder: (dialogContext) => LevelUpPopup(theme: theme, level: level),
    );
  }

  @override
  State<LevelUpPopup> createState() => _LevelUpPopupState();
}

enum _DoubleState { offered, loading, unavailable, notFinished, doubled }

class _LevelUpPopupState extends State<LevelUpPopup> {
  /// Decided once when the dialog opens: Pro (or no consent / SDK) never
  /// sees the offer. Remove Ads owners do, like every other opt-in 2× ad.
  /// Nor does a player whose daily earning cap can't take the whole bonus:
  /// `earnCoins` would pay nothing (or part), and an ad watched for nothing
  /// is worse than no offer (seen on the tablet, 2026-12-14).
  late final bool _offerDouble =
      getIt.isRegistered<AdService>() &&
      getIt<AdService>().adsEnabled &&
      context.read<CoinsCubit>().state.remainingDailyEarnings >= _coins;

  _DoubleState _double = _DoubleState.offered;

  int get _coins => ProgressionService.coinRewardForLevel(widget.level);

  Future<void> _watchToDouble() async {
    if (_double == _DoubleState.loading || _double == _DoubleState.doubled) {
      return;
    }
    final ads = getIt<AdService>();
    // Read before the ad: onReward fires after the ad closes, an async gap.
    final coinsCubit = context.read<CoinsCubit>();
    final bonus = _coins;
    setState(() => _double = _DoubleState.loading);
    Future<bool>? paid;
    final outcome = await ads.showRewardedOrWait(
      placement: AdService.placementLevelUp2x,
      onReward: () => paid = coinsCubit.earnCoins(
        CoinEarningSource.watchedAd,
        customAmount: bonus,
        itemName: 'Level-up coins 2x',
        metadata: {'doubled': true, 'level': widget.level},
      ),
    );
    // "Doubled" only once the coins are really credited: earnCoins returns
    // false when the daily cap refused them (another run's coins can fill
    // it while the dialog is open).
    if (paid != null && await paid!) {
      if (mounted) setState(() => _double = _DoubleState.doubled);
      return;
    }
    if (!mounted) return;
    if (paid != null) {
      setState(() => _double = _DoubleState.unavailable);
      return;
    }
    setState(() {
      _double = outcome == RewardedOutcome.unavailable
          ? _DoubleState.unavailable
          : _DoubleState.notFinished;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final doubled = _double == _DoubleState.doubled;
    final shownCoins = doubled ? _coins * 2 : _coins;
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: LB.margin * 1.5, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 380),
        child: LBBlock(
          kind: LBBlockKind.sheet,
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: LBPixelIcon(LBIcon.star, cell: 11, color: p.lime)
                    .animate(onPlay: (c) => c.repeat(reverse: true))
                    .scale(
                      duration: 900.ms,
                      begin: const Offset(1, 1),
                      end: const Offset(1.08, 1.08),
                    ),
              ),
              const SizedBox(height: 18),
              Center(
                child: Semantics(
                  header: true,
                  child: LBCellText(l10n.luLevelUp, cell: 5, glow: true),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                l10n.luReached(widget.level),
                textAlign: TextAlign.center,
                style: LBText.body(p, color: p.ink.withValues(alpha: .8), size: 13),
              ),
              const SizedBox(height: 14),
              // Coin reward: the amount ProgressionService credited for this
              // level (already in the balance by the time this dialog shows),
              // twice that once the 2× ad paid out.
              Center(
                child: LBChip(
                  key: ValueKey(shownCoins),
                  kind: LBChipKind.gold,
                  icon: LBIcon.coin,
                  height: 28,
                  label: l10n.lbCoinsReward(context.formatInt(shownCoins)),
                )
                    .animate(key: ValueKey(shownCoins))
                    // A pop when the 2× lands; the first build plays no scale.
                    .scale(
                      begin: Offset(doubled ? 1.25 : 1, doubled ? 1.25 : 1),
                      duration: 320.ms,
                      curve: Curves.easeOutBack,
                    ),
              ),
              const SizedBox(height: 20),
              LBBlock(
                kind: LBBlockKind.fill,
                height: 52,
                alignment: Alignment.center,
                onTap: () => context.pop(),
                child: Text(
                  l10n.luNice.upper,
                  style: LBText.button(p, color: p.onLime, size: 14).copyWith(letterSpacing: 2.4),
                ),
              ),
              if (_offerDouble) _doubleRow(context, l10n),
            ],
          ),
        ),
      )
          .animate()
          .fadeIn(duration: 250.ms)
          .scale(begin: const Offset(0.9, 0.9)),
    );
  }

  /// The gold "2× COINS · AD" block under NICE, or a one-line status in its
  /// place while the ad loads, after it pays out, or when it couldn't.
  Widget _doubleRow(BuildContext context, AppLocalizations l10n) {
    final p = context.lb;
    Widget status(String text, {Color? color}) => SizedBox(
          height: 50,
          child: Center(
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: LBText.body(p, color: color ?? p.inkMuted, size: 12),
            ),
          ),
        );
    switch (_double) {
      case _DoubleState.doubled:
        return status(l10n.goCoinsDoubled(_coins), color: LB.gold);
      case _DoubleState.loading:
        return status(l10n.rvoLoadingAd);
      case _DoubleState.unavailable:
      case _DoubleState.notFinished:
      case _DoubleState.offered:
        final note = switch (_double) {
          _DoubleState.unavailable => l10n.goNoAdAvailable,
          _DoubleState.notFinished => l10n.homeAdNotFinished,
          _ => null,
        };
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LBBlock(
              kind: LBBlockKind.gold,
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              alignment: Alignment.center,
              feedback: false,
              semanticLabel: l10n.lbGoDoubleCoins,
              onTap: _watchToDouble,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const LBPixelIcon(LBIcon.tv, cell: 3.2, color: LB.gold),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Text(
                      l10n.lbGoDoubleCoins,
                      style: LBText.button(p, color: LB.gold, size: 12.5),
                    ),
                  ),
                ],
              ),
            ),
            if (note != null)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  note,
                  textAlign: TextAlign.center,
                  style: LBText.body(p, color: p.inkMuted, size: 11),
                ),
              ),
          ],
        );
    }
  }
}
