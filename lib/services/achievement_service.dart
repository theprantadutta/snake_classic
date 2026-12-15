import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:snake_classic/models/food.dart';
import 'package:snake_classic/models/power_up.dart';
import 'package:get_it/get_it.dart';
import 'package:snake_classic/data/database/app_database.dart' as db;
import 'package:snake_classic/models/achievement.dart';
import 'package:snake_classic/models/snake_coins.dart';
import 'package:snake_classic/presentation/bloc/coins/coins_cubit.dart';
import 'package:snake_classic/services/api_service.dart';
import 'package:snake_classic/services/connectivity_service.dart';
import 'package:snake_classic/services/offline_cache_service.dart';
import 'package:snake_classic/services/storage_service.dart';

class AchievementService extends ChangeNotifier {
  static final AchievementService _instance = AchievementService._internal();
  factory AchievementService() => _instance;
  AchievementService._internal();

  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();
  // ignore: unused_field
  final ConnectivityService _connectivityService = ConnectivityService();
  final OfflineCacheService _cacheService = OfflineCacheService();

  // Cache key
  static const String _achievementsKey = 'user_achievements';
  static const String _achievementsMetadataKey = 'achievements_metadata';

  /// Reserved key inside the saved progress JSON for persisting
  /// `_pendingUnlocks` across app restarts. Without this the list lives
  /// in memory only, so an unlock-then-crash flow loses the backend sync.
  static const String _pendingUnlocksJsonKey = '__pendingUnlocks';
  static const String _shownGameOverIdsJsonKey = '__shownGameOverIds';
  static const int _recentUnlocksMaxLength = 20;

  List<Achievement> _achievements = [];
  final List<Achievement> _recentUnlocks = [];
  final List<String> _pendingUnlocks = []; // Achievements unlocked offline
  /// Achievements unlocked during the most recent gameplay session.
  /// Reset by [resetLastGameUnlocks] at game start; populated by
  /// [_unlockAchievementLocal]. The game-over screen reads this to show
  /// celebration toasts only for the current game's unlocks.
  final List<Achievement> _lastGameUnlocks = [];

  /// Achievement IDs the user has already seen on a game-over "unlocked!"
  /// reveal. We persist this so an achievement is celebrated exactly once
  /// even if local state churns (e.g., the phantom-unlock reset path can
  /// flip isUnlocked back to false, the local evaluator re-fires on the
  /// next game, and without this set the same row would appear in the
  /// next game-over reveal). Once shown, the achievement is still listed
  /// in the Achievements screen and the badge persists — we just don't
  /// re-celebrate it.
  final Set<String> _shownGameOverIds = {};

  /// Drift watch on the `achievements` table. Keeps [_achievements] in
  /// lock-step with Drift writes — most importantly the first-sign-in
  /// snapshot apply, which lands cloud achievement progress AFTER this
  /// service's initialize() finishes. Without the watch, the in-memory
  /// list would stay at whatever local storage had at boot (typically
  /// the default catalog with zero progress) for the rest of the
  /// session — symptom: cloud unlocks don't appear until next launch.
  StreamSubscription<List<db.Achievement>>? _achievementsWatch;

  /// True while [_refreshFromDrift] is writing the projected progress
  /// back into [_achievements]. Suppresses re-entrant `_saveProgress`
  /// calls from the same flow that triggered the watch emit. Pure
  /// defensive — `_saveProgress` only fires from explicit unlock /
  /// claim / reset paths, not from the watch handler itself.
  bool _applyingDriftWatch = false;

  List<Achievement> get achievements => _achievements;
  List<Achievement> get recentUnlocks => _recentUnlocks;
  List<Achievement> get lastGameUnlocks => List.unmodifiable(_lastGameUnlocks);
  bool get hasPendingUnlocks => _pendingUnlocks.isNotEmpty;

  /// Clear the per-game unlock list. Call at game start so that
  /// `lastGameUnlocks` only reflects this game's unlocks.
  void resetLastGameUnlocks() {
    _lastGameUnlocks.clear();
  }

  int get totalAchievementPoints => _achievements
      .where((a) => a.isUnlocked)
      .fold(0, (total, a) => total + a.points);

  double get completionPercentage => _achievements.isEmpty
      ? 0.0
      : _achievements.where((a) => a.isUnlocked).length / _achievements.length;

  /// Completion as a whole percent (2 of 147 -> 1). The one rounding rule
  /// for every "N% COMPLETE" readout (Trophies and Statistics), so the two
  /// screens can never disagree.
  int get completionPercent => wholePercent(completionPercentage);

  /// A 0..1 fraction as a whole percent, rounded half up and clamped.
  static int wholePercent(double fraction) =>
      (fraction.clamp(0.0, 1.0) * 100).round();

  Future<void> initialize() async {
    _achievements = Achievement.getDefaultAchievements();
    // Ensure the Drift achievements catalog has a row for every default
    // slug before any unlock fires _saveProgress. Without this seed,
    // GameDao.loadAchievementsFromJson's Map branch silently skips
    // entries whose id isn't already in Drift, which means the
    // sync_outbox never sees the unlock, which means the backend
    // /sync/achievements endpoint is never called, which means the
    // dashboard's Achievements tab stays empty. Idempotent.
    try {
      await _storageService.seedAchievementCatalog(
        _achievements
            .map((a) => (
                  id: a.id,
                  title: a.title,
                  description: a.description,
                  category: a.type.name,
                  targetValue: a.targetValue,
                  coinReward: a.coinReward,
                  iconCodePoint: a.icon.codePoint,
                ))
            .toList(growable: false),
      );
    } catch (e) {
      if (kDebugMode) {
        print('Achievement catalog seed failed: $e');
      }
    }
    await _loadUserProgress();
    _wireDriftWatch();
    notifyListeners();
  }

  /// Subscribe to the `achievements` Drift table so any later write
  /// (snapshot apply, gameplay unlock, debug reset) reactively
  /// refreshes [_achievements] and notifies UI listeners. The watch
  /// emits immediately with the current rows, so this also doubles
  /// as a belt-and-braces re-hydration after [_loadFromLocalStorage].
  void _wireDriftWatch() {
    _achievementsWatch?.cancel();
    _achievementsWatch =
        _storageService.gameDao.watchAchievements().listen((_) {
      // We don't apply the Drift rows directly because the model has
      // a few client-only fields (gameModeFilter, difficultyFilter,
      // type-derived metadata) that the Drift schema doesn't carry.
      // Round-tripping through the same JSON path the storage service
      // already exposes keeps the projection logic in one place.
      unawaited(_refreshFromDrift());
    });
  }

  /// Re-load the projected progress from Drift via the storage
  /// service's JSON-list view and apply it to [_achievements].
  /// Bypasses the offline cache — the cache is only consulted on the
  /// initial load, the watch always reads fresh.
  Future<void> _refreshFromDrift() async {
    if (_applyingDriftWatch) return;
    _applyingDriftWatch = true;
    try {
      final localData = await _storageService.getAchievements();
      if (localData == null || localData.isEmpty) return;
      final decoded = jsonDecode(localData);
      Map<String, dynamic>? mapData;
      if (decoded is Map<String, dynamic>) {
        mapData = decoded;
      } else if (decoded is List) {
        mapData = <String, dynamic>{};
        for (final item in decoded) {
          if (item is Map && item['id'] != null) {
            mapData[item['id'].toString()] =
                Map<String, dynamic>.from(item);
          }
        }
      }
      if (mapData == null || mapData.isEmpty) return;
      _updateAchievementsFromData(mapData);
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('Achievement Drift-watch refresh failed: $e');
      }
    } finally {
      _applyingDriftWatch = false;
    }
  }

  @override
  void dispose() {
    _achievementsWatch?.cancel();
    _achievementsWatch = null;
    super.dispose();
  }

  Future<void> _loadUserProgress() async {
    try {
      // First load from local cache/storage
      await _loadFromLocalStorage();

      // Credit any unclaimed achievement coin rewards. This is local-only
      // work (Drift + CoinsCubit), so it must run for offline and guest
      // users too — not just authenticated/online sessions. Fire-and-forget
      // so it never blocks the load.
      _syncWithBackend().catchError((e) {
        if (kDebugMode) {
          print('Achievement reward claim failed: $e');
        }
      }); // No await!
    } catch (e) {
      if (kDebugMode) {
        print('Error loading achievement progress: $e');
      }
    }
  }

  Future<void> _loadFromLocalStorage() async {
    // Try to load from cache first
    Map<String, dynamic>? cached;
    try {
      cached = await _cacheService.getCachedFallback<Map<String, dynamic>>(
        _achievementsKey,
        (data) {
          if (data is Map<String, dynamic>) return data;
          if (data is Map) return Map<String, dynamic>.from(data);
          // Invalid format - throw to trigger fallback
          throw FormatException('Expected Map but got ${data.runtimeType}');
        },
      );
    } catch (e) {
      // Cache read failed (possibly wrong format), continue to fallback
      if (kDebugMode) {
        print('Achievement cache read failed, using fallback: $e');
      }
      cached = null;
    }

    if (cached != null) {
      _updateAchievementsFromData(cached);
    } else {
      // Fall back to storage service
      final localData = await _storageService.getAchievements();
      if (localData != null && localData.isNotEmpty) {
        final decoded = jsonDecode(localData);

        // Handle both Map format (new) and List format (legacy)
        if (decoded is Map<String, dynamic>) {
          _updateAchievementsFromData(decoded);
        } else if (decoded is Map) {
          _updateAchievementsFromData(Map<String, dynamic>.from(decoded));
        } else if (decoded is List) {
          // Legacy format: convert List to Map by achievement id
          final mapData = <String, dynamic>{};
          for (final item in decoded) {
            if (item is Map && item['id'] != null) {
              mapData[item['id'].toString()] = Map<String, dynamic>.from(item);
            }
          }
          if (mapData.isNotEmpty) {
            _updateAchievementsFromData(mapData);
          }
        }
        // Else: unknown format, skip loading (will use defaults)
      }
    }
  }

  /// Backend sync was removed in the offline-first refactor. The only
  /// post-load work left is crediting any locally-unlocked achievement
  /// whose coin reward hasn't been collected yet.
  Future<void> _syncWithBackend() async {
    try {
      await _claimUnclaimedRewards();
    } catch (e) {
      if (kDebugMode) {
        print('Error processing unclaimed achievement rewards: $e');
      }
    }
  }

  /// Credit the coin reward for every achievement that's unlocked but
  /// not yet claimed. Local-only: marks `rewardClaimed: true` and
  /// hands the coins to [CoinsCubit] so the existing transaction log
  /// + animations fire.
  Future<void> _claimUnclaimedRewards() async {
    bool anyChanged = false;
    final coinsCubit = GetIt.I.isRegistered<CoinsCubit>()
        ? GetIt.I<CoinsCubit>()
        : null;

    for (int i = 0; i < _achievements.length; i++) {
      final a = _achievements[i];
      if (!a.isUnlocked || a.rewardClaimed) continue;

      final reward = a.coinReward;
      if (reward > 0) {
        // Can't credit the coins yet (cubit not registered) — leave the
        // reward unclaimed so the next launch retries instead of silently
        // dropping it.
        if (coinsCubit == null) continue;
        try {
          await coinsCubit.earnCoins(
            CoinEarningSource.achievementUnlocked,
            customAmount: reward,
            itemName: a.title,
          );
        } catch (e) {
          if (kDebugMode) {
            print('Failed to credit reward for ${a.id}, will retry: $e');
          }
          continue; // keep rewardClaimed false so it retries next launch
        }
      }

      _achievements[i] = a.copyWith(rewardClaimed: true);
      anyChanged = true;
    }

    if (anyChanged) {
      await _saveProgress();
      notifyListeners();
    }
  }

  void _updateAchievementsFromData(Map<String, dynamic> data) {
    for (int i = 0; i < _achievements.length; i++) {
      final achievement = _achievements[i];
      final savedData = data[achievement.id] as Map<String, dynamic>?;

      if (savedData != null) {
        // Unlocks are monotonic: a load/refresh must NEVER downgrade an
        // achievement that's already unlocked in memory back to locked.
        // The Drift watch can fire in the window between an unlock and its
        // async persist and read a stale `isUnlocked:false`; clobbering the
        // in-memory unlock here is the "phantom-unlock reset" that made the
        // per-game evaluator re-fire — re-toasting "First Game" and
        // re-buffering its XP every single game. Preserve the unlock (and
        // never let progress / rewardClaimed run backwards) instead.
        final savedUnlocked = savedData['isUnlocked'] == true;
        final savedProgress = (savedData['currentProgress'] as int?) ?? 0;
        _achievements[i] = achievement.copyWith(
          isUnlocked: savedUnlocked || achievement.isUnlocked,
          currentProgress: savedProgress > achievement.currentProgress
              ? savedProgress
              : achievement.currentProgress,
          unlockedAt: savedData['unlockedAt'] != null
              ? DateTime.tryParse(savedData['unlockedAt'])
              : null,
          rewardClaimed:
              savedData['rewardClaimed'] == true || achievement.rewardClaimed,
          gameModeFilter: savedData['gameModeFilter'] as String?,
          difficultyFilter: savedData['difficultyFilter'] as String?,
        );
      }
    }

    // Restore pending offline unlocks so a crashed sync resumes on next launch.
    final pending = data[_pendingUnlocksJsonKey];
    if (pending is List) {
      _pendingUnlocks
        ..clear()
        ..addAll(pending.whereType<String>());
    }

    // Restore the "already celebrated on game-over" set so a fresh
    // re-unlock (e.g., after phantom-unlock reset) doesn't re-reveal.
    final shown = data[_shownGameOverIdsJsonKey];
    if (shown is List) {
      _shownGameOverIds
        ..clear()
        ..addAll(shown.whereType<String>());
    }
  }

  Future<void> _saveProgress() async {
    try {
      final progressData = <String, dynamic>{};

      for (final achievement in _achievements) {
        progressData[achievement.id] = {
          'isUnlocked': achievement.isUnlocked,
          'currentProgress': achievement.currentProgress,
          'unlockedAt': achievement.unlockedAt?.toIso8601String(),
          'rewardClaimed': achievement.rewardClaimed,
          // Persist server-sourced filters so the next launch can run
          // filter-aware local checks before the first sync lands.
          if (achievement.gameModeFilter != null)
            'gameModeFilter': achievement.gameModeFilter,
          if (achievement.difficultyFilter != null)
            'difficultyFilter': achievement.difficultyFilter,
        };
      }

      // Persist pending offline unlocks so they survive an app crash before
      // syncUnlockedAchievements() flushes to the backend.
      if (_pendingUnlocks.isNotEmpty) {
        progressData[_pendingUnlocksJsonKey] = List<String>.from(_pendingUnlocks);
      }

      // Persist the celebrated-once set so the game-over screen doesn't
      // repeat reveals across launches.
      if (_shownGameOverIds.isNotEmpty) {
        progressData[_shownGameOverIdsJsonKey] =
            List<String>.from(_shownGameOverIds);
      }

      // Save to cache
      await _cacheService.setCache<Map<String, dynamic>>(
        _achievementsKey,
        progressData,
        (data) => data,
        customTtl: const Duration(minutes: 1),
      );

      // Also save to local storage as backup
      await _storageService.saveAchievements(jsonEncode(progressData));
    } catch (e) {
      if (kDebugMode) {
        print('Error saving achievement progress: $e');
      }
    }
  }

  /// Unlock an achievement locally only (no API call).
  /// Call [syncUnlockedAchievements] after all checks to batch-sync to backend.
  ///
  /// Only `special` achievements queue for explicit backend sync. Score /
  /// games / survival unlocks are derived server-side from the score submit
  /// (see AchievementAutoEvaluator on the backend); the local check just
  /// drives immediate UI feedback. Posting them anyway would be redundant
  /// and re-opens the self-report exploit the server-side eval closes.
  void _unlockAchievementLocal(int index, Achievement achievement) {
    _achievements[index] = achievement.copyWith(
      isUnlocked: true,
      currentProgress: achievement.targetValue,
      unlockedAt: DateTime.now(),
    );

    if (achievement.type == AchievementType.special &&
        !_pendingUnlocks.contains(achievement.id)) {
      _pendingUnlocks.add(achievement.id);
    }
    // Only celebrate an achievement once on the game-over screen, even if
    // local isUnlocked has been reset since (phantom-unlock reset path
    // would otherwise cause every game to re-reveal the same row).
    if (!_shownGameOverIds.contains(achievement.id)) {
      _shownGameOverIds.add(achievement.id);
      _lastGameUnlocks.add(_achievements[index]);
    }
  }

  /// Trim `_recentUnlocks` so it never exceeds [_recentUnlocksMaxLength].
  /// Called after each check method adds new unlocks.
  void _trimRecentUnlocks() {
    while (_recentUnlocks.length > _recentUnlocksMaxLength) {
      _recentUnlocks.removeAt(0);
    }
  }

  /// Batch-sync all pending achievement unlocks to the backend in a single API call.
  ///
  /// Only special-category achievements are eligible to be pushed. Score /
  /// games / survival unlocks are evaluated authoritatively by the backend
  /// from the score submission (see AchievementAutoEvaluator). Any non-special
  /// IDs in [_pendingUnlocks] (e.g. stale state from before this constraint
  /// was added) are stripped here and not retried.
  Future<void> syncUnlockedAchievements() async {
    // Filter out any non-special IDs that may have been persisted before
    // the special-only invariant was enforced in [_unlockAchievementLocal].
    _pendingUnlocks.removeWhere((id) {
      final a = getAchievementById(id);
      return a == null || a.type != AchievementType.special;
    });

    if (_pendingUnlocks.isEmpty) return;

    // Offline-first: there's no backend to push to. Clear the queue
    // and persist so a crash doesn't resurrect already-handled unlocks
    // on next launch. The reward credit itself runs through
    // [_claimUnclaimedRewards] which is now coin-only.
    _pendingUnlocks.clear();
    await _saveProgress();
  }

  /// GameRunSummary.gameMode and GameStatistics.gameModeCount carry the
  /// DISPLAY name (GameMode overrides `name`: 'Classic', 'Zen Mode',
  /// 'Speed Challenge', ...), while catalog gameModeFilter values are the
  /// camelCase enum identifiers ('classic', 'zen', 'speedChallenge', ...).
  /// Canonicalize display names to filter identifiers before comparing —
  /// without this, every mode-filtered row silently never matched.
  /// Unknown keys (e.g. 'multiplayer') pass through unchanged.
  static const Map<String, String> _displayModeToFilter = {
    'classic': 'classic',
    'zen mode': 'zen',
    'speed challenge': 'speedChallenge',
    'multi-food': 'multiFood',
    'survival': 'survival',
    'time attack': 'timeAttack',
    'power-up madness': 'powerUpMadness',
    'perfect game': 'perfectGame',
  };

  static String _canonicalGameMode(String gameMode) =>
      _displayModeToFilter[gameMode.toLowerCase()] ?? gameMode;

  /// Returns true when the achievement's mode/difficulty filters (if any)
  /// match the current game's mode + difficulty. Mirrors the SQL guards in
  /// AchievementAutoEvaluator: `(filter IS NULL OR filter = current)`.
  bool _filterMatches(Achievement a, String gameMode, String difficulty) {
    final mode = a.gameModeFilter;
    if (mode != null &&
        mode.toLowerCase() != _canonicalGameMode(gameMode).toLowerCase()) {
      return false;
    }
    final diff = a.difficultyFilter;
    if (diff != null && diff.toLowerCase() != difficulty.toLowerCase()) {
      return false;
    }
    return true;
  }

  /// Per-game Score evaluator. Honors the gameMode/difficulty filter so a
  /// 1000-point Zen run doesn't phantom-unlock `classic_1000`. Server-side
  /// AchievementAutoEvaluator applies the same gate.
  List<Achievement> checkScoreAchievements(
    int score, {
    required String gameMode,
    required String difficulty,
  }) {
    final newUnlocks = <Achievement>[];

    for (int i = 0; i < _achievements.length; i++) {
      final achievement = _achievements[i];

      if (achievement.type == AchievementType.score &&
          !achievement.isUnlocked &&
          _filterMatches(achievement, gameMode, difficulty)) {
        if (score >= achievement.targetValue) {
          _unlockAchievementLocal(i, achievement);
          newUnlocks.add(_achievements[i]);
        } else if (score > achievement.currentProgress) {
          _achievements[i] =
              achievement.copyWith(currentProgress: score);
        }
      }
    }

    if (newUnlocks.isNotEmpty) {
      _recentUnlocks.addAll(newUnlocks);
      _trimRecentUnlocks();
      _saveProgress();
      notifyListeners();
    }

    return newUnlocks;
  }

  /// Per-run Survival/Time evaluator. Same filter pattern as Score.
  List<Achievement> checkSurvivalAchievements(
    int survivalTime, {
    required String gameMode,
    required String difficulty,
  }) {
    final newUnlocks = <Achievement>[];

    for (int i = 0; i < _achievements.length; i++) {
      final achievement = _achievements[i];

      if (achievement.type == AchievementType.survival &&
          !achievement.isUnlocked &&
          _filterMatches(achievement, gameMode, difficulty)) {
        if (survivalTime >= achievement.targetValue) {
          _unlockAchievementLocal(i, achievement);
          newUnlocks.add(_achievements[i]);
        } else if (survivalTime > achievement.currentProgress) {
          _achievements[i] = achievement.copyWith(
            currentProgress: survivalTime,
          );
        }
      }
    }

    if (newUnlocks.isNotEmpty) {
      _recentUnlocks.addAll(newUnlocks);
      _trimRecentUnlocks();
      _saveProgress();
      notifyListeners();
    }

    return newUnlocks;
  }

  /// Games-played evaluator. Unfiltered rows unlock from the lifetime
  /// total; mode-filtered rows (classic_initiate, zen_initiate, …) unlock
  /// from [gameModeCount] — the per-mode counters GameStatistics now
  /// tracks. Previously the filtered rows were skipped entirely (the
  /// client had no per-mode counts and the backend fetch that was meant
  /// to supply them was removed in the offline refactor), which made all
  /// seven per-mode games achievements permanently unreachable.
  List<Achievement> checkGamePlayedAchievements(
    int totalGames, {
    Map<String, int> gameModeCount = const {},
  }) {
    final newUnlocks = <Achievement>[];

    // gameModeCount is keyed by GameMode display names ('Zen Mode', ...)
    // while gameModeFilter holds camelCase identifiers ('zen', ...).
    // Canonicalize the stat keys and sum counts that collapse to the same
    // identifier, then compare case-insensitively (filters may arrive
    // lowercased from a server catalog overlay).
    final modeCountLower = <String, int>{};
    for (final e in gameModeCount.entries) {
      final key = _canonicalGameMode(e.key).toLowerCase();
      modeCountLower[key] = (modeCountLower[key] ?? 0) + e.value;
    }

    for (int i = 0; i < _achievements.length; i++) {
      final achievement = _achievements[i];

      if (achievement.type != AchievementType.games ||
          achievement.isUnlocked ||
          achievement.difficultyFilter != null) {
        continue;
      }

      final modeFilter = achievement.gameModeFilter;
      final count = modeFilter == null
          ? totalGames
          : (modeCountLower[modeFilter.toLowerCase()] ?? 0);

      if (count >= achievement.targetValue) {
        _unlockAchievementLocal(i, achievement);
        newUnlocks.add(_achievements[i]);
      } else if (count > achievement.currentProgress) {
        _achievements[i] = achievement.copyWith(currentProgress: count);
      }
    }

    if (newUnlocks.isNotEmpty) {
      _recentUnlocks.addAll(newUnlocks);
      _trimRecentUnlocks();
      _saveProgress();
      notifyListeners();
    }

    return newUnlocks;
  }

  /// General-category evaluator — player level, lifetime playtime, and
  /// mode exploration. These rows previously had NO evaluator at all
  /// (the backend fetch that once drove them is dead code), so all of
  /// them were unreachable.
  ///
  /// Called from `GameCubit._postGameSync` after the statistics update,
  /// with [playerLevel] from ProgressionService, [totalPlayTimeSeconds]
  /// from GameStatistics.totalGameTime, and [distinctModesPlayed] from
  /// GameStatistics.gameModeCount.
  List<Achievement> checkGeneralAchievements({
    required int playerLevel,
    required int totalPlayTimeSeconds,
    required int distinctModesPlayed,
  }) {
    final newUnlocks = <Achievement>[];

    for (int i = 0; i < _achievements.length; i++) {
      final achievement = _achievements[i];
      if (achievement.type != AchievementType.general ||
          achievement.isUnlocked) {
        continue;
      }

      final int value;
      switch (achievement.id) {
        // Lifetime player level (targetValue = level)
        case 'level_5':
        case 'level_10':
        case 'level_25':
        case 'level_50':
        case 'level_100':
          value = playerLevel;
          break;

        // Lifetime playtime (targetValue = seconds)
        case 'quick_player':
        case 'engaged_player':
        case 'hardcore_player':
        case 'snake_obsessed':
        case 'touch_grass':
          value = totalPlayTimeSeconds;
          break;

        // Mode exploration (targetValue = distinct modes)
        case 'mode_explorer':
        case 'all_mode_player':
          value = distinctModesPlayed;
          break;

        default:
          continue;
      }

      if (value >= achievement.targetValue) {
        _unlockAchievementLocal(i, achievement);
        newUnlocks.add(_achievements[i]);
      } else if (value > achievement.currentProgress) {
        _achievements[i] = achievement.copyWith(currentProgress: value);
      }
    }

    if (newUnlocks.isNotEmpty) {
      _recentUnlocks.addAll(newUnlocks);
      _trimRecentUnlocks();
      _saveProgress();
      notifyListeners();
    }

    return newUnlocks;
  }

  /// Ids of the December 2026 rows evaluated by [checkExtraAchievements].
  static const Set<String> extraAchievementIds = {
    'versus_first_win', 'versus_wins_10', 'versus_wins_50',
    'versus_house_5', 'versus_beat_expert', 'versus_human_win',
    'versus_blowout',
    'close_call', 'close_call_25', 'close_call_100', 'double_escape',
    'theme_collector_3', 'theme_collector_6', 'dressed_up', 'seasonal_style',
    'season_tier_10', 'season_tier_30', 'quest_sweep',
    'christmas_run', 'new_year_run',
  };

  /// Replace the in-memory catalog (tests only).
  @visibleForTesting
  void debugSetAchievements(List<Achievement> achievements) {
    _achievements = List<Achievement>.from(achievements);
    _lastGameUnlocks.clear();
    _shownGameOverIds.clear();
  }

  /// Points a Versus win must lead by for `versus_blowout`.
  static const int versusBlowoutMargin = 50;

  /// The December 2026 achievements: Versus, close calls (late-turn
  /// saves), collection, Season / weekly quests and holidays.
  ///
  /// Two callers, each passing only what it knows (null = not observed,
  /// the row is left alone):
  ///   * solo game end ([GameEndPipeline.runPostGame]): close calls,
  ///     collection, Season tier, weekly quests, holidays;
  ///   * Versus match end ([GameEndPipeline.recordVersusAchievements]):
  ///     the Versus rows.
  ///
  /// Counters (Versus wins, lifetime saves) live in the rows' own
  /// `currentProgress`, which syncs with MAX, so no new statistics field
  /// or backend column is needed. Returns the rows this call unlocked.
  List<Achievement> checkExtraAchievements({
    int? lateTurnSavesThisGame,
    bool? versusWon,
    String? versusBotSkill,
    bool? versusAgainstHuman,
    int? versusWinMargin,
    int? premiumThemesUnlocked,
    bool? wearingSkinAndTrail,
    bool? wearingLimitedTheme,
    int? seasonTier,
    bool? weeklyQuestsAllCompleted,
    DateTime? gameEndTime,
  }) {
    final newUnlocks = <Achievement>[];
    var changed = false;

    void apply(String id, int Function(Achievement a) nextProgress) {
      final i = _achievements.indexWhere((a) => a.id == id);
      if (i < 0) return;
      final a = _achievements[i];
      if (a.isUnlocked) return;
      final next = nextProgress(a);
      if (next >= a.targetValue) {
        _unlockAchievementLocal(i, a);
        newUnlocks.add(_achievements[i]);
        changed = true;
      } else if (next > a.currentProgress) {
        _achievements[i] = a.copyWith(currentProgress: next);
        changed = true;
      }
    }

    // Monotonic value (MAX with what is stored).
    void reach(String id, int value) => apply(id, (_) => value);
    // Lifetime counter kept in the row's progress.
    void add(String id, int delta) =>
        apply(id, (a) => a.currentProgress + delta);

    // ---- Versus ----
    if (versusWon == true) {
      for (final id in const ['versus_first_win', 'versus_wins_10',
          'versus_wins_50']) {
        add(id, 1);
      }
      if (versusAgainstHuman == true) reach('versus_human_win', 1);
      if (versusAgainstHuman != true && versusBotSkill != null) {
        add('versus_house_5', 1);
        if (versusBotSkill == 'expert') reach('versus_beat_expert', 1);
      }
      if (versusWinMargin != null && versusWinMargin >= versusBlowoutMargin) {
        reach('versus_blowout', 1);
      }
    }

    // ---- Close calls ----
    final saves = lateTurnSavesThisGame ?? 0;
    if (saves > 0) {
      for (final id in const ['close_call', 'close_call_25', 'close_call_100']) {
        add(id, saves);
      }
      reach('double_escape', saves);
    }

    // ---- Collection and style ----
    if (premiumThemesUnlocked != null) {
      reach('theme_collector_3', premiumThemesUnlocked);
      reach('theme_collector_6', premiumThemesUnlocked);
    }
    if (wearingSkinAndTrail == true) reach('dressed_up', 1);
    if (wearingLimitedTheme == true) reach('seasonal_style', 1);

    // ---- Season and weekly quests ----
    if (seasonTier != null) {
      reach('season_tier_10', seasonTier);
      reach('season_tier_30', seasonTier);
    }
    if (weeklyQuestsAllCompleted == true) reach('quest_sweep', 1);

    // ---- Holidays ----
    if (gameEndTime != null) {
      if (gameEndTime.month == 12 && gameEndTime.day == 25) {
        reach('christmas_run', 1);
      }
      if (gameEndTime.month == 1 && gameEndTime.day == 1) {
        reach('new_year_run', 1);
      }
    }

    if (newUnlocks.isNotEmpty) {
      _recentUnlocks.addAll(newUnlocks);
      _trimRecentUnlocks();
    }
    if (changed) {
      _saveProgress();
      notifyListeners();
    }
    return newUnlocks;
  }

  /// Per-game achievement checks — peak metrics observable at game-end
  /// but not derivable from the score submission alone. Called from
  /// `GameCubit._trackGameEndLocal` immediately after the game ends so
  /// the toast can fire at the same time as the game-over screen.
  List<Achievement> checkSpecialAchievements({
    int? level,
    bool? hitWall,
    bool? hitSelf,
    Set<String>? foodTypesEaten,
    int? noWallGames,
    int? maxCombo,
    int? snakeLength,
    int? foodsEatenThisGame,
    DateTime? gameEndTime,
  }) {
    final newUnlocks = <Achievement>[];
    final hourOfDay = gameEndTime?.hour;

    for (int i = 0; i < _achievements.length; i++) {
      final achievement = _achievements[i];

      if (achievement.type == AchievementType.special &&
          !achievement.isUnlocked) {
        bool shouldUnlock = false;
        int newProgress = achievement.currentProgress;

        switch (achievement.id) {
          // -------- existing 4 --------
          case 'speedster':
            if (level != null && level >= achievement.targetValue) {
              shouldUnlock = true;
              newProgress = achievement.targetValue;
            } else if (level != null) {
              newProgress = level;
            }
            break;

          case 'no_walls':
            if (noWallGames != null && noWallGames >= achievement.targetValue) {
              shouldUnlock = true;
              newProgress = achievement.targetValue;
            } else if (noWallGames != null) {
              newProgress = noWallGames;
            }
            break;

          case 'perfectionist':
            if (hitSelf == false && hitWall != true) {
              shouldUnlock = true;
              newProgress = 1;
            }
            break;

          case 'all_food_types':
            // "Eat all 3 types": the three original foods. Golden apples
            // and diet berries (Dec 2026) must not make it easier.
            if (foodTypesEaten != null &&
                FoodType.classicTypes
                    .every((t) => foodTypesEaten.contains(t.name))) {
              shouldUnlock = true;
              newProgress = 1;
            }
            break;

          // -------- foods eaten this game --------
          case 'first_bite_snack':
          case 'hungry_snake':
          case 'famished':
          case 'ravenous':
          case 'insatiable':
          case 'black_hole_stomach':
            if (foodsEatenThisGame != null &&
                foodsEatenThisGame >= achievement.targetValue) {
              shouldUnlock = true;
              newProgress = achievement.targetValue;
            } else if (foodsEatenThisGame != null &&
                foodsEatenThisGame > achievement.currentProgress) {
              newProgress = foodsEatenThisGame;
            }
            break;

          // -------- combo (max combo this game) --------
          case 'combo_starter':
          case 'combo_master':
          case 'combo_pro':
          case 'combo_god':
          case 'combo_legend':
          case 'combo_singularity':
            if (maxCombo != null && maxCombo >= achievement.targetValue) {
              shouldUnlock = true;
              newProgress = achievement.targetValue;
            } else if (maxCombo != null && maxCombo > achievement.currentProgress) {
              newProgress = maxCombo;
            }
            break;

          // -------- snake length (final length this game) --------
          case 'growing_snake':
          case 'big_snake':
          case 'huge_snake':
          case 'massive_snake':
          case 'anaconda':
          case 'world_serpent':
            if (snakeLength != null && snakeLength >= achievement.targetValue) {
              shouldUnlock = true;
              newProgress = achievement.targetValue;
            } else if (snakeLength != null && snakeLength > achievement.currentProgress) {
              newProgress = snakeLength;
            }
            break;

          // -------- in-game level (peak level this game) --------
          // velocity=15, mach_speed=20, cosmic_snake=25, lightspeed=30
          case 'velocity':
          case 'mach_speed':
          case 'cosmic_snake':
          case 'lightspeed':
            if (level != null && level >= achievement.targetValue) {
              shouldUnlock = true;
              newProgress = achievement.targetValue;
            } else if (level != null && level > achievement.currentProgress) {
              newProgress = level;
            }
            break;

          // -------- time of day --------
          case 'night_owl':
            if (hourOfDay != null && hourOfDay >= 0 && hourOfDay < 5) {
              shouldUnlock = true;
              newProgress = 1;
            }
            break;

          case 'early_bird':
            if (hourOfDay != null && hourOfDay >= 5 && hourOfDay < 8) {
              shouldUnlock = true;
              newProgress = 1;
            }
            break;

          case 'lunchtime_legend':
            if (hourOfDay != null && hourOfDay >= 12 && hourOfDay < 14) {
              shouldUnlock = true;
              newProgress = 1;
            }
            break;
        }

        if (shouldUnlock) {
          _unlockAchievementLocal(i, achievement);
          newUnlocks.add(_achievements[i]);
        } else if (newProgress != achievement.currentProgress) {
          _achievements[i] = achievement.copyWith(currentProgress: newProgress);
        }
      }
    }

    if (newUnlocks.isNotEmpty) {
      _recentUnlocks.addAll(newUnlocks);
      _trimRecentUnlocks();
      _saveProgress();
      notifyListeners();
    }

    return newUnlocks;
  }

  /// Lifetime-stat achievement checks — fed by the post-update
  /// `GameStatistics`. Called from `GameCubit._postGameSync` after
  /// `recordGameResult` so the values reflect the just-finished game.
  ///
  /// Covers categories R/S/T/U/W of the catalog plus weekend tracking:
  ///   * Power-ups: total + per-type + variety (first_power_up..power_master,
  ///     variety_pack, speed_demon, immortal_streak)
  ///   * Food variety: special_diet, bonus_hunter
  ///   * Perfection: untouchable_5/20/50
  ///   * Streaks: hot_streak/on_fire/unstoppable (win streak),
  ///     daily_three/week_warrior (consecutive-day streak)
  ///   * Weekend warrior
  List<Achievement> checkLifetimeAchievements({
    required int totalPowerUps,
    required Map<String, int> powerUpTypeCount,
    required Map<String, int> foodTypeCount,
    required int perfectGames,
    required int currentWinStreak,
    required Map<String, int> dailyPlayTime,
    required int totalFoodConsumed,
    required int totalScore,
    required int gamesSurvived30s,
  }) {
    final newUnlocks = <Achievement>[];

    // Variety Pack is "each of the 4": only the four original power-ups
    // count, so Magnet and Rewind (Dec 2026) don't make it easier.
    final classicPowerUpNames =
        PowerUpType.classicTypes.map((t) => t.name).toSet();
    final distinctPowerUpTypes = powerUpTypeCount.keys
        .where((k) =>
            classicPowerUpNames.contains(k) && (powerUpTypeCount[k] ?? 0) > 0)
        .length;
    // powerUpTypeCount is keyed by PowerUpType DISPLAY names ('Speed
    // Boost', 'Invincibility', ...) — the old camelCase lookups
    // ('speedBoost'/'invincibility') always read 0.
    final speedBoostCount = powerUpTypeCount['Speed Boost'] ?? 0;
    final invincibilityCount = powerUpTypeCount['Invincibility'] ?? 0;
    final scoreMultiplierCount = powerUpTypeCount['Score Multiplier'] ?? 0;
    final slowMotionCount = powerUpTypeCount['Slow Motion'] ?? 0;
    final totalSpecialFoods = foodTypeCount['special'] ?? 0;
    final totalBonusFoods = foodTypeCount['bonus'] ?? 0;
    final consecutiveDays = _consecutiveDayStreak(dailyPlayTime);
    final weekendDaysPlayed = _weekendDaysPlayed(dailyPlayTime);

    for (int i = 0; i < _achievements.length; i++) {
      final achievement = _achievements[i];
      if (achievement.isUnlocked) continue;

      bool shouldUnlock = false;
      int newProgress = achievement.currentProgress;

      switch (achievement.id) {
        // Lifetime power-up totals
        case 'first_power_up':
        case 'power_player':
        case 'power_hungry':
        case 'power_addict':
        case 'power_master':
        case 'power_overwhelming':
          if (totalPowerUps >= achievement.targetValue) {
            shouldUnlock = true;
            newProgress = achievement.targetValue;
          } else if (totalPowerUps > achievement.currentProgress) {
            newProgress = totalPowerUps;
          }
          break;

        case 'variety_pack':
          if (distinctPowerUpTypes >= achievement.targetValue) {
            shouldUnlock = true;
            newProgress = achievement.targetValue;
          } else if (distinctPowerUpTypes > achievement.currentProgress) {
            newProgress = distinctPowerUpTypes;
          }
          break;

        case 'speed_demon':
          if (speedBoostCount >= achievement.targetValue) {
            shouldUnlock = true;
            newProgress = achievement.targetValue;
          } else if (speedBoostCount > achievement.currentProgress) {
            newProgress = speedBoostCount;
          }
          break;

        case 'immortal_streak':
          if (invincibilityCount >= achievement.targetValue) {
            shouldUnlock = true;
            newProgress = achievement.targetValue;
          } else if (invincibilityCount > achievement.currentProgress) {
            newProgress = invincibilityCount;
          }
          break;

        case 'greed_is_good':
          if (scoreMultiplierCount >= achievement.targetValue) {
            shouldUnlock = true;
            newProgress = achievement.targetValue;
          } else if (scoreMultiplierCount > achievement.currentProgress) {
            newProgress = scoreMultiplierCount;
          }
          break;

        case 'time_bender':
          if (slowMotionCount >= achievement.targetValue) {
            shouldUnlock = true;
            newProgress = achievement.targetValue;
          } else if (slowMotionCount > achievement.currentProgress) {
            newProgress = slowMotionCount;
          }
          break;

        // Lifetime foods eaten (total across all games)
        case 'foodie_apprentice':
        case 'foodie_pro':
        case 'foodie_master':
        case 'foodie_god':
        case 'gastronome':
          if (totalFoodConsumed >= achievement.targetValue) {
            shouldUnlock = true;
            newProgress = achievement.targetValue;
          } else if (totalFoodConsumed > achievement.currentProgress) {
            newProgress = totalFoodConsumed;
          }
          break;

        // Lifetime total score (these rows are AchievementType.general so
        // the single-game score evaluator skips them)
        case 'point_collector':
        case 'point_hoarder':
        case 'half_million_club':
        case 'point_millionaire':
        case 'decamillionaire':
        case 'living_legend':
          if (totalScore >= achievement.targetValue) {
            shouldUnlock = true;
            newProgress = achievement.targetValue;
          } else if (totalScore > achievement.currentProgress) {
            newProgress = totalScore;
          }
          break;

        // Lifetime count of games survived 30s+
        case 'steady_snake':
        case 'marathon_month':
          if (gamesSurvived30s >= achievement.targetValue) {
            shouldUnlock = true;
            newProgress = achievement.targetValue;
          } else if (gamesSurvived30s > achievement.currentProgress) {
            newProgress = gamesSurvived30s;
          }
          break;

        // Food type variety lifetime
        case 'special_diet':
          if (totalSpecialFoods >= achievement.targetValue) {
            shouldUnlock = true;
            newProgress = achievement.targetValue;
          } else if (totalSpecialFoods > achievement.currentProgress) {
            newProgress = totalSpecialFoods;
          }
          break;

        case 'bonus_hunter':
          if (totalBonusFoods >= achievement.targetValue) {
            shouldUnlock = true;
            newProgress = achievement.targetValue;
          } else if (totalBonusFoods > achievement.currentProgress) {
            newProgress = totalBonusFoods;
          }
          break;

        // Perfection lifetime
        case 'untouchable_5':
        case 'untouchable_20':
        case 'untouchable_50':
        case 'immaculate':
          if (perfectGames >= achievement.targetValue) {
            shouldUnlock = true;
            newProgress = achievement.targetValue;
          } else if (perfectGames > achievement.currentProgress) {
            newProgress = perfectGames;
          }
          break;

        // Game streaks
        case 'hot_streak':
        case 'on_fire':
        case 'unstoppable':
        case 'perpetual_motion':
          if (currentWinStreak >= achievement.targetValue) {
            shouldUnlock = true;
            newProgress = achievement.targetValue;
          } else if (currentWinStreak > achievement.currentProgress) {
            newProgress = currentWinStreak;
          }
          break;

        // Daily streaks
        case 'daily_three':
        case 'week_warrior':
        case 'fortnight_faithful':
          if (consecutiveDays >= achievement.targetValue) {
            shouldUnlock = true;
            newProgress = achievement.targetValue;
          } else if (consecutiveDays > achievement.currentProgress) {
            newProgress = consecutiveDays;
          }
          break;

        // Weekend warrior — counts weekend days played (each day = at
        // least one game), close enough to "weekend games" for the spirit
        // of the achievement without a dedicated counter.
        case 'weekend_warrior':
          if (weekendDaysPlayed >= achievement.targetValue) {
            shouldUnlock = true;
            newProgress = achievement.targetValue;
          } else if (weekendDaysPlayed > achievement.currentProgress) {
            newProgress = weekendDaysPlayed;
          }
          break;
      }

      if (shouldUnlock) {
        _unlockAchievementLocal(i, achievement);
        newUnlocks.add(_achievements[i]);
      } else if (newProgress != achievement.currentProgress) {
        _achievements[i] = achievement.copyWith(currentProgress: newProgress);
      }
    }

    if (newUnlocks.isNotEmpty) {
      _recentUnlocks.addAll(newUnlocks);
      _trimRecentUnlocks();
      _saveProgress();
      notifyListeners();
    }

    return newUnlocks;
  }

  /// Compute the length of the consecutive-day streak ending today
  /// (inclusive). 0 if today wasn't played.
  int _consecutiveDayStreak(Map<String, int> dailyPlayTime) {
    if (dailyPlayTime.isEmpty) return 0;
    final today = DateTime.now();
    int streak = 0;
    for (int back = 0; back < 366; back++) {
      final d = today.subtract(Duration(days: back));
      final key = '${d.year}-${d.month}-${d.day}';
      if (dailyPlayTime.containsKey(key) && (dailyPlayTime[key] ?? 0) > 0) {
        streak++;
      } else {
        break;
      }
    }
    return streak;
  }

  /// Count distinct Saturdays + Sundays present in [dailyPlayTime].
  int _weekendDaysPlayed(Map<String, int> dailyPlayTime) {
    int count = 0;
    for (final entry in dailyPlayTime.entries) {
      if ((entry.value) <= 0) continue;
      final parts = entry.key.split('-');
      if (parts.length != 3) continue;
      final y = int.tryParse(parts[0]);
      final m = int.tryParse(parts[1]);
      final d = int.tryParse(parts[2]);
      if (y == null || m == null || d == null) continue;
      final wd = DateTime(y, m, d).weekday;
      if (wd == DateTime.saturday || wd == DateTime.sunday) count++;
    }
    return count;
  }

  /// Force sync with backend (when coming online)
  Future<void> syncWithBackend() async {
    if (_connectivityService.isOnline && _apiService.isAuthenticated) {
      await _syncWithBackend();
      notifyListeners();
    }
  }

  void clearRecentUnlocks() {
    _recentUnlocks.clear();
    notifyListeners();
  }

  Achievement? getAchievementById(String id) {
    try {
      return _achievements.firstWhere((a) => a.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Achievement> getAchievementsByType(AchievementType type) {
    return _achievements.where((a) => a.type == type).toList();
  }

  List<Achievement> getAchievementsByRarity(AchievementRarity rarity) {
    return _achievements.where((a) => a.rarity == rarity).toList();
  }

  List<Achievement> getUnlockedAchievements() {
    return _achievements.where((a) => a.isUnlocked).toList();
  }

  List<Achievement> getLockedAchievements() {
    return _achievements.where((a) => !a.isUnlocked).toList();
  }

  /// Clear cache (for debugging/testing)
  Future<void> clearCache() async {
    await _cacheService.invalidateCache(_achievementsKey);
    await _cacheService.invalidateCache(_achievementsMetadataKey);
  }
}
