import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/models/game_statistics.dart';
import 'package:snake_classic/models/play_streak.dart';

void main() {
  final now = DateTime(2026, 12, 30, 21);
  PlayStreak of(List<int> days, {bool countToday = false}) => PlayStreak.of(
        [for (final d in days) '2026-12-$d'],
        now: now,
        countToday: countToday,
      );

  test('counts days played in a row, today included', () {
    expect(of([28, 29, 30]).days, 3);
    expect(of([28, 29, 30]).playedToday, isTrue);
  });

  test('today not played yet does not end it', () {
    expect(of([28, 29]).days, 2);
    expect(of([28, 29]).playedToday, isFalse);
  });

  test('one missed day is forgiven and not counted', () {
    expect(of([26, 27, 29, 30]).days, 4);
    expect(of([27, 28]).days, 2, reason: 'yesterday missed, today open');
  });

  test('every other day keeps going', () {
    expect(of([24, 26, 28, 30]).days, 4);
  });

  test('two missed days in a row end it', () {
    expect(of([26, 27, 30]).days, 1);
    expect(of([26, 27]).days, 0);
  });

  test('a run not written down yet can count today', () {
    expect(of([29], countToday: true).days, 2);
    expect(of([29, 30], countToday: true).days, 2);
  });

  test('crosses months and years, skips broken keys', () {
    final s = PlayStreak.of(
      ['2026-12-31', '2027-1-1', '2027-1-2', 'x', '1-2'],
      now: DateTime(2027, 1, 2),
    );
    expect(s.days, 3);
  });

  test('bonus claims carry on over one missed day', () {
    final d = DateTime(2026, 12, 28);
    expect(PlayStreak.carriesOn(d, DateTime(2026, 12, 29)), isTrue);
    expect(PlayStreak.carriesOn(d, DateTime(2026, 12, 30)), isTrue);
    expect(PlayStreak.carriesOn(d, DateTime(2026, 12, 31)), isFalse);
    expect(PlayStreak.carriesOn(d, d), isFalse);
  });

  test('the day list drops the oldest days by date, not as text', () {
    final start = DateTime.utc(2025, 1, 1);
    final days = {
      for (var i = 0; i < 420; i++)
        () {
          final d = start.add(Duration(days: i));
          return '${d.year}-${d.month}-${d.day}';
        }(): 60,
    };
    final before = GameStatistics.initial().toJson()..['dailyPlayTime'] = days;
    final after = GameStatistics.fromJson(before).updateWithGameResult(
          score: 10,
          gameTime: 30,
          level: 1,
          foodConsumed: 1,
          foodTypes: const {},
          foodPoints: 10,
          powerUpsCollected: 0,
          powerUpTypes: const {},
          powerUpTime: 0,
          wallHits: 1,
          selfHits: 0,
          gameMode: 'classic',
          isPerfectGame: false,
          unlockedAchievements: const [],
        );
    expect(after.dailyPlayTime.length, lessThanOrEqualTo(400));
    expect(after.dailyPlayTime.keys, isNot(contains('2025-1-1')));
    expect(after.dailyPlayTime.keys, contains('2026-2-24'));
  });
}
