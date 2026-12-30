import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/models/achievement.dart';
import 'package:snake_classic/models/game_statistics.dart';
import 'package:snake_classic/services/achievement_service.dart';

/// The December 2026 achievements (AchievementService.checkExtraAchievements).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final service = AchievementService();

  Achievement row(String id) =>
      service.achievements.firstWhere((a) => a.id == id);

  setUp(() => service.debugSetAchievements(Achievement.getDefaultAchievements()));

  test('catalog holds every new id once and the total matches', () {
    final ids = Achievement.getDefaultAchievements().map((a) => a.id).toList();
    expect(ids.toSet().length, ids.length, reason: 'duplicate ids');
    expect(ids.length, GameStatistics.kTotalAchievements);
    for (final id in AchievementService.extraAchievementIds) {
      expect(ids, contains(id));
      // Special = the backend's client-reported category and the sync path
      // every one of these must take.
      expect(row(id).type, AchievementType.special, reason: id);
    }
  });

  test('Versus wins count up in the row progress', () {
    final first = service.checkExtraAchievements(
        versusWon: true, versusBotSkill: 'starter', versusWinMargin: 10);
    expect(first.map((a) => a.id), contains('versus_first_win'));
    expect(row('versus_wins_10').currentProgress, 1);
    expect(row('versus_house_5').currentProgress, 1);
    for (var i = 0; i < 9; i++) {
      service.checkExtraAchievements(
          versusWon: true, versusBotSkill: 'beginner', versusWinMargin: 5);
    }
    expect(row('versus_wins_10').isUnlocked, isTrue);
    expect(row('versus_house_5').isUnlocked, isTrue);
    expect(row('versus_wins_50').currentProgress, 10);
    expect(row('versus_beat_expert').isUnlocked, isFalse);
    expect(row('versus_human_win').isUnlocked, isFalse);
  });

  test('Step mode, where nothing can be hit, is no perfect game', () {
    service.checkSpecialAchievements(hitWall: false, hitSelf: null);
    expect(row('perfectionist').isUnlocked, isFalse);
    service.checkSpecialAchievements(hitWall: false, hitSelf: false);
    expect(row('perfectionist').isUnlocked, isTrue);
  });

  test('a loss counts nothing', () {
    service.checkExtraAchievements(
        versusWon: false, versusBotSkill: 'expert', versusWinMargin: -80);
    expect(row('versus_first_win').currentProgress, 0);
    expect(row('versus_beat_expert').isUnlocked, isFalse);
    expect(row('versus_blowout').isUnlocked, isFalse);
  });

  test('expert bot, real player and blowout', () {
    service.checkExtraAchievements(
        versusWon: true, versusBotSkill: 'expert', versusWinMargin: 49);
    expect(row('versus_beat_expert').isUnlocked, isTrue);
    expect(row('versus_blowout').isUnlocked, isFalse);

    service.checkExtraAchievements(
        versusWon: true,
        versusBotSkill: null,
        versusAgainstHuman: true,
        versusWinMargin: 50);
    expect(row('versus_human_win').isUnlocked, isTrue);
    expect(row('versus_blowout').isUnlocked, isTrue);
    // A real player is not the house snake.
    expect(row('versus_house_5').currentProgress, 1);
  });

  test('close calls add up across games; double escape is per game', () {
    service.checkExtraAchievements(lateTurnSavesThisGame: 1);
    expect(row('close_call').isUnlocked, isTrue);
    expect(row('double_escape').isUnlocked, isFalse);
    expect(row('close_call_25').currentProgress, 1);

    service.checkExtraAchievements(lateTurnSavesThisGame: 1);
    expect(row('double_escape').isUnlocked, isFalse,
        reason: 'two saves in two games is not two in one');

    service.checkExtraAchievements(lateTurnSavesThisGame: 2);
    expect(row('double_escape').isUnlocked, isTrue);
    expect(row('close_call_25').currentProgress, 4);

    service.checkExtraAchievements(lateTurnSavesThisGame: 0);
    expect(row('close_call_25').currentProgress, 4);
  });

  test('collection, Season and quests', () {
    service.checkExtraAchievements(
      premiumThemesUnlocked: 3,
      wearingSkinAndTrail: false,
      wearingLimitedTheme: true,
      seasonTier: 12,
      weeklyQuestsAllCompleted: false,
    );
    expect(row('theme_collector_3').isUnlocked, isTrue);
    expect(row('theme_collector_6').currentProgress, 3);
    expect(row('dressed_up').isUnlocked, isFalse);
    expect(row('seasonal_style').isUnlocked, isTrue);
    expect(row('season_tier_10').isUnlocked, isTrue);
    expect(row('season_tier_30').currentProgress, 12);
    expect(row('quest_sweep').isUnlocked, isFalse);

    // Progress never goes down (a theme refunded, a new Season at tier 1).
    service.checkExtraAchievements(premiumThemesUnlocked: 1, seasonTier: 1);
    expect(row('theme_collector_6').currentProgress, 3);
    expect(row('season_tier_30').currentProgress, 12);

    service.checkExtraAchievements(
        wearingSkinAndTrail: true, weeklyQuestsAllCompleted: true);
    expect(row('dressed_up').isUnlocked, isTrue);
    expect(row('quest_sweep').isUnlocked, isTrue);
  });

  test('holidays go by the local date the game ends', () {
    service.checkExtraAchievements(gameEndTime: DateTime(2026, 12, 24, 23, 59));
    expect(row('christmas_run').isUnlocked, isFalse);
    service.checkExtraAchievements(gameEndTime: DateTime(2026, 12, 25, 0, 1));
    expect(row('christmas_run').isUnlocked, isTrue);
    expect(row('new_year_run').isUnlocked, isFalse);
    service.checkExtraAchievements(gameEndTime: DateTime(2027, 1, 1, 18));
    expect(row('new_year_run').isUnlocked, isTrue);
  });

  test('an unlocked row is never counted again or re-revealed', () {
    final a = service.checkExtraAchievements(lateTurnSavesThisGame: 1);
    final b = service.checkExtraAchievements(lateTurnSavesThisGame: 1);
    expect(a.map((x) => x.id), contains('close_call'));
    expect(b.map((x) => x.id), isNot(contains('close_call')));
  });
}
