import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/core/di/injection.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/models/first_goals.dart';
import 'package:snake_classic/presentation/bloc/premium/premium_cubit.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/analytics/retention_events.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/widgets/lb_screens/game_over/next_goals_panel.dart';

/// A new player's goals on game over, one at a time, in NEXT UP's place
/// until all six are done. Always two rows, so the screen keeps its shape
/// from goal to goal.
class FirstGoalsPanel extends StatefulWidget {
  const FirstGoalsPanel({
    super.key,
    required this.goals,
    required this.before,
  });

  /// With the run that just ended counted in.
  final FirstGoals goals;

  /// Goals done before that run.
  final int before;

  static String line(AppLocalizations l10n, FirstGoal goal) => switch (goal) {
    FirstGoal.eatFive || FirstGoal.eatTwentyFive => l10n.goalEat(goal.target),
    FirstGoal.scoreFifty ||
    FirstGoal.scoreHundred => l10n.goalScore(goal.target),
    FirstGoal.grabPowerUp => l10n.goalPowerUp,
    FirstGoal.playFive => l10n.goalPlay(goal.target),
  };

  static LBIcon icon(FirstGoal goal) => switch (goal) {
    FirstGoal.eatFive || FirstGoal.eatTwentyFive => LBIcon.apple,
    FirstGoal.scoreFifty || FirstGoal.scoreHundred => LBIcon.star,
    FirstGoal.grabPowerUp => LBIcon.bolt,
    FirstGoal.playFive => LBIcon.play,
  };

  @override
  State<FirstGoalsPanel> createState() => _FirstGoalsPanelState();
}

class _FirstGoalsPanelState extends State<FirstGoalsPanel> {
  @override
  void initState() {
    super.initState();
    if (!getIt.isRegistered<AnalyticsFacade>()) return;
    final goals = widget.goals;
    unawaited(getIt<AnalyticsFacade>().trackFirstGoals(
      done: goals.done,
      finishedNow: goals.done - widget.before,
      current: goals.current?.name,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final goals = widget.goals;
    final current = goals.current;
    final premium = context.watch<PremiumCubit>().state;
    // The skin is owned once the run is written down, a moment later.
    final canWear =
        goals.complete && premium.isSkinOwned(FirstGoals.rewardSkinId);
    final worn = premium.selectedSkinId == FirstGoals.rewardSkinId;
    final progress = current == null ? 0 : goals.progress(current);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LBSectionLabel(
          l10n.goalsTitle,
          color: p.lime,
          trailing: '${goals.done}/${FirstGoal.values.length}',
        ),
        if (current != null)
          GoalRow(
            icon: FirstGoalsPanel.icon(current),
            title: FirstGoalsPanel.line(l10n, current),
            subtitle: goals.done > widget.before
                ? l10n.goalDoneNext(goals.left)
                : l10n.goalsLeft(goals.left),
            progress: progress / current.target,
            trailing: '$progress/${current.target}',
          )
        else
          GoalRow(
            icon: LBIcon.check,
            title: l10n.goalsAllDone,
            subtitle: l10n.goalsEarned,
            trailing: !canWear
                ? null
                : worn
                ? l10n.lbEquipped
                : l10n.lbEquip,
            gold: true,
            onTap: canWear && !worn
                ? () => context
                      .read<PremiumCubit>()
                      .selectSkin(FirstGoals.rewardSkinId)
                : null,
          ),
        if (current != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: LB.blockSpace + 8),
            child: Text(
              l10n.goalsReward,
              style: LBText.body(p, color: p.inkMuted, size: 11.5),
            ),
          ),
      ],
    );
  }
}

/// After the first finished game of a day: how many days in a row, and that
/// a missed one is no drama.
class PlayStreakLine extends StatelessWidget {
  const PlayStreakLine({super.key, required this.days});

  final int days;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: LB.blockSpace + 8,
        vertical: 8,
      ),
      child: Row(
        children: [
          const LBPixelIcon(LBIcon.flame, cell: 3, color: LB.gold),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.lbBonusStreak(days),
                  style: LBText.button(p, color: LB.gold, size: 12),
                ),
                const SizedBox(height: 2),
                Text(l10n.streakForgiven, style: LBText.body(p, size: 11.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
