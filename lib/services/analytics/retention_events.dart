import 'package:snake_classic/game/session/input_quality_tracker.dart';
import 'analytics_client.dart';

/// Retention analytics added for the November 2026 retention plan
/// (docs/RETENTION_PLAN_2026-11.md, section 5). Every event and user property
/// here is documented in CLAUDE.md, "Retention analytics (8.1)".
///
/// They ride on the generic [AnalyticsClient.trackEvent], so they reach GA4
/// (and the debug logger) without a method per client.
extension RetentionEvents on AnalyticsClient {
  /// A Race Your Best run ended. [result]: `pace` (nobody to race yet),
  /// `won`, `lost` or `tie`. [rival]: `best` or `last`. [margin] is in points.
  Future<void> trackRaceResult({
    required String result,
    required String rival,
    required int course,
    required int margin,
    required int streak,
  }) =>
      trackEvent('race_result', {
        'result': result,
        'rival': rival,
        'course': '$course',
        'margin': margin,
        'streak': streak,
      });

  /// The player's first steering input of a run. Only logged for onboarding
  /// runs (the first three games), where it tells whether the controls hint
  /// works. [secondsSinceRunStart] is from the snake starting to move.
  Future<void> trackFirstInput({
    required int runNumber,
    required double secondsSinceRunStart,
    required String controlScheme,
  }) =>
      trackEvent('first_input', {
        // GA4 custom dimensions only fill from strings here; an int
        // run_number reads "(not set)" (2026-12-17).
        'run_number': '$runNumber',
        'seconds_since_run_start':
            double.parse(secondsSinceRunStart.toStringAsFixed(1)),
        'control_scheme': controlScheme,
      });

  /// How an in-game revive offer ended: `ad`, `coins`, `free` (Pro),
  /// `declined`, `timeout` or `backgrounded`.
  Future<void> trackReviveOffer({
    required String outcome,
    required int runNumber,
  }) =>
      trackEvent('revive_offer', {
        'outcome': outcome,
        'run_number': '$runNumber',
      });

  /// The game-over "next goals" panel was shown. [goals] lists what it
  /// contained, comma-separated: `daily`, `season`, `tomorrow`, `quest`.
  Future<void> trackNextGoalShown({required String goals}) =>
      trackEvent('next_goal_shown', {'goals': goals});

  /// A goal in the game-over panel was tapped: `daily`, `season`,
  /// `tomorrow` or `quest`.
  Future<void> trackNextGoalTapped({required String goal}) =>
      trackEvent('next_goal_tapped', {'goal': goal});

  /// The daily login bonus was claimed. [surface] is `popup` or `home`.
  /// Sent alongside the older `daily_bonus_collected`, which has no params.
  Future<void> trackDailyBonusClaimed({
    required int day,
    required int streak,
    required bool doubled,
    required String surface,
  }) =>
      trackEvent('daily_bonus_claimed', {
        'day': day,
        'streak': streak,
        'doubled': doubled ? 1 : 0,
        'surface': surface,
      });

  /// A login streak ended (the player missed a day). [previousStreak] is
  /// how long it was.
  Future<void> trackStreakBroken({required int previousStreak}) =>
      trackEvent('streak_broken', {'previous_streak': previousStreak});

  /// A weekly quest reached its target.
  Future<void> trackWeeklyQuestCompleted({required String questId}) =>
      trackEvent('weekly_quest_completed', {'quest_id': questId});

  /// A weekly quest's reward was claimed.
  Future<void> trackWeeklyQuestClaimed({required String questId}) =>
      trackEvent('weekly_quest_claimed', {'quest_id': questId});

  /// Notification permission funnel. [stage]: `soft_shown`,
  /// `soft_accepted`, `soft_declined`, `os_granted`, `os_denied`.
  /// [placement]: where it was asked (`first_best`, `home_queue`, ...).
  Future<void> trackNotificationPermission({
    required String stage,
    required String placement,
  }) =>
      trackEvent('notification_permission', {
        'stage': stage,
        'placement': placement,
      });

  /// What happened to the local day-1 reminder: `scheduled`,
  /// `skipped_no_permission`, `skipped_pref`, `failed`.
  Future<void> trackDayOneReminder({required String result}) =>
      trackEvent('day1_reminder', {'result': result});

  /// The "More games" screen (cross-promotion of the owner's other games).
  /// [stage]: `opened` (the screen was opened; [source] = `menu` or
  /// `settings`), `shown` (a game's card was built, i.e. scrolled near,
  /// once per visit), `tapped`, `open_failed` (no store app could open the
  /// link). [game]: the promoted game's id, e.g. `cosmo_strike`.
  Future<void> trackMoreGames({
    required String stage,
    String? game,
    String? source,
  }) =>
      trackEvent('more_games', {
        'stage': stage,
        'game': ?game,
        'source': ?source,
      });

  /// Play in-app update funnel (Android). [stage]: `offered` (our dialog
  /// shown), `accepted` ("Update now"), `snoozed` ("Later"), `urgent`
  /// (priority release, blocking flow unasked), `flexible_fallback`,
  /// `immediate_result` ([result]: `success` / `userDeniedUpdate` /
  /// `failed` / `error`), `auto_completed` ([result]: `home`, a finished
  /// download installed at launch), `manual_check` (Settings / About row;
  /// [result]: `upToDate` / `available` / `failed` / `downloaded`).
  /// Since 9.5.3, what became of it: `installed` (first launch on a newer
  /// build; `accepted` = after "Update now", `elsewhere` = Play itself),
  /// `not_installed` (accepted, still the old build; [result] = how it ended,
  /// `interrupted` when the app never heard back), `found_unfinished`,
  /// `closed_unanswered`, `failure_shown`, `retried`, `store_opened`,
  /// `store_open_failed`, `check_failed`, `blocked_by_play`,
  /// `flexible_result`, `flexible_status`, `install_failed`. Failures carry
  /// `play_<code>` (Play's install error), `timeout` or a plugin code.
  Future<void> trackAppUpdate({required String stage, String? result}) =>
      trackEvent('play_update', {
        'stage': stage,
        'result': ?result,
      });

  /// The phone's share sheet was used. [source]: `settings`, `about`,
  /// `gameOver`, `versusRoom`. [result]: `success`, `dismissed`,
  /// `unavailable`, `error`. Both params are already GA4 dimensions.
  Future<void> trackShare({required String source, required String result}) =>
      trackEvent('share', {'source': source, 'result': result});

  /// The run Android closed mid-game and we kept. [stage]: `offered`, then
  /// `continued`, `later` (kept) or `dropped` (NEW GAME instead).
  Future<void> trackSavedRun({
    required String stage,
    required int runNumber,
    required int score,
    required int awayMinutes,
  }) =>
      trackEvent('saved_run', {
        'stage': stage,
        'run_number': '$runNumber',
        'score': score,
        'away_minutes': awayMinutes,
      });

  /// A maze run ended. [stars] 0 = not cleared.
  Future<void> trackMazeResult({
    required int maze,
    required int stars,
    required bool firstClear,
    required int eaten,
  }) =>
      trackEvent('maze_result', {
        'maze': '$maze',
        'result': stars > 0 ? 'cleared' : 'failed',
        'stars': stars,
        'first_clear': firstClear ? '1' : '0',
        'eaten': eaten,
      });

  /// A Step mode run ended ([result]: `out_of_moves` / `boxed_in` / `left`).
  Future<void> trackStepResult({
    required String result,
    required int eaten,
    required bool newBest,
  }) =>
      trackEvent('step_result', {
        'result': result,
        'eaten': eaten,
        'new_best': newBest ? '1' : '0',
      });

  /// The shared daily board. [stage]: `opened` ([source]: `home`, `daily`,
  /// `setup`, `game_over`) or `finished`, a run ([tries] = runs on today's
  /// board so far).
  Future<void> trackDailyBoard({
    required String stage,
    String? source,
    int? score,
    bool? newBest,
    int? tries,
  }) =>
      trackEvent('daily_board', {
        'stage': stage,
        'source': ?source,
        'score': ?score,
        if (newBest != null) 'new_best': newBest ? '1' : '0',
        'tries': ?tries,
      });

  /// The first goals on a game over ([done] of six; [finishedNow] by this
  /// run; [current] is the one shown, none once all are done).
  Future<void> trackFirstGoals({
    required int done,
    required int finishedNow,
    String? current,
  }) =>
      trackEvent('first_goals', {
        'done': '$done',
        'finished_now': finishedNow,
        'goal': current ?? 'all_done',
      });

  /// Days played in a row, on the first finished game of a day.
  Future<void> trackPlayStreak({required int days}) =>
      trackEvent('play_streak', {'streak': days});

  /// TRY THAT AGAIN on game over. [result]: `started` once per visit, then
  /// `crashed` or `made_it` per try.
  Future<void> trackPractice({required String result, required int tries}) =>
      trackEvent('practice', {'result': result, 'tries': tries});

  // ---- User properties ----

  /// `1` once the first three games have been started.
  Future<void> setOnboardingDone(bool done) =>
      setUserProperty('onboarding_done', done ? '1' : '0');

  /// `granted`, `denied` or `undecided`.
  Future<void> setNotificationPermission(String state) =>
      setUserProperty('notif_permission', state);

  /// Server-tuning experiment groups, e.g. `assist_v1:assist` (empty when in
  /// none), so retention can be split by A/B variant.
  Future<void> setExperimentVariant(String label) =>
      setUserProperty('exp_variant', label.isEmpty ? 'none' : label);

  /// ISO week of the install, e.g. `2026-W48`, so every GA4 report can be
  /// split by install cohort.
  Future<void> setInstallWeek(DateTime installedAt) =>
      setUserProperty('install_week', isoWeekLabel(installedAt));

  /// A skin / trail / theme bought with coins (server-charged). [price] is
  /// the coins actually charged.
  Future<void> trackCosmeticBoughtWithCoins({
    required String cosmeticType,
    required String cosmeticId,
    required int price,
  }) =>
      trackEvent('cosmetic_bought_with_coins', {
        'cosmetic_type': cosmeticType,
        'cosmetic_id': cosmeticId,
        'price': price,
      });

  /// Level-up perk draft (experiment `perk_draft_v1`): `shown` when the
  /// picker opens at [level], `picked` with the chosen [perk] id
  /// (`shield`, `slow`, `double_points`, `magnet`).
  Future<void> trackPerkDraft({
    required String stage,
    required int level,
    required int runNumber,
    String? perk,
  }) =>
      trackEvent('perk_draft', {
        'stage': stage,
        'level': level,
        'run_number': '$runNumber',
        'perk': ?perk,
      });

  /// "Try this mode" on game over: `shown`, then `picked` when tapped.
  Future<void> trackModeTip({required String stage, required String mode}) =>
      trackEvent('mode_tip', {'stage': stage, 'game_mode': mode});

  /// "Tell us what's wrong": `opened`, then `sent` with the [category]
  /// (`controls` / `ads` / `performance` / `other`). The message itself goes
  /// only to our own server, never to analytics.
  Future<void> trackPlayerFeedback({
    required String stage,
    required String source,
    String? category,
  }) =>
      trackEvent('player_feedback', {
        'stage': stage,
        'source': source,
        'category': ?category,
      });

  /// "How do the controls feel?" on game over: `shown`, then `good` or
  /// `not_great`; `switched` when "not great" ended in another control.
  Future<void> trackControlsCheck({
    required String stage,
    required String controlScheme,
    required int runNumber,
  }) =>
      trackEvent('controls_check', {
        'stage': stage,
        'control_scheme': controlScheme,
        'run_number': '$runNumber',
      });

  /// One per run that had a touch: how many touches did not turn the snake
  /// (see InputQuality). GA adds the phone model by itself.
  Future<void> trackInputQuality({
    required InputQuality quality,
    required String controlScheme,
    required int runNumber,
  }) =>
      trackEvent('input_quality', {
        'control_scheme': controlScheme,
        'run_number': '$runNumber',
        'touches': quality.touches,
        'touches_missed': quality.missed,
        'touches_outside': quality.outside,
        'touches_cancelled': quality.cancelled,
        'touches_refused': quality.refused,
      });
}

/// ISO-8601 week label (`2026-W48`) for [date] in local time.
String isoWeekLabel(DateTime date) {
  // UTC dates so DST never shifts the day arithmetic.
  final d = DateTime.utc(date.year, date.month, date.day);
  // The Thursday of this ISO week (Monday = 1) decides the ISO year.
  final thursday = d.add(Duration(days: DateTime.thursday - d.weekday));
  final dayOfYear = thursday.difference(DateTime.utc(thursday.year)).inDays;
  final week = dayOfYear ~/ 7 + 1;
  return '${thursday.year}-W${week.toString().padLeft(2, '0')}';
}
