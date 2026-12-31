import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

import 'package:snake_classic/data/daos/settings_dao.dart';
import 'package:snake_classic/data/daos/game_dao.dart';
import 'package:snake_classic/data/daos/store_dao.dart';
import 'package:snake_classic/data/daos/sync_dao.dart';
import 'package:snake_classic/data/daos/leaderboard_dao.dart';
import 'package:snake_classic/data/daos/tournament_dao.dart';
import 'package:snake_classic/data/daos/friends_dao.dart';
import 'package:snake_classic/data/daos/telemetry_dao.dart';

part 'app_database.g.dart';

const _outboxIdGen = Uuid();

/// String constants for the `dataType` column on [SyncQueue] rows.
/// Each one corresponds to a class of mutation the SyncEngine drains
/// to its matching backend endpoint.
class SyncDataType {
  static const String settings = 'settings';
  static const String statistics = 'statistics';
  static const String achievement = 'achievement';
  static const String coinBalance = 'coin_balance';
  static const String coinTransaction = 'coin_transaction';
  static const String premiumStatus = 'premium_status';
  static const String unlockedItem = 'unlocked_item';
  static const String battlePass = 'battle_pass';
  static const String dailyChallengeClaim = 'daily_challenge_claim';
  static const String weeklyQuestClaim = 'weekly_quest_claim';
  static const String dailyBonusClaim = 'daily_bonus_claim';
  static const String playerProgress = 'player_progress';
  static const String powerUpInventory = 'power_up_inventory';

  /// One finished game, pushed to `POST /scores/batch`.
  ///
  /// Event-typed, like [coinTransaction] and [unlockedItem]: the payload is
  /// frozen into the outbox row at game-over and read back verbatim at drain
  /// time. A finished run is immutable, so there is nothing to re-read, and
  /// no companion Drift table is needed — the outbox row IS the durable
  /// record until the server accepts it.
  ///
  /// The outbox entity key doubles as the server's `idempotency_key`, which
  /// is what makes SyncEngine's retries safe: the same run can be pushed any
  /// number of times and inserts once.
  static const String score = 'score';

  /// One finished run on the shared daily board, pushed to
  /// `POST /daily-board/scores`. Event-typed like [score]; the server keeps
  /// the best per day, so sending a run twice changes nothing.
  static const String dailyBoard = 'daily_board';
}

// =====================================================
// TABLE 1: Game Settings
// =====================================================
class GameSettings extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get themeIndex => integer().withDefault(const Constant(0))();
  BoolColumn get soundEnabled => boolean().withDefault(const Constant(true))();
  BoolColumn get musicEnabled => boolean().withDefault(const Constant(true))();
  BoolColumn get dPadEnabled => boolean().withDefault(const Constant(false))();
  IntColumn get dPadPositionIndex =>
      integer().withDefault(const Constant(1))(); // 0=left, 1=center, 2=right
  IntColumn get boardSizeIndex => integer().withDefault(const Constant(1))();
  // Difficulty.values index. Defaults to 1 (normal) so existing players keep
  // the historical 300ms starting tick and notice no change on upgrade.
  IntColumn get difficultyIndex => integer().withDefault(const Constant(1))();
  IntColumn get highScore => integer().withDefault(const Constant(0))();
  IntColumn get crashFeedbackDurationSeconds =>
      integer().withDefault(const Constant(3))();
  BoolColumn get trailSystemEnabled =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get screenShakeEnabled =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get hapticsEnabled =>
      boolean().withDefault(const Constant(true))();
  // Per-category notification opt-ins. dailyReminder also gates the
  // backend's win-back + morning-announcement jobs; tournament/specialEvent
  // additionally drive FCM broadcast-topic (un)subscription client-side.
  BoolColumn get notifyDailyReminder =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get notifyTournament =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get notifyAchievement =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get notifySocial =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get notifySpecialEvent =>
      boolean().withDefault(const Constant(true))();
  TextColumn get selectedSkinId => text().nullable()();
  TextColumn get selectedTrailId => text().nullable()();
  // BCP-47 language tag chosen in settings ('en', 'hi', 'pt', …).
  // NULL = follow the device locale (the default for everyone).
  TextColumn get localeCode => text().nullable()();
  DateTimeColumn get lastUpdated =>
      dateTime().withDefault(currentDateAndTime)();
  // Tracked by the sync engine; bumped on every mutation that should
  // round-trip to the backend. Distinct from `lastUpdated` (which is
  // older and inconsistently maintained) so we don't have to retrofit
  // every existing write site.
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();
}

// =====================================================
// TABLE 2: Statistics (37 fields for comprehensive game stats)
// =====================================================
class Statistics extends Table {
  IntColumn get id => integer().autoIncrement()();

  // Core stats
  IntColumn get totalGamesPlayed => integer().withDefault(const Constant(0))();
  IntColumn get totalScore => integer().withDefault(const Constant(0))();
  IntColumn get highestScore => integer().withDefault(const Constant(0))();
  IntColumn get totalFoodsEaten => integer().withDefault(const Constant(0))();
  IntColumn get totalGameTimeSeconds =>
      integer().withDefault(const Constant(0))();

  // Snake length stats
  IntColumn get maxSnakeLength => integer().withDefault(const Constant(0))();
  IntColumn get totalSnakeLength => integer().withDefault(const Constant(0))();
  RealColumn get averageSnakeLength =>
      real().withDefault(const Constant(0.0))();

  // Death stats
  IntColumn get deathsByWall => integer().withDefault(const Constant(0))();
  IntColumn get deathsBySelf => integer().withDefault(const Constant(0))();
  IntColumn get totalDeaths => integer().withDefault(const Constant(0))();

  // Session stats
  IntColumn get longestSessionSeconds =>
      integer().withDefault(const Constant(0))();
  IntColumn get shortestGameSeconds =>
      integer().withDefault(const Constant(0))();
  IntColumn get longestGameSeconds =>
      integer().withDefault(const Constant(0))();
  RealColumn get averageGameDuration =>
      real().withDefault(const Constant(0.0))();

  // Streak stats
  IntColumn get currentWinStreak => integer().withDefault(const Constant(0))();
  IntColumn get longestWinStreak => integer().withDefault(const Constant(0))();
  IntColumn get currentPlayStreak =>
      integer().withDefault(const Constant(0))(); // Days in a row
  IntColumn get longestPlayStreak => integer().withDefault(const Constant(0))();

  // Per-mode stats (stored as JSON)
  TextColumn get classicModeStats =>
      text().withDefault(const Constant('{}'))();
  TextColumn get zenModeStats => text().withDefault(const Constant('{}'))();
  TextColumn get speedModeStats => text().withDefault(const Constant('{}'))();
  TextColumn get survivalModeStats =>
      text().withDefault(const Constant('{}'))();
  TextColumn get timeAttackModeStats =>
      text().withDefault(const Constant('{}'))();

  // Power-up stats
  IntColumn get powerUpsCollected => integer().withDefault(const Constant(0))();
  IntColumn get speedBoostsUsed => integer().withDefault(const Constant(0))();
  IntColumn get shieldsUsed => integer().withDefault(const Constant(0))();
  IntColumn get scoreMultipliersUsed =>
      integer().withDefault(const Constant(0))();

  // Special achievements data
  IntColumn get perfectGames =>
      integer().withDefault(const Constant(0))(); // No deaths in session
  IntColumn get closeCallsSurvived =>
      integer().withDefault(const Constant(0))(); // Near-miss scenarios
  IntColumn get foodsEatenInSingleGame =>
      integer().withDefault(const Constant(0))();

  // Multiplayer stats
  IntColumn get multiplayerGamesPlayed =>
      integer().withDefault(const Constant(0))();
  IntColumn get multiplayerWins => integer().withDefault(const Constant(0))();
  IntColumn get multiplayerLosses => integer().withDefault(const Constant(0))();

  // Tournament stats
  IntColumn get tournamentsEntered =>
      integer().withDefault(const Constant(0))();
  IntColumn get tournamentsWon => integer().withDefault(const Constant(0))();
  IntColumn get bestTournamentPlacement =>
      integer().withDefault(const Constant(0))();

  // Timestamps
  DateTimeColumn get lastPlayedAt => dateTime().nullable()();
  DateTimeColumn get lastUpdated =>
      dateTime().withDefault(currentDateAndTime)();
  /// Sync-engine timestamp — see [GameSettings.updatedAt].
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();

  // Full GameStatistics model serialized as JSON.
  //
  // Background: this table's typed columns were designed independently of
  // the GameStatistics Dart model and use different field names
  // (highestScore vs highScore, totalFoodsEaten vs totalFoodConsumed,
  // totalGameTimeSeconds vs totalGameTime, longestGameSeconds vs
  // longestSurvivalTime, ...). The old JSON serializer translated between
  // those names lossily — every game-end save dropped most of the model
  // and every app-launch load returned zeros, which is why the stats
  // screen kept showing 0 for win streak / play time / perfect games /
  // highest level / etc.
  //
  // Rather than maintain a brittle name-translation layer, this column
  // stores the full model JSON verbatim. The DAO writes/reads it; the
  // typed columns above stay as-is for any code that already uses them
  // (none in production, but kept to avoid breaking change). All new
  // statistics persistence goes through this column.
  TextColumn get modelJson => text().withDefault(const Constant('{}'))();
}

// =====================================================
// TABLE 3: Achievements
// =====================================================
class Achievements extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get description => text()();
  TextColumn get category =>
      text().withDefault(const Constant('general'))(); // general, skill, etc.
  IntColumn get currentProgress => integer().withDefault(const Constant(0))();
  IntColumn get targetProgress => integer().withDefault(const Constant(1))();
  BoolColumn get isUnlocked => boolean().withDefault(const Constant(false))();
  DateTimeColumn get unlockedAt => dateTime().nullable()();
  IntColumn get rewardCoins => integer().withDefault(const Constant(0))();
  BoolColumn get rewardClaimed => boolean().withDefault(const Constant(false))();
  TextColumn get iconName => text().nullable()();
  BoolColumn get isSecret => boolean().withDefault(const Constant(false))();
  DateTimeColumn get lastUpdated =>
      dateTime().withDefault(currentDateAndTime)();
  /// Sync-engine timestamp — see [GameSettings.updatedAt].
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

// =====================================================
// TABLE 4: Coins (Balance & Transactions)
// =====================================================
class Coins extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get balance => integer().withDefault(const Constant(0))();
  IntColumn get totalEarned => integer().withDefault(const Constant(0))();
  IntColumn get totalSpent => integer().withDefault(const Constant(0))();
  DateTimeColumn get lastUpdated =>
      dateTime().withDefault(currentDateAndTime)();
  /// Sync-engine timestamp — see [GameSettings.updatedAt].
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();
}

class CoinTransactions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get amount => integer()();
  TextColumn get type =>
      text()(); // 'earned', 'spent', 'bonus', 'purchase', 'refund'
  TextColumn get source =>
      text()(); // 'game', 'achievement', 'daily_bonus', 'purchase', etc.
  TextColumn get description => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  /// Sync-engine timestamp — see [GameSettings.updatedAt]. For an
  /// append-only log this matches `createdAt` on insert, but kept for
  /// schema symmetry with the other synced tables.
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();
}

// =====================================================
// TABLE 5: Premium Status
// =====================================================
class PremiumStatus extends Table {
  IntColumn get id => integer().autoIncrement()();
  BoolColumn get isPremiumActive =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get premiumExpirationDate => dateTime().nullable()();
  BoolColumn get isOnTrial => boolean().withDefault(const Constant(false))();
  DateTimeColumn get trialStartDate => dateTime().nullable()();
  DateTimeColumn get trialEndDate => dateTime().nullable()();
  IntColumn get bronzeTournamentEntries =>
      integer().withDefault(const Constant(0))();
  IntColumn get silverTournamentEntries =>
      integer().withDefault(const Constant(0))();
  IntColumn get goldTournamentEntries =>
      integer().withDefault(const Constant(0))();
  // How many of the SERVER's tournament-entry grants the counts above
  // already include, per tier (the backend's TournamentEntryLedger). The
  // server grants entries the device never minted — Pro's one-of-each per
  // billing period, Silver/Gold purchases — and the device folds
  // `granted - absorbed` into its own count, so a grant is absorbed exactly
  // once however often premium-content is fetched, and spending (which
  // only lowers the count) is never undone by it. Null = not known yet (an
  // install from before the ledger, or a restore from an older server):
  // the first fetch adopts the server's value instead of re-adding grants
  // the count already holds. Synced with the premium_status row.
  IntColumn get bronzeGrantsAbsorbed => integer().nullable()();
  IntColumn get silverGrantsAbsorbed => integer().nullable()();
  IntColumn get goldGrantsAbsorbed => integer().nullable()();
  TextColumn get purchaseReceiptData =>
      text().nullable()(); // For purchase validation
  DateTimeColumn get lastUpdated =>
      dateTime().withDefault(currentDateAndTime)();
  /// Sync-engine timestamp — see [GameSettings.updatedAt].
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();
}

// =====================================================
// TABLE 6: Unlocked Items
// =====================================================
class UnlockedItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get itemId => text()();
  TextColumn get itemType =>
      text()(); // 'theme', 'skin', 'trail', 'powerup', 'board_size', 'game_mode', 'bundle'
  DateTimeColumn get unlockedAt => dateTime().withDefault(currentDateAndTime)();
  TextColumn get unlockedBy =>
      text().withDefault(const Constant('purchase'))(); // 'purchase', 'achievement', 'battle_pass', 'gift'
  /// Sync-engine timestamp — see [GameSettings.updatedAt].
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();
}

// =====================================================
// TABLE 7: Battle Pass
// =====================================================
class BattlePasses extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get seasonId => text()();
  IntColumn get currentTier => integer().withDefault(const Constant(0))();
  IntColumn get currentXp => integer().withDefault(const Constant(0))();
  IntColumn get xpForNextTier => integer().withDefault(const Constant(100))();
  BoolColumn get isPremiumPass =>
      boolean().withDefault(const Constant(false))();
  TextColumn get claimedRewards =>
      text().withDefault(const Constant('[]'))(); // JSON array of tier numbers
  DateTimeColumn get seasonStartDate => dateTime().nullable()();
  DateTimeColumn get seasonEndDate => dateTime().nullable()();
  DateTimeColumn get lastUpdated =>
      dateTime().withDefault(currentDateAndTime)();
  /// Sync-engine timestamp — see [GameSettings.updatedAt].
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();
}

// =====================================================
// TABLE 8: Daily Challenges
// =====================================================
class DailyChallenges extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get challengeId => text()();
  TextColumn get challengeType =>
      text()(); // 'score', 'length', 'time', 'foods', etc.
  TextColumn get title => text()();
  TextColumn get description => text()();
  IntColumn get currentProgress => integer().withDefault(const Constant(0))();
  IntColumn get targetProgress => integer()();
  IntColumn get rewardCoins => integer().withDefault(const Constant(0))();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  BoolColumn get rewardClaimed => boolean().withDefault(const Constant(false))();

  /// Which game mode a `GameMode` challenge requires, or null for "any mode"
  /// — the same semantics the backend's `RequiredGameMode` uses.
  ///
  /// Persisted because progress crediting depends on it. Once the service
  /// hydrates its in-memory list from these rows (so challenges survive an
  /// offline launch), a challenge that lost this field would read as
  /// "any mode" and count a Classic game toward a Zen-only goal.
  TextColumn get requiredGameMode => text().nullable()();

  /// Reward XP and difficulty label. Not used for grants (battle-pass XP comes
  /// from [BattlePassXpSource]) — these are what the card SHOWS. Without them
  /// a hydrated challenge advertised "0 XP" and "Easy" for everything, i.e.
  /// the screen misstated the reward whenever it rendered from local rows.
  IntColumn get xpReward => integer().withDefault(const Constant(0))();
  TextColumn get difficulty => text().nullable()();
  DateTimeColumn get challengeDate => dateTime()();
  DateTimeColumn get expiresAt => dateTime()();
  DateTimeColumn get completedAt => dateTime().nullable()();
  /// Sync-engine timestamp — see [GameSettings.updatedAt].
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();
}

// =====================================================
// TABLE 8a-2: Applied multiplayer settlements (exactly-once ledger)
// =====================================================
/// Which server settlements this device has already applied.
///
/// The server decides what a player is owed for a match and hands it over as
/// a settlement row; the client applies it and acknowledges. Between those two
/// steps the app can die, and the next fetch would hand back the same
/// settlement — so acknowledgement alone cannot make the payout exactly-once.
/// This table is the client half of that guarantee: applied first, locally,
/// then acknowledged remotely.
/// Daily-challenge rewards this device has durably applied.
///
/// Same job as [AppliedMultiplayerSettlements] and the same reasoning: the
/// server decides ONCE that a reward is owed, and this table is how one device
/// proves to itself that it has already banked it. Without it, a crash between
/// crediting coins and remembering that we did would either lose the reward or
/// pay it twice on the next fetch.
///
/// Rewards used to be credited straight from a local claim — a Drift flag,
/// then a separate CoinsCubit call — so two devices offline could each see the
/// same challenge legitimately unclaimed and each pay themselves.
class AppliedDailyChallengeSettlements extends Table {
  /// Server settlement id. Primary key, so re-applying is impossible rather
  /// than merely unlikely.
  TextColumn get settlementId => text()();

  /// The server's uniqueness key: a catalog challenge id, or `bonus:<date>`.
  ///
  /// Stored as well as the id because the CLIENT needs to answer a different
  /// question from the server's: "has this challenge's reward landed here
  /// yet?" — which is what separates a claim that has settled from one that is
  /// still pending, and what stops a locally-claimed row from ever being paid
  /// a second time.
  TextColumn get settlementKey => text()();

  IntColumn get coinsApplied => integer().withDefault(const Constant(0))();
  IntColumn get xpApplied => integer().withDefault(const Constant(0))();

  /// Where this row came from: `settlement` for a reward this device actually
  /// applied, `legacy_local_claim` for one seeded by the v20 migration.
  ///
  /// The distinction is load-bearing. A seeded row means "this device claimed
  /// it under the old local-credit flow, so do not pay the original again" —
  /// NOT "this device paid it". The old flow committed the claim flag and
  /// credited coins in two separate steps, and a crash in between left a
  /// claim with no payment. Flattening the two into one state would make that
  /// category invisible on every device that has it.
  ///
  /// A compensation settlement carries its own distinct key, so it is not
  /// blocked by either kind of row.
  TextColumn get origin =>
      text().withDefault(const Constant('settlement'))();

  /// Null until the whole application has committed. A row with a null
  /// completedAt is a settlement that started and did not finish, which on the
  /// next run must be retried, not skipped.
  DateTimeColumn get completedAt => dateTime().nullable()();

  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {settlementId};
}

class AppliedMultiplayerSettlements extends Table {
  /// The server-side settlement id. Primary key — re-applying is impossible
  /// rather than merely unlikely.
  TextColumn get settlementId => text()();

  /// When the row was first written, i.e. when this device CLAIMED the
  /// settlement. Not when it finished applying it — see [completedAt].
  DateTimeColumn get appliedAt =>
      dateTime().withDefault(currentDateAndTime)();

  // Per-step progress.
  //
  // Applying a settlement is three separate durable writes — statistics,
  // coins, battle-pass XP — through three different subsystems, and there is
  // no transaction that spans them. A single "applied" flag could only be set
  // before them all (a crash then loses real rewards) or after (a crash then
  // replays the ones that already landed, double-counting statistics). Neither
  // is acceptable for money.
  //
  // Recording each step as it completes makes a retry RESUME instead of
  // restart: every step runs exactly once across any number of crashes.
  BoolColumn get statsApplied => boolean().withDefault(const Constant(false))();
  BoolColumn get coinsApplied => boolean().withDefault(const Constant(false))();
  BoolColumn get xpApplied => boolean().withDefault(const Constant(false))();

  /// Set only once every step is durably done. This — not the row's existence
  /// — is what makes a settlement finished, and only a finished settlement is
  /// acknowledged to the server.
  DateTimeColumn get completedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {settlementId};
}

// =====================================================
// TABLE 8b: Weekly Quests (claim mirror — analogous to DailyChallenges)
// =====================================================
class WeeklyQuests extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get questId => text()();
  TextColumn get questType => text()(); // WeeklyQuestType.apiValue
  TextColumn get title => text()();
  TextColumn get description => text()();
  IntColumn get currentProgress => integer().withDefault(const Constant(0))();
  IntColumn get targetValue => integer()();
  IntColumn get coinReward => integer().withDefault(const Constant(0))();
  IntColumn get battlePassXpReward =>
      integer().withDefault(const Constant(0))();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  BoolColumn get claimedReward => boolean().withDefault(const Constant(false))();
  DateTimeColumn get weekStartDate => dateTime()();
  DateTimeColumn get completedAt => dateTime().nullable()();
  /// Sync-engine timestamp — see [GameSettings.updatedAt].
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();
  /// ChallengeDifficulty.name ('easy' / 'medium' / 'hard') from the server's
  /// quest definition (v26). Null on rows written before v26 and on rows the
  /// sync snapshot restore created (its payload has no difficulty); the next
  /// server refresh fills it in. Readers treat null as "unknown" and fall
  /// back to easy. Device cache only — not part of the sync payload.
  TextColumn get difficulty => text().nullable()();
  /// The game mode a GameMode quest must be played in (v26), as the server
  /// spells it. Null either means "any mode" (a server-written row, where
  /// [difficulty] is set too) or "unknown" (a pre-v26 / snapshot-restore row,
  /// where [difficulty] is also null). The service tells the two apart by
  /// [difficulty]. Device cache only — not part of the sync payload.
  TextColumn get requiredGameMode => text().nullable()();
}

// =====================================================
// TABLE 8c: Daily Login Bonus state (singleton)
// =====================================================
//
// Drift-first source of truth for the daily login bonus popup gate.
// One row per device (id = 1). The SyncEngine pushes this snapshot to
// the backend's existing DailyLoginBonus table via the new
// /sync/daily-bonus endpoint, and pulls it back on cold start.
//
// Why we snapshot the tz offset at claim time: "today" is computed as
// `(lastClaimUtc + tzOffsetMinutes).date`, so we can replay the user-
// local day boundary even if the device's timezone changes later.
class DailyBonusState extends Table {
  IntColumn get id => integer().autoIncrement()();
  // UTC moment the most recent claim happened, ms since epoch. Null
  // means "never claimed."
  IntColumn get lastClaimUtcMs => integer().nullable()();
  // The user's tz offset (in minutes east of UTC) at claim time. Used
  // together with [lastClaimUtcMs] to derive the user-local day.
  IntColumn get lastClaimTzOffsetMinutes => integer().nullable()();
  IntColumn get currentStreak => integer().withDefault(const Constant(0))();
  IntColumn get totalClaims => integer().withDefault(const Constant(0))();
  // JSON map { "1": "<utcIso>", "2": "<utcIso>", ... } tracking which
  // days of the current 7-day cycle have been claimed. Resets on a
  // streak break or cycle wrap (newStreak < oldStreak or newStreak %
  // 7 == 1).
  TextColumn get weeklyClaimsJson =>
      text().withDefault(const Constant('{}'))();
  /// Sync-engine timestamp — see [GameSettings.updatedAt].
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();
}

// =====================================================
// TABLE 8d: Power-up inventory (singleton)
// =====================================================
//
// Drift-first source of truth for the pre-game power-up inventory
// (consumable counts the user buys with coins). One row per device
// (id = 1). The SyncEngine pushes this snapshot to the backend's
// UserPowerUpInventory mirror via /sync/power-up-inventory and pulls
// it back on cold start so paid inventory survives reinstall.
class PowerUpInventoryState extends Table {
  IntColumn get id => integer().autoIncrement()();
  // JSON map { "speed_boost": 2, "invincibility": 1, ... } of
  // inventory-key → owned count. Keys match the snake_case identifiers
  // PowerUpCubit uses (see PowerUpCubit.typeFromInventoryKey).
  TextColumn get inventoryJson =>
      text().withDefault(const Constant('{}'))();
  /// Sync-engine timestamp — see [GameSettings.updatedAt].
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();
}

// =====================================================
// TABLE 9: Replays
// =====================================================
class Replays extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().nullable()();
  IntColumn get score => integer()();
  IntColumn get snakeLength => integer()();
  IntColumn get gameDurationSeconds => integer()();
  TextColumn get gameMode => text().withDefault(const Constant('classic'))();
  TextColumn get boardSize =>
      text().withDefault(const Constant('20x20'))(); // e.g., "20x20"
  TextColumn get replayData => text()(); // JSON encoded replay frames
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();
  DateTimeColumn get recordedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

// =====================================================
// TABLE 10: Sync Queue (Pending items to sync to backend)
// =====================================================
class SyncQueue extends Table {
  TextColumn get id => text()();
  TextColumn get dataType =>
      text()(); // 'score', 'profile', 'preferences', 'achievement', etc.
  TextColumn get data => text()(); // JSON encoded data
  IntColumn get priority =>
      integer().withDefault(const Constant(2))(); // 0=critical, 1=high, 2=normal, 3=low
  IntColumn get status =>
      integer().withDefault(const Constant(0))(); // 0=pending, 1=syncing, 2=failed, 3=completed
  IntColumn get retryCount => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();
  DateTimeColumn get queuedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get lastAttemptAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Scores the backend permanently refused.
///
/// The batch endpoint answers 2xx even when individual items fail validation.
/// The engine used to read only the status code and delete the whole group, so
/// a rejected run vanished with no record anywhere — no retry, no error, no
/// count. A validator change or a client/server version skew could silently
/// eat every score a player produced.
///
/// Rows land here ONLY for rejections the server marked non-retryable;
/// transient faults stay in the outbox and retry normally. Being out of the
/// outbox is deliberate — a dead score must never block newer valid ones from
/// draining — and the payload is kept so a rejection can be investigated, or
/// replayed by hand if the rejection turns out to have been our bug.
class ScoreDeadLetters extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// The outbox entity key, which is also the server's idempotency key.
  TextColumn get idempotencyKey => text().unique()();

  /// The payload as it was sent, for diagnosis and manual replay.
  TextColumn get payload => text()();

  /// Verbatim server explanation. Not parsed — it exists to be read by a
  /// human working out why a real player lost a real game.
  TextColumn get reason => text()();

  DateTimeColumn get rejectedAt => dateTime().withDefault(currentDateAndTime)();
}

// =====================================================
// TABLE: Device preferences (never synced, never cleared)
// =====================================================
//
// Settings that describe THIS HANDSET rather than this account, and so must
// not round-trip through the backend the way [GameSettings] does. A 120 Hz
// phone and a 60 Hz tablet signed into the same account should be able to
// disagree; pushing one device's answer to the other would be wrong.
//
// Three deliberate omissions keep that true, and each one is load-bearing:
//   * SyncEngine never reads or writes this table — it is absent from both
//     the settings push payload and `applySettingsSnapshot`.
//   * `clearAllData()` (account switch / logout) leaves it alone. The screen
//     in the user's hand did not change when they signed out.
//   * `SettingsDao.resetSettings()` leaves it alone for the same reason.
//
// Singleton row, id 1, seeded by [AppDatabase.initializeDefaults].
class DevicePreferences extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Whether the game asks the display for its highest refresh rate.
  ///
  /// Off by default (an opt-in in Settings): at 120 Hz a frame has 8.3 ms,
  /// and forcing that on every capable phone cost smoothness on mid-range
  /// GPUs. See DisplayCubit.initialize for the one-time switch-off of
  /// installs that had it from the old default.
  BoolColumn get highRefreshRateEnabled =>
      boolean().withDefault(const Constant(false))();

  /// Render the snake cell-by-cell, like the original, instead of gliding
  /// between cells. Off by default: the glide is the app's look. It exists
  /// because a gliding head reads as already past the corner when a turn
  /// can only happen at the next cell, so button players see every turn
  /// land 'late'. Snapped, a turn is never visibly late.
  BoolColumn get snapMovementEnabled =>
      boolean().withDefault(const Constant(false))();

  /// [ControlLayout] index for the on-screen controls. A thumb layout
  /// describes the hand and the phone, so it stays on this device.
  IntColumn get controlLayoutIndex =>
      integer().withDefault(const Constant(0))();

  /// [ControlSize] index for the d-pad and turn buttons. Default 1 (normal).
  IntColumn get controlSizeIndex =>
      integer().withDefault(const Constant(1))();

  /// [SwipeSensitivity] index. Default 1 (normal).
  IntColumn get swipeSensitivityIndex =>
      integer().withDefault(const Constant(1))();

  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();
}

// =====================================================
// TABLES: Design-metrics telemetry (append-only device data)
// =====================================================
//
// One row per app session and one per in-app feedback answer, uploaded by
// TelemetryUploader to `POST /telemetry/batch` (docs/design-metrics/
// CONTRACT.md). Like [DevicePreferences] these describe the install, not the
// account, and the same three omissions keep that true:
//   * SyncEngine never reads them — it drains only for signed-in players, and
//     guests are exactly who the funnel loses.
//   * `clearAllData()` leaves them alone. Signing out does not end a session.
//   * Nothing ever reads them back into game state; telemetry never
//     overwrites user state.
//
// `dirty` means "the server has not seen this version yet". A session row is
// rewritten as it grows, so the uploader marks it clean only if [revision]
// still matches what it sent — a counter bumped mid-upload stays dirty and
// goes out on the next flush. Re-sending is safe: the server keeps the max of
// every counter.
class TelemetrySessions extends Table {
  TextColumn get sessionId => text()();
  TextColumn get design => text()();
  TextColumn get appVersion => text()();
  IntColumn get build => integer()();
  DateTimeColumn get startedAt => dateTime()();

  /// Null while the session is open. Set when the app goes to the background
  /// (and cleared again if it returns within the 30-minute window), or, for a
  /// session that never recorded its end, set to [lastActiveAt] on the next
  /// launch along with [abnormalEnd].
  DateTimeColumn get endedAt => dateTime().nullable()();

  /// The last time this row was written — the best available estimate of
  /// when a session that was killed outright actually stopped.
  DateTimeColumn get lastActiveAt => dateTime()();

  /// The device's local calendar day at session start, `yyyy-MM-dd`.
  TextColumn get localDay => text()();
  IntColumn get foregroundMs => integer().withDefault(const Constant(0))();
  IntColumn get runsStarted => integer().withDefault(const Constant(0))();
  IntColumn get runsFinished => integer().withDefault(const Constant(0))();
  IntColumn get runsAgain => integer().withDefault(const Constant(0))();
  IntColumn get bestScore => integer().withDefault(const Constant(0))();
  IntColumn get totalScore => integer().withDefault(const Constant(0))();
  IntColumn get runMs => integer().withDefault(const Constant(0))();
  IntColumn get multiplayerMatches => integer().withDefault(const Constant(0))();
  IntColumn get adImpressionsBanner => integer().withDefault(const Constant(0))();
  IntColumn get adImpressionsInterstitial =>
      integer().withDefault(const Constant(0))();
  IntColumn get adImpressionsRewarded =>
      integer().withDefault(const Constant(0))();
  IntColumn get adImpressionsAppOpen =>
      integer().withDefault(const Constant(0))();
  IntColumn get rewardedCompleted => integer().withDefault(const Constant(0))();
  IntColumn get rewardedAbandoned => integer().withDefault(const Constant(0))();
  IntColumn get adRevenueMicros => integer().withDefault(const Constant(0))();
  IntColumn get purchasesStarted => integer().withDefault(const Constant(0))();
  IntColumn get purchasesCompleted =>
      integer().withDefault(const Constant(0))();
  IntColumn get storeViews => integer().withDefault(const Constant(0))();
  BoolColumn get abnormalEnd => boolean().withDefault(const Constant(false))();

  BoolColumn get dirty => boolean().withDefault(const Constant(true))();
  IntColumn get revision => integer().withDefault(const Constant(0))();
  DateTimeColumn get uploadedAt => dateTime().nullable()();

  /// The server refused this session (400), or it failed the client's own
  /// copy of the server's checks. Sticky: the tracker's later writes do not
  /// clear it, so a session the server will never accept is not resent on
  /// every flush. Pruned with the stale rows.
  BoolColumn get poisoned => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {sessionId};
}

/// One answer to the in-app "How's the game feeling?" question. Immutable
/// once written, so unlike [TelemetrySessions] it needs no revision.
class TelemetryFeedback extends Table {
  TextColumn get feedbackId => text()();
  TextColumn get design => text()();
  TextColumn get appVersion => text()();
  IntColumn get rating => integer()();
  TextColumn get comment => text().nullable()();
  TextColumn get trigger => text()();

  /// The one-tap "What should we fix first?" (`FixFirst.code`), v28. Null
  /// when skipped.
  TextColumn get fixFirst => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  BoolColumn get dirty => boolean().withDefault(const Constant(true))();
  DateTimeColumn get uploadedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {feedbackId};
}

/// Messages from "Tell us what's wrong" that the server has not taken yet.
/// [payload] is the whole request body, frozen when it was written (the app
/// version and phone it is about). The row is deleted once it is sent.
class PlayerFeedbackOutbox extends Table {
  TextColumn get feedbackId => text()();
  TextColumn get payload => text()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {feedbackId};
}

// =====================================================
// TABLE 11: Cache Store (Offline cache with TTL)
// =====================================================
class CacheStore extends Table {
  TextColumn get key => text()();
  TextColumn get data => text()(); // JSON encoded data
  DateTimeColumn get cachedAt => dateTime().withDefault(currentDateAndTime)();
  IntColumn get ttlMillis => integer()(); // Time to live in milliseconds
  DateTimeColumn get expiresAt => dateTime()();

  @override
  Set<Column> get primaryKey => {key};
}

// =====================================================
// TABLE: Leaderboard cache
// =====================================================
//
// Drift-cached snapshot of the server-rendered leaderboards. The
// SyncEngine doesn't drain these (they're read-only from the device's
// POV — the user's own score syncs via the settings/statistics tables
// and shows up here only after the backend's score-aggregation has
// landed). Refreshes are write-through replace operations from the
// LeaderboardService.
//
// `boardType` is the discriminator — 'global', 'weekly', 'daily',
// 'friends'. Each board can have N entries; we cache up to ~100 per
// board to keep the table size bounded.
class LeaderboardEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get boardType => text()();
  IntColumn get rank => integer()();
  TextColumn get userId => text()();
  TextColumn get username => text().nullable()();
  TextColumn get displayName => text().nullable()();
  TextColumn get photoUrl => text().nullable()();
  IntColumn get score => integer().withDefault(const Constant(0))();
  IntColumn get level => integer().withDefault(const Constant(1))();
  DateTimeColumn get achievedAt => dateTime().nullable()();
  IntColumn get totalGamesPlayed => integer().withDefault(const Constant(0))();
  DateTimeColumn get cachedAt => dateTime().withDefault(currentDateAndTime)();
}

// Per-board metadata. One row per boardType holds the last refresh
// timestamp + the global "you are rank X of Y" the server returned so
// the UI can render an "Updated X ago" chip without having to scan
// every cached entry.
class LeaderboardMeta extends Table {
  TextColumn get boardType => text()();
  DateTimeColumn get lastRefreshedAt =>
      dateTime().withDefault(currentDateAndTime)();
  IntColumn get totalPlayers => integer().withDefault(const Constant(0))();
  IntColumn get currentUserRank => integer().nullable()();

  @override
  Set<Column> get primaryKey => {boardType};
}

// =====================================================
// TABLE: Tournament cache
// =====================================================
//
// Mirrors the server-rendered tournament lists locally so the screen
// has something to show offline. Like the leaderboard cache, the
// TournamentService writes through to these tables and the screen
// reads from them; no SyncEngine round-trip — tournaments are a
// server-side concept the device only consumes.
//
// `dataJson` holds the full Tournament model JSON verbatim so the
// existing Tournament.fromJson() consumer keeps working unchanged.
// `status` / `endDate` are duplicated as typed columns purely for
// fast filtering / ordering.
class TournamentsCache extends Table {
  TextColumn get id => text()(); // server Guid as string
  TextColumn get dataJson => text()();
  TextColumn get status =>
      text()(); // 'upcoming' | 'active' | 'ended' | 'completed'
  DateTimeColumn get endDate => dateTime()();
  // True iff this row was last seen in the "active" list (vs the
  // history list). Used to discriminate between the two list views
  // without re-parsing the JSON blob on every read.
  BoolColumn get isActiveList => boolean().withDefault(const Constant(false))();
  DateTimeColumn get cachedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

class TournamentLeaderboardCache extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get tournamentId => text()();
  IntColumn get rank => integer()();
  TextColumn get userId => text()();
  TextColumn get username => text().nullable()();
  TextColumn get displayName => text().nullable()();
  TextColumn get photoUrl => text().nullable()();
  IntColumn get bestScore => integer().withDefault(const Constant(0))();
  IntColumn get gamesPlayed => integer().withDefault(const Constant(0))();
  BoolColumn get prizeClaimed => boolean().withDefault(const Constant(false))();
  DateTimeColumn get cachedAt => dateTime().withDefault(currentDateAndTime)();
}

class TournamentMeta extends Table {
  // metaKey discriminates the various per-resource staleness markers:
  //   'active'           — list of active tournaments
  //   'history'          — list of past tournaments
  //   'detail:{id}'      — single tournament detail refresh
  //   'leaderboard:{id}' — per-tournament leaderboard refresh
  TextColumn get metaKey => text()();
  DateTimeColumn get lastRefreshedAt =>
      dateTime().withDefault(currentDateAndTime)();
  IntColumn get currentUserRank => integer().nullable()();

  @override
  Set<Column> get primaryKey => {metaKey};
}

// =====================================================
// TABLE: Friends cache
// =====================================================
//
// Server-rendered friend graph mirrored locally. Cache-first reads
// give the screen something to show offline; mutations (send /
// accept / reject / remove) are live API calls — accepting a friend
// request that already 410'd server-side and queueing it for retry
// would be confusing for the user, so we keep these synchronous.

class FriendsCache extends Table {
  TextColumn get userId => text()(); // server Guid as string
  TextColumn get username => text().nullable()();
  TextColumn get displayName => text().nullable()();
  TextColumn get photoUrl => text().nullable()();
  TextColumn get status =>
      text().withDefault(const Constant('offline'))(); // online | offline | playing
  IntColumn get highScore => integer().withDefault(const Constant(0))();
  IntColumn get level => integer().withDefault(const Constant(1))();
  DateTimeColumn get friendsSince =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get cachedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {userId};
}

class FriendRequestsCache extends Table {
  TextColumn get requestId => text()(); // server Guid as string
  TextColumn get fromUserId => text()();
  TextColumn get fromUsername => text().nullable()();
  TextColumn get fromDisplayName => text().nullable()();
  TextColumn get fromPhotoUrl => text().nullable()();
  DateTimeColumn get sentAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get cachedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {requestId};
}

class FriendsMeta extends Table {
  // 'friends' | 'requests'
  TextColumn get metaKey => text()();
  DateTimeColumn get lastRefreshedAt =>
      dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {metaKey};
}

// =====================================================
// TABLE 12: User Profile (for offline access)
// =====================================================
class UserProfile extends Table {
  TextColumn get id => text()();
  TextColumn get firebaseUid => text().nullable()();
  TextColumn get email => text().nullable()();
  TextColumn get displayName => text().nullable()();
  TextColumn get photoUrl => text().nullable()();
  TextColumn get providerId =>
      text().nullable()(); // 'google', 'apple', 'guest'
  BoolColumn get isGuest => boolean().withDefault(const Constant(true))();
  IntColumn get globalRank => integer().nullable()();
  IntColumn get weeklyRank => integer().nullable()();
  TextColumn get country => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get lastLoginAt =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get lastSyncedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// =====================================================
// Purchase History (for tracking)
// =====================================================
class PurchaseHistory extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get purchaseId => text()();
  TextColumn get productId => text()();
  TextColumn get transactionId => text().nullable()();
  IntColumn get amount => integer()(); // Price in cents
  TextColumn get currency => text().withDefault(const Constant('USD'))();
  TextColumn get status =>
      text()(); // 'pending', 'completed', 'failed', 'refunded'
  TextColumn get receiptData => text().nullable()();
  DateTimeColumn get purchasedAt => dateTime().withDefault(currentDateAndTime)();
}

// =====================================================
// TABLE: Player Progress (singleton — lifetime XP + level)
// =====================================================
// Offline-first lifetime progression, parallel to (and independent of) the
// per-season BattlePasses table. Single row (autoIncrement id, like
// Statistics). `totalXp` is the source of truth; `level` is derived from the
// PlayerLevel curve and stored for sync/display. SyncEngine pushes this to the
// backend's User.Experience/Level via the `player_progress` dataType.
@DataClassName('PlayerProgressRow')
class PlayerProgressTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get totalXp => integer().withDefault(const Constant(0))();
  IntColumn get level => integer().withDefault(const Constant(1))();
  /// Sync-engine timestamp — see [GameSettings.updatedAt].
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();
}

// =====================================================
// DATABASE CLASS
// =====================================================
@DriftDatabase(
  tables: [
    GameSettings,
    Statistics,
    Achievements,
    Coins,
    CoinTransactions,
    PremiumStatus,
    UnlockedItems,
    BattlePasses,
    DailyChallenges,
    AppliedMultiplayerSettlements,
    AppliedDailyChallengeSettlements,
    WeeklyQuests,
    DailyBonusState,
    PowerUpInventoryState,
    Replays,
    SyncQueue,
    ScoreDeadLetters,
    CacheStore,
    DevicePreferences,
    TelemetrySessions,
    TelemetryFeedback,
    PlayerFeedbackOutbox,
    UserProfile,
    PurchaseHistory,
    LeaderboardEntries,
    LeaderboardMeta,
    TournamentsCache,
    TournamentLeaderboardCache,
    TournamentMeta,
    FriendsCache,
    FriendRequestsCache,
    FriendsMeta,
    PlayerProgressTable,
  ],
  daos: [
    SettingsDao,
    GameDao,
    StoreDao,
    SyncDao,
    LeaderboardDao,
    TournamentDao,
    FriendsDao,
    TelemetryDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  /// Test-only: an isolated database on a caller-supplied executor, so tests
  /// can run the real schema, the real migrations and the real transactions
  /// against an in-memory SQLite rather than a stub that would answer whatever
  /// the test author assumed.
  @visibleForTesting
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 28;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      // Create indexes on initial database creation
      await _createIndexes();
    },
    onUpgrade: (m, from, to) async {
      // One transaction for the whole upgrade. Drift writes the new
      // user_version only after this returns, and SQLite DDL is
      // transactional, so a step that throws now rolls back every step
      // before it instead of leaving them applied under the old version
      // number for the next launch to replay. Every column step below is
      // ALSO idempotent, for the devices already stuck in that state.
      await transaction(() async {
        if (from < 2) {
          // Add indexes for frequently queried columns
          await _createIndexes();
        }
        if (from < 3) {
          // v3: add the modelJson catch-all column to Statistics so the full
          // GameStatistics model can round-trip without the per-field name
          // translation that lost data on every save/load cycle.
          await _addColumnIfMissing(m, statistics, statistics.modelJson);
        }
        if (from < 4) {
          // v4: add `updatedAt` to every synced table so the sync engine
          // has a uniform "this row changed at X" signal independent of
          // the older / inconsistently-maintained `lastUpdated` columns.
          //
          // SQLite ALTER TABLE ADD COLUMN only accepts *constant*
          // defaults — `CURRENT_TIMESTAMP` is non-constant and gets
          // rejected. We add the column with a literal-0 default, then
          // backfill the actual now() value in a follow-up UPDATE so
          // existing rows aren't stuck at the epoch. New inserts pick
          // up the proper currentDateAndTime default from the regular
          // Drift companion path going forward.
          const tables = <String>[
            'game_settings',
            'statistics',
            'achievements',
            'coins',
            'coin_transactions',
            'premium_status',
            'unlocked_items',
            'battle_passes',
            'daily_challenges',
          ];
          for (final t in tables) {
            // Guarded like every other column step: a replay onto a table
            // that already has the column must be a no-op, not a crash.
            if (await _hasRawColumn(t, 'updated_at')) continue;
            await customStatement(
              'ALTER TABLE "$t" ADD COLUMN "updated_at" INTEGER NOT NULL DEFAULT 0',
            );
            await customStatement(
              "UPDATE \"$t\" SET \"updated_at\" = CAST(strftime('%s', 'now') AS INTEGER)",
            );
          }
        }
        if (from < 5) {
          // v5: leaderboard cache + meta. Server-rendered leaderboards
          // are mirrored locally so the screen has something to show
          // when offline; refreshes are write-through replaces from
          // LeaderboardService.
          await m.createTable(leaderboardEntries);
          await m.createTable(leaderboardMeta);
          await customStatement(
            'CREATE INDEX IF NOT EXISTS idx_leaderboard_entries_board_rank '
            'ON leaderboard_entries(board_type, rank)',
          );
        }
        if (from < 6) {
          // v6: tournament cache (list + per-tournament leaderboard +
          // staleness meta). Same pattern as the leaderboard cache.
          await m.createTable(tournamentsCache);
          await m.createTable(tournamentLeaderboardCache);
          await m.createTable(tournamentMeta);
          await customStatement(
            'CREATE INDEX IF NOT EXISTS idx_tournaments_cache_active_end '
            'ON tournaments_cache(is_active_list, end_date)',
          );
          await customStatement(
            'CREATE INDEX IF NOT EXISTS idx_tournament_leaderboard_tid_rank '
            'ON tournament_leaderboard_cache(tournament_id, rank)',
          );
        }
        if (from < 7) {
          // v7: friends cache (friend list + friend requests +
          // staleness meta). Mutations are live API calls, the cache
          // only serves the read path.
          await m.createTable(friendsCache);
          await m.createTable(friendRequestsCache);
          await m.createTable(friendsMeta);
          await customStatement(
            'CREATE INDEX IF NOT EXISTS idx_friend_requests_from_user '
            'ON friend_requests_cache(from_user_id)',
          );
        }
        if (from < 8) {
          // v8: weekly quests claim mirror, analogous to daily_challenges.
          // Sync engine writes here; backend's UserWeeklyQuestClaim table
          // is the canonical sync destination. The legacy
          // /weekly-quests/progress endpoint still maintains the
          // gameplay-side UserWeeklyQuest table; the two coexist.
          await m.createTable(weeklyQuests);
          await customStatement(
            'CREATE INDEX IF NOT EXISTS idx_weekly_quests_week_start '
            'ON weekly_quests(week_start_date)',
          );
          await customStatement(
            'CREATE UNIQUE INDEX IF NOT EXISTS idx_weekly_quests_quest_id '
            'ON weekly_quests(quest_id)',
          );
        }
        if (from < 9) {
          // v9: daily bonus state singleton. Drift-first replacement for
          // the legacy SharedPreferences-only gate ('last_daily_bonus_claim_date',
          // 'daily_bonuses'). SyncEngine pushes the snapshot to the
          // backend's DailyLoginBonus table.
          await m.createTable(dailyBonusState);
        }
        if (from < 10) {
          // v10: lifetime player progression singleton (XP + level), parallel
          // to the per-season battle pass. SyncEngine pushes it to the
          // backend's User.Experience/Level via the player_progress dataType.
          await m.createTable(playerProgressTable);
        }
        if (from < 11) {
          // v11: daily_challenges had no unique index on challenge_id, so
          // upsertDailyChallenge (insertOnConflictUpdate) kept INSERTing new
          // rows instead of upserting — once offline-first progress writes
          // started, duplicate rows piled up and the sync batch shipped the
          // same challenge_id twice, 500ing the backend. Dedupe (keep the
          // latest row per challenge_id) then add the unique index so upserts
          // behave like weekly_quests.
          await customStatement(
            'DELETE FROM daily_challenges WHERE id NOT IN '
            '(SELECT MAX(id) FROM daily_challenges GROUP BY challenge_id)',
          );
          await customStatement(
            'CREATE UNIQUE INDEX IF NOT EXISTS idx_daily_challenges_challenge_id '
            'ON daily_challenges(challenge_id)',
          );
        }
        if (from < 12) {
          // v12: haptics toggle + per-category notification opt-ins move into
          // the synced settings row. Previously haptics had no setting at all
          // and the notification toggles lived in SharedPreferences
          // (device-only, never synced). A one-time import of the legacy
          // SharedPreferences values runs at app start (see
          // legacy_prefs_import.dart), not here — Drift migrations shouldn't
          // touch platform channels.
          await _addColumnIfMissing(m, gameSettings, gameSettings.hapticsEnabled);
          await _addColumnIfMissing(m, gameSettings, gameSettings.notifyDailyReminder);
          await _addColumnIfMissing(m, gameSettings, gameSettings.notifyTournament);
          await _addColumnIfMissing(m, gameSettings, gameSettings.notifyAchievement);
          await _addColumnIfMissing(m, gameSettings, gameSettings.notifySocial);
          await _addColumnIfMissing(m, gameSettings, gameSettings.notifySpecialEvent);
        }
        if (from < 13) {
          // v13: power-up inventory singleton. Drift-first replacement for
          // the legacy SharedPreferences-only store ('power_up_inventory_v1')
          // so paid inventory survives reinstall. SyncEngine pushes the
          // snapshot to the backend's UserPowerUpInventory mirror. The
          // one-time import of the legacy SharedPreferences value runs in
          // PowerUpCubit.loadInventory, not here — Drift migrations
          // shouldn't touch platform channels.
          await m.createTable(powerUpInventoryState);
        }
        if (from < 14) {
          // v14: player-selected starting-speed preset. Lands on the synced
          // settings row (not SharedPreferences) so it travels with the
          // account like every other gameplay setting. Existing rows default
          // to 1 = Difficulty.normal, which is the historical 300ms base, so
          // the upgrade is a no-op for anyone already playing.
          await _addColumnIfMissing(m, gameSettings, gameSettings.difficultyIndex);
        }
        if (from < 15) {
          // v15: app language override. NULL = follow the device locale, so
          // the upgrade is a no-op for everyone until they pick a language
          // in settings. Lands on the synced settings row (like theme) so
          // the choice travels with the account — and so the backend can
          // localize push notifications later.
          await _addColumnIfMissing(m, gameSettings, gameSettings.localeCode);
        }
        if (from < 16) {
          // v16: dead-letter store for scores the backend permanently refused.
          // Nothing to backfill — anything rejected before this existed was
          // deleted at the time and is unrecoverable.
          await m.createTable(scoreDeadLetters);
        }
        if (from < 17) {
          // v17: which game mode a GameMode challenge requires. Nullable, so
          // existing rows land on NULL = "any mode" — the same value the
          // backend uses for an unrestricted challenge. The next successful
          // refresh writes the real value for today's set.
          //
          // Added defensively because these three are the only bare
          // ADD COLUMNs a device can already have applied while its
          // user_version still reads 15: the v19 bug below crashed the run
          // two steps later, and drift neither wraps the run in a transaction
          // nor bumps user_version until every step succeeds. Without the
          // check those devices replay v17 on each launch and die on
          // "duplicate column name" forever. See [_addColumnIfMissing].
          await _addColumnIfMissing(
              m, dailyChallenges, dailyChallenges.requiredGameMode);
          await _addColumnIfMissing(m, dailyChallenges, dailyChallenges.xpReward);
          await _addColumnIfMissing(
              m, dailyChallenges, dailyChallenges.difficulty);
        }
        if (from < 18) {
          // v18: the client half of exactly-once multiplayer settlement.
          // Nothing to backfill — before this, rewards were credited straight
          // off the GameEnded broadcast and were never tracked at all.
          await m.createTable(appliedMultiplayerSettlements);
        }
        if (from >= 18 && from < 19) {
          // v19: per-step progress, so a crash midway through applying a
          // settlement neither loses the remaining rewards nor replays the ones
          // already applied.
          //
          // The `from >= 18` lower bound is load-bearing, and its absence was a
          // launch-crash for every existing install. m.createTable above builds
          // the table from its CURRENT Dart definition, which already carries
          // these four columns — so a device coming from 17 or earlier gets the
          // finished table at v18 and must not then be told to add the columns
          // again. Only a device that stopped at exactly 18, when the table was
          // genuinely four columns shorter, needs this step.
          await _addColumnIfMissing(m, appliedMultiplayerSettlements, appliedMultiplayerSettlements.statsApplied);
          await _addColumnIfMissing(m, appliedMultiplayerSettlements, appliedMultiplayerSettlements.coinsApplied);
          await _addColumnIfMissing(m, appliedMultiplayerSettlements, appliedMultiplayerSettlements.xpApplied);
          await _addColumnIfMissing(m, appliedMultiplayerSettlements, appliedMultiplayerSettlements.completedAt);
          // Under v18 a row's mere existence meant "fully applied". Migrating it
          // to all-steps-done preserves that meaning; leaving the new flags
          // false would re-apply rewards that were already granted.
          await m.database.customStatement(
            'UPDATE applied_multiplayer_settlements '
            'SET stats_applied = 1, coins_applied = 1, xp_applied = 1, '
            '    completed_at = applied_at',
          );
        }
        if (from < 20) {
          // v20: daily-challenge rewards stop being credited locally and start
          // being applied from server settlements, exactly once.
          await m.createTable(appliedDailyChallengeSettlements);

          // Seed the ledger with everything this device has ALREADY paid
          // itself for, so a settlement the server offers for one of them is
          // skipped rather than paid a second time.
          //
          // The backend backfill already marks historical claims acknowledged
          // so they are never offered, which makes this belt as well as braces
          // — but the two deploys are not simultaneous, and a device that
          // upgrades between them would otherwise be handed a settlement for a
          // reward it spent last week. There is no server settlement id for
          // these, so they are recorded under a synthetic "local:" id.
          await customStatement(
            "INSERT OR IGNORE INTO applied_daily_challenge_settlements "
            "(settlement_id, settlement_key, coins_applied, xp_applied, "
            " origin, completed_at, created_at) "
            "SELECT 'local:' || challenge_id, challenge_id, reward_coins, 0, "
            "       'legacy_local_claim', strftime('%s','now'), strftime('%s','now') "
            "FROM daily_challenges WHERE reward_claimed = 1",
          );
        }
        if (from < 21) {
          // v21: device-local preferences get their own table rather than
          // another column on the synced settings row. The first tenant is the
          // high-refresh-rate toggle, which describes the panel in the user's
          // hand and must not be pushed to their other devices.
          await m.createTable(devicePreferences);
          // createTable does not seed; initializeDefaults() runs on every open
          // and inserts the singleton row right after this returns.
        }
        if (from < 22) {
          // v22: two more device-local preferences for how the game feels in
          // the hand — snap movement and the on-screen control layout.
          await _addColumnIfMissing(m, devicePreferences, devicePreferences.snapMovementEnabled);
          await _addColumnIfMissing(m, devicePreferences, devicePreferences.controlLayoutIndex);
        }
        if (from < 23) {
          // v23: design-metrics telemetry — sessions and feedback answers,
          // uploaded by TelemetryUploader and never read back into game
          // state. Nothing to backfill: telemetry starts counting from the
          // launch that ships it. createTable is CREATE TABLE IF NOT EXISTS,
          // so a replay onto a schema that already has them is a no-op. No
          // indexes: pruning keeps both tables to a couple of weeks of rows.
          await m.createTable(telemetrySessions);
          await m.createTable(telemetryFeedback);
        }
        if (from < 24) {
          // v24: the tournament-entry ledger's absorbed counters. Null until
          // the first premium-content fetch adopts the server's value — the
          // existing counts already hold every grant fetched so far.
          await _addColumnIfMissing(m, premiumStatus, premiumStatus.bronzeGrantsAbsorbed);
          await _addColumnIfMissing(m, premiumStatus, premiumStatus.silverGrantsAbsorbed);
          await _addColumnIfMissing(m, premiumStatus, premiumStatus.goldGrantsAbsorbed);
        }
        if (from < 25) {
          // v25: control size and swipe sensitivity, device-local like the
          // control layout. Defaults (1 = normal) keep every install as it was.
          await _addColumnIfMissing(m, devicePreferences, devicePreferences.controlSizeIndex);
          await _addColumnIfMissing(m, devicePreferences, devicePreferences.swipeSensitivityIndex);
        }
        if (from < 26) {
          // v26: weekly quest difficulty and required game mode, so an
          // offline Weekly screen shows the real EASY / MEDIUM / HARD and a
          // game-mode quest only counts games in its own mode. Nullable with
          // no default: existing rows read as unknown until the next server
          // refresh writes the real values.
          await _addColumnIfMissing(m, weeklyQuests, weeklyQuests.difficulty);
          await _addColumnIfMissing(m, weeklyQuests, weeklyQuests.requiredGameMode);
        }
        if (from < 27) {
          // v27: messages from "Tell us what's wrong" waiting to be sent.
          // CREATE TABLE IF NOT EXISTS, so a replay is a no-op.
          await m.createTable(playerFeedbackOutbox);
        }
        if (from < 28) {
          // v28: the one-tap "What should we fix first?" on a feedback answer.
          await _addColumnIfMissing(m, telemetryFeedback, telemetryFeedback.fixFirst);
        }
      });
    },
  );

  /// [Migrator.addColumn] with the "if it isn't already there" that SQLite
  /// does not offer. EVERY column step in onUpgrade goes through here.
  ///
  /// `ALTER TABLE ... ADD COLUMN` has no `IF NOT EXISTS` form, so a replayed
  /// migration step throws instead of no-op'ing. Drift only writes the new
  /// user_version once every step has succeeded, so an upgrade interrupted
  /// at step N (a kill, a lock, a crash in a later step) leaves steps
  /// 1..N-1 applied and the version pointing at the start — and every
  /// launch after that replays them into a duplicate-column error at
  /// startup, unrecoverable without wiping app data. In the week of 31 Aug
  /// 2026 that was the top crash in production: 37 users in a permanent
  /// start-up loop on `stats_applied`, more on `difficulty_index`.
  ///
  /// So no step may assume it has never run. This guard, plus the
  /// transaction around the whole upgrade, is what makes that true.
  Future<void> _addColumnIfMissing(
    Migrator m,
    TableInfo table,
    GeneratedColumn column,
  ) async {
    final rows = await customSelect(
      'PRAGMA table_info("${table.actualTableName}")',
    ).get();
    final present = rows.any((r) => r.read<String>('name') == column.name);
    if (!present) {
      await m.addColumn(table, column);
    }
  }

  /// Whether [table] already has [column], by raw name — for the steps that
  /// alter tables with hand-written SQL rather than a generated column.
  Future<bool> _hasRawColumn(String table, String column) async {
    final rows = await customSelect(
      'PRAGMA table_info("$table")',
    ).get();
    return rows.any((r) => r.read<String>('name') == column);
  }

  /// Create indexes for better query performance
  Future<void> _createIndexes() async {
    // SyncQueue indexes for faster pending item queries
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_sync_queue_status ON sync_queue(status)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_sync_queue_priority ON sync_queue(priority)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_sync_queue_queued_at ON sync_queue(queued_at)',
    );

    // DailyChallenges index for date-based queries
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_daily_challenges_date ON daily_challenges(challenge_date)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_daily_challenges_expires ON daily_challenges(expires_at)',
    );
    // Unique per challenge so upsertDailyChallenge (insertOnConflictUpdate)
    // updates in place instead of inserting duplicate rows — matches the
    // weekly_quests setup.
    await customStatement(
      'CREATE UNIQUE INDEX IF NOT EXISTS idx_daily_challenges_challenge_id ON daily_challenges(challenge_id)',
    );

    // WeeklyQuests index for week-based queries + unique quest id
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_weekly_quests_week_start ON weekly_quests(week_start_date)',
    );
    await customStatement(
      'CREATE UNIQUE INDEX IF NOT EXISTS idx_weekly_quests_quest_id ON weekly_quests(quest_id)',
    );

    // CoinTransactions index for timestamp-based queries
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_coin_transactions_created ON coin_transactions(created_at)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_coin_transactions_type ON coin_transactions(type)',
    );

    // Achievements index for unlock status queries
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_achievements_unlocked ON achievements(is_unlocked)',
    );

    // UnlockedItems index for item type queries
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_unlocked_items_type ON unlocked_items(item_type)',
    );

    // Replays index for sorting by date
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_replays_recorded ON replays(recorded_at)',
    );

    // CacheStore index for expiration checks
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_cache_store_expires ON cache_store(expires_at)',
    );
  }

  /// Enqueue an outbox row signaling that a synced entity has changed.
  /// Call this from inside the same Drift transaction as the data
  /// write so the row and its outbox marker land atomically.
  ///
  /// [dataType] is one of [SyncDataType]'s constants. [entityKey] is
  /// the stable identifier of the row (e.g. `'settings:1'`,
  /// `'achievement:first_blood'`). [payload] is optional — for
  /// snapshot types the SyncEngine reads the latest row at drain
  /// time, so we can skip the payload; for event-typed rows we
  /// freeze the payload here because the row's content may change
  /// before the drain.
  Future<void> enqueueSyncOutbox({
    required String dataType,
    required String entityKey,
    Map<String, dynamic>? payload,
    int priority = 2,
  }) async {
    // UUID-suffixed primary key rather than microsecondsSinceEpoch:
    // two enqueues for the same entity key in the same microsecond
    // used to share an id, and InsertMode.insertOrIgnore would drop
    // the second one. UUIDs make collisions effectively impossible.
    final id = '$dataType:$entityKey:${_outboxIdGen.v4()}';
    await into(syncQueue).insert(
      SyncQueueCompanion.insert(
        id: id,
        dataType: dataType,
        data: jsonEncode({
          'entityKey': entityKey,
          'payload': ?payload,
        }),
        priority: Value(priority),
      ),
      mode: InsertMode.insertOrIgnore,
    );
  }

  /// The tables that hold exactly one row, pinned at `id = 1`.
  ///
  /// Every read and write for these in the DAOs targets the literal `id = 1`
  /// (`where id.equals(1)`, `insertOnConflictUpdate(id: Value(1))`), so the id
  /// is load-bearing, not incidental.
  static const _singletonTables = <String>[
    'game_settings',
    'device_preferences',
    'statistics',
    'coins',
    'premium_status',
    'player_progress_table',
    // Created lazily on first write rather than seeded below, and missed
    // when the others were pinned: after a sign-out a claim landed at
    // id 2+, the claim gate read "never claimed", and the daily-coins
    // popup — and its grant — came back on every launch (2026-10-05).
    'daily_bonus_state',
    'power_up_inventory_state',
  ];

  /// Outbox entries to re-send when a lazily created singleton is repaired.
  /// While its row sat at id 2+ the sync push (which reads id 1) sent
  /// nothing, so the server is behind by however long that lasted.
  static const _repushOnRepair = <String, (String, String)>{
    'daily_bonus_state': (SyncDataType.dailyBonusClaim, 'daily_bonus_claim:1'),
    'power_up_inventory_state': (
      SyncDataType.powerUpInventory,
      'power_up_inventory:1',
    ),
  };

  /// Collapse a singleton table to exactly one row, pinned at `id = 1`.
  ///
  /// These tables are singletons by convention only: `id` is
  /// `PRIMARY KEY AUTOINCREMENT`, and SQLite never reuses an autoincrement id
  /// after a delete. So the first logout — [clearAllData] deletes the row, then
  /// [initializeDefaults] re-seeds it — handed the replacement `id = 2`. From
  /// that moment every `where id = 1` read returned null and every such write
  /// updated ZERO rows, silently: coins read as empty, settings changes were
  /// dropped on the floor, statistics stopped accumulating.
  ///
  /// It then turned fatal. The cloud-restore paths (`applySettingsSnapshot`,
  /// `applyCoinBalanceSnapshot`, `applyPremiumStatusSnapshot`) upsert an
  /// explicit `id = 1`, which finds no conflict against the id-2 row and
  /// INSERTS A SECOND ROW. `watchSingleOrNull` throws on two rows, so the next
  /// launch died in `ThemeCubit.initialize` with "Bad state: Expected exactly
  /// one element, but got 2" before any UI rendered.
  ///
  /// Runs on every launch, not just once, because installs are already on disk
  /// in the broken state — a fix that only prevented new duplicates would leave
  /// those players in a crash loop they could not clear without reinstalling.
  ///
  /// Keeps the most recently updated row: after the logout/restore sequence the
  /// id-1 row holds the freshly restored cloud data and the id-2 row holds bare
  /// defaults, so "highest id wins" would discard exactly the data worth
  /// keeping.
  ///
  /// Returns whether anything had to be repaired.
  Future<bool> _pinSingletonToId1(String table) async {
    final strays = await customSelect(
      'SELECT COUNT(*) AS n FROM $table WHERE id <> 1',
    ).getSingle();
    // Empty table: the subquery is NULL, `id <> NULL` is NULL, nothing is
    // deleted. Single correct row: it is its own winner and the UPDATE is a
    // no-op.
    await customStatement(
      'DELETE FROM $table WHERE id <> ('
      'SELECT id FROM $table ORDER BY updated_at DESC, id DESC LIMIT 1)',
    );
    await customStatement('UPDATE $table SET id = 1 WHERE id <> 1');
    return strays.read<int>('n') > 0;
  }

  /// Repair the singleton tables, then seed any that are empty.
  ///
  /// Every seed inserts an EXPLICIT `id = 1` rather than letting autoincrement
  /// choose — see [_pinSingletonToId1] for what letting it choose cost.
  Future<void> initializeDefaults() async {
    for (final table in _singletonTables) {
      final repaired = await _pinSingletonToId1(table);
      final repush = _repushOnRepair[table];
      if (repaired && repush != null) {
        await enqueueSyncOutbox(dataType: repush.$1, entityKey: repush.$2);
      }
    }

    // Initialize game settings if not exists
    final existingSettings = await select(gameSettings).getSingleOrNull();
    if (existingSettings == null) {
      await into(gameSettings)
          .insert(GameSettingsCompanion.insert(id: const Value(1)));
    }

    // Initialize device preferences if not exists. Device-scoped, so unlike
    // the rows below this one is NOT cleared by clearAllData() — signing out
    // does not change what the screen in your hand can do.
    final existingDevicePrefs =
        await select(devicePreferences).getSingleOrNull();
    if (existingDevicePrefs == null) {
      await into(devicePreferences)
          .insert(DevicePreferencesCompanion.insert(id: const Value(1)));
    }

    // Initialize statistics if not exists
    final existingStats = await select(statistics).getSingleOrNull();
    if (existingStats == null) {
      await into(statistics)
          .insert(StatisticsCompanion.insert(id: const Value(1)));
    }

    // Initialize coins if not exists
    final existingCoins = await select(coins).getSingleOrNull();
    if (existingCoins == null) {
      await into(coins).insert(CoinsCompanion.insert(id: const Value(1)));
    }

    // Initialize premium status if not exists
    final existingPremium = await select(premiumStatus).getSingleOrNull();
    if (existingPremium == null) {
      await into(premiumStatus)
          .insert(PremiumStatusCompanion.insert(id: const Value(1)));
    }

    // Initialize player progress if not exists. Re-seeding the singleton
    // here (as we do for stats/coins/premium) means a post-logout
    // clearAllData() leaves a level-1 row, so ProgressionService's Drift
    // watch fires and its in-memory level resets instead of holding the
    // previous account's value until the next app restart.
    final existingProgress = await select(playerProgressTable).getSingleOrNull();
    if (existingProgress == null) {
      await into(playerProgressTable)
          .insert(PlayerProgressTableCompanion.insert(id: const Value(1)));
    }
  }

  /// Clear all data (for logout/reset). Wipes per-user tables AND the
  /// drift-cached views (leaderboards, tournaments) so an account
  /// switch on the same device doesn't show the previous user's
  /// join states, friend ranks, or any per-user-flagged rows.
  Future<void> clearAllData() async {
    await transaction(() async {
      await delete(gameSettings).go();
      await delete(statistics).go();
      await delete(achievements).go();
      await delete(coins).go();
      await delete(coinTransactions).go();
      await delete(premiumStatus).go();
      await delete(unlockedItems).go();
      await delete(battlePasses).go();
      await delete(dailyChallenges).go();
      await delete(weeklyQuests).go();
      // Lifetime XP/level + daily-bonus streak are per-user singletons —
      // if they survive an account switch the next user inherits the
      // previous account's level and login streak.
      await delete(playerProgressTable).go();
      await delete(dailyBonusState).go();
      // Paid power-up inventory is per-user too — clearing it prevents
      // the next account from inheriting the previous user's stock.
      await delete(powerUpInventoryState).go();
      await delete(replays).go();
      await delete(syncQueue).go();
      await delete(cacheStore).go();
      await delete(userProfile).go();
      await delete(purchaseHistory).go();
      // Drift-cached server views — these mix in per-user fields
      // (currentUserRank, isJoined, …) so they must be cleared too.
      await delete(leaderboardEntries).go();
      await delete(leaderboardMeta).go();
      await delete(tournamentsCache).go();
      await delete(tournamentLeaderboardCache).go();
      await delete(tournamentMeta).go();
      // Friend graph is per-user by definition — must not leak
      // across an account switch on the same device.
      await delete(friendsCache).go();
      await delete(friendRequestsCache).go();
      await delete(friendsMeta).go();
    });

    // Reinitialize defaults
    await initializeDefaults();
  }
}

/// Opens a connection to the SQLite database
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'snake_classic.db'));
    // busy_timeout: wait up to 5s for a lock instead of failing at once with
    // "database is locked" (Sentry FLUTTER-14 hit it creating the tables on
    // a fresh install).
    return NativeDatabase.createInBackground(
      file,
      setup: (db) => db.execute('PRAGMA busy_timeout = 5000;'),
    );
  });
}
