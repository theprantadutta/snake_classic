import 'dart:async';

import 'package:snake_classic/game/daily/daily_board.dart';
import 'package:snake_classic/services/api_service.dart';
import 'package:snake_classic/services/sync/sync_engine.dart';

/// One place on a shared daily board.
class DailyBoardEntry {
  const DailyBoardEntry({
    required this.rank,
    required this.userId,
    required this.score,
    this.name,
  });

  final int rank;
  final String userId;
  final int score;
  final String? name;
}

/// A day's ranking as the server last sent it.
class DailyBoardRanking {
  const DailyBoardRanking({
    required this.day,
    required this.entries,
    required this.players,
    this.myRank,
    this.myScore,
  });

  /// Null when the answer isn't one (offline, older server).
  static DailyBoardRanking? tryParse(String day, Map<String, dynamic>? json) {
    final list = json?['entries'];
    if (json == null || list is! List) return null;
    return DailyBoardRanking(
      day: day,
      players: (json['total_players'] as num?)?.toInt() ?? list.length,
      myRank: (json['current_user_rank'] as num?)?.toInt(),
      myScore: (json['current_user_score'] as num?)?.toInt(),
      entries: [
        for (final e in list.whereType<Map>())
          DailyBoardEntry(
            rank: (e['rank'] as num?)?.toInt() ?? 0,
            userId: '${e['user_id']}',
            score: (e['score'] as num?)?.toInt() ?? 0,
            // Like the other rankings: the username, which everybody has.
            name: (e['username'] ?? e['display_name']) as String?,
          ),
      ],
    );
  }

  final String day;
  final List<DailyBoardEntry> entries;
  final int players;
  final int? myRank;
  final int? myScore;
}

/// Reads the shared board's ranking. Runs are sent by the SyncEngine; this
/// only asks it to hurry before looking.
class DailyBoardService {
  DailyBoardService({
    Future<Map<String, dynamic>?> Function(String day)? fetch,
    Future<void> Function()? push,
    this.retryDelay = const Duration(milliseconds: 1500),
  }) : _fetch = fetch ?? ApiService().getDailyBoard,
       _push = push ?? SyncEngine().syncNow;

  final Future<Map<String, dynamic>?> Function(String day) _fetch;
  final Future<void> Function() _push;
  final Duration retryDelay;

  static const _pushLimit = Duration(seconds: 4);

  /// The last ranking of each day, so the screen opens with it.
  static final Map<String, DailyBoardRanking> _seen = {};
  static DailyBoardRanking? lastSeen(String day) => _seen[day];
  static void forget() => _seen.clear();

  /// The ranking of [day], or null when it couldn't be loaded. When this
  /// phone holds a better run than the server knows, asks up to [tries]
  /// times: a run that has just ended is still being written down.
  Future<DailyBoardRanking?> load(String day, {int tries = 1}) async {
    DailyBoardRanking? ranking;
    for (var i = 0; i < tries; i++) {
      if (i > 0) await Future<void>.delayed(retryDelay);
      try {
        if (DailyBoardBest.instance.scoreOn(day) > 0) {
          await _push().timeout(_pushLimit, onTimeout: () {});
        }
      } catch (_) {
        // The run stays queued; the ranking is still worth showing.
      }
      final answer = DailyBoardRanking.tryParse(day, await _fetch(day));
      if (answer == null) continue;
      _seen[day] = ranking = answer;
      if ((answer.myScore ?? 0) >= DailyBoardBest.instance.scoreOn(day)) break;
    }
    return ranking;
  }
}
