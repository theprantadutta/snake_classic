import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:snake_classic/core/di/injection.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/l10n/server_text_l10n.dart';
import 'package:snake_classic/models/snake_coins.dart';
import 'package:snake_classic/models/weekly_quest.dart';
import 'package:snake_classic/presentation/bloc/coins/coins_cubit.dart';
import 'package:snake_classic/presentation/bloc/theme/theme_cubit.dart';
import 'package:snake_classic/services/ads/ad_service.dart';
import 'package:snake_classic/services/ads/ad_reward_floor.dart';
import 'package:snake_classic/services/first_run_service.dart';
import 'package:snake_classic/services/audio_service.dart';
import 'package:snake_classic/services/haptic_service.dart';
import 'package:snake_classic/services/weekly_quest_service.dart';
import 'package:snake_classic/widgets/ads/reward_toast.dart';
import 'package:snake_classic/widgets/arcade_snackbar.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/widgets/lb_screens/daily/lb_daily_parts.dart';

/// Weekly quests, on the same system as Daily (screen 09): progress block,
/// one block per quest, CLAIM per quest.
class WeeklyQuestsScreen extends StatefulWidget {
  const WeeklyQuestsScreen({super.key});

  @override
  State<WeeklyQuestsScreen> createState() => _WeeklyQuestsScreenState();
}

class _WeeklyQuestsScreenState extends State<WeeklyQuestsScreen> {
  final WeeklyQuestService _service = WeeklyQuestService();
  final AudioService _audioService = AudioService();

  /// Re-renders the "resets in" countdown once a minute.
  Timer? _clock;

  @override
  void initState() {
    super.initState();
    // initialize() no-ops if already loaded; refresh() is the explicit
    // user-pull-to-refresh path.
    WidgetsBinding.instance.addPostFrameCallback((_) => _service.initialize());
    _clock = Timer.periodic(const Duration(minutes: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _clock?.cancel();
    super.dispose();
  }

  Future<void> _claimReward(WeeklyQuest quest) async {
    // Capture before the await — reading context across the async gap is unsafe.
    final l10n = AppLocalizations.of(context)!;
    final success = await _service.claimReward(quest.id);
    if (!success || !mounted) return;

    // No grant here. WeeklyQuestService.claimReward already credited the
    // coins — this screen crediting them again meant one tap produced two
    // transactions, the same defect the daily-challenge screens had.
    HapticService().mediumImpact();
    _audioService.playSound('coin_collect');

    // The claim toast offers a rewarded "2×" on the quest's coins, like the
    // daily-challenge claim. Not gated on a loaded ad: showRewardedOrWait
    // loads on demand and says so when nothing comes back.
    final ads = getIt.isRegistered<AdService>() ? getIt<AdService>() : null;
    final canDouble = ads != null && ads.adsEnabled && quest.coinReward > 0;
    final messenger = ScaffoldMessenger.of(context);
    final coins = context.read<CoinsCubit>();
    final theme = context.read<ThemeCubit>().state.currentTheme;

    // At least 25 once past the first three games (AdRewardFloor).
    final bonus = AdRewardFloor.doubledBonus(
      quest.coinReward,
      floorEnabled: FirstRunService().hasCompletedOnboarding,
    );

    Future<void> doubleIt() async {
      final outcome = await ads!.showRewardedOrWait(
        placement: AdService.placementWeeklyQuest2x,
        onReward: () {
          // An ad-funded bonus on top of the claim, so it is credited as
          // watchedAd (as the game-over 2× is), not as a second claim.
          coins.earnCoins(
            CoinEarningSource.watchedAd,
            customAmount: bonus,
            itemName: 'Weekly quest 2x',
            metadata: {'doubled': true, 'quest_id': quest.id},
          );
          showRewardToast(
            messenger,
            l10n.dchDoubledBonus(bonus),
            icon: Icons.monetization_on,
          );
        },
      );
      if (outcome == RewardedOutcome.unavailable) {
        messenger.showSnackBar(
          arcadeSnackBarFor(
            theme,
            message: l10n.goNoAdAvailable,
            icon: Icons.hourglass_empty,
          ),
        );
      }
    }

    messenger.showSnackBar(
      arcadeSnackBar(
        context,
        message: l10n.wqClaimToast(quest.coinReward, quest.battlePassXpReward),
        tone: ArcadeSnackTone.success,
        icon: Icons.monetization_on,
        duration: Duration(seconds: canDouble ? 6 : 4),
        actionLabel: canDouble ? l10n.dchWatchTo2x : null,
        onAction: canDouble ? doubleIt : null,
      ),
    );
  }

  static LBIcon _questIcon(WeeklyQuestType type) => switch (type) {
    WeeklyQuestType.score => LBIcon.star,
    WeeklyQuestType.foodEaten => LBIcon.apple,
    WeeklyQuestType.gamesPlayed => LBIcon.play,
    WeeklyQuestType.survival => LBIcon.hourglass,
    WeeklyQuestType.gameMode => LBIcon.grid,
    WeeklyQuestType.tournamentParticipation => LBIcon.trophy,
    WeeklyQuestType.dailyChallengesCompleted => LBIcon.calendar,
    WeeklyQuestType.battlePassTiersReached => LBIcon.crown,
  };

  /// "resets in …" from the quests' week start, when it lies within the
  /// coming week. Null (line omitted) when there is no honest answer.
  String? _resetLine(AppLocalizations l10n, List<WeeklyQuest> quests) {
    if (quests.isEmpty) return null;
    // The server's weeks run Monday 00:00 UTC to Monday 00:00 UTC (ISO week
    // of the UTC date). Its week start arrives as a bare date, which parses
    // as LOCAL midnight, so counting from it was off by the UTC offset
    // (6 h early in Bangladesh). Count to the next UTC Monday instead, and
    // use the quests' start only to drop the line for a stale cached week.
    final now = DateTime.now().toUtc();
    final end = DateTime.utc(
      now.year,
      now.month,
      now.day,
    ).add(Duration(days: 8 - now.weekday));
    final sinceStart = end.difference(quests.first.weekStartDate);
    if (sinceStart > const Duration(days: 8)) return null;
    final left = end.difference(now);
    if (left.isNegative || left > const Duration(days: 7)) return null;
    return l10n.lbResetsIn(lbResetCountdown(l10n, left));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final g = context.lbGutter;
    return ListenableBuilder(
      listenable: _service,
      builder: (context, _) {
        final quests = _service.quests;
        final claimable = _service.claimableCount;
        final reset = _resetLine(l10n, quests);
        final subline = [
          ?reset,
          if (claimable > 0) l10n.wqClaimable(claimable),
        ].join(' · ');
        return LBScaffold(
          title: l10n.lbWeeklyTitle,
          subtitle: l10n.lbWeeklySubtitle,
          trailing: LBRefreshBlock(
            busy: _service.isLoading,
            onTap: _service.refresh,
          ),
          body: RefreshIndicator(
            onRefresh: _service.refresh,
            color: p.lime,
            backgroundColor: p.deep,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.fromLTRB(
                g,
                context.lbCell * .9,
                g,
                context.lbCell * 1.5,
              ),
              children: [
                // "0 of 0 done" says nothing when the list never loaded.
                if (quests.isNotEmpty || !_service.lastRefreshFailed)
                  LBDailyProgressBlock(
                    done: _service.completedCount,
                    total: quests.length,
                    subline: subline.isEmpty ? null : subline,
                    icon: LBIcon.calendar,
                  ),
                if (_service.isLoading && quests.isEmpty)
                  ...List.generate(3, (_) => const LBQuestSkeleton())
                else if (quests.isEmpty && _service.lastRefreshFailed)
                  // Not "no quests this week": the fetch failed.
                  LBLoadFailedBlock(onRetry: _service.refresh)
                else if (quests.isEmpty)
                  LBEmptyBlock(icon: LBIcon.calendar, title: l10n.wqNoQuests)
                else
                  for (final quest in quests)
                    LBQuestBlock(
                      icon: _questIcon(quest.type),
                      title: quest.localizedTitle(l10n),
                      description: quest.localizedDescription(l10n),
                      difficulty: quest.difficulty,
                      current: quest.currentProgress,
                      target: quest.targetValue,
                      progress: quest.progressPercentage,
                      completed: quest.isCompleted,
                      rewardLine: l10n.lbRewardCoinsXp(
                        context.formatInt(quest.coinReward),
                        context.formatInt(quest.battlePassXpReward),
                      ),
                      action: quest.canClaim
                          ? LBQuestClaim(() => _claimReward(quest))
                          : quest.claimedReward
                          ? const LBQuestClaimed()
                          : null,
                    ),
              ],
            ),
          ),
        );
      },
    );
  }
}
