import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart' as d;
import 'package:get_it/get_it.dart';
import 'package:snake_classic/data/daos/tournament_dao.dart';
import 'package:snake_classic/data/database/app_database.dart';
import 'package:snake_classic/models/tournament.dart';
import 'package:snake_classic/services/api_service.dart';
import 'package:snake_classic/services/unified_user_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/utils/logger.dart';
import 'package:uuid/uuid.dart';

/// Outcome of [TournamentService.refreshUserStats].
enum StatsRefresh { fetched, noAccount, failed }

/// Server-authoritative leaderboard shape used by the tournament
/// detail screen.
class TournamentLeaderboardResult {
  final List<TournamentParticipant> entries;
  final int? userRank;

  /// False when the server could not be reached and [entries] came from
  /// the cache alone, so an empty list means "couldn't load", not "no
  /// participants".
  final bool fetched;

  const TournamentLeaderboardResult({
    required this.entries,
    required this.userRank,
    this.fetched = false,
  });
}

/// Drift-first tournament cache.
///
///   * `getXxx` reads return whatever the local cache currently holds
///     (fast, offline-safe).
///   * `refreshXxx` methods fetch the backend and write through to
///     Drift via atomic DAO replace operations.
///   * `join` and `submitScore` are **live** API calls — entry quotas
///     and final ranking are server-validated in real time; deferring
///     them would let the user join a tournament they don't qualify
///     for and discover the rejection only after they've played.
///   * Per-resource staleness is tracked in [TournamentMeta] so the
///     UI can render an "Updated X ago" chip per board / detail page.
class TournamentService {
  static TournamentService? _instance;

  TournamentService._internal();

  factory TournamentService() {
    _instance ??= TournamentService._internal();
    return _instance!;
  }

  final ApiService _api = ApiService();
  final Uuid _uuid = const Uuid();

  // Broadcast hook the cubits + dashboards listen to so they can
  // re-fetch their own state right after a join succeeds.
  final StreamController<String> _joinedController =
      StreamController<String>.broadcast();
  Stream<String> get onTournamentJoined => _joinedController.stream;

  TournamentDao get _dao => GetIt.I<AppDatabase>().tournamentDao;

  // -------------- Reads (cache-first) --------------

  Future<List<Tournament>> getActiveTournaments() async {
    final rows = await _dao.getActive();
    return rows.map(_rowToTournament).toList();
  }

  Future<List<Tournament>> getTournamentHistory({int limit = 10}) async {
    final rows = await _dao.getHistory();
    return rows.take(limit).map(_rowToTournament).toList();
  }

  Future<Tournament?> getTournament(String tournamentId) async {
    final row = await _dao.getTournament(tournamentId);
    if (row == null) return null;
    return _rowToTournament(row);
  }

  Future<TournamentLeaderboardResult> getTournamentLeaderboard(
    String tournamentId, {
    int limit = 50,
  }) async {
    final rows = await _dao.getLeaderboard(tournamentId);
    final meta =
        await _dao.getMeta(TournamentMetaKey.leaderboard(tournamentId));
    return TournamentLeaderboardResult(
      entries: rows.take(limit).map(_leaderboardRowToParticipant).toList(),
      userRank: meta?.currentUserRank,
    );
  }

  /// The player's tournament record for the My Stats tab, from the last
  /// successful [refreshUserStats] (cached on this phone per account, so
  /// it shows offline). Empty when it has never been fetched.
  ///
  /// Keys match what the tab reads: totalTournaments, completedTournaments,
  /// wins, topThreeFinishes, bestScore, totalAttempts, winRate,
  /// averageTopPercent (null with nothing completed).
  Future<Map<String, dynamic>> getUserTournamentStats() async {
    final key = _statsCacheKey();
    if (key == null) return const {};
    try {
      final raw = (await SharedPreferences.getInstance()).getString(key);
      if (raw == null) return const {};
      final decoded = jsonDecode(raw);
      return decoded is Map<String, dynamic> ? decoded : const {};
    } catch (_) {
      return const {};
    }
  }

  /// Fetch the record from GET /tournaments/me/stats and cache it.
  ///
  /// [StatsRefresh.noAccount] for an offline guest (no Firebase session, so
  /// no backend account and no record: the tab shows its empty state, not
  /// "couldn't load"). A signed-in player whose 7-day JWT lapsed gets it
  /// re-minted silently first. [StatsRefresh.failed] = offline / server
  /// error.
  ///
  /// Server-derived and read-only (final ranks only exist on the server),
  /// so a device cache is right here: nothing is written back.
  Future<StatsRefresh> refreshUserStats() async {
    if (!_api.isAuthenticated) {
      final users = UnifiedUserService();
      if (!users.hasFirebaseSession) return StatsRefresh.noAccount;
      if (!await users.ensureBackendSession()) return StatsRefresh.failed;
    }
    final key = _statsCacheKey();
    if (key == null) return StatsRefresh.failed;
    final body = await _safeFetch(() => _api.getMyTournamentStats());
    if (body == null) return StatsRefresh.failed;
    int count(String snake, String camel) =>
        ((body[snake] ?? body[camel]) as num?)?.toInt() ?? 0;
    final top = (body['average_top_percent'] ?? body['averageTopPercent']) as num?;
    final stats = <String, dynamic>{
      'totalTournaments': count('total_tournaments', 'totalTournaments'),
      'completedTournaments':
          count('completed_tournaments', 'completedTournaments'),
      'wins': count('wins', 'wins'),
      'topThreeFinishes': count('top_three_finishes', 'topThreeFinishes'),
      'bestScore': count('best_score', 'bestScore'),
      'totalAttempts': count('total_attempts', 'totalAttempts'),
      'winRate': count('win_rate', 'winRate'),
      'averageTopPercent': top?.toInt(),
    };
    try {
      await (await SharedPreferences.getInstance())
          .setString(key, jsonEncode(stats));
    } catch (e) {
      AppLogger.warning('TournamentService: caching my stats failed: $e');
    }
    return StatsRefresh.fetched;
  }

  /// Per account, so a sign-out / other sign-in never shows the previous
  /// player's record.
  String? _statsCacheKey() {
    final uid = _api.currentUserId;
    return uid == null ? null : 'tournament_my_stats_v1:$uid';
  }

  Future<bool> hasCachedData() async {
    final actives = await _dao.getActive();
    return actives.isNotEmpty;
  }

  Future<void> clearCache() => _dao.clear();

  Stream<List<Tournament>> watchActiveTournaments() => _dao
      .watchActive()
      .map((rows) => rows.map(_rowToTournament).toList());

  Stream<List<Tournament>> watchTournamentHistory() => _dao
      .watchHistory()
      .map((rows) => rows.map(_rowToTournament).toList());

  Stream<Tournament?> watchTournament(String tournamentId) => _dao
      .watchTournament(tournamentId)
      .map((row) => row == null ? null : _rowToTournament(row));

  Stream<List<TournamentParticipant>> watchTournamentLeaderboard(
    String tournamentId, {
    int limit = 50,
  }) =>
      _dao.watchLeaderboard(tournamentId).map(
            (rows) => rows
                .take(limit)
                .map(_leaderboardRowToParticipant)
                .toList(),
          );

  Future<DateTime?> getLastRefreshedAt(String metaKey) async {
    final meta = await _dao.getMeta(metaKey);
    return meta?.lastRefreshedAt;
  }

  // -------------- Refresh (write-through) --------------

  /// Pull /tournaments/active and overwrite the active-list cache. False
  /// when nothing was fetched (offline / server down), so the screen can
  /// say "couldn't load" instead of "no active tournaments".
  Future<bool> refreshActive() async {
    final body = await _safeFetch(() => _api.getActiveTournaments());
    if (body == null) return false;
    final raw = body['tournaments'];
    if (raw is! List) {
      AppLogger.warning(
        'TournamentService.refreshActive: missing tournaments list',
      );
      return false;
    }
    final companions = raw
        .whereType<Map<String, dynamic>>()
        .map(_companionFromWire)
        .whereType<TournamentsCacheCompanion>()
        .toList();
    await _dao.replaceActive(
      tournaments: companions,
      refreshedAt: DateTime.now(),
    );
    return true;
  }

  /// Pull /tournaments?status=completed and merge the rows into the
  /// cache as history entries. Doesn't wipe active-list rows.
  Future<bool> refreshHistory({int limit = 50}) async {
    final body = await _safeFetch(
      () => _api.getTournamentsList(status: 'completed'),
    );
    if (body == null) return false;
    final raw = body['tournaments'];
    if (raw is! List) {
      AppLogger.warning(
        'TournamentService.refreshHistory: missing tournaments list',
      );
      return false;
    }
    final companions = raw
        .whereType<Map<String, dynamic>>()
        .take(limit)
        .map(_companionFromWire)
        .whereType<TournamentsCacheCompanion>()
        .toList();
    await _dao.replaceHistory(
      tournaments: companions,
      refreshedAt: DateTime.now(),
    );
    return true;
  }

  /// Pull a single tournament's full detail (with user-specific stats)
  /// and upsert the row.
  Future<Tournament?> refreshTournament(String tournamentId) async =>
      (await fetchTournament(tournamentId)).tournament;

  /// [refreshTournament], also saying whether the server answered. A null
  /// tournament with `fetched: false` means "couldn't load" (offline), not
  /// "this tournament doesn't exist".
  Future<({Tournament? tournament, bool fetched})> fetchTournament(
    String tournamentId,
  ) async {
    final body = await _safeFetch(() => _api.getTournament(tournamentId));
    if (body == null) {
      return (tournament: await getTournament(tournamentId), fetched: false);
    }
    final companion = _companionFromWire(body);
    if (companion != null) {
      await _dao.upsertTournament(
        tournament: companion,
        refreshedAt: DateTime.now(),
      );
    }
    return (tournament: await getTournament(tournamentId), fetched: true);
  }

  /// Pull and replace the per-tournament leaderboard cache.
  Future<TournamentLeaderboardResult> refreshTournamentLeaderboard(
    String tournamentId, {
    int limit = 100,
  }) async {
    final body = await _safeFetch(
      () => _api.getTournamentLeaderboardRemote(tournamentId, limit: limit),
    );
    if (body == null) return getTournamentLeaderboard(tournamentId);

    final rawEntries = body['entries'];
    if (rawEntries is! List) {
      return getTournamentLeaderboard(tournamentId);
    }

    final companions = <TournamentLeaderboardCacheCompanion>[];
    for (final raw in rawEntries) {
      if (raw is! Map<String, dynamic>) continue;
      companions.add(TournamentLeaderboardCacheCompanion.insert(
        tournamentId: tournamentId,
        rank: raw['rank'] as int? ?? 0,
        userId: (raw['user_id'] ?? raw['userId'] ?? '').toString(),
        username: d.Value(raw['username'] as String?),
        displayName:
            d.Value((raw['display_name'] ?? raw['displayName']) as String?),
        photoUrl: d.Value((raw['photo_url'] ?? raw['photoUrl']) as String?),
        bestScore:
            d.Value((raw['best_score'] ?? raw['bestScore']) as int? ?? 0),
        gamesPlayed:
            d.Value((raw['games_played'] ?? raw['gamesPlayed']) as int? ?? 0),
        prizeClaimed: d.Value(
          (raw['prize_claimed'] ?? raw['prizeClaimed']) as bool? ?? false,
        ),
      ));
    }

    final currentUserRank =
        (body['current_user_rank'] ?? body['currentUserRank']) as int?;

    await _dao.replaceLeaderboard(
      tournamentId: tournamentId,
      entries: companions,
      currentUserRank: currentUserRank,
      refreshedAt: DateTime.now(),
    );

    final fresh = await getTournamentLeaderboard(tournamentId);
    return TournamentLeaderboardResult(
      entries: fresh.entries,
      userRank: fresh.userRank,
      fetched: true,
    );
  }

  // -------------- Live mutations --------------

  /// Join a tournament. Live call — server validates entry quota and
  /// status. On success, the returned tournament row (now with
  /// is_joined=true) is upserted into the cache so the UI flips the
  /// "join" button without waiting for a re-fetch.
  Future<bool> joinTournament(
    String tournamentId, {
    String? entryTier,
  }) async {
    if (!_api.isAuthenticated) return false;
    final body = await _safeFetch(() => _api.joinTournamentRemote(tournamentId));
    if (body == null) return false;
    final companion = _companionFromWire(body);
    if (companion != null) {
      await _dao.upsertTournament(
        tournament: companion,
        refreshedAt: DateTime.now(),
      );
    }
    _joinedController.add(tournamentId);
    return true;
  }

  /// Submit a tournament score. Live call — server reranks immediately.
  /// Generates an idempotency key client-side so retries de-dupe.
  Future<bool> submitScore(
    String tournamentId,
    int score,
    Map<String, dynamic> gameStats,
  ) async {
    if (!_api.isAuthenticated) return false;
    final body = await _safeFetch(
      () => _api.submitTournamentScoreRemote(
        tournamentId: tournamentId,
        score: score,
        gameDurationSeconds:
            (gameStats['gameDurationSeconds'] ?? gameStats['durationSeconds'])
                    as int? ??
                0,
        foodsEaten: gameStats['foodsEaten'] as int? ?? 0,
        idempotencyKey: _uuid.v4(),
      ),
    );
    if (body == null) return false;
    // Refresh the tournament + its leaderboard so the UI sees the
    // new rank immediately. Errors during refresh are swallowed —
    // the submission already landed.
    unawaited(refreshTournament(tournamentId));
    unawaited(refreshTournamentLeaderboard(tournamentId));
    return true;
  }

  // -------------- Internals --------------

  Future<Map<String, dynamic>?> _safeFetch(
    Future<Map<String, dynamic>?> Function() fetch,
  ) async {
    try {
      return await fetch();
    } catch (e) {
      AppLogger.error('TournamentService fetch errored', e);
      return null;
    }
  }

  /// Build a [TournamentsCacheCompanion] from a wire response payload.
  /// Stores the full payload in `data_json` so the existing
  /// [Tournament.fromJson] consumer keeps reading it untouched.
  /// Returns null for a payload with no usable id — persisting it would
  /// collapse every malformed row onto the same empty-string cache key.
  TournamentsCacheCompanion? _companionFromWire(Map<String, dynamic> raw) {
    final id = (raw['id'] ?? raw['tournament_id'] ?? '').toString();
    if (id.isEmpty) {
      AppLogger.warning('TournamentService: dropping cache row with no id');
      return null;
    }
    final status = (raw['status'] as String?) ?? 'upcoming';
    final endDateRaw = raw['end_date'] ?? raw['endDate'];
    final endDate = endDateRaw is String
        ? DateTime.tryParse(endDateRaw) ?? DateTime.now()
        : DateTime.now();
    return TournamentsCacheCompanion.insert(
      id: id,
      dataJson: jsonEncode(raw),
      status: status,
      endDate: endDate,
    );
  }

  Tournament _rowToTournament(TournamentsCacheData row) {
    try {
      return Tournament.fromJsonString(row.dataJson);
    } catch (e) {
      AppLogger.error(
        'TournamentService: failed to deserialise cached tournament ${row.id}',
        e,
      );
      // Minimal fallback so the UI doesn't crash on a corrupted row.
      return Tournament(
        id: row.id,
        name: 'Unknown tournament',
        description: '',
        type: TournamentType.daily,
        status: TournamentStatus.upcoming,
        gameMode: TournamentGameMode.classic,
        startDate: row.endDate,
        endDate: row.endDate,
      );
    }
  }

  TournamentParticipant _leaderboardRowToParticipant(
    TournamentLeaderboardCacheData row,
  ) {
    return TournamentParticipant(
      userId: row.userId,
      displayName: row.displayName ?? row.username ?? 'Player',
      photoUrl: row.photoUrl,
      highScore: row.bestScore,
      attempts: row.gamesPlayed,
      lastScoreDate: row.cachedAt,
      joinedDate: row.cachedAt,
    );
  }
}
