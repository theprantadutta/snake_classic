import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/models/game_statistics.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/review_service.dart';
import 'package:snake_classic/services/statistics_service.dart';

/// The rating ask: 5 games and a day since first play on Android (8.3; it
/// used 8 games / 3 days, which almost nobody reached). iOS asks from the
/// third game, in the first session (9.1.1): it had 0 ratings everywhere.
void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  ReviewService serviceWith(GameStatistics stats, _FakeReview review) =>
      ReviewService(
        inAppReview: review,
        statisticsService: _FakeStats(stats),
        analytics: AnalyticsFacade(const []),
      );

  GameStatistics played(int games, Duration since) => GameStatistics(
    totalGamesPlayed: games,
    firstPlayedDate: DateTime.now().subtract(since),
  );

  /// A good moment, then Home asking.
  Future<bool> ask(ReviewService s, ReviewTrigger trigger) async {
    await s.noteGoodMoment(trigger);
    return s.askNow();
  }

  test('noting a moment asks nothing by itself', () async {
    final review = _FakeReview();
    final s = serviceWith(played(10, const Duration(days: 4)), review);
    await s.noteGoodMoment(ReviewTrigger.newHighScore);
    s.noteRunFinished();
    expect(review.requests, 0);
    expect(await s.wantsToAsk(), isTrue);
    expect(await s.askNow(), isTrue);
    expect(review.requests, 1);
  });

  test('without a good moment Home never asks', () async {
    final review = _FakeReview();
    final s = serviceWith(played(10, const Duration(days: 4)), review);
    s.noteRunFinished();
    expect(await s.wantsToAsk(), isFalse);
    expect(await s.askNow(), isFalse);
    expect(review.requests, 0);
  });

  test('a moment that was too early still counts the next day', () async {
    final early = serviceWith(
      played(6, const Duration(hours: 3)),
      _FakeReview(),
    );
    await early.noteGoodMoment(ReviewTrigger.newHighScore);
    expect(await early.askNow(), isFalse);
    final later = serviceWith(
      played(7, const Duration(days: 1, hours: 2)),
      _FakeReview(),
    );
    expect(await later.askNow(), isTrue);
  });

  test('a moment older than three days is forgotten', () async {
    SharedPreferences.setMockInitialValues({
      'review_moment_trigger': 'newHighScore',
      'review_moment_at': DateTime.now()
          .subtract(const Duration(days: 4))
          .millisecondsSinceEpoch,
    });
    final s = serviceWith(played(10, const Duration(days: 9)), _FakeReview());
    expect(await s.wantsToAsk(), isFalse);
  });

  test('5 games and a day in: asks', () async {
    final review = _FakeReview();
    final s = serviceWith(played(5, const Duration(days: 1, hours: 1)), review);
    expect(await ask(s, ReviewTrigger.newHighScore), isTrue);
  });

  test('4 games: too early', () async {
    final s = serviceWith(played(4, const Duration(days: 5)), _FakeReview());
    expect(await ask(s, ReviewTrigger.newHighScore), isFalse);
  });

  test('installed this morning: too early, however many games', () async {
    final s = serviceWith(played(30, const Duration(hours: 6)), _FakeReview());
    expect(await ask(s, ReviewTrigger.newHighScore), isFalse);
  });

  test('asks at most once per 60 days', () async {
    final s = serviceWith(played(10, const Duration(days: 4)), _FakeReview());
    expect(await ask(s, ReviewTrigger.newHighScore), isTrue);
    expect(
      await ask(s, ReviewTrigger.achievementUnlocked),
      isFalse,
    );
  });

  group('iOS', () {
    setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.iOS);
    tearDown(() => debugDefaultTargetPlatformOverride = null);

    test('3 games in the first session: asks', () async {
      final s = serviceWith(
        played(3, const Duration(minutes: 20)),
        _FakeReview(),
      );
      expect(await ask(s, ReviewTrigger.newHighScore), isTrue);
    });

    test('2 games: too early', () async {
      final s = serviceWith(played(2, const Duration(days: 3)), _FakeReview());
      expect(await ask(s, ReviewTrigger.newHighScore), isFalse);
    });

    test('still at most once per 60 days', () async {
      final s = serviceWith(
        played(3, const Duration(minutes: 20)),
        _FakeReview(),
      );
      expect(await ask(s, ReviewTrigger.newHighScore), isTrue);
      expect(await ask(s, ReviewTrigger.newHighScore), isFalse);
    });
  });

  test('never when the platform has no review API', () async {
    final s = serviceWith(
      played(10, const Duration(days: 4)),
      _FakeReview(available: false),
    );
    expect(await ask(s, ReviewTrigger.newHighScore), isFalse);
  });
}

class _FakeStats extends ChangeNotifier implements StatisticsService {
  _FakeStats(this.statistics);

  @override
  final GameStatistics statistics;

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      super.noSuchMethod(invocation);
}

class _FakeReview implements InAppReview {
  _FakeReview({this.available = true});

  final bool available;
  int requests = 0;

  @override
  Future<bool> isAvailable() async => available;

  @override
  Future<void> requestReview() async => requests++;

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      super.noSuchMethod(invocation);
}
