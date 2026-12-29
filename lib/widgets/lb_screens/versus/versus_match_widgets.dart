import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:snake_classic/core/di/injection.dart';
import 'package:snake_classic/design/lb_motion.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/models/snake_coins.dart';
import 'package:snake_classic/presentation/bloc/coins/coins_cubit.dart';
import 'package:snake_classic/services/multiplayer_service.dart';
import 'package:snake_classic/services/ads/ad_service.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/analytics/versus_events.dart';
import 'package:snake_classic/widgets/ads/reward_toast.dart';
import 'package:snake_classic/widgets/arcade_snackbar.dart';
import 'package:snake_classic/models/match_snapshot.dart';
import 'package:snake_classic/presentation/bloc/multiplayer/multiplayer_cubit.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/widgets/lb_screens/versus/versus_widgets.dart';
import 'package:snake_classic/utils/upper_case.dart';

/// Match HUD and result card for the Versus match (renders 19 and 20).

/// `m:ss` from milliseconds — the match clock and SURVIVED.
String versusClock(int ms) {
  final totalSeconds = ms ~/ 1000;
  final minutes = totalSeconds ~/ 60;
  final seconds = totalSeconds % 60;
  return '$minutes:${seconds.toString().padLeft(2, '0')}';
}

/// Where the match on screen stands, as far as the HUD is concerned.
///
/// The header badge and the status line under the board both read it, so
/// they can never disagree: a match that is over must not say LIVE, and a
/// board that has stopped updating must not keep taunting.
enum VersusMatchPhase {
  /// Snapshots are arriving and nobody has won yet.
  live,

  /// The match is still running on the server, but this device is not
  /// hearing about it (transport dropped, or snapshots stalled).
  reconnecting,

  /// The match is over: a result arrived, or the server said it finished.
  ended,
}

/// The top of the match: two corners, like a fighting game. Your side is in
/// your snake's colour with your score, the rival's in theirs, the clock
/// between them, and along the bottom the bar that says who is winning
/// ([VersusSplitBar]). It runs up behind the status bar.
///
/// You are on the left in every language, like the bar and the colours.
class VersusMatchHeader extends StatelessWidget {
  const VersusMatchHeader({
    super.key,
    required this.me,
    required this.opponent,
    required this.elapsedGameMs,
    this.phase = VersusMatchPhase.live,
  });

  final MatchPlayerState? me;
  final MatchPlayerState? opponent;
  final int elapsedGameMs;
  final VersusMatchPhase phase;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final cell = context.lbCell;
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomPaint(
            painter: _CornersPainter(board: p.board, mine: p.lime, theirs: p.rival),
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                cell * .8,
                MediaQuery.paddingOf(context).top + cell * .5,
                cell * .8,
                cell * .6,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _Side(player: me, name: l10n.lbYou, color: p.lime, end: false),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: cell * .4),
                    child: _ClockPill(elapsedGameMs: elapsedGameMs, phase: phase),
                  ),
                  Expanded(
                    child: _Side(
                      player: opponent,
                      name: opponent?.username ?? l10n.mpWaitingPlayer,
                      color: p.rival,
                      end: true,
                    ),
                  ),
                ],
              ),
            ),
          ),
          VersusSplitBar(myScore: me?.score ?? 0, rivalScore: opponent?.score ?? 0),
        ],
      ),
    );
  }
}

/// The two corners, meeting on a slant.
class _CornersPainter extends CustomPainter {
  const _CornersPainter({required this.board, required this.mine, required this.theirs});

  final Color board;
  final Color mine;
  final Color theirs;

  @override
  void paint(Canvas canvas, Size size) {
    final all = Offset.zero & size;
    // The theme's scene stays out from behind the scores.
    canvas.drawRect(all, Paint()..color = board.withValues(alpha: .72));
    final slant = size.height * .11;
    final mid = size.width / 2;
    Shader fade(Color c, Alignment from, Alignment to) => LinearGradient(
          begin: from,
          end: to,
          colors: [c.withValues(alpha: .34), c.withValues(alpha: .05)],
        ).createShader(all);
    canvas.drawPath(
      Path()
        ..lineTo(mid + slant, 0)
        ..lineTo(mid - slant, size.height)
        ..lineTo(0, size.height)
        ..close(),
      Paint()..shader = fade(mine, Alignment.centerLeft, Alignment.center),
    );
    canvas.drawPath(
      Path()
        ..moveTo(size.width, 0)
        ..lineTo(mid + slant, 0)
        ..lineTo(mid - slant, size.height)
        ..lineTo(size.width, size.height)
        ..close(),
      Paint()..shader = fade(theirs, Alignment.centerRight, Alignment.center),
    );
  }

  @override
  bool shouldRepaint(_CornersPainter old) =>
      old.board != board || old.mine != mine || old.theirs != theirs;
}

/// The match clock with the state of the match under it.
class _ClockPill extends StatelessWidget {
  const _ClockPill({required this.elapsedGameMs, required this.phase});

  final int elapsedGameMs;
  final VersusMatchPhase phase;

  @override
  Widget build(BuildContext context) {
    final p = context.lb;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: p.board.withValues(alpha: .85),
        borderRadius: BorderRadius.circular(16 * context.uiScale),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              versusClock(elapsedGameMs),
              style: LBText.value(p, size: 20).copyWith(
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            const SizedBox(height: 4),
            _MatchBadge(phase: phase),
          ],
        ),
      ),
    );
  }
}

/// LIVE (red dot) while the match runs, the same word in gold without the
/// glow while this device is out of touch, FINAL once it is over. Same
/// height in every phase, so the clock above never jumps.
class _MatchBadge extends StatelessWidget {
  const _MatchBadge({required this.phase});

  final VersusMatchPhase phase;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    if (phase == VersusMatchPhase.ended) {
      return Text(
        l10n.lbFinal,
        key: const ValueKey('versus-badge-final'),
        style: LBText.label(p, color: p.inkMuted),
      );
    }
    final live = phase == VersusMatchPhase.live;
    final color = live ? LB.bonk : LB.gold;
    return Row(
      key: ValueKey(live ? 'versus-badge-live' : 'versus-badge-reconnecting'),
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            boxShadow: live ? [BoxShadow(color: color.withValues(alpha: .6), blurRadius: 6)] : null,
          ),
        ),
        const SizedBox(width: 6),
        Text(l10n.lbLive, style: LBText.label(p, color: color)),
      ],
    );
  }
}

class _Side extends StatelessWidget {
  const _Side({required this.player, required this.name, required this.color, required this.end});

  final MatchPlayerState? player;
  final String name;
  final Color color;
  final bool end;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final alive = player?.alive ?? true;
    final connected = player?.connected ?? true;
    final score = player?.score ?? 0;
    final c = alive ? color : color.withValues(alpha: .45);

    final String? note = !alive ? l10n.mpOut : (!connected ? l10n.mpReconnectingInline : null);
    final align = end ? Alignment.centerRight : Alignment.centerLeft;

    final digits = LBAnimatedCellText(
      '$score',
      cell: 8 * context.uiScale,
      color: c,
      glow: alive,
    );
    // Beside the score, not under it, so the header never changes height.
    final noteText = note == null
        ? null
        : Text(
            note.upper,
            style: LBText.label(p, color: !alive ? LB.bonk : LB.gold).copyWith(fontSize: 13),
          );

    return Semantics(
      liveRegion: true,
      label: '$name ${context.formatInt(score)}${note == null ? '' : ', $note'}',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: end ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Usernames run to 20 characters: shrink a long one to fit rather
          // than cut it, so the rival is always fully named.
          SizedBox(
            height: MediaQuery.textScalerOf(context).scale(18),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: align,
              child: Text(
                name.toUpperCase(),
                maxLines: 1,
                style: LBText.label(p, color: c).copyWith(fontSize: 14, letterSpacing: .5),
              ),
            ),
          ),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: align,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (end && noteText != null) ...[noteText, const SizedBox(width: 10)],
                digits,
                if (!end && noteText != null) ...[const SizedBox(width: 10), noteText],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Who is winning, at a glance: a solid bar across the screen, your colour
/// from your side and the rival's from theirs, meeting where the combined
/// score splits. The scores are on screen as numbers too, so colour is never
/// the only signal.
class VersusSplitBar extends StatelessWidget {
  const VersusSplitBar({super.key, required this.myScore, required this.rivalScore});

  final int myScore;
  final int rivalScore;

  /// Neither side ever shrinks below this share, so nobody reads as wiped
  /// out.
  static const double minShare = .06;

  static double heightOf(BuildContext context) => 7 * context.uiScale;

  static double shareOf(int mine, int theirs) {
    final total = mine + theirs;
    if (total <= 0) return .5;
    return (mine / total).clamp(minShare, 1 - minShare).toDouble();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.lb;
    return ExcludeSemantics(
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: shareOf(myScore, rivalScore)),
        duration: LBMotion.of(context, LBMotion.lingering),
        curve: Curves.easeInOutCubic,
        builder: (context, share, _) => CustomPaint(
          size: Size(double.infinity, heightOf(context)),
          painter: _SplitPainter(share, p.lime, p.rival),
        ),
      ),
    );
  }
}

class _SplitPainter extends CustomPainter {
  const _SplitPainter(this.share, this.mine, this.theirs);

  final double share;
  final Color mine;
  final Color theirs;

  @override
  void paint(Canvas canvas, Size size) {
    final meet = size.width * share;
    canvas.drawRect(Rect.fromLTRB(0, 0, meet, size.height), Paint()..color = mine);
    canvas.drawRect(Rect.fromLTRB(meet, 0, size.width, size.height), Paint()..color = theirs);
    canvas.drawRect(
      Rect.fromCenter(center: Offset(meet, size.height / 2), width: 4, height: size.height),
      Paint()..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(_SplitPainter old) =>
      old.share != share || old.mine != mine || old.theirs != theirs;
}

/// The settled reward under the result (server-decided, fetched).
///
/// Rewards are server-decided and fetched, so there is a real gap between the
/// result arriving and the coins existing. This shows "processing" across that
/// gap and the settled amount afterwards. It never shows a locally-invented
/// figure, and it never queues a local grant — if the fetch is failing the
/// service is retrying, and the honest answer is "not yet".
class VersusRewardLine extends StatelessWidget {
  const VersusRewardLine({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;

    return BlocBuilder<MultiplayerCubit, MultiplayerState>(
      buildWhen: (prev, curr) =>
          prev.settlementStatus != curr.settlementStatus ||
          prev.settlement != curr.settlement,
      builder: (context, state) {
        if (state.settlementStatus == SettlementStatus.none) {
          return const SizedBox.shrink();
        }

        final settled = state.settlement;
        final processing =
            state.settlementStatus != SettlementStatus.applied || settled == null;

        // Nothing was awarded (a loss, or a match the server never settled).
        if (!processing && settled.coinsAwarded <= 0) {
          return const SizedBox.shrink();
        }

        return Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Semantics(
            liveRegion: true,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (processing)
                  const VersusBusyCells(cell: 5, color: LB.gold)
                else
                  const LBPixelIcon(LBIcon.coin, cell: 3, color: LB.gold),
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    processing
                        ? l10n.mpRewardProcessing
                        : l10n.mpCoinReward(settled.coinsAwarded),
                    style: LBText.button(p, color: LB.gold.withValues(alpha: processing ? .75 : 1), size: 12.5),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// "2× COINS · AD" under a Versus win (opt-in rewarded ad, Dec 2026): once
/// the settlement has paid the win's coins, watching an ad pays them again
/// through CoinsCubit, like solo's double-coins button. Hidden without ads
/// (Pro), on a loss or draw, before the coins land, and once used.
class VersusDoubleCoinsButton extends StatefulWidget {
  const VersusDoubleCoinsButton({super.key});

  @override
  State<VersusDoubleCoinsButton> createState() => _VersusDoubleCoinsButtonState();
}

class _VersusDoubleCoinsButtonState extends State<VersusDoubleCoinsButton> {
  bool _used = false;
  bool _busy = false;
  bool _shownLogged = false;

  AnalyticsFacade? get _analytics =>
      getIt.isRegistered<AnalyticsFacade>() ? getIt<AnalyticsFacade>() : null;

  @override
  Widget build(BuildContext context) {
    if (_used) return const SizedBox.shrink();
    if (!getIt.isRegistered<AdService>() || !getIt<AdService>().adsEnabled) {
      return const SizedBox.shrink();
    }
    return BlocBuilder<MultiplayerCubit, MultiplayerState>(
      buildWhen: (prev, curr) =>
          prev.settlementStatus != curr.settlementStatus || prev.settlement != curr.settlement,
      builder: (context, state) {
        final settled = state.settlement;
        if (state.settlementStatus != SettlementStatus.applied ||
            settled == null ||
            settled.coinsAwarded <= 0) {
          return const SizedBox.shrink();
        }
        if (!_shownLogged) {
          _shownLogged = true;
          unawaited(_analytics?.trackVersusDoubleCoins(
              stage: 'shown', botSkill: MultiplayerService().botSkill));
        }
        final l10n = AppLocalizations.of(context)!;
        final p = context.lb;
        final cell = context.lbCell;
        return Padding(
          padding: const EdgeInsets.only(top: 10),
          child: LBBlock(
            kind: LBBlockKind.gold,
            height: cell * 2.8,
            alignment: Alignment.center,
            semanticLabel: l10n.lbGoDoubleCoins,
            onTap: _busy ? null : () => _watch(settled.coinsAwarded),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const LBPixelIcon(LBIcon.coin, cell: 3, color: LB.gold),
                const SizedBox(width: 10),
                Text(
                  l10n.lbGoDoubleCoins,
                  style: LBText.button(p, color: LB.gold, size: 13.5).copyWith(letterSpacing: 2),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _watch(int coins) async {
    final l10n = AppLocalizations.of(context)!;
    final ads = getIt<AdService>();
    final coinsCubit = context.read<CoinsCubit>();
    // Captured before the ad: onReward fires after it closes, across an
    // async gap where reading context is unsafe.
    final messenger = ScaffoldMessenger.of(context);
    final noAd = arcadeSnackBar(context, message: l10n.goNoAdAvailable);
    final loading = arcadeSnackBar(context, message: l10n.rvoLoadingAd);
    final analytics = _analytics;
    setState(() => _busy = true);
    unawaited(analytics?.trackVersusDoubleCoins(
              stage: 'tapped', botSkill: MultiplayerService().botSkill));
    final outcome = await ads.showRewardedOrWait(
      onWaitStart: () => messenger.showSnackBar(loading),
      placement: 'versus_double_coins',
      onReward: () {
        coinsCubit.earnCoins(
          CoinEarningSource.watchedAd,
          customAmount: coins,
          itemName: 'Versus win coins 2x',
          metadata: const {'doubled': true, 'source': 'versus'},
        );
        unawaited(analytics?.trackVersusDoubleCoins(
              stage: 'rewarded', botSkill: MultiplayerService().botSkill));
        if (mounted) setState(() => _used = true);
        showRewardToast(messenger, l10n.goCoinsDoubled(coins), icon: Icons.monetization_on);
      },
    );
    if (mounted) setState(() => _busy = false);
    if (outcome == RewardedOutcome.unavailable) {
      unawaited(analytics?.trackVersusDoubleCoins(
              stage: 'unavailable', botSkill: MultiplayerService().botSkill));
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(noAd);
    }
  }
}

enum VersusOutcome { victory, defeat, draw }

/// The match verdict (render 20), shown in a dialog over the frozen board.
class VersusResultCard extends StatelessWidget {
  const VersusResultCard({
    super.key,
    required this.outcome,
    required this.line,
    this.line2,
    required this.myScore,
    required this.rivalScore,
    this.lengths,
    this.survived,
    required this.onBackToLobby,
    this.onRematch,
  });

  final VersusOutcome outcome;
  final String line;
  final String? line2;
  final int myScore;
  final int rivalScore;

  /// `4 · 6` — null when no snapshot carried the bodies.
  final String? lengths;

  /// `0:29` — null when unknown.
  final String? survived;
  final VoidCallback onBackToLobby;

  /// Null = no rematch offered (friend rooms re-invite from the lobby).
  final VoidCallback? onRematch;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final cell = context.lbCell;
    final (String title, Color titleColor, Color stripe) = switch (outcome) {
      VersusOutcome.victory => (l10n.lbVictory, p.lime, p.lime),
      VersusOutcome.defeat => (l10n.lbDefeat, LB.bonk, LB.bonk.withValues(alpha: .7)),
      VersusOutcome.draw => (l10n.lbDraw, p.ink, p.inkDim),
    };
    final scoreCell = 10 * context.uiScale;
    final short = _shortWindow(context);
    final gap = short ? cell * .6 : cell;

    Widget scoreColumn(String label, int score, Color color) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: LBText.label(p)),
            const SizedBox(height: 10),
            LBCellText(
              '$score',
              cell: scoreCell,
              color: color,
              glow: true,
              semanticsLabel: '$label ${context.formatInt(score)}',
            ),
          ],
        );

    Widget statRow(String label, String value) => LBBlock(
          height: cell * 2.4,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            children: [
              Expanded(child: Text(label, style: LBText.label(p))),
              Text(
                value,
                style: LBText.button(p, color: p.ink, size: 13)
                    .copyWith(fontFeatures: const [FontFeature.tabularFigures()]),
              ),
            ],
          ),
        );

    return LBBlock(
      kind: LBBlockKind.sheet,
      padding: EdgeInsets.zero,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(height: 5, color: stripe),
          Padding(
            padding: EdgeInsets.fromLTRB(18, short ? 16 : 24, 18, short ? 8 : 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Semantics(
                    header: true,
                    child: LBCellText(title, cell: 7.5 * context.uiScale, color: titleColor, glow: true),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  line,
                  textAlign: TextAlign.center,
                  style: LBText.button(p, color: p.ink, size: 12.5).copyWith(letterSpacing: .3, height: 1.4),
                ),
                if (line2 != null) ...[
                  const SizedBox(height: 8),
                  Text(line2!, textAlign: TextAlign.center, style: LBText.body(p, size: 11.5)),
                ],
                SizedBox(height: gap),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(child: Center(child: scoreColumn(l10n.lbYou, myScore, p.lime))),
                    Padding(
                      padding: const EdgeInsets.only(top: 18),
                      child: Text(l10n.lbVs, style: LBText.button(p, color: p.inkDim, size: 13)),
                    ),
                    Expanded(child: Center(child: scoreColumn(l10n.lbRival, rivalScore, p.rival))),
                  ],
                ),
                SizedBox(height: gap),
                if (short && lengths != null && survived != null)
                  Row(
                    children: [
                      Expanded(child: statRow(l10n.lbLength, lengths!)),
                      const SizedBox(width: 10),
                      Expanded(child: statRow(l10n.lbSurvived, survived!)),
                    ],
                  )
                else ...[
                  if (lengths != null) statRow(l10n.lbLength, lengths!),
                  if (survived != null) statRow(l10n.lbSurvived, survived!),
                ],
                const VersusRewardLine(),
                if (outcome == VersusOutcome.victory) const VersusDoubleCoinsButton(),
                SizedBox(height: cell * .7),
                if (onRematch != null)
                  LBBlock(
                    kind: LBBlockKind.fill,
                    height: cell * 3,
                    alignment: Alignment.center,
                    semanticLabel: l10n.lbRematch,
                    onTap: onRematch,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        LBPixelIcon(LBIcon.swords, cell: 3.4, color: p.onLime, accent: LB.bonk),
                        const SizedBox(width: 12),
                        Text(
                          l10n.lbRematch,
                          style: LBText.button(p, color: p.onLime, size: 15).copyWith(letterSpacing: 3),
                        ),
                      ],
                    ),
                  ),
                // REMATCH is the block; the way back is text.
                SizedBox(height: cell * .3),
                LBTextAction(
                  icon: LBIcon.back,
                  label: l10n.lbBackToLobby,
                  color: p.inkMuted,
                  size: 13,
                  onTap: onBackToLobby,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A tablet on its side: wide, but too short for the tall result card, which
/// used to hide the way back to the lobby under the edge.
bool _shortWindow(BuildContext context) {
  final size = MediaQuery.sizeOf(context);
  return size.width > size.height && size.height < 720;
}

/// The footer under the result card, one per outcome: the loss line under a
/// win read like the game hadn't noticed who won.
String versusResultFooter(AppLocalizations l10n, VersusOutcome outcome) => switch (outcome) {
      VersusOutcome.victory => l10n.lbVersusFooterVictory,
      VersusOutcome.draw => l10n.lbVersusFooterDraw,
      VersusOutcome.defeat => l10n.lbVersusFooterDefeat,
    };

/// The result dialog chrome: the card, then the footer line under it.
Future<void> showVersusResultDialog({
  required BuildContext context,
  required VersusOutcome outcome,
  required Widget Function(BuildContext dialogContext) card,
}) {
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withValues(alpha: .7),
    builder: (dialogContext) {
      final p = dialogContext.lb;
      return Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        insetPadding: EdgeInsets.symmetric(
          horizontal: math.max(dialogContext.lbGutter, LB.margin),
          vertical: 24,
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: _shortWindow(dialogContext) ? 560 : 440),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                card(dialogContext),
                SizedBox(height: _shortWindow(dialogContext) ? 10 : 18),
                Text(
                  versusResultFooter(AppLocalizations.of(dialogContext)!, outcome),
                  textAlign: TextAlign.center,
                  style: LBText.body(p, color: p.inkDim, size: 11),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
