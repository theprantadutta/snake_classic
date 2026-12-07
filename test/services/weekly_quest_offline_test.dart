import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/data/database/app_database.dart' as db;
import 'package:snake_classic/models/daily_challenge.dart'
    show ChallengeDifficulty;
import 'package:snake_classic/models/weekly_quest.dart';
import 'package:snake_classic/services/storage_service.dart';
import 'package:snake_classic/services/weekly_quest_service.dart';

/// Weekly quests on an offline start come from Drift, and since schema v26
/// they keep the difficulty the server gave them instead of all reading as
/// EASY. Real in-memory database, real DAO, real upsert.
void main() {
  late db.AppDatabase database;
  final service = WeeklyQuestService();

  DateTime thisMonday() {
    final now = DateTime.now();
    final monday = now.subtract(Duration(days: now.weekday - 1));
    return DateTime(monday.year, monday.month, monday.day);
  }

  WeeklyQuest quest(
    String id,
    ChallengeDifficulty difficulty, {
    WeeklyQuestType type = WeeklyQuestType.gamesPlayed,
    int progress = 0,
    String? requiredGameMode,
  }) =>
      WeeklyQuest(
        id: id,
        weekStartDate: thisMonday(),
        type: type,
        difficulty: difficulty,
        title: 'Quest $id',
        description: 'Do the thing',
        targetValue: 10,
        currentProgress: progress,
        coinReward: 50,
        battlePassXpReward: 100,
        requiredGameMode: requiredGameMode,
      );

  /// A row as a pre-v26 build (or the snapshot restore) left it: neither
  /// difficulty nor required game mode.
  Future<void> insertOldRow(String id, WeeklyQuestType type) =>
      database.gameDao.upsertWeeklyQuest(
        db.WeeklyQuestsCompanion(
          questId: Value(id),
          questType: Value(type.apiValue),
          title: const Value('Old quest'),
          description: const Value('From an older build'),
          targetValue: const Value(10),
          weekStartDate: Value(thisMonday()),
        ),
        enqueueSync: false,
      );

  Future<db.WeeklyQuest> row(String id) =>
      (database.select(database.weeklyQuests)
            ..where((t) => t.questId.equals(id)))
          .getSingle();

  Future<void> playGame(String mode) => service.reportProgress(
        type: WeeklyQuestType.gameMode,
        incrementBy: 1,
        gameMode: mode,
      );

  Future<String?> storedDifficulty(String id) async {
    final row = await (database.select(database.weeklyQuests)
          ..where((t) => t.questId.equals(id)))
        .getSingle();
    return row.difficulty;
  }

  setUp(() async {
    database = db.AppDatabase.forTesting(NativeDatabase.memory());
    await StorageService().initialize(database);
    service.resetForTesting();
  });

  tearDown(() async {
    service.resetForTesting();
    await database.close();
  });

  test('server quests are persisted with their difficulty and read back on a '
      'cold offline start', () async {
    await service.setQuestsFromBackend([
      quest('q-easy', ChallengeDifficulty.easy),
      quest('q-medium', ChallengeDifficulty.medium),
      quest('q-hard', ChallengeDifficulty.hard),
    ]);

    expect(await storedDifficulty('q-hard'), 'hard');

    // Cold start: nothing in memory, no backend session (tests have no JWT),
    // so everything comes from Drift.
    service.resetForTesting();
    await service.initialize();

    final byId = {for (final q in service.quests) q.id: q.difficulty};
    expect(byId, {
      'q-easy': ChallengeDifficulty.easy,
      'q-medium': ChallengeDifficulty.medium,
      'q-hard': ChallengeDifficulty.hard,
    });
  });

  test('a row without a difficulty falls back to easy, and offline progress '
      'does not bake that guess into the column', () async {
    // A row from before v26 (or from the snapshot restore): no difficulty.
    await database.gameDao.upsertWeeklyQuest(
      db.WeeklyQuestsCompanion(
        questId: const Value('q-old'),
        questType: Value(WeeklyQuestType.gamesPlayed.apiValue),
        title: const Value('Old quest'),
        description: const Value('From an older build'),
        targetValue: const Value(10),
        weekStartDate: Value(thisMonday()),
      ),
      enqueueSync: false,
    );

    await service.initialize();
    expect(service.quests.single.difficulty, ChallengeDifficulty.easy);

    await service.reportProgress(
      type: WeeklyQuestType.gamesPlayed,
      incrementBy: 1,
    );

    final row = await (database.select(database.weeklyQuests)
          ..where((t) => t.questId.equals('q-old')))
        .getSingle();
    expect(row.currentProgress, 1, reason: 'progress still lands in Drift');
    expect(row.difficulty, isNull, reason: 'unknown stays unknown');

    // The next server refresh fills in the real value.
    await service.setQuestsFromBackend([
      quest('q-old', ChallengeDifficulty.hard),
    ]);
    expect(await storedDifficulty('q-old'), 'hard');
    expect(service.quests.single.currentProgress, 1,
        reason: 'offline progress survives the refresh (MAX merge)');
  });

  test('a server game-mode quest keeps its required mode offline and only '
      'counts games in that mode', () async {
    await service.setQuestsFromBackend([
      quest('q-zen', ChallengeDifficulty.medium,
          type: WeeklyQuestType.gameMode, requiredGameMode: 'zen'),
      quest('q-any', ChallengeDifficulty.easy,
          type: WeeklyQuestType.gameMode),
    ]);
    expect((await row('q-zen')).requiredGameMode, 'zen');
    expect((await row('q-any')).requiredGameMode, isNull);

    // Cold offline start.
    service.resetForTesting();
    await service.initialize();
    final zen = service.quests.firstWhere((q) => q.id == 'q-zen');
    expect(zen.requiredGameMode, 'zen');
    expect(service.isDefinitionUnknown('q-zen'), isFalse);
    expect(service.isDefinitionUnknown('q-any'), isFalse,
        reason: 'a null mode WITH a difficulty means any mode');

    await playGame('classic');
    expect((await row('q-zen')).currentProgress, 0,
        reason: 'wrong mode does not count');
    expect((await row('q-any')).currentProgress, 1,
        reason: 'an any-mode quest counts every mode');

    await playGame('zen_mode'); // alias of 'zen'
    expect((await row('q-zen')).currentProgress, 1);
    expect((await row('q-zen')).requiredGameMode, 'zen',
        reason: 'progress writes keep the mode');
  });

  test('a pre-v26 game-mode quest takes no offline progress until the server '
      'says which mode it wants', () async {
    await insertOldRow('q-old-mode', WeeklyQuestType.gameMode);
    await insertOldRow('q-old-games', WeeklyQuestType.gamesPlayed);

    await service.initialize();
    expect(service.isDefinitionUnknown('q-old-mode'), isTrue);

    await playGame('classic');
    await service.reportProgress(
      type: WeeklyQuestType.gamesPlayed,
      incrementBy: 1,
    );

    expect((await row('q-old-mode')).currentProgress, 0,
        reason: 'unknown mode: skipped rather than counted from any mode');
    expect((await row('q-old-games')).currentProgress, 1,
        reason: 'quests that never check a mode are unaffected');
    expect((await row('q-old-games')).requiredGameMode, isNull);
    expect((await row('q-old-games')).difficulty, isNull);

    // The refresh fills the definition in; progress then works normally.
    await service.setQuestsFromBackend([
      quest('q-old-mode', ChallengeDifficulty.hard,
          type: WeeklyQuestType.gameMode, requiredGameMode: 'classic'),
    ]);
    expect(service.isDefinitionUnknown('q-old-mode'), isFalse);
    expect((await row('q-old-mode')).requiredGameMode, 'classic');

    await playGame('classic');
    expect((await row('q-old-mode')).currentProgress, 1);
  });

  test('weeklyQuestDifficultyFromColumn', () {
    expect(weeklyQuestDifficultyFromColumn(null), ChallengeDifficulty.easy);
    expect(weeklyQuestDifficultyFromColumn('medium'),
        ChallengeDifficulty.medium);
    expect(weeklyQuestDifficultyFromColumn('hard'), ChallengeDifficulty.hard);
    expect(weeklyQuestDifficultyFromColumn('nonsense'),
        ChallengeDifficulty.easy);
  });

  test('an offline start with no quests says the fetch failed, not '
      '"no quests this week"', () async {
    // Owner, 2026-12-07: the screen read "check back Monday" on a Monday
    // because nothing told it the fetch had failed.
    expect(service.lastRefreshFailed, isFalse);
    await service.initialize(); // no JWT in tests = offline
    await Future<void>.delayed(Duration.zero);
    expect(service.quests, isEmpty);
    expect(service.lastRefreshFailed, isTrue);
  });

  test('cached quests still show when the fetch fails', () async {
    await service.setQuestsFromBackend([
      quest('q1', ChallengeDifficulty.easy),
    ]);
    service.resetForTesting();
    await service.initialize();
    await Future<void>.delayed(Duration.zero);
    // Failed, but the screen has this week's list from Drift to show.
    expect(service.lastRefreshFailed, isTrue);
    expect(service.quests.map((q) => q.id), ['q1']);
  });

  test('refreshIfStale is a no-op without a backend session', () async {
    // Must never throw or touch the network when there is no JWT; the
    // post-drain hook calls it unconditionally.
    await service.refreshIfStale();
    expect(service.isLoading, isFalse);
    expect(service.quests, isEmpty);
  });
}
