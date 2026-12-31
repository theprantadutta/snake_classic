import 'package:snake_classic/game/practice/practice_clip.dart';
import 'package:snake_classic/screens/daily_board_screen.dart';
import 'package:snake_classic/screens/practice_screen.dart';
import 'package:snake_classic/widgets/lb_screens/game_over/first_goals_panel.dart';
import 'package:snake_classic/design/lb_motion.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/widgets/lb/lb_crash_copy.dart';
import 'package:snake_classic/widgets/lb_screens/game_over/game_over_beat_sheet.dart';
import 'package:snake_classic/widgets/lb_screens/game_over/next_goals_panel.dart';
import 'package:snake_classic/widgets/lb_screens/game_over/reminder_ask_row.dart';
import 'package:snake_classic/widgets/game_over_continue_sheet.dart';
import 'package:snake_classic/l10n/enum_l10n.dart';
import 'package:snake_classic/presentation/bloc/premium/premium_cubit.dart';

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart' show kDebugMode;

import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/services/notification_service.dart';
import 'package:snake_classic/widgets/game_mode_picker_sheet.dart';
import 'package:snake_classic/widgets/ads/ad_break_curtain.dart';
import 'package:snake_classic/widgets/ads/reward_toast.dart';
import 'package:snake_classic/widgets/ads/rewarded_interstitial_intro.dart';
import 'package:snake_classic/widgets/tap_arm_guard.dart';
import 'package:snake_classic/services/haptic_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:snake_classic/core/di/injection.dart';
import 'package:snake_classic/l10n/achievement_l10n.dart';
import 'package:snake_classic/game/daily/daily_board.dart';
import 'package:snake_classic/game/race/race_run.dart';
import 'package:snake_classic/widgets/race/race_chart.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/game/maze/maze_levels.dart';
import 'package:snake_classic/game/step/step_best.dart';
import 'package:snake_classic/models/achievement.dart';
import 'package:snake_classic/models/daily_challenge.dart';
import 'package:snake_classic/models/game_state.dart';
import 'package:snake_classic/models/snake_coins.dart';
import 'package:snake_classic/presentation/bloc/auth/auth_cubit.dart';
import 'package:snake_classic/presentation/bloc/coins/coins_cubit.dart';
import 'package:snake_classic/presentation/bloc/game/game_cubit.dart';
import 'package:snake_classic/presentation/bloc/theme/theme_cubit.dart';
import 'package:snake_classic/providers/daily_challenges_provider.dart';
import 'package:snake_classic/router/routes.dart';
import 'package:snake_classic/screens/mazes_screen.dart' show MazeStars;
import 'package:snake_classic/services/achievement_service.dart';
import 'package:snake_classic/services/audio_service.dart';
import 'package:snake_classic/services/ads/ad_service.dart';
import 'package:snake_classic/services/ads/game_over_ad_gate.dart';
import 'package:snake_classic/services/ads/ad_reward_floor.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/analytics/retention_events.dart';
import 'package:snake_classic/services/share_service.dart';
import 'package:snake_classic/services/first_run_service.dart';
import 'package:snake_classic/services/controls_check.dart';
import 'package:snake_classic/services/mode_suggestion.dart';
import 'package:snake_classic/services/run_tip.dart';
import 'package:snake_classic/services/telemetry/player_feedback.dart';
import 'package:snake_classic/services/tuning/tuning_service.dart';
import 'package:snake_classic/widgets/dialogs/control_choice_dialog.dart';
import 'package:snake_classic/widgets/lb_screens/game_over/controls_check_row.dart';
import 'package:snake_classic/widgets/player_feedback_sheet.dart';
import 'package:snake_classic/services/progression_service.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/widgets/achievement_reveal_overlay.dart';
import 'package:snake_classic/widgets/deferred_sign_in_prompt.dart';
import 'package:snake_classic/widgets/level_up_popup.dart';
import 'package:snake_classic/widgets/arcade_snackbar.dart';
import 'package:snake_classic/utils/upper_case.dart';

class GameOverScreen extends ConsumerStatefulWidget {
  const GameOverScreen({super.key});

  @override
  ConsumerState<GameOverScreen> createState() => _GameOverScreenState();
}

class _GameOverScreenState extends ConsumerState<GameOverScreen>
    with WidgetsBindingObserver {
  /// Seeds the crash line so it stays the same across rebuilds.
  final int _seed = DateTime.now().millisecondsSinceEpoch;

  /// The run this screen is about, read once. AGAIN starts the next run
  /// while this screen is still animating out; reading the cubit live there
  /// showed run 1's screen as run 2, which mounted NEXT UP on the way out
  /// and logged a phantom `next_goal_shown`.
  late final int _runNumber;

  /// The reminder row's decision on a new best: null until it decides,
  /// true while it asks. NEXT UP shows only on false (one panel at a time).
  bool? _reminderAsking;

  /// Past the player's first three games, read once like [_runNumber]: the
  /// coin-shop goal row and the 25-coin floor on the 2× ad stay out of the
  /// early game (A/B tests run there).
  late final bool _pastOnboarding;

  final AchievementService _achievementService = AchievementService();
  final ProgressionService _progressionService = ProgressionService();
  final AudioService _audioService = AudioService();
  bool _levelUpShown = false;
  bool _doubledCoins = false; // once-per-run "watch to double coins" guard
  // One 2x COINS watch at a time: with two ads pooled, a double-tap used
  // to play both, one after the other.
  bool _doublingCoins = false;
  int _doubleBonusCoins = 0; // what the 2× ad granted (floored, see AdRewardFloor)

  // Spare height goes to the run chart: lay out once with the base 9 rows,
  // measure what is left under the last block, then grow the chart by that
  // many rows. Measured, not intrinsic — the chart sizes itself with a
  // LayoutBuilder, which cannot report an intrinsic height.
  static const int _baseChartRows = 9;

  /// The chart also gives height back. On a short viewport — a 360x804 dp
  /// phone with the banner under it (Realme RMX3771) — the 9-row base layout
  /// alone was taller than the screen, so WATCH REPLAY sat under the banner
  /// and HOME below the fold. It shrinks to this before anything scrolls.
  static const int _minChartRows = 5;
  static const int _maxChartRows = 18;
  final GlobalKey _contentKey = GlobalKey();
  final GlobalKey _chartKey = GlobalKey();
  double _viewportHeight = 0;
  int _extraChartRows = 0;
  bool _chartFitted = false;

  /// The actions block offers another mode: it takes NEXT UP's place, and
  /// the chart is measured again because the row arrives after the first fit.
  bool _modeTipShown = false;

  /// The mode suggestion or the controls check is on screen.
  void _onModeTip() {
    if (!mounted) return;
    setState(() {
      _modeTipShown = true;
      _chartFitted = false;
    });
  }

  void _fitChart() {
    if (_chartFitted || !mounted) return;
    final content = _contentKey.currentContext?.size;
    final chart = _chartKey.currentContext?.size;
    if (content == null || chart == null || _viewportHeight <= 0) return;
    _chartFitted = true;
    final cellH = chart.height / (_baseChartRows + _extraChartRows);
    if (cellH <= 0) return;
    final spare = _viewportHeight - content.height;
    // Negative spare = the layout overflows: take rows away (rounding up so
    // the last block clears the banner), down to the minimum.
    final extra =
        (_extraChartRows +
                (spare >= 0
                    ? (spare / cellH).floor()
                    : -((-spare) / cellH).ceil()))
            .clamp(
              _minChartRows - _baseChartRows,
              _maxChartRows - _baseChartRows,
            );
    if (extra != _extraChartRows) setState(() => _extraChartRows = extra);
  }

  List<Achievement> _recentAchievements = [];
  bool _achievementsLoaded = false;

  bool _claimingAll = false;

  /// One-shot guard for the deferred sign-in ask. build() runs on every cubit
  /// emission (achievements and XP land asynchronously after this screen
  /// mounts), so without this the prompt would be scheduled several times per
  /// game over.
  bool _signInPromptChecked = false;

  /// The first goals take NEXT UP's place. Decided once per game over: the
  /// run that finishes the last one still shows it.
  late final bool _showFirstGoals;

  /// One-shot guard for the Day-1 reminder, for the same reason as
  /// [_signInPromptChecked] — build() runs repeatedly per game over.
  bool _dayOneReminderArmed = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    final cubit = context.read<GameCubit>();
    _runNumber = cubit.runNumber;
    _showFirstGoals =
        (TuningService.instance.current.firstGoalsEnabled ||
            (kDebugMode && const bool.fromEnvironment('LB_FIRST_GOALS'))) &&
        !cubit.state.isTournamentMode &&
        !cubit.firstGoalsBefore.complete;
    if (cubit.streakReached case final days?) {
      unawaited(getIt<AnalyticsFacade>().trackPlayStreak(days: days));
    }
    _pastOnboarding = !context.read<GameCubit>().isOnboardingRun &&
        FirstRunService().hasCompletedOnboarding;

    _loadAchievements();

    // Re-load when the achievement service notifies. The post-game sync in
    // GameCubit._postGameSync fires server-confirmed unlocks asynchronously —
    // they show up in lastGameUnlocks ~300ms-1s after this screen first builds.
    _achievementService.addListener(_onAchievementsChanged);

    // Player XP is flushed during the same post-game sync, so a level-up
    // lands a beat after this screen mounts — listen, plus check once in
    // case it already landed.
    _progressionService.addListener(_maybeShowLevelUp);
    _maybeShowLevelUp();
  }

  void _onAchievementsChanged() {
    if (mounted) _loadAchievements();
  }

  /// Arms the one-shot Day-1 comeback notification, once per game-over screen.
  ///
  /// Re-armed on every game over rather than only the first, so the reminder
  /// always points ~20h past the player's most recent session instead of
  /// ~20h past a first game they may have followed with ten more. The fixed
  /// notification id in NotificationService makes re-arming a replace, never
  /// a stack.
  void _armDayOneReminder(int highScore, AppLocalizations l10n) {
    if (_dayOneReminderArmed) return;
    _dayOneReminderArmed = true;
    unawaited(
      NotificationService().scheduleDayOneReminder(
        highScore: highScore,
        l10n: l10n,
      ),
    );
  }

  /// Schedules the "save your progress" ask for a guest who just set a
  /// personal best. Every other gate (guest status, first-run window, ask
  /// budget, cooldown) lives in [DeferredSignInPrompt.maybeShow]; this only
  /// decides WHEN to offer it the chance.
  ///
  /// The delay puts it after the score reveal (500ms) and the level-up popup
  /// (1400ms) so the three never stack — the stacking of first-launch prompts
  /// on top of each other is exactly the pattern this whole effort is undoing.
  void _scheduleDeferredSignIn({
    required bool isHighScore,
    required bool isSignedIn,
    required GameTheme theme,
  }) {
    if (_signInPromptChecked) return;
    _signInPromptChecked = true;

    if (!isHighScore || isSignedIn) return;

    Future.delayed(const Duration(milliseconds: 2200), () {
      if (!mounted) return;
      DeferredSignInPrompt.maybeShow(
        context,
        isSignedIn: isSignedIn,
        isNewHighScore: isHighScore,
        theme: theme,
      );
    });
  }

  /// Show the level-up celebration if the latest game crossed a threshold.
  /// Guarded so it fires at most once per game-over screen, and delayed so it
  /// lands after the score + achievement reveals rather than over them.
  void _maybeShowLevelUp() {
    if (_levelUpShown || !mounted) return;
    // Debug-only: `--dart-define=LB_FORCE_LEVEL_UP=true` opens the dialog on
    // every game over (as level 7, a 50-coin level) to test it on a device.
    // It credits nothing itself; only the 2× ad pays. Compiled out of release.
    final level = _progressionService.pendingLevelUp ??
        (kDebugMode && const bool.fromEnvironment('LB_FORCE_LEVEL_UP')
            ? 7
            : null);
    if (level == null) return;
    _levelUpShown = true;
    _progressionService.clearPendingLevelUp();
    Future.delayed(const Duration(milliseconds: 1400), () {
      if (!mounted) return;
      final theme = context.read<ThemeCubit>().state.currentTheme;
      LevelUpPopup.show(context: context, theme: theme, level: level);
    });
  }

  Future<void> _loadAchievements() async {
    try {
      _recentAchievements = _achievementService.lastGameUnlocks;

      setState(() => _achievementsLoaded = true);

      _showUnlockToasts(_recentAchievements);
    } catch (_) {
      setState(() => _achievementsLoaded = true);
    }
  }

  // Deduplicates reveals across reloads — the achievement service can
  // fire a second time after the post-game sync confirms server-side
  // unlocks, and we don't want the same reveal queue twice. The overlay
  // itself also de-dupes against its in-flight queue, but tracking here
  // keeps the wait time before the first reveal predictable.
  final Set<String> _revealedIds = <String>{};

  void _showUnlockToasts(List<Achievement> unlocks) {
    final fresh = unlocks.where((a) => !_revealedIds.contains(a.id)).toList();
    if (fresh.isEmpty) return;
    _revealedIds.addAll(fresh.map((a) => a.id));
    // A new player's first games unlock several trophies at once, and the
    // full-screen reveals (4.2 s each, blocking) buried the first game-over.
    // During onboarding the inline gold trophy row on the card says it
    // instead (retention plan 2026-11, B2).
    if (context.read<GameCubit>().isOnboardingRun) return;
    // Wait until the game-over hero + score have landed before stealing
    // the screen — the trophy reveal should feel like the climax, not a
    // pop-up obscuring the result.
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (!mounted) return;
      AchievementRevealOverlay.show(context, fresh);
    });
  }

  Future<void> _claimAllRewards(List<DailyChallenge> claimable) async {
    if (_claimingAll || claimable.isEmpty) return;
    setState(() => _claimingAll = true);

    final totalClaimed = await ref
        .read(dailyChallengesProvider.notifier)
        .claimAllRewards();

    if (!mounted) return;
    setState(() => _claimingAll = false);

    if (totalClaimed > 0) {
      // Same as the single claim: claimAllRewards already credited the total.
      if (!mounted) return;
      HapticService().heavyImpact();
      _audioService.playSound('coin_collect');

      if (!mounted) return;
      _showClaimSnackbar(
        AppLocalizations.of(context)!.goClaimedTotal(totalClaimed),
      );
    }
  }

  void _showClaimSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      arcadeSnackBar(
        context,
        message: message,
        tone: ArcadeSnackTone.success,
        icon: Icons.monetization_on,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// Closing the app from here must not lose the run still waiting out its
  /// continue window: see GameCubit.finalizeOnAppBackground.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.hidden ||
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      unawaited(context.read<GameCubit>().finalizeOnAppBackground());
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _achievementService.removeListener(_onAchievementsChanged);
    _progressionService.removeListener(_maybeShowLevelUp);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gameCubitState = context.watch<GameCubit>().state;
    final theme = context.watch<ThemeCubit>().state.currentTheme;
    final gameState = gameCubitState.gameState;
    if (gameState == null) {
      return Scaffold(
        body: LBGridBackground(
          child: Center(
            child: LBCellsBar(
              count: 6,
              value: .5,
              cell: 14,
              color: context.lb.lime,
            ),
          ),
        ),
      );
    }

    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final authState = context.watch<AuthCubit>().state;
    final displayHighScore = math.max(gameState.highScore, authState.highScore);
    final maze = gameState.maze;
    // A race is scored against its own rival and never sets the high score.
    final race = gameCubitState.race;
    final raceWon = race != null && race.beats(gameState.score);
    // Null in a normal run and in the race that sets the pace.
    final raceMargin = race?.margin(gameState.score);
    final isHighScore =
        race == null &&
        !gameState.isOffRecord &&
        gameState.score == displayHighScore &&
        gameState.score > 0;

    // Guests who just beat their own record get the sign-in offer here —
    // the moment their progress is demonstrably worth keeping.
    _scheduleDeferredSignIn(
      isHighScore: isHighScore,
      isSignedIn: authState.isSignedIn && !authState.isGuestUser,
      theme: theme,
    );

    // Arm the Day-1 comeback nudge with the score they just posted.
    _armDayOneReminder(displayHighScore, l10n);

    // Challenges this run completed are claimed automatically by the
    // post-game pipeline (DailyChallengeService.autoClaimCompleted). Say so,
    // or the reward is invisible. A manual Claim All shows its own snackbar.
    ref.listen<List<DailyChallenge>>(
      dailyChallengesProvider.select((s) => s.challenges),
      (previous, next) {
        if (previous == null || _claimingAll) return;
        final wasClaimed = {
          for (final c in previous)
            if (c.claimedReward) c.id,
        };
        final coins = next
            .where((c) => c.claimedReward && !wasClaimed.contains(c.id))
            .fold<int>(0, (sum, c) => sum + c.coinReward);
        if (coins > 0) {
          _audioService.playSound('coin_collect');
          _showClaimSnackbar(l10n.goClaimedTotal(coins));
        }
      },
    );
    final challenges = ref.watch(
      dailyChallengesProvider.select((s) => s.challenges),
    );
    final claimable = challenges
        .where((c) => c.canClaim)
        .toList(growable: false);

    final cubit = context.read<GameCubit>();
    final bites = cubit.bitesThisGame;
    final reason = LBCrashCopy.reasonOf(gameState);
    final crashCopy = LBCrashCopy.of(
      l10n,
      reason,
      length: gameState.snake.length,
      food: bites.length,
      seed: _seed,
    );
    final tip = RunTip.forRun(
      runNumber: _runNumber,
      score: gameState.score,
      reason: reason,
      controlScheme: context.read<GameCubit>().controlSchemeName,
      // A race has its own two-colour caption there.
      tournament: gameCubitState.isTournamentMode || race != null,
    );
    final cell = context.lbCell;
    final g = context.lbGutter;

    return Scaffold(
      // Separated from AGAIN / HOME, which sit above it. Google's placement
      // policy calls out ads next to play and navigation buttons by name.
      bottomNavigationBar: const LBBannerSlot(topGap: 20),
      body: LBGridBackground(
        child: SafeArea(
          bottom: false,
          // The reveal: one clock, beats authored in GameOverBeatSheet.
          child: GameOverBeatSheet(
            runKey: (
              _runNumber,
              gameState.score,
              gameState.snake.length,
              bites.length,
            ),
            isNewBest: race == null ? isHighScore : raceWon,
            // Full reveal in the first three games ever, quick after.
            short: _pastOnboarding,
            onBeat: _onBeat,
            builder: (context, reveal) => LayoutBuilder(
              builder: (context, viewport) {
                _viewportHeight = viewport.maxHeight;
                if (!_chartFitted) {
                  WidgetsBinding.instance.addPostFrameCallback(
                    (_) => _fitChart(),
                  );
                }
                // Two lists so landscape can put them side by side.
                final summary = <Widget>[
                  // × YOU BIT YOURSELF. WHY?            RUN 412
                  BeatIn(
                    animation: reveal.headline,
                    rise: -8,
                    child: _BlockAligned(child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            gameState.mazeCleared
                                ? l10n.mazeCleared
                                : l10n.lbGameOverHeadline(
                                    crashCopy.line.upper,
                                  ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: LBText.button(
                              p,
                              color: gameState.mazeCleared ? p.lime : LB.bonk,
                              size: 12.5,
                            ).copyWith(letterSpacing: 1.6),
                          ),
                        ),
                        // RUN n was dropped from the headline (owner, 2026-12-12).
                      ],
                    )),
                  ),
                  if (gameCubitState.isTournamentMode &&
                      gameCubitState.tournamentMode != null) ...[
                    const SizedBox(height: 10),
                    BeatIn(
                      animation: reveal.ribbon,
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: LBChip(
                          icon: LBIcon.trophy,
                          height: 26,
                          kind:
                              gameCubitState.tournamentScoreSubmission ==
                                  TournamentScoreSubmission.failed
                              ? LBChipKind.danger
                              : LBChipKind.gold,
                          label: switch (gameCubitState
                              .tournamentScoreSubmission) {
                            TournamentScoreSubmission.submitted =>
                              l10n.goRibbonTournamentSubmitted,
                            TournamentScoreSubmission.failed =>
                              l10n.goRibbonTournamentFailed,
                            _ => l10n.goRibbonTournamentSubmitting,
                          }.upper,
                        ),
                      ),
                    ),
                  ],
                  SizedBox(height: cell),
                  _BlockAligned(
                    child: maze != null
                        ? _MazeResult(gameState: gameState, reveal: reveal)
                        : _ScoreRow(
                            score: gameState.score,
                            best: gameState.isStep
                                ? math.max(
                                    StepBest.instance.value,
                                    gameState.score,
                                  )
                                : race?.bestWith(gameState.score) ??
                                      displayHighScore,
                            isNewBest: gameState.isStep
                                ? cubit.stepNewBest
                                : race == null
                                ? isHighScore
                                : raceWon,
                            reveal: reveal,
                          ),
                  ),
                  // One rhythm: a cell between sections, the blocks' own
                  // space (8 dp) between rows inside a section.
                  SizedBox(height: cell),
                  BeatIn(
                    animation: reveal.chartLabel,
                    child: raceMargin == null
                        ? LBSectionLabel(
                            l10n.lbGoChartTitle,
                            color: p.lime,
                            trailing: l10n.lbGoChartStats(
                              context.formatInt(bites.length),
                              // Step mode keeps no combo: one bite is still ×1.
                        '${math.max(bites.isEmpty ? 0 : 1, gameState.maxCombo)}',
                            ),
                          )
                        : LBSectionLabel(
                            raceMargin > 0
                                ? l10n.raceWonBy(context.formatInt(raceMargin))
                                : raceMargin < 0
                                    ? l10n.raceLostBy(
                                        context.formatInt(-raceMargin),
                                      )
                                    : l10n.raceTied,
                            color: raceMargin < 0 ? LB.gold : p.lime,
                            trailing: race!.streak >= 2
                                ? l10n.raceStreak('${race.streak}')
                                : null,
                          ),
                  ),
                  KeyedSubtree(
                    key: _chartKey,
                    // Drawn in left to right; LBRunChart's own column
                    // growth runs underneath, untouched.
                    child: BeatClipReveal(
                      animation: reveal.chart,
                      child: raceMargin != null && race?.result != null
                          ? RaceChart(
                              run: race!.result!,
                              rival: race.rival!,
                              height:
                                  cell * (_baseChartRows + _extraChartRows),
                            )
                          : bites.isEmpty
                          // No food: an empty grid with a lone crash mark reads as
                          // broken. Same footprint, said in words.
                          ? LBBlock(
                              kind: LBBlockKind.muted,
                              height:
                                  cell * (_baseChartRows + _extraChartRows) -
                                  LB.inset * 2,
                              alignment: Alignment.center,
                              child: Text(
                                l10n.lbGoNoBites,
                                textAlign: TextAlign.center,
                                style: LBText.body(
                                  p,
                                  color: p.inkMuted,
                                  size: 12,
                                ),
                              ),
                            )
                          : LBRunChart(
                              bites: bites,
                              rows: _baseChartRows + _extraChartRows,
                              crashed:
                                  reason == LBEndReason.wall ||
                                  reason == LBEndReason.self ||
                                  reason == LBEndReason.stepped,
                            ),
                    ),
                  ),
                  // A short early run gets a tip where the caption goes.
                  if (tip != null) ...[
                    const SizedBox(height: 8),
                    BeatIn(
                      animation: reveal.chartLabel,
                      rise: 0,
                      child: _BlockAligned(
                        child: Text(
                          tip.text(l10n),
                          style: LBText.body(p, color: p.lime, size: 13),
                        ),
                      ),
                    ),
                  ] else if (bites.isNotEmpty || raceMargin != null) ...[
                    const SizedBox(height: 8),
                    BeatIn(
                      animation: reveal.chartCaption,
                      rise: 0,
                      child: raceMargin != null
                          ? Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: '● ${l10n.raceYou}',
                                    style: TextStyle(color: p.lime),
                                  ),
                                  TextSpan(
                                    text: '    ● ${RaceStore.versusLast ? l10n.raceRivalLast : l10n.raceRivalBest}',
                                    style: const TextStyle(
                                      color: RaceChart.rivalColor,
                                    ),
                                  ),
                                ],
                              ),
                              style: LBText.label(p).copyWith(fontSize: 10),
                            )
                          : Text(
                              l10n.lbGoChartCaption,
                              style: LBText.label(
                                p,
                                color: p.inkDim,
                              ).copyWith(fontSize: 9),
                            ),
                    ),
                  ],
                ];
                final actions = <Widget>[
                  SizedBox(height: cell),
                  // Inert until AGAIN has arrived: the tap that skips
                  // the reveal must not press a row it was hiding.
                  AbsorbPointer(
                    absorbing: !reveal.actionsLive,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _GameOverActions(
                          onModeTip: _onModeTip,
                          goalsDone:
                              _showFirstGoals && cubit.firstGoals.complete,
                          isNewBest: isHighScore,
                          reminderAsking: _reminderAsking,
                          reveal: reveal,
                          theme: theme,
                          gameState: gameState,
                          coinsEarned:
                              gameCubitState.coinsEarnedThisGame +
                              _doubleBonusCoins,
                          claimable: claimable,
                          claimingAll: _claimingAll,
                          onClaimAll: () => _claimAllRewards(claimable),
                          doubleCoins: _doubleCoinsAction(
                            gameCubitState.coinsEarnedThisGame,
                          ),
                        ),
                        if (_achievementsLoaded &&
                            _recentAchievements.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          BeatIn(
                            animation: reveal.action(
                              _GameOverActions.trophyRow,
                            ),
                            // A line, not a box: the unlock is news, the
                            // tap is a side trip.
                            child: LBPressable(
                              onTap: () {
                                LBFeedback.tap();
                                context.push(AppRoutes.achievements);
                              },
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(
                                  minHeight: 48,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: LB.blockSpace + 8,
                                  ),
                                  child: Row(
                                    children: [
                                      const LBPixelIcon(
                                        LBIcon.trophy,
                                        cell: 3,
                                        color: LB.gold,
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Text.rich(
                                          TextSpan(
                                            children: [
                                              TextSpan(
                                                text:
                                                    '${l10n.lbTrophies} · ${_recentAchievements.length}   ',
                                                style: LBText.button(
                                                  p,
                                                  color: LB.gold,
                                                  size: 12,
                                                ),
                                              ),
                                              TextSpan(
                                                text: _recentAchievements
                                                    .map(
                                                      (a) => a.localizedTitle(
                                                        l10n,
                                                      ),
                                                    )
                                                    .join(' · '),
                                                style: LBText.body(
                                                  p,
                                                  size: 11.5,
                                                ),
                                              ),
                                            ],
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      Text(
                                        lbOpenArrow(context),
                                        style: LBText.button(
                                          p,
                                          color: LB.gold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                        // A new best is the moment a "beat it tomorrow"
                        // reminder means something (retention plan D1).
                        // Finished first goals go before it, just once.
                        if (isHighScore &&
                            !(_showFirstGoals &&
                                cubit.firstGoals.complete)) ...[
                          const SizedBox(height: 4),
                          BeatIn(
                            animation: reveal.action(
                              _GameOverActions.trophyRow,
                            ),
                            child: ReminderAskRow(
                              score: displayHighScore,
                              onDecided: (asking) {
                                if (mounted) {
                                  setState(() => _reminderAsking = asking);
                                }
                              },
                            ),
                          ),
                        ],
                        // NEXT UP: today's dailies, Season XP, tomorrow's
                        // login reward. From the second game on, so the
                        // very first game-over stays about the run (C1).
                        // Half a cell: the text row above already keeps
                        // its own tap-target space under the words.
                        // One panel at a time: on a new best NEXT UP waits
                        // until the reminder row has decided, and stays
                        // away for this game over if it asks.
                        if (cubit.streakReached case final days?) ...[
                          const SizedBox(height: 4),
                          BeatIn(
                            animation: reveal.action(
                              _GameOverActions.trophyRow,
                            ),
                            child: PlayStreakLine(days: days),
                          ),
                        ],
                        // A new player's own goals come before NEXT UP.
                        // Finishing the last one always shows: it is
                        // often a new best too, and happens only once.
                        if (_showFirstGoals &&
                            (cubit.firstGoals.complete ||
                                (race?.dailyDay == null &&
                                    !_modeTipShown &&
                                    (!isHighScore ||
                                        _reminderAsking == false)))) ...[
                          SizedBox(height: cell * .5),
                          BeatIn(
                            animation: reveal.action(
                              _GameOverActions.trophyRow,
                            ),
                            child: FirstGoalsPanel(
                              goals: cubit.firstGoals,
                              before: cubit.firstGoalsBefore.done,
                            ),
                          ),
                        ] else if (race?.dailyDay case final day?) ...[
                          SizedBox(height: cell * .5),
                          BeatIn(
                            animation: reveal.action(
                              _GameOverActions.trophyRow,
                            ),
                            child: DailyBoardPlaceRow(
                              // A new run asks again.
                              key: ValueKey(_runNumber),
                              day: day,
                              onOpen: () => _openDailyBoard(context),
                            ),
                          ),
                        ] else if (_runNumber >= 2 &&
                            !_modeTipShown &&
                            (!isHighScore || _reminderAsking == false)) ...[
                          SizedBox(height: cell * .5),
                          BeatIn(
                            animation: reveal.action(
                              _GameOverActions.trophyRow,
                            ),
                            child: NextGoalsPanel(
                              onOpen: (goal) => _openGoal(context, goal),
                              // Coin-shop row: never in the first three
                              // games, so NEXT UP there is unchanged.
                              showCoinGoal: _pastOnboarding,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ];
                // Landscape (tablets, where Android 16 ignores the portrait
                // lock): the run summary on the left, the actions on the
                // right, so AGAIN is visible without scrolling.
                if (viewport.maxWidth > viewport.maxHeight * 1.25) {
                  // The portrait gutter centres a phone-width column on
                  // tablets; landscape spends the full width on two columns.
                  final lg = cell * 1.5;
                  final usable = math.min(viewport.maxWidth - lg * 2, 1200.0);
                  final half = (usable - lg) / 2;
                  final side = (viewport.maxWidth - usable) / 2;
                  return Padding(
                    key: _contentKey,
                    padding: EdgeInsets.fromLTRB(side, cell * .6, side, 0),
                    // Centred, not top-aligned: on a 4:3 iPad the two
                    // columns are shorter than the screen and used to leave
                    // the whole bottom empty. Taller content still scrolls.
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: half,
                          child: SingleChildScrollView(
                            padding: EdgeInsets.only(bottom: cell),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: summary,
                            ),
                          ),
                        ),
                        SizedBox(width: lg),
                        SizedBox(
                          width: half,
                          child: SingleChildScrollView(
                            padding: EdgeInsets.only(bottom: cell),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              // The actions start with a spacer meant for
                              // under the chart; drop it at the top.
                              children: actions.skip(1).toList(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }
                return SingleChildScrollView(
                  child: Padding(
                    key: _contentKey,
                    padding: EdgeInsets.fromLTRB(g, cell * .6, g, cell),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [...summary, ...actions],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  /// A NEXT UP row was tapped: close the run's continue window first (the
  /// same as REPLAY does), then open that screen over this one.
  Future<void> _openGoal(BuildContext context, String goal) async {
    await context.read<GameCubit>().finalizeGameOver(trigger: 'goal');
    if (!context.mounted) return;
    context.push(switch (goal) {
      'season' => AppRoutes.battlePass,
      // The coin shop: the Coins tab holds this week's picks and the ladder.
      'coins' => '${AppRoutes.store}?tab=1',
      _ => AppRoutes.dailyChallenges,
    });
  }

  Future<void> _openDailyBoard(BuildContext context) async {
    await context.read<GameCubit>().finalizeGameOver(trigger: 'goal');
    if (!context.mounted) return;
    unawaited(openDailyBoard(context, source: 'game_over'));
  }

  /// Light haptic as the score lands and as a new best pops. No sound: the
  /// new-best fanfare already plays from GameCubit's post-game sync.
  void _onBeat(GameOverBeat beat) {
    if (!mounted) return;
    HapticService().lightImpact();
  }

  /// "Watch to double your coins" — rewarded ad, once per game-over screen.
  /// Null (hidden) for Pro, when no coins were earned, or once used.
  VoidCallback? _doubleCoinsAction(int coins) {
    if (coins <= 0 || _doubledCoins) return null;
    if (!getIt.isRegistered<AdService>() || !getIt<AdService>().adsEnabled) {
      return null;
    }
    return () async {
      if (_doublingCoins || _doubledCoins) return;
      _doublingCoins = true;
      try {
        await _watchDoubleCoinsAd(coins);
      } finally {
        _doublingCoins = false;
      }
    };
  }

  Future<void> _watchDoubleCoinsAd(int coins) async {
    {
      final l10n = AppLocalizations.of(context)!;
      final ads = getIt<AdService>();
      final coinsCubit = context.read<CoinsCubit>();
      // Capture before the ad — onReward fires after dismissal, an async gap
      // where reading context is unsafe.
      final messenger = ScaffoldMessenger.of(context);
      final noAd = arcadeSnackBar(context, message: l10n.goNoAdAvailable);
      final loading = arcadeSnackBar(context, message: l10n.rvoLoadingAd);
      // Not gated on a loaded ad: a revive or CONTINUE just before this
      // screen usually took the only pooled one, so the button used to say
      // "no ad" exactly when the player wanted it. This loads on demand.
      // The run's coins again, at least 25 once past the first three games.
      final bonus = AdRewardFloor.doubledBonus(
        coins,
        floorEnabled: _pastOnboarding,
      );
      final outcome = await ads.showRewardedOrWait(
        onWaitStart: () => messenger.showSnackBar(loading),
        placement: 'double_coins',
        onReward: () {
          coinsCubit.earnCoins(
            CoinEarningSource.watchedAd,
            customAmount: bonus,
            itemName: 'Game coins 2x',
            metadata: const {'doubled': true},
          );
          if (mounted) {
            setState(() {
              _doubledCoins = true;
              _doubleBonusCoins = bonus;
            });
          }
          showRewardToast(
            messenger,
            l10n.goCoinsDoubled(bonus),
            icon: Icons.monetization_on,
          );
        },
      );
      if (outcome == RewardedOutcome.unavailable) {
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(noAd);
      }
    }
  }
}

/// SCORE in big snake cells; BEST and the gap (or NEW BEST) beside it.
///
/// On the beat sheet: SCORE fades in, the digits count up from 0 and land,
/// then BEST fades in, or for a new best the gold NEW BEST flashes and the
/// number pops. Without a [reveal] it is drawn at rest.
/// Text that sits outside a block, lined up with the edges of the blocks
/// around it (they keep LB.blockSpace inside the column).
class _BlockAligned extends StatelessWidget {
  const _BlockAligned({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(
      horizontal: LB.blockSpace - LB.inset,
    ),
    child: child,
  );
}

/// A maze's result in the score's place: its number, its stars, and how
/// much was eaten when it wasn't cleared.
class _MazeResult extends StatelessWidget {
  const _MazeResult({required this.gameState, required this.reveal});

  final GameState gameState;
  final GameOverReveal reveal;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final maze = gameState.maze!;
    final cleared = gameState.mazeCleared;
    return BeatIn(
      animation: reveal.headline,
      child: SizedBox(
        height: context.lbCell * 4,
        child: Row(
          children: [
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: LBCellText(
                  l10n.mazeName('${maze.number}'),
                  cell: 7 * context.uiScale,
                  color: cleared ? LB.gold : p.lime,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Semantics(
                  label: l10n.mazeStars('${gameState.mazeStars}'),
                  child: MazeStars(
                    stars: gameState.mazeStars,
                    cell: 5.5 * context.uiScale,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    LBPixelIcon(LBIcon.apple, cell: 2.6, color: p.inkMuted),
                    const SizedBox(width: 6),
                    Text(
                      '${gameState.mazeEaten}/${maze.target}',
                      style: LBText.button(p, color: p.inkMuted, size: 13),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ScoreRow extends StatelessWidget {
  const _ScoreRow({
    required this.score,
    required this.best,
    required this.isNewBest,
    this.reveal,
  });

  final int score;
  final int best;
  final bool isNewBest;
  final GameOverReveal? reveal;

  /// Gold NEW BEST label: on, dip, on, as the number pops.
  static double _flash(double t) {
    if (t <= 0) return 0;
    if (t >= 1) return 1;
    if (t < .25) return t / .25;
    if (t < .5) return 1 - (t - .25) / .25 * .65;
    return .35 + (t - .5) / .5 * .65;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final cell = context.lbCell;
    final r = reveal ?? GameOverReveal.settled;
    final scoreColor = isNewBest ? LB.gold : p.lime;

    final bestLabel = Text(
      isNewBest ? l10n.lbGoNewBest : l10n.lbGoBest,
      style: LBText.label(
        p,
        color: isNewBest ? LB.gold : p.inkMuted,
      ).copyWith(fontSize: 10.5),
    );
    final bestValue = FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: Text(
        context.formatInt(best),
        style: LBText.value(p, color: LB.gold, size: 28),
      ),
    );
    final bestLines = <Widget>[
      if (isNewBest)
        Text(l10n.lbGoNewBestLine, style: LBText.body(p, size: 11.5))
      else if (best > score) ...[
        Text(
          l10n.lbGoBehind(context.formatInt(best - score)),
          style: LBText.body(
            p,
            color: p.inkMuted,
            size: 12,
          ).copyWith(fontWeight: FontWeight.w700),
        ),
        Text(l10n.lbGoBehindLine, style: LBText.body(p, size: 11)),
      ],
    ];

    final Widget bestColumn = isNewBest
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 14),
              AnimatedBuilder(
                animation: r.best,
                child: bestLabel,
                builder: (context, child) => Opacity(
                  opacity: _flash(r.best.value.clamp(0.0, 1.0)),
                  child: child,
                ),
              ),
              const SizedBox(height: 4),
              BeatPop(
                animation: r.best,
                alignment: AlignmentDirectional.centerStart,
                child: bestValue,
              ),
              const SizedBox(height: 4),
              BeatIn(
                animation: r.best,
                rise: 4,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: bestLines,
                ),
              ),
            ],
          )
        : BeatIn(
            animation: r.best,
            rise: 6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 14),
                bestLabel,
                const SizedBox(height: 4),
                bestValue,
                const SizedBox(height: 4),
                ...bestLines,
              ],
            ),
          );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Half and half: BEST and its lines get room to breathe instead of
        // wrapping into a narrow strip.
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BeatIn(
                animation: r.scoreLabel,
                rise: 0,
                child: Text(
                  l10n.lbScoreLabel,
                  style: LBText.label(p).copyWith(fontSize: 10.5),
                ),
              ),
              const SizedBox(height: 4),
              Semantics(
                label: '${l10n.lbScoreLabel} $score',
                excludeSemantics: true,
                child: RepaintBoundary(
                  // Glow only once landed: the glow is a cached image per
                  // string, and a dozen counting strings would churn it.
                  child: BeatIn(
                    animation: r.scoreLabel,
                    rise: 0,
                    child: BeatCount(
                      animation: r.scoreCount,
                      value: score,
                      steps: 14,
                      // Smaller than before (owner, 2026-12-12) and still
                      // fitted to its column: a long score scales down to
                      // the width it has instead of overflowing.
                      builder: (context, shown, landed) => LBCellText(
                        '$shown',
                        cell: cell * .68,
                        glow: landed,
                        color: scoreColor,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 14),
        Expanded(child: RepaintBoundary(child: bestColumn)),
      ],
    );
  }
}

/// [_ScoreRow] for the text-scale layout test; the screen itself is too
/// dependency-heavy to pump whole.
@visibleForTesting
// ignore: library_private_types_in_public_api
typedef GameOverScoreRowForTest = _ScoreRow;

/// One line under AGAIN: a mode the player has not tried.
class _ModeTipRow extends StatelessWidget {
  const _ModeTipRow({
    required this.mode,
    required this.onTap,
    this.afterBest = false,
  });

  final GameMode mode;

  /// Says why now: the run was a new best.
  final bool afterBest;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final name = mode.localizedName(l10n).upper;
    final title = afterBest ? l10n.goBestThenMode(name) : l10n.goTryMode(name);
    final line = switch (mode) {
      GameMode.multiFood => l10n.lbModeLineMultiFood,
      GameMode.zen => l10n.lbModeLineZen,
      GameMode.timeAttack => l10n.lbModeLineTimeAttack,
      _ => l10n.lbModeLinePowerUp,
    };
    return LBBlock(
      kind: LBBlockKind.outline,
      onTap: onTap,
      semanticLabel: '$title. $line',
      padding: const EdgeInsets.fromLTRB(16, 11, 12, 11),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: LBText.button(p, color: p.lime, size: 13)),
                const SizedBox(height: 3),
                Text(line, style: LBText.body(p, color: p.inkMuted, size: 11.5)),
              ],
            ),
          ),
          const SizedBox(width: 10),
          LBPixelIcon(LBIcon.play, cell: 3, color: p.lime),
        ],
      ),
    );
  }
}

/// AGAIN / CONTINUE, rewards, 2× coins, replay and HOME. Owns the game-over
/// ad slot: only AGAIN runs it (HOME never shows an ad, owner 2026-11-29),
/// one press at a time, announced above the buttons, behind a 900 ms
/// tap-arm guard.
class _GameOverActions extends StatefulWidget {
  const _GameOverActions({
    required this.reveal,
    required this.theme,
    required this.gameState,
    required this.coinsEarned,
    required this.claimable,
    required this.claimingAll,
    required this.onClaimAll,
    required this.doubleCoins,
    required this.onModeTip,
    required this.goalsDone,
    required this.isNewBest,
    required this.reminderAsking,
  });

  /// Whether the "remind me tomorrow" row is asking (new best only); null
  /// while it decides.
  final bool? reminderAsking;

  /// The mode suggestion or the controls check is on screen.
  final VoidCallback onModeTip;

  /// This run finished the first goals: their reward has the floor, so no
  /// tip and no question this time.
  final bool goalsDone;
  final bool isNewBest;

  final GameTheme theme;
  final GameState gameState;
  final int coinsEarned;
  final List<DailyChallenge> claimable;
  final bool claimingAll;
  final VoidCallback onClaimAll;
  final VoidCallback? doubleCoins;
  final GameOverReveal reveal;

  // Rows in arrival order on the beat sheet (LBMotion.stagger apart). The
  // coins block is not one of them: it pops on its own, earlier beat.
  static const int noticeRow = 0;
  static const int againRow = 1;
  // Slot 2 was the 2x coins row; it now arrives inside the coins block.
  static const int homeRow = 3;
  static const int trophyRow = 4;

  @override
  State<_GameOverActions> createState() => _GameOverActionsState();
}

class _GameOverActionsState extends State<_GameOverActions> {
  GameTheme get theme => widget.theme;

  // One press at a time. A double-tap on AGAIN used to start the ad slot
  // twice. Deliberately not state: nothing is drawn from it.
  bool _busy = false;

  Timer? _continueTicker;

  /// Latched once CONTINUE has been shown. When the offer closes the block
  /// stays where it was, inert, rather than AGAIN widening into the space
  /// under a thumb that was reaching for CONTINUE — AGAIN runs the ad slot.
  bool _continueOffered = false;

  /// A mode this Classic player has not tried yet, offered now and then.
  GameMode? _modeTip;

  /// "How do the controls feel?", asked once per install.
  bool _controlsCheck = false;

  @override
  void initState() {
    super.initState();
    unawaited(_pickPanel());
    // Repaint the continue countdown while the offer is open, then stop.
    // It used to run for as long as game over stayed up — profiled on the
    // A24, the screen redrew four times a second indefinitely after an
    // 8-second offer. One last repaint draws the closed state.
    _continueTicker = Timer.periodic(const Duration(milliseconds: 250), (t) {
      if (!mounted) return t.cancel();
      if (!context.read<GameCubit>().canContinueFromGameOver) t.cancel();
      setState(() {});
    });
  }

  /// The suggestion on screen follows a new best.
  bool _tipAfterBest = false;

  @override
  void didUpdateWidget(_GameOverActions old) {
    super.didUpdateWidget(old);
    if (old.reminderAsking == null && widget.reminderAsking == false) {
      unawaited(_followNewBest());
    }
  }

  /// A new best, and nothing else is asking for attention: offer a
  /// different game next. AGAIN stays the button above it.
  Future<void> _followNewBest() async {
    final cubit = context.read<GameCubit>();
    if (!widget.isNewBest ||
        widget.goalsDone ||
        cubit.isOnboardingRun ||
        cubit.state.isTournamentMode ||
        cubit.state.isDailyBoard ||
        widget.gameState.isOffRecord ||
        _controlsCheck ||
        _modeTip != null) {
      return;
    }
    final mode = await ModeSuggestion.afterNewBest(
      widget.gameState.gameMode,
      DateTime.now(),
    );
    if (mode == null || !mounted || _controlsCheck || _modeTip != null) return;
    setState(() {
      _modeTip = mode;
      _tipAfterBest = true;
    });
    widget.onModeTip();
    unawaited(getIt<AnalyticsFacade>()
        .trackModeTip(stage: 'shown_best', mode: mode.name));
  }

  /// The last seconds before the crash, to try again. Nothing in there
  /// counts, and the run here is already closed.
  Future<void> _tryThatAgain(BuildContext context, PracticeClip clip) =>
      _press(() async {
        await context.read<GameCubit>().finalizeGameOver(trigger: 'practice');
        if (!context.mounted) return;
        await PracticeScreen.open(context, clip);
      });

  /// The controls check or the mode suggestion, never both.
  Future<void> _pickPanel() async {
    final cubit = context.read<GameCubit>();
    // After a run on the daily board its ranking is the one next step.
    if (cubit.state.isTournamentMode ||
        cubit.state.isDailyBoard ||
        widget.gameState.isOffRecord) {
      return;
    }
    final checkDue = ControlsCheck.isDue(
      enabled: TuningService.instance.current.controlsCheckEnabled,
      runNumber: cubit.runNumber,
      tournament: false,
      newBest: widget.isNewBest,
    );
    // Counts the run either way.
    final run = widget.gameState;
    final mode = await ModeSuggestion.onRunFinished(
      run.gameMode,
      wallTrouble:
          run.crashReason == CrashReason.wallCollision &&
          math.max(run.highScore, run.score) < ModeSuggestion.wallTroubleBest,
    );
    if (!mounted || widget.goalsDone) return;
    if (checkDue && await ControlsCheck.claim()) {
      if (!mounted) return;
      setState(() => _controlsCheck = true);
      widget.onModeTip();
      _trackControlsCheck('shown');
      return;
    }
    if (mode == null || !mounted || _modeTip != null) return;
    setState(() => _modeTip = mode);
    widget.onModeTip();
    unawaited(getIt<AnalyticsFacade>()
        .trackModeTip(stage: 'shown', mode: mode.name));
  }

  void _trackControlsCheck(String stage) {
    final cubit = context.read<GameCubit>();
    unawaited(getIt<AnalyticsFacade>().trackControlsCheck(
      stage: stage,
      controlScheme: cubit.controlSchemeName,
      runNumber: cubit.runNumber,
    ));
  }

  /// "Not great": the controls picker, and from there the feedback form.
  Future<void> _fixControls() async {
    _trackControlsCheck('not_great');
    final cubit = context.read<GameCubit>();
    final before = cubit.controlSchemeName;
    final tellUs = await showControlsFixDialog(context);
    if (!mounted) return;
    if (cubit.controlSchemeName != before) _trackControlsCheck('switched');
    if (tellUs) {
      await showPlayerFeedbackSheet(
        context,
        source: FeedbackSource.controlsCheck,
        category: FeedbackCategory.controls,
      );
    }
  }

  @override
  void dispose() {
    _continueTicker?.cancel();
    super.dispose();
  }

  Future<void> _press(Future<void> Function() action) async {
    if (_busy) return;
    _busy = true;
    try {
      await action();
    } finally {
      _busy = false;
    }
  }

  /// Run the game-over ad slot. AdService picks the format: a rewarded
  /// interstitial when one is loaded (the player earns coins for sitting
  /// through it), otherwise the plain interstitial, otherwise nothing.
  ///
  /// Everything the reward callback touches is captured BEFORE the await —
  /// onReward fires after the ad is dismissed, across an async gap where this
  /// context may already be gone. [announced] is what this bar told the
  /// player when it built; the slot honours it, so the notice is never a lie.
  /// Before anything plays, the confirm step puts up either the rewarded
  /// interstitial's intro screen (Google-required, with a real skip) or a
  /// short tap-absorbing "Ad starting…" curtain.
  Future<void> _showGameOverAd(
    BuildContext context, {
    required GameOverAdFormat announced,
  }) async {
    final coins = context.read<CoinsCubit>();
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context)!;

    AdBreakCurtain? curtain;
    try {
      await getIt<AdService>().maybeShowGameOverAd(
        announced: announced,
        confirm: (format) async {
          if (!context.mounted) return false;
          if (format == GameOverAdFormat.rewarded) {
            final watch = await showRewardedInterstitialIntro(
              context,
              theme: theme,
              coins: AdService.freeCoinsPerAd,
            );
            if (!watch || !context.mounted) return false;
            curtain = AdBreakCurtain.show(
              context,
              theme: theme,
              label: l10n.adBreakStarting,
            );
            return true;
          }
          curtain = AdBreakCurtain.show(
            context,
            theme: theme,
            label: l10n.adBreakStarting,
          );
          await Future<void>.delayed(const Duration(milliseconds: 700));
          return true;
        },
        onAdShowing: () => curtain?.dismiss(),
        onReward: () {
          coins.earnCoins(
            CoinEarningSource.watchedAd,
            customAmount: AdService.freeCoinsPerAd,
            itemName: 'Game over bonus',
          );
          showRewardToast(
            messenger,
            l10n.goAdBonusCoins(AdService.freeCoinsPerAd),
            icon: Icons.monetization_on,
          );
        },
      );
    } finally {
      curtain?.dismiss();
    }
  }

  /// The maze a cleared one opens; null when it wasn't, or was the last.
  MazeLevel? get _nextMaze => widget.gameState.mazeCleared
      ? MazeLevels.byNumber(widget.gameState.maze!.number + 1)
      : null;

  /// Back to the maze picker, with Home under it. No ad, like HOME.
  Future<void> _allMazes(BuildContext context) => _press(() async {
    final cubit = context.read<GameCubit>();
    await cubit.finalizeGameOver(trigger: 'mazes');
    if (!context.mounted) return;
    await getIt<AdService>().recordGameOverWithoutAd();
    if (!context.mounted) return;
    cubit.backToMenu();
    final router = GoRouter.of(context)..go(AppRoutes.home);
    unawaited(router.push(AppRoutes.mazes));
  });

  /// AGAIN, or the suggested mode when [tryMode] is given: same path, same
  /// announced ad, then the run starts in that mode.
  Future<void> _again(
    BuildContext context,
    GameOverAdFormat announced, {
    GameMode? tryMode,
  }) =>
      _press(() async {
        final cubit = context.read<GameCubit>();
        final settings = context.read<GameSettingsCubit>();
        final maze = widget.gameState.maze;
        if (tryMode != null) {
          unawaited(getIt<AnalyticsFacade>()
              .trackModeTip(stage: 'picked', mode: tryMode.name));
        }
        await cubit.finalizeGameOver(trigger: 'again');
        if (!context.mounted) return;
        // Frequency-capped + Pro/connectivity-gated inside AdService; a no-op
        // when an ad shouldn't show.
        await _showGameOverAd(context, announced: announced);
        if (!context.mounted) return;
        // Strictly AFTER the ad — the picker is a modal sheet and would
        // otherwise be raced by (or buried under) a full-screen ad.
        if (maze != null) {
          // AGAIN stays in the maze; a cleared one leads to the next.
          cubit.stageMaze(_nextMaze ?? maze);
        } else if (widget.gameState.isStep) {
          cubit.stageStep();
        } else if (tryMode != null) {
          cubit.leaveRace();
          await settings.setGameMode(tryMode);
          await settings.markGameModePrompted();
        } else if (!cubit.raceStaged) {
          await maybeShowGameModePicker(context);
        }
        if (!context.mounted) return;
        context.read<GameCubit>().resetGame();
        context.go(AppRoutes.game);
      });

  /// HOME never shows the game-over ad (owner, 2026-11-29): leaving is not
  /// charged an ad break. The game still counts toward the cadence, so the
  /// next AGAIN carries it.
  Future<void> _home(BuildContext context) =>
      _press(() async {
        await context.read<GameCubit>().finalizeGameOver(trigger: 'home');
        if (!context.mounted) return;
        await getIt<AdService>().recordGameOverWithoutAd();
        if (!context.mounted) return;
        // Offered on this path too: a player heading back to the menu after
        // one game is exactly the churn-risk cohort this picker exists to
        // reach.
        await maybeShowGameModePicker(context);
        if (!context.mounted) return;
        context.read<GameCubit>().backToMenu();
        context.go(AppRoutes.home);
      });

  Future<void> _replay(BuildContext context) => _press(() async {
    final cubit = context.read<GameCubit>();
    await cubit.finalizeGameOver(trigger: 'replay');
    if (!context.mounted) return;
    final id = cubit.lastReplayId;
    context.push(
      id == null ? AppRoutes.replays : AppRoutes.replayViewerPath(id),
    );
  });

  /// CONTINUE: hold the window, then let the player pay with an ad, coins
  /// or (Pro) nothing at all.
  Future<void> _continue(BuildContext context) => _press(() async {
    final cubit = context.read<GameCubit>();
    if (!cubit.canContinueFromGameOver) return;
    cubit.holdGameOverContinue();
    final ads = getIt<AdService>()..setContinueSheetOpen(true);
    final bool resumed;
    try {
      resumed = await showGameOverContinueSheet(context, theme: theme);
    } finally {
      ads.setContinueSheetOpen(false);
    }
    if (!context.mounted) return;
    if (resumed) {
      context.go(AppRoutes.game);
    } else {
      // Declined: the run is over.
      await cubit.finalizeGameOver(trigger: 'declined');
      if (mounted) setState(() {});
    }
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final cell = context.lbCell;
    final settings = context.read<GameSettingsCubit>().state;
    final cubit = context.read<GameCubit>();
    // Decided once per build and captured by both buttons, so the notice and
    // the press agree even if an ad fills in between.
    final announced = getIt<AdService>().peekGameOverAd();
    final deadline = cubit.gameOverContinueDeadline;
    final secsLeft = deadline == null
        ? 0
        : deadline.difference(DateTime.now()).inMilliseconds / 1000;
    final canContinue = cubit.canContinueFromGameOver && secsLeft > 0;
    if (canContinue) _continueOffered = true;
    final isPro = context.read<PremiumCubit>().state.hasPremium;

    final claimCoins = widget.claimable.fold<int>(
      0,
      (s, c) => s + c.coinReward,
    );
    final claimXp = widget.claimable.fold<int>(0, (s, c) => s + c.xpReward);
    final reveal = widget.reveal;
    final daily = cubit.state.isDailyBoard;
    final racing = cubit.state.isRace;

    final maze = widget.gameState.maze;
    final nextMaze = _nextMaze;
    final againLabel = nextMaze != null
        ? l10n.mazeNext
        : racing && !daily
        ? l10n.raceAgain
        : l10n.lbAgain;

    final again = LBBlock(
      kind: LBBlockKind.fill,
      height: cell * 5,
      alignment: Alignment.center,
      semanticLabel: againLabel,
      onTap: () => _again(context, announced),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Shrinks to fit: "race again" is long in some languages.
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: LBCellText(
                againLabel.upper,
                cell: 6.5 * context.uiScale,
                color: p.onLime,
              ),
            ),
          ),
          const SizedBox(height: 8),
          // One line under AGAIN; a long mode name shrinks instead of
          // wrapping to the left.
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              maze != null
                  ? l10n.mazeName('${(nextMaze ?? maze).number}')
                  : widget.gameState.isStep
                  ? l10n.stepTitle.upper
                  : l10n.lbModeBoard(
                      (daily
                              ? l10n.dailyBoardTitle
                              : racing
                              ? l10n.raceTitle
                              : widget.gameState.gameMode.localizedName(l10n))
                          .upper,
                      daily
                          ? '${DailyBoard.size}×${DailyBoard.size}'
                          : settings.boardSize.id.replaceAll('x', '×'),
                    ),
              style: LBText.label(p, color: p.onLime.withValues(alpha: .7)),
            ),
          ),
        ],
      ),
    );

    return TapArmGuard(
      // Not live until the buttons have finished arriving: this screen
      // appears the moment a run ends, often under a thumb that was still
      // steering, and a stray tap here can start an ad.
      delay: const Duration(milliseconds: 900),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Say so BEFORE the press. A rewarded ad is a bonus and reads as
          // one; a plain one is a toll the player at least agreed to.
          if (announced != GameOverAdFormat.none)
            BeatIn(
              animation: reveal.action(_GameOverActions.noticeRow),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Semantics(
                  liveRegion: true,
                  child: Row(
                    children: [
                      LBPixelIcon(
                        announced == GameOverAdFormat.rewarded
                            ? LBIcon.coin
                            : LBIcon.tv,
                        cell: 2.6,
                        color: announced == GameOverAdFormat.rewarded
                            ? LB.gold
                            : p.inkMuted,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          announced == GameOverAdFormat.rewarded
                              ? l10n.goAdNoticeRewarded(
                                  AdService.freeCoinsPerAd,
                                )
                              : l10n.goAdNoticeInterstitial,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: LBText.body(
                            p,
                            color: announced == GameOverAdFormat.rewarded
                                ? LB.gold
                                : p.inkMuted,
                            size: 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          BeatIn(
            animation: reveal.action(_GameOverActions.againRow),
            child: RepaintBoundary(
              child: _continueOffered
                  ? Row(
                      children: [
                        Expanded(flex: 5, child: again),
                        Expanded(
                          flex: 3,
                          // Lit while it can be taken (owner, 2026-12-12: the
                          // outline-only tile went unseen beside AGAIN): a warm
                          // gold wash and glow under a full-strength gold
                          // stroke. Not the solid gold of the Pro CTA, so AGAIN
                          // stays the primary action. Grey once it times out.
                          child: Stack(
                            children: [
                              // The wash and glow sit exactly under the block,
                              // not in the space it keeps around itself.
                              if (canContinue)
                                Positioned.fill(
                                  child: Padding(
                                    padding: const EdgeInsets.all(
                                      LB.blockSpace,
                                    ),
                                    child: DecoratedBox(
                                      decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(
                                      LB.blockRadius,
                                    ),
                                    gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        LB.gold.withValues(alpha: .26),
                                        LB.gold.withValues(alpha: .12),
                                      ],
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: LB.gold.withValues(alpha: .28),
                                        blurRadius: 16,
                                      ),
                                    ],
                                      ),
                                    ),
                                  ),
                                ),
                              LBBlock(
                            kind: canContinue
                                ? LBBlockKind.gold
                                : LBBlockKind.muted,
                            selected: canContinue,
                            height: cell * 5,
                            padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
                            semanticLabel: !canContinue
                                ? '${l10n.lbGoRevive}, ${l10n.lbGoReviveTimedOut}'
                                : isPro
                                ? '${l10n.lbGoRevive}, ${l10n.lbGoReviveFreePro}'
                                : '${l10n.lbGoRevive}, ${l10n.lbGoReviveWatchAd}',
                            onTap: canContinue
                                ? () => _continue(context)
                                : null,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        alignment:
                                            AlignmentDirectional.centerStart,
                                        child: Text(
                                          l10n.lbGoRevive,
                                          style: LBText.button(
                                            p,
                                            // Closed reads as closed: the block
                                            // stays (thumb safety) but no longer
                                            // looks pressable.
                                            color: canContinue
                                                ? LB.gold
                                                : p.inkDim,
                                            size: 13,
                                          ),
                                        ),
                                      ),
                                    ),
                                    // Held = the sheet is open and the
                                    // deadline sits a day out ("86398").
                                    if (canContinue &&
                                        !cubit.isGameOverContinueHeld)
                                      Text(
                                        '${secsLeft.ceil()}',
                                        style: LBText.value(
                                          p,
                                          color: LB.gold,
                                          size: 22,
                                        ),
                                      ),
                                  ],
                                ),
                                // The block is a fixed five cells, beside AGAIN; at
                                // large system text the lines shrink to fit the
                                // room under the countdown instead of overflowing.
                                // Gone once the offer closes: a price under a dead
                                // block promised a tap that did nothing.
                                //
                                // Says what the tap gets (owner, 2026-12-12): the
                                // old "1,500¢ or ad" read as a price, so the free
                                // option leads, as a labelled ad with the TV icon
                                // (rewarded-ad disclosure: the player knows it is
                                // an ad before choosing it).
                                if (!canContinue)
                                  Expanded(
                                    child: LBFitHeight(
                                    alignment: AlignmentDirectional.bottomStart,
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      alignment: AlignmentDirectional.centerStart,
                                      child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        LBPixelIcon(
                                          LBIcon.hourglass,
                                          cell: 3,
                                          color: p.inkDim,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          l10n.lbGoReviveTimedOut,
                                          style: LBText.button(
                                            p,
                                            color: p.inkDim,
                                            size: 11,
                                          ),
                                        ),
                                      ],
                                    ),
                                    ),
                                  ),
                                  )
                                else
                                Expanded(
                                  child: LBFitHeight(
                                    alignment: AlignmentDirectional.bottomStart,
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        // A long label ("XEM QUẢNG CÁO")
                                        // shrinks to the block's width.
                                        FittedBox(
                                          fit: BoxFit.scaleDown,
                                          alignment: AlignmentDirectional.centerStart,
                                          child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            if (!isPro) ...[
                                              LBPixelIcon(
                                                LBIcon.tv,
                                                cell: 3,
                                                color: LB.gold,
                                              ),
                                              const SizedBox(width: 6),
                                            ],
                                            Text(
                                              isPro
                                                  ? l10n.lbGoReviveFreePro
                                                  : l10n.lbGoReviveWatchAd,
                                              style: LBText.button(
                                                p,
                                                color: LB.gold,
                                                size: 11,
                                              ),
                                            ),
                                          ],
                                        ),
                                        ),
                                        const SizedBox(height: 3),
                                        Text(
                                          isPro
                                              ? l10n
                                                  .lbGoContinueProSub(
                                                    '${widget.gameState.snake.length}',
                                                  )
                                                  .split(' · ')
                                                  .last
                                              : l10n.lbGoReviveOrCoins(
                                                  context.formatInt(
                                                    cubit.currentReviveCoinCost,
                                                  ),
                                                ),
                                          style: LBText.body(
                                            p,
                                            color: LB.gold.withValues(alpha: .7),
                                            size: 11,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                            ],
                          ),
                        ),
                      ],
                    )
                  : again,
            ),
          ),
          if (_controlsCheck)
            BeatIn(
              animation: reveal.action(_GameOverActions.againRow),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: ControlsCheckRow(
                  onGood: () => _trackControlsCheck('good'),
                  onNotGreat: _fixControls,
                ),
              ),
            ),
          if (_modeTip case final tip?)
            BeatIn(
              animation: reveal.action(_GameOverActions.againRow),
              child: _ModeTipRow(
                mode: tip,
                afterBest: _tipAfterBest,
                onTap: () => _again(context, announced, tryMode: tip),
              ),
            ),
          RepaintBoundary(
            child: BeatPop(
              animation: reveal.coins,
              from: .8,
              // One fixed height whatever arrives inside it: the run's coins
              // are only final when the revive countdown ends, and the card
              // used to change shape then (and push the rows below it).
              child: LBBlock(
                kind: LBBlockKind.outline,
                height: cell * 4,
                onTap: widget.claimable.isEmpty || widget.claimingAll
                    ? null
                    : widget.onClaimAll,
                padding: const EdgeInsets.fromLTRB(16, 10, 12, 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Counts up in the reveal; when the coins land
                          // later (end of the countdown) the digits roll.
                          BeatCount(
                            animation: reveal.coinsCount,
                            value: widget.coinsEarned,
                            builder: (context, shown, _) => FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: AlignmentDirectional.centerStart,
                              child: LBRollingNumber(
                                shown,
                                format: (v) =>
                                    l10n.lbGoEarned(context.formatInt(v)),
                                style: LBText.button(
                                  p,
                                  color: p.head,
                                  size: 15,
                                ).copyWith(letterSpacing: 1.8),
                              ),
                            ),
                          ),
                          const SizedBox(height: 5),
                          AnimatedSwitcher(
                            duration: LBMotion.base,
                            layoutBuilder: (current, previous) => Stack(
                              alignment: AlignmentDirectional.topStart,
                              children: [...previous, ?current],
                            ),
                            child: Text(
                              // Coins from the run are already banked; "nothing
                              // to claim" under "+2¢ EARNED" read as a contradiction.
                              widget.claimable.isEmpty
                                  ? (widget.coinsEarned > 0
                                        ? l10n.lbGoCoinsBanked
                                        : l10n.lbGoNothingToClaim)
                                  : l10n.lbGoRewardsLine(
                                      '${widget.claimable.length}',
                                      context.formatInt(claimCoins),
                                      context.formatInt(claimXp),
                                    ),
                              key: ValueKey(
                                '${widget.claimable.length}:${widget.coinsEarned > 0}',
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: LBText.body(p, size: 11.5),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (widget.claimable.isNotEmpty)
                      Text(
                        '${l10n.lbClaim} ${lbOpenArrow(context)}',
                        style: LBText.button(p, color: LB.gold, size: 13),
                      ),
                    // The 2x offer lives with the coins it doubles, and
                    // arrives in place instead of adding a row.
                    AnimatedSwitcher(
                      duration: LBMotion.base,
                      transitionBuilder: (child, a) => FadeTransition(
                        opacity: a,
                        child: ScaleTransition(
                          scale: Tween(begin: .85, end: 1.0).animate(
                            CurvedAnimation(
                              parent: a,
                              curve: LBMotion.easeOutSoft,
                            ),
                          ),
                          child: child,
                        ),
                      ),
                      child: widget.doubleCoins == null ||
                              widget.claimable.isNotEmpty
                          ? const SizedBox.shrink()
                          : Padding(
                              padding: const EdgeInsetsDirectional.only(
                                start: 8,
                              ),
                              child: LBBlock(
                                kind: LBBlockKind.gold,
                                selected: true,
                                height: cell * 2.6,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                ),
                                alignment: Alignment.center,
                                semanticLabel: l10n.lbGoDoubleCoins,
                                onTap: widget.doubleCoins,
                                // "2× COINS" over "▶ AD": the reward and,
                                // in words, that it costs an ad (rewarded-ad
                                // disclosure). Every locale's label has the
                                // " · " split.
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      l10n.lbGoDoubleCoins.split(' · ').first,
                                      style: LBText.button(
                                        p,
                                        color: LB.gold,
                                        size: 12,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        LBPixelIcon(
                                          LBIcon.tv,
                                          cell: 2.4,
                                          color: LB.gold,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          l10n.lbGoDoubleCoins
                                              .split(' · ')
                                              .last,
                                          style: LBText.body(
                                            p,
                                            color: LB.gold.withValues(
                                              alpha: .8,
                                            ),
                                            size: 10,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Its place is kept while CONTINUE is open, so nothing moves when
          // it arrives and it never competes with the revive.
          if (cubit.practiceClip case final clip?)
            BeatIn(
              animation: reveal.action(_GameOverActions.homeRow),
              child: IgnorePointer(
                ignoring: canContinue,
                child: ExcludeSemantics(
                  excluding: canContinue,
                  child: AnimatedOpacity(
                    opacity: canContinue ? 0 : 1,
                    duration: LBMotion.base,
                    child: LBTextAction(
                      icon: LBIcon.restart,
                      label: l10n.practiceTitle,
                      color: p.lime,
                      size: 13.5,
                      onTap: () => _tryThatAgain(context, clip),
                    ),
                  ),
                ),
              ),
            ),
          // The way out: plain text, no boxes. AGAIN and REVIVE are the
          // blocks that matter on this screen.
          SizedBox(height: cell * .2),
          BeatIn(
            animation: reveal.action(_GameOverActions.homeRow),
            child: Row(
              children: [
                // Replay's label is the longest in every language. Step mode
                // has no replay.
                if (!widget.gameState.isStep) ...[
                Expanded(
                  flex: 4,
                  child: LBTextAction(
                    // Maze runs have no replay; the maps take its place.
                    icon: maze != null ? LBIcon.grid : LBIcon.film,
                    label: maze != null ? l10n.mazeAll : l10n.lbGoWatchReplay,
                    color: p.head,
                    size: 13.5,
                    onTap: () =>
                        maze != null ? _allMazes(context) : _replay(context),
                  ),
                ),
                Container(width: 1, height: 18, color: p.inkDim.withValues(alpha: .4)),
                ],
                // Icon only, so the two labels keep their room.
                Builder(
                  builder: (context) => Semantics(
                    button: true,
                    label: l10n.shareScoreLabel,
                    excludeSemantics: true,
                    child: LBPressable(
                      onTap: () {
                        LBFeedback.tap();
                        ShareService.share(
                          context,
                          text: l10n.shareScoreText(
                            context.formatInt(widget.gameState.score),
                          ),
                          source: ShareSource.gameOver,
                        );
                      },
                      child: SizedBox.square(
                        dimension: 48,
                        child: Center(
                          child: LBPixelIcon(LBIcon.share, cell: 3.2, color: p.head),
                        ),
                      ),
                    ),
                  ),
                ),
                Container(width: 1, height: 18, color: p.inkDim.withValues(alpha: .4)),
                Expanded(
                  flex: 3,
                  child: LBTextAction(
                    icon: LBIcon.back,
                    label: l10n.lbHome,
                    color: p.head,
                    size: 13.5,
                    onTap: () => _home(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

