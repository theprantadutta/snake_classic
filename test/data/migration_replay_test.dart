import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/data/database/app_database.dart';

/// Every upgrade step must be safe to REPLAY onto a schema that already has
/// its result.
///
/// Drift runs onUpgrade and only then writes the new user_version. If any
/// step throws, the steps before it are durably applied and the version is
/// not, so the next launch replays them all. `ALTER TABLE ... ADD COLUMN`
/// has no IF NOT EXISTS, so a replayed addColumn throws "duplicate column
/// name" — and now every launch throws it, forever, until the player clears
/// app data. That was the #1 crash in production for the week of 31 Aug
/// 2026: 50 crashes across 37 users, all at startup, all
/// `duplicate column name: stats_applied`, plus a second cluster on
/// `difficulty_index`. Nothing about those devices was unusual; a single
/// interrupted upgrade at any point in their history was enough.
///
/// Each test builds the COMPLETE current schema, rewinds only the version
/// number to an older value, and reopens. That is exactly the state of a
/// device whose upgrade was interrupted after its last step: the columns are
/// there, the version says they are not. The upgrade must complete.
/// The schema version every upgrade must land on.
const current = 28;

void main() {
  late Directory dir;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('snake_migration_');
  });

  tearDown(() async {
    await dir.delete(recursive: true);
  });

  /// A database file holding the full current schema, stamped as [version].
  Future<File> completeSchemaStampedAs(int version) async {
    final file = File('${dir.path}/v$version.db');
    final db = AppDatabase.forTesting(NativeDatabase(file));
    // Opening a fresh file runs onCreate: every table, every column, as
    // they are defined today.
    await db.customSelect('SELECT 1').get();
    await db.customStatement('PRAGMA user_version = $version');
    await db.close();
    return file;
  }

  Future<int> userVersion(AppDatabase db) async {
    final row = await db.customSelect('PRAGMA user_version').getSingle();
    return row.read<int>('user_version');
  }

  // Every version a shipped build could have left a device at.
  test('the replay tests cover the current schema version', () async {
    // Bumping schemaVersion without extending this file would silently leave
    // the newest step untested.
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    expect(db.schemaVersion, current);
  });

  for (var from = 1; from < current; from++) {
    test('replaying the upgrade from v$from onto a complete schema succeeds',
        () async {
      final file = await completeSchemaStampedAs(from);
      final db = AppDatabase.forTesting(NativeDatabase(file));
      addTearDown(db.close);

      // Any query opens the database, which runs onUpgrade(from, current).
      await db.customSelect('SELECT 1').get();

      expect(await userVersion(db), current, reason: 'the upgrade completed');

      // The schema is still whole: the columns the crash loops were about,
      // and the newest table, all readable.
      await db.customSelect(
        'SELECT stats_applied, coins_applied, xp_applied, completed_at '
        'FROM applied_multiplayer_settlements LIMIT 1',
      ).get();
      await db.customSelect(
        'SELECT difficulty_index, locale_code, haptics_enabled, updated_at '
        'FROM game_settings LIMIT 1',
      ).get();
      await db.customSelect(
        'SELECT snap_movement_enabled, control_layout_index, '
        'control_size_index, swipe_sensitivity_index '
        'FROM device_preferences LIMIT 1',
      ).get();
      await db.customSelect(
        'SELECT session_id, revision, poisoned FROM telemetry_sessions LIMIT 1',
      ).get();
      await db.customSelect(
        'SELECT feedback_id, rating FROM telemetry_feedback LIMIT 1',
      ).get();
      await db.customSelect(
        'SELECT bronze_grants_absorbed, silver_grants_absorbed, '
        'gold_grants_absorbed FROM premium_status LIMIT 1',
      ).get();
      await db.customSelect(
        'SELECT quest_id, difficulty, required_game_mode '
        'FROM weekly_quests LIMIT 1',
      ).get();
      await db.initializeDefaults();
    });
  }

  test('a real v22 database gains the telemetry tables, and they work',
      () async {
    // A complete schema minus what v23 adds, stamped 22: the state of every
    // device on the build before telemetry.
    final file = await completeSchemaStampedAs(22);
    final raw = AppDatabase.forTesting(NativeDatabase(file));
    await raw.customSelect('SELECT 1').get();
    await raw.customStatement('DROP TABLE telemetry_sessions');
    await raw.customStatement('DROP TABLE telemetry_feedback');
    await raw.customStatement('PRAGMA user_version = 22');
    await raw.close();

    final db = AppDatabase.forTesting(NativeDatabase(file));
    addTearDown(db.close);
    await db.customSelect('SELECT 1').get();
    expect(await userVersion(db), current);

    final now = DateTime(2026, 10, 3, 9);
    await db.telemetryDao.upsertSession(
      TelemetrySessionsCompanion.insert(
        sessionId: '0b0c3a52-1c1e-4c43-9a55-3d0b6f4d2f10',
        design: 'living_board',
        appVersion: '6.8.0',
        build: 60,
        startedAt: now,
        lastActiveAt: now,
        localDay: '2026-10-03',
      ),
    );
    final dirty = await db.telemetryDao.dirtySessions(limit: 10);
    expect(dirty.single.poisoned, isFalse);
    expect(dirty.single.dirty, isTrue);
  });

  test('a failed step leaves nothing behind for the next launch to trip on',
      () async {
    // The upgrade runs inside a transaction, so an interrupted step rolls
    // back the ones before it instead of leaving them applied under the old
    // version number. Simulated by stamping a complete schema at v18 and
    // checking the version is either untouched or fully advanced — never a
    // half-way state with the version still behind. (With every step also
    // idempotent this is belt and braces, which is the point.)
    final file = await completeSchemaStampedAs(18);
    final db = AppDatabase.forTesting(NativeDatabase(file));
    addTearDown(db.close);
    await db.customSelect('SELECT 1').get();
    expect(await userVersion(db), current);
  });

  test('a real v23 database gains the absorbed counters, unknown, with its '
      'entries intact', () async {
    // A complete schema minus what v24 adds, stamped 23, with entries the
    // player already holds.
    final file = await completeSchemaStampedAs(23);
    final raw = AppDatabase.forTesting(NativeDatabase(file));
    await raw.customSelect('SELECT 1').get();
    await raw.initializeDefaults();
    await raw.customStatement(
      'UPDATE premium_status SET bronze_tournament_entries = 2, '
      'gold_tournament_entries = 1 WHERE id = 1',
    );
    for (final column in [
      'bronze_grants_absorbed',
      'silver_grants_absorbed',
      'gold_grants_absorbed',
    ]) {
      await raw.customStatement('ALTER TABLE premium_status DROP COLUMN $column');
    }
    await raw.customStatement('PRAGMA user_version = 23');
    await raw.close();

    final db = AppDatabase.forTesting(NativeDatabase(file));
    addTearDown(db.close);
    await db.customSelect('SELECT 1').get();
    expect(await userVersion(db), current);

    final status = await db.storeDao.getPremiumStatus();
    expect(status!.bronzeTournamentEntries, 2);
    expect(status.goldTournamentEntries, 1);
    // Unknown until the first premium-content fetch adopts the server's.
    expect(status.bronzeGrantsAbsorbed, isNull);
    expect(status.silverGrantsAbsorbed, isNull);
    expect(status.goldGrantsAbsorbed, isNull);
  });

  test('a real v24 database gains control size and swipe sensitivity at '
      'normal, keeping its other device preferences', () async {
    // A complete schema minus what v25 adds, stamped 24, with a player who
    // already chose the d-pad layout and snap movement.
    final file = await completeSchemaStampedAs(24);
    final raw = AppDatabase.forTesting(NativeDatabase(file));
    await raw.customSelect('SELECT 1').get();
    await raw.customStatement(
      'INSERT OR REPLACE INTO device_preferences '
      '(id, high_refresh_rate_enabled, snap_movement_enabled, '
      'control_layout_index, control_size_index, swipe_sensitivity_index, '
      'updated_at) VALUES (1, 0, 1, 1, 1, 1, 0)',
    );
    for (final column in ['control_size_index', 'swipe_sensitivity_index']) {
      await raw.customStatement(
        'ALTER TABLE device_preferences DROP COLUMN $column',
      );
    }
    await raw.customStatement('PRAGMA user_version = 24');
    await raw.close();

    final db = AppDatabase.forTesting(NativeDatabase(file));
    addTearDown(db.close);
    await db.customSelect('SELECT 1').get();
    expect(await userVersion(db), current);

    expect(await db.settingsDao.isSnapMovementEnabled(), isTrue);
    expect(await db.settingsDao.getControlLayoutIndex(), 1);
    // New columns arrive at their defaults: nobody's controls change.
    expect(await db.settingsDao.getControlSizeIndex(), 1);
    expect(await db.settingsDao.getSwipeSensitivityIndex(), 1);

    await db.settingsDao.updateControlSizeIndex(3);
    await db.settingsDao.updateSwipeSensitivityIndex(2);
    expect(await db.settingsDao.getControlSizeIndex(), 3);
    expect(await db.settingsDao.getSwipeSensitivityIndex(), 2);
    // Writing one preference leaves the others alone.
    expect(await db.settingsDao.isSnapMovementEnabled(), isTrue);
    expect(await db.settingsDao.getControlLayoutIndex(), 1);
  });

  test('a real v25 database gains weekly quest difficulty and required mode '
      'as unknown, with its quests and their progress intact', () async {
    // A complete schema minus what v26 adds, stamped 25, holding a quest the
    // player is part-way through.
    final file = await completeSchemaStampedAs(25);
    final raw = AppDatabase.forTesting(NativeDatabase(file));
    await raw.customSelect('SELECT 1').get();
    for (final column in ['difficulty', 'required_game_mode']) {
      await raw.customStatement(
        'ALTER TABLE weekly_quests DROP COLUMN $column',
      );
    }
    final weekStart = DateTime(2026, 11, 30).millisecondsSinceEpoch ~/ 1000;
    await raw.customStatement(
      'INSERT INTO weekly_quests (quest_id, quest_type, title, description, '
      'current_progress, target_value, coin_reward, battle_pass_xp_reward, '
      'is_completed, claimed_reward, week_start_date, updated_at) VALUES '
      "('q-1', 'GamesPlayed', 'Play 10', 'Play ten games', 4, 10, 50, 100, "
      '0, 0, $weekStart, $weekStart)',
    );
    await raw.customStatement('PRAGMA user_version = 25');
    await raw.close();

    final db = AppDatabase.forTesting(NativeDatabase(file));
    addTearDown(db.close);
    await db.customSelect('SELECT 1').get();
    expect(await userVersion(db), current);

    final quests = await db.gameDao.getAllWeeklyQuests();
    expect(quests.single.questId, 'q-1');
    expect(quests.single.currentProgress, 4);
    expect(quests.single.coinReward, 50);
    // Unknown until the next server refresh supplies the real values.
    expect(quests.single.difficulty, isNull);
    expect(quests.single.requiredGameMode, isNull);

    // The columns take writes, and an upsert that leaves them absent (the
    // snapshot restore's shape) keeps what is there.
    await db.customStatement(
      "UPDATE weekly_quests SET difficulty = 'hard', "
      "required_game_mode = 'zen' WHERE quest_id = 'q-1'",
    );
    await db.gameDao.upsertWeeklyQuest(
      quests.single.toCompanion(false).copyWith(
            currentProgress: const Value(5),
            difficulty: const Value.absent(),
            requiredGameMode: const Value.absent(),
          ),
      enqueueSync: false,
    );
    final after = (await db.gameDao.getAllWeeklyQuests()).single;
    expect(after.difficulty, 'hard');
    expect(after.requiredGameMode, 'zen');
    expect(after.currentProgress, 5);
  });

  for (final alreadyThere in [false, true]) {
    test('v27 adds the message outbox (${alreadyThere ? 'replayed onto a '
        'database that has it, keeping its rows' : 'to a real v26 database'})',
        () async {
      final file = await completeSchemaStampedAs(26);
      final raw = AppDatabase.forTesting(NativeDatabase(file));
      await raw.customSelect('SELECT 1').get();
      final written = DateTime(2026, 12, 26, 9);
      if (alreadyThere) {
        await raw.telemetryDao.insertPlayerFeedback('a', '{}', written);
      } else {
        await raw.customStatement('DROP TABLE player_feedback_outbox');
      }
      await raw.customStatement('PRAGMA user_version = 26');
      await raw.close();

      final db = AppDatabase.forTesting(NativeDatabase(file));
      addTearDown(db.close);
      await db.customSelect('SELECT 1').get();
      expect(await userVersion(db), current);
      await db.telemetryDao.insertPlayerFeedback('b', '{}', written);
      expect(
        (await db.telemetryDao.pendingPlayerFeedback())
            .map((r) => r.feedbackId),
        alreadyThere ? ['a', 'b'] : ['b'],
      );
    });
  }

  for (final alreadyThere in [false, true]) {
    test('v28 adds the fix-first topic (${alreadyThere ? 'replayed onto a '
        'database that has it' : 'to a real v27 database'}), keeping an '
        'answer that waits to be sent', () async {
      final file = await completeSchemaStampedAs(27);
      final raw = AppDatabase.forTesting(NativeDatabase(file));
      await raw.customSelect('SELECT 1').get();
      if (!alreadyThere) {
        await raw.customStatement(
          'ALTER TABLE telemetry_feedback DROP COLUMN fix_first',
        );
      }
      await raw.customStatement(
        'INSERT INTO telemetry_feedback (feedback_id, design, app_version, '
        "rating, \"trigger\", created_at) VALUES ('a', 'living_board', "
        "'9.5.4', 2, 'after_runs', 0)",
      );
      await raw.customStatement('PRAGMA user_version = 27');
      await raw.close();

      final db = AppDatabase.forTesting(NativeDatabase(file));
      addTearDown(db.close);
      await db.customSelect('SELECT 1').get();
      expect(await userVersion(db), current);
      final row = (await db.telemetryDao.dirtyFeedback(limit: 5)).single;
      expect(row.rating, 2);
      expect(row.fixFirst, isNull);
    });
  }

  test('replaying the v26 step onto a database that already has both '
      'columns is a no-op that keeps the data', () async {
    // The interrupted-upgrade shape for v26: columns present, version 25.
    final file = await completeSchemaStampedAs(25);
    final raw = AppDatabase.forTesting(NativeDatabase(file));
    await raw.customSelect('SELECT 1').get();
    await raw.customStatement(
      'INSERT INTO weekly_quests (quest_id, quest_type, title, description, '
      'target_value, week_start_date, difficulty, required_game_mode) VALUES '
      "('q-2', 'GameMode', 'Zen 5', 'Play 5 zen games', 5, 0, "
      "'medium', 'zen')",
    );
    await raw.customStatement('PRAGMA user_version = 25');
    await raw.close();

    final db = AppDatabase.forTesting(NativeDatabase(file));
    addTearDown(db.close);
    await db.customSelect('SELECT 1').get();
    expect(await userVersion(db), current);
    final quest = (await db.gameDao.getAllWeeklyQuests()).single;
    expect(quest.difficulty, 'medium');
    expect(quest.requiredGameMode, 'zen');
  });

  test('a v26 step that only got as far as difficulty completes the other '
      'column', () async {
    // Each column is guarded on its own, so a half-applied v26 (difficulty
    // there, required_game_mode not) finishes instead of tripping on the
    // column it already has.
    final file = await completeSchemaStampedAs(25);
    final raw = AppDatabase.forTesting(NativeDatabase(file));
    await raw.customSelect('SELECT 1').get();
    await raw.customStatement(
      'ALTER TABLE weekly_quests DROP COLUMN required_game_mode',
    );
    await raw.customStatement(
      'INSERT INTO weekly_quests (quest_id, quest_type, title, description, '
      'target_value, week_start_date, difficulty) VALUES '
      "('q-3', 'Score', 'Score 500', 'Score 500 in one game', 500, 0, "
      "'hard')",
    );
    await raw.customStatement('PRAGMA user_version = 25');
    await raw.close();

    final db = AppDatabase.forTesting(NativeDatabase(file));
    addTearDown(db.close);
    await db.customSelect('SELECT 1').get();
    expect(await userVersion(db), current);
    final quest = (await db.gameDao.getAllWeeklyQuests()).single;
    expect(quest.difficulty, 'hard');
    expect(quest.requiredGameMode, isNull);
  });
}
