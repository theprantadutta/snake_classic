import 'package:flutter/foundation.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/statistics_service.dart';
import 'package:snake_classic/utils/logger.dart';

/// What positive moment is asking for a review.
///
/// Each trigger has its own eligibility threshold so we don't burn the
/// platform's annual prompt cap on weak signals. Cap is shared across triggers
/// (one prompt per [_minDaysBetweenPrompts] regardless of which fired it).
enum ReviewTrigger {
  /// User just beat their personal best. Strongest positive signal.
  newHighScore,

  /// User just unlocked a non-trivial achievement (rare+).
  achievementUnlocked,
}

/// Wraps the platform in-app review API with a local eligibility gate.
///
/// Google Play / StoreKit each throttle to ~3–4 prompts/year and silently
/// no-op if exceeded — neither store reports whether the dialog actually
/// rendered or what the rating was. This service adds a thinner local gate on
/// top so we never *ask* the platform during a bad moment.
///
/// The game calls [noteGoodMoment] and [noteRunFinished]; Home calls [askNow]
/// once it has been calm for a moment. Until 9.5.3 the ask fired 1.8 s after
/// the moment itself, so it could land on the revive offer, on an ad or two
/// seconds into the next game (Dec 2026: 959 players asked, 17 ratings).
class ReviewService {
  /// Stop asking once the platform's annual cap is likely hit. The Play
  /// store typically caps ~3–4 in-app reviews per year per user, so 60 days
  /// between local prompts leaves headroom.
  static const Duration _minDaysBetweenPrompts = Duration(days: 60);

  /// New installs need a baseline of play before being prompted.
  ///
  /// Android: 5 lifetime games and a day since first play. Android used
  /// 8 games / 3 days until 8.3. With D1 retention ~14% and D7 ~3.5% almost
  /// nobody reached that gate: Play got 0–4 ratings a day and the store
  /// rating (3.58, Nov 2026) was set by the few unhappy players who rate
  /// unprompted.
  ///
  /// iOS: 3 games, no wait (9.1.1, Dec 2026). With ~20 installs a week and
  /// the day-long wait, only ~3 D1 returners a week could ever be asked, and
  /// the app still had 0 ratings in every storefront after two months.
  /// App Store search ranks on ratings, so the listing stayed buried. Apple
  /// caps the sheet at 3 a year and decides itself whether to show it, so
  /// asking in the first session costs nothing the cap doesn't already
  /// protect.
  ///
  /// Either way the ask only comes right after a new personal best or a rare
  /// achievement.
  static bool get _isIOS => defaultTargetPlatform == TargetPlatform.iOS;

  static int get _minLifetimeGames => _isIOS ? 3 : 5;

  /// Don't prompt anyone who installed less than this ago.
  static Duration get _minDaysSinceFirstPlay =>
      _isIOS ? Duration.zero : const Duration(days: 1);

  /// How long a good moment stays worth asking about.
  static const Duration _momentLifetime = Duration(days: 3);

  static const String _kLastPromptedAtMillisKey = 'review_last_prompted_at';
  static const String _kMomentAtMillisKey = 'review_moment_at';
  static const String _kMomentTriggerKey = 'review_moment_trigger';

  /// Apple ID of the App Store listing. `openStoreListing` needs it on iOS
  /// (and macOS): without it in_app_review has nothing to open, so the
  /// Settings "Rate us" row did nothing on iPhone. Android ignores it.
  static const String appStoreId = '6779621362';
  static const String _kEligibilityTag = '[ReviewService]';

  final InAppReview _inAppReview;
  final StatisticsService _statisticsService;
  final AnalyticsFacade _analytics;

  ReviewService({
    InAppReview? inAppReview,
    required this._statisticsService,
    required this._analytics,
  }) : _inAppReview = inAppReview ?? InAppReview.instance;

  /// Something good just happened. Nothing is asked here: the run is still on
  /// screen (a revive offer, an ad, or already the next game). Home asks later,
  /// once the player is back there and nothing else is going on.
  ///
  /// Kept on the device for [_momentLifetime], so a player who closes the app
  /// from the game-over screen is asked after a run on a later visit.
  Future<void> noteGoodMoment(ReviewTrigger trigger) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kMomentTriggerKey, trigger.name);
      await prefs.setInt(
        _kMomentAtMillisKey,
        DateTime.now().millisecondsSinceEpoch,
      );
    } catch (e) {
      AppLogger.info('$_kEligibilityTag could not note the moment: $e');
    }
  }

  /// Counts the runs finished this session. Home gets one try per run, so a
  /// cold start never opens with the store's sheet and a visit where another
  /// popup showed is left alone.
  final ValueNotifier<int> finishedRuns = ValueNotifier<int>(0);

  void noteRunFinished() => finishedRuns.value++;

  /// Whether Home should wait for a calm moment and call [askNow].
  Future<bool> wantsToAsk() async {
    try {
      final trigger = await _notedMoment();
      return trigger != null && await _isEligible(trigger);
    } catch (e) {
      AppLogger.info('$_kEligibilityTag check errored: $e');
      return false;
    }
  }

  /// Ask the platform to consider showing its review prompt. Returns whether
  /// the request went out; the platform still decides if a dialog shows.
  Future<bool> askNow() async {
    try {
      final trigger = await _notedMoment();
      if (trigger == null || !await _isEligible(trigger)) return false;
      final prefs = await SharedPreferences.getInstance();
      // Stamped before the call: if it crashes, skipping a turn beats asking
      // twice in a row.
      await prefs.setInt(
        _kLastPromptedAtMillisKey,
        DateTime.now().millisecondsSinceEpoch,
      );
      await _forgetMoment(prefs);
      await _dispatch(trigger);
      return true;
    } catch (e) {
      AppLogger.info('$_kEligibilityTag request errored: $e');
      return false;
    }
  }

  Future<ReviewTrigger?> _notedMoment() async {
    final prefs = await SharedPreferences.getInstance();
    final at = prefs.getInt(_kMomentAtMillisKey);
    final trigger =
        ReviewTrigger.values.asNameMap()[prefs.getString(_kMomentTriggerKey)];
    if (at == null || trigger == null) return null;
    final age = DateTime.now().difference(
      DateTime.fromMillisecondsSinceEpoch(at),
    );
    if (age > _momentLifetime) {
      await _forgetMoment(prefs);
      return null;
    }
    return trigger;
  }

  Future<void> _forgetMoment(SharedPreferences prefs) async {
    await prefs.remove(_kMomentAtMillisKey);
    await prefs.remove(_kMomentTriggerKey);
  }

  Future<bool> _isEligible(ReviewTrigger trigger) async {
    // Per-trigger guards — keeps weak signals from burning the local cap.
    if (trigger == ReviewTrigger.achievementUnlocked) {
      // newHighScore is always a strong-enough signal on its own; the caller
      // for achievementUnlocked has already filtered by rarity ≥ rare. No
      // extra per-trigger gate to add here yet, but the branch is here so
      // future triggers can plug in their own conditions.
    }

    final stats = _statisticsService.statistics;

    if (stats.totalGamesPlayed < _minLifetimeGames) {
      AppLogger.info(
        '$_kEligibilityTag skip ($trigger): only ${stats.totalGamesPlayed} '
        'games played, need $_minLifetimeGames',
      );
      return false;
    }

    final firstPlayed = stats.firstPlayedDate;
    if (firstPlayed != null &&
        DateTime.now().difference(firstPlayed) < _minDaysSinceFirstPlay) {
      AppLogger.info(
        '$_kEligibilityTag skip ($trigger): first played '
        '${DateTime.now().difference(firstPlayed).inHours}h ago, need '
        '${_minDaysSinceFirstPlay.inDays}d',
      );
      return false;
    }

    final prefs = await SharedPreferences.getInstance();
    final lastPromptedMillis = prefs.getInt(_kLastPromptedAtMillisKey);
    if (lastPromptedMillis != null) {
      final lastPrompted =
          DateTime.fromMillisecondsSinceEpoch(lastPromptedMillis);
      final sinceLast = DateTime.now().difference(lastPrompted);
      if (sinceLast < _minDaysBetweenPrompts) {
        AppLogger.info(
          '$_kEligibilityTag skip ($trigger): last prompt '
          '${sinceLast.inDays}d ago, need ${_minDaysBetweenPrompts.inDays}d',
        );
        return false;
      }
    }

    // Platform availability check last — it's the only async I/O we don't
    // already need, and the cheaper gates above filter most calls.
    if (!await _inAppReview.isAvailable()) {
      AppLogger.info(
        '$_kEligibilityTag skip ($trigger): platform reports review API '
        'unavailable (debug build or unsupported device)',
      );
      return false;
    }

    return true;
  }

  /// Opens the native store listing for an explicit user action (e.g. a
  /// "Rate us" button in Settings). Unlike [askNow] — the
  /// quota-limited in-app sheet that the platform may silently skip — this
  /// always takes the user to the store, which is what Google recommends for
  /// a deliberate tap. Fire-and-forget safe.
  Future<void> openStoreListing() async {
    try {
      _analytics.trackReviewRequested('manual_store_listing');
      await _inAppReview.openStoreListing(appStoreId: appStoreId);
    } catch (e) {
      AppLogger.info('$_kEligibilityTag openStoreListing failed: $e');
    }
  }

  Future<void> _dispatch(ReviewTrigger trigger) async {
    try {
      AppLogger.info('$_kEligibilityTag requesting review (trigger: $trigger)');
      _analytics.trackReviewRequested(trigger.name);
      await _inAppReview.requestReview();
    } catch (e) {
      AppLogger.info('$_kEligibilityTag platform request failed: $e');
    }
  }
}
