import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/game/assist/adaptive_assist.dart';
import 'package:snake_classic/game/maze/maze_levels.dart';
import 'package:snake_classic/game/perks/perk_draft.dart';
import 'package:snake_classic/game/session/pause_shift.dart';
import 'package:snake_classic/models/food.dart';
import 'package:snake_classic/models/game_state.dart' as model;
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/models/power_up.dart';
import 'package:snake_classic/models/premium_power_up.dart';
import 'package:snake_classic/models/snake.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/utils/direction.dart';
import 'package:snake_classic/utils/logger.dart';

/// A paused run, frozen so it survives Android closing the app: the board
/// plus every per-run counter the end of the run is built from.
///
/// Written by `GameCubit.saveRunOnAppBackground`, read back by
/// `GameCubit.continueSavedRun`. Never holds a tournament run.
class SavedRun {
  const SavedRun({
    required this.state,
    required this.pausedAt,
    required this.run,
    this.perkChoices = const [],
  });

  /// The board. Its clocks count from [pausedAt].
  final model.GameState state;
  final DateTime pausedAt;
  final SavedRunCounters run;

  /// The perk draft that was open, if any.
  final List<Perk> perkChoices;

  static const int version = 1;

  /// The run as it should look at [now]: every clock moved so that no game
  /// time has passed since the save, however long the app was closed (also
  /// when the phone's own clock was changed meanwhile).
  SavedRun rebasedTo(DateTime now) {
    final away = now.difference(pausedAt);
    return SavedRun(
      state: stampPausedAt(shiftAfterPause(state, away), now),
      pausedAt: now,
      run: run,
      perkChoices: perkChoices,
    );
  }

  String encode() {
    final s = state;
    return jsonEncode({
      'v': version,
      'pausedAt': pausedAt.millisecondsSinceEpoch,
      'snake': _cells(s.snake.body),
      // Turns still queued are dropped: only the heading it last moved in
      // is safe to restore.
      'heading': s.snake.committedDirection.name,
      'food': s.food == null ? null : _food(s.food!),
      'foods': [for (final f in s.foods) _food(f)],
      'powerUp': s.powerUp == null
          ? null
          : {
              'cell': [s.powerUp!.position.x, s.powerUp!.position.y],
              'type': '${s.powerUp!.type}',
              'at': s.powerUp!.createdAt.millisecondsSinceEpoch,
            },
      'active': [
        for (final p in s.activePowerUps)
          {
            'type': '${p.type}',
            'at': p.activatedAt.millisecondsSinceEpoch,
            'ms': p.duration.inMilliseconds,
            if (p is PremiumActivePowerUp) 'premium': p.premiumType.id,
            if (p is PremiumActivePowerUp) 'data': p.additionalData,
          },
      ],
      'score': s.score,
      'level': s.level,
      'board': [s.boardWidth, s.boardHeight],
      'mode': '${s.gameMode}',
      'maze': s.maze?.number,
      'mazeEaten': s.mazeEaten,
      'step': s.isStep ? [s.movesLeft, s.stepBudget, s.stepEaten] : null,
      'difficulty': '${s.difficulty}',
      'startSpeed': s.startingSpeedMs,
      'ramp': s.rampScale,
      'combo': s.currentCombo,
      'maxCombo': s.maxCombo,
      'multiplier': s.comboMultiplier,
      'comboIdle': s.comboIdleMs,
      'lives': s.livesRemaining,
      'initialLives': s.initialLives,
      'startedAt': s.gameStartTime?.millisecondsSinceEpoch,
      'rewindReady': s.rewindReady,
      'speedPaysDouble': s.speedPaysDouble,
      'visited': _cells(s.visitedCells),
      'perks': [for (final p in perkChoices) '$p'],
      'run': run.toJson(),
    });
  }

  /// Throws on anything it does not understand; [SavedRunStore] then drops
  /// the run instead of restoring half of it.
  factory SavedRun.decode(String source) {
    final j = jsonDecode(source) as Map<String, dynamic>;
    if (j['v'] != version) throw const FormatException('saved run version');
    final board = (j['board'] as List).cast<int>();
    final width = board[0], height = board[1];
    final body = _cellList(j['snake']);
    if (body.isEmpty || body.any((c) => !c.isWithinBounds(width, height))) {
      throw const FormatException('saved run snake');
    }
    final maze = MazeLevels.byNumber(j['maze'] as int?);
    if (maze == null && j['maze'] != null) {
      throw const FormatException('saved run maze');
    }
    final step = (j['step'] as List?)?.cast<int>();
    final powerUp = j['powerUp'] as Map<String, dynamic>?;
    final food = j['food'] as Map<String, dynamic>?;
    return SavedRun(
      pausedAt: _time(j['pausedAt'] as int),
      perkChoices: [
        for (final p in j['perks'] as List) _of(Perk.values, p),
      ],
      run: SavedRunCounters.fromJson(j['run'] as Map<String, dynamic>),
      state: model.GameState.initial().copyWith(
        status: model.GameStatus.paused,
        snake: Snake.fromPositions(
          body,
          Direction.values.byName(j['heading'] as String),
        ),
        food: food == null ? null : _foodFrom(food),
        clearFood: food == null,
        foods: [
          for (final f in j['foods'] as List)
            _foodFrom(f as Map<String, dynamic>),
        ],
        powerUp: powerUp == null
            ? null
            : PowerUp(
                position: _cell(powerUp['cell']),
                type: _of(PowerUpType.values, powerUp['type']),
                createdAt: _time(powerUp['at'] as int),
              ),
        activePowerUps: [
          for (final p in j['active'] as List)
            _activeFrom(p as Map<String, dynamic>),
        ],
        score: j['score'] as int,
        level: j['level'] as int,
        boardWidth: width,
        boardHeight: height,
        gameMode: _of(GameMode.values, j['mode']),
        maze: maze,
        mazeEaten: j['mazeEaten'] as int? ?? 0,
        movesLeft: step?[0],
        stepBudget: step?[1],
        stepEaten: step?[2],
        difficulty: _of(Difficulty.values, j['difficulty']),
        startingSpeedMs: j['startSpeed'] as int?,
        rampScale: (j['ramp'] as num).toDouble(),
        currentCombo: j['combo'] as int,
        maxCombo: j['maxCombo'] as int,
        comboMultiplier: (j['multiplier'] as num).toDouble(),
        comboIdleMs: j['comboIdle'] as int,
        livesRemaining: j['lives'] as int,
        initialLives: j['initialLives'] as int,
        gameStartTime:
            j['startedAt'] == null ? null : _time(j['startedAt'] as int),
        rewindReady: j['rewindReady'] as bool,
        speedPaysDouble: j['speedPaysDouble'] as bool,
        visitedCells: _cellList(j['visited']).toSet(),
      ),
    );
  }

  // `toString`, not `name`: GameMode and others override `name` with the
  // label players read.
  static T _of<T extends Enum>(List<T> values, Object? id) =>
      values.firstWhere((v) => '$v' == id);

  static DateTime _time(int ms) => DateTime.fromMillisecondsSinceEpoch(ms);

  static List<int> _cells(Iterable<Position> cells) => [
        for (final c in cells) ...[c.x, c.y],
      ];

  static List<Position> _cellList(Object? flat) {
    final n = (flat as List).cast<int>();
    return [for (var i = 0; i + 1 < n.length; i += 2) Position(n[i], n[i + 1])];
  }

  static Position _cell(Object? xy) => _cellList(xy).single;

  static Map<String, Object?> _food(Food f) => {
        'cell': [f.position.x, f.position.y],
        'type': '${f.type}',
        'at': f.createdAt.millisecondsSinceEpoch,
      };

  static Food _foodFrom(Map<String, dynamic> j) => Food(
        position: _cell(j['cell']),
        type: _of(FoodType.values, j['type']),
        createdAt: _time(j['at'] as int),
      );

  static ActivePowerUp _activeFrom(Map<String, dynamic> j) {
    final at = _time(j['at'] as int);
    final duration = Duration(milliseconds: j['ms'] as int);
    final premium = j['premium'];
    if (premium != null) {
      return PremiumActivePowerUp(
        premiumType:
            PremiumPowerUpType.values.firstWhere((t) => t.id == premium),
        activatedAt: at,
        duration: duration,
        additionalData: j['data'] as Map<String, dynamic>,
      );
    }
    return ActivePowerUp(
      type: _of(PowerUpType.values, j['type']),
      activatedAt: at,
      duration: duration,
    );
  }
}

/// What `GameCubit` counts during a run, outside the board itself. A new
/// per-run field in the cubit belongs here too, or it restarts from zero
/// when a run is continued.
class SavedRunCounters {
  const SavedRunCounters({
    required this.runNumber,
    required this.playedMs,
    required this.foodTypes,
    required this.foodPoints,
    required this.foodTypesEaten,
    required this.powerUpTypes,
    required this.powerUpSeconds,
    required this.powerUpsCollected,
    required this.wallHits,
    required this.selfHits,
    required this.lateTurnSaves,
    required this.inputsAccepted,
    required this.inputsRejected,
    required this.milestones,
    required this.pendingLevelCoins,
    required this.coinsEarned,
    required this.revives,
    required this.continues,
    required this.timeBonuses,
    required this.timeLeftMs,
    required this.perkDraft,
    required this.perkDraftLevels,
    required this.perkLevelsDrafted,
    required this.firstPowerUpInMs,
    required this.levelGifts,
    required this.levelGiftPending,
    required this.beginnerWallHoldMs,
    required this.onboarding,
    required this.pace,
    required this.tuningVersion,
    required this.variantLabel,
    required this.goldenAppleChance,
    required this.dietBerryChance,
    required this.newPowerUps,
    required this.rewindTaken,
    required this.bites,
  });

  final int runNumber;

  /// Play time so far, pauses excluded.
  final int playedMs;
  final Map<String, int> foodTypes;
  final int foodPoints;
  final Set<String> foodTypesEaten;
  final Map<String, int> powerUpTypes;
  final int powerUpSeconds;
  final int powerUpsCollected;
  final int wallHits;
  final int selfHits;
  final int lateTurnSaves;
  final int inputsAccepted;
  final int inputsRejected;
  final Set<String> milestones;
  final List<int> pendingLevelCoins;
  final int coinsEarned;
  final int revives;
  final int continues;
  final int timeBonuses;

  /// Time Attack: what is left on the clock.
  final int? timeLeftMs;
  final bool perkDraft;
  final List<int> perkDraftLevels;
  final Set<int> perkLevelsDrafted;
  final int? firstPowerUpInMs;
  final bool levelGifts;
  final bool levelGiftPending;
  final int beginnerWallHoldMs;
  final bool onboarding;
  final RunPace pace;
  final int tuningVersion;
  final String variantLabel;
  final double goldenAppleChance;
  final double dietBerryChance;
  final bool newPowerUps;
  final bool rewindTaken;

  /// Points and "gold moment" of each bite, for the game-over chart.
  final List<(int, bool)> bites;

  Map<String, Object?> toJson() => {
        'runNumber': runNumber,
        'playedMs': playedMs,
        'foodTypes': foodTypes,
        'foodPoints': foodPoints,
        'foodTypesEaten': foodTypesEaten.toList(),
        'powerUpTypes': powerUpTypes,
        'powerUpSeconds': powerUpSeconds,
        'powerUpsCollected': powerUpsCollected,
        'wallHits': wallHits,
        'selfHits': selfHits,
        'lateTurnSaves': lateTurnSaves,
        'inputsAccepted': inputsAccepted,
        'inputsRejected': inputsRejected,
        'milestones': milestones.toList(),
        'pendingLevelCoins': pendingLevelCoins,
        'coinsEarned': coinsEarned,
        'revives': revives,
        'continues': continues,
        'timeBonuses': timeBonuses,
        'timeLeftMs': timeLeftMs,
        'perkDraft': perkDraft,
        'perkDraftLevels': perkDraftLevels,
        'perkLevelsDrafted': perkLevelsDrafted.toList(),
        'firstPowerUpInMs': firstPowerUpInMs,
        'levelGifts': levelGifts,
        'levelGiftPending': levelGiftPending,
        'beginnerWallHoldMs': beginnerWallHoldMs,
        'onboarding': onboarding,
        'assistLevel': pace.assistLevel,
        'assistStart': pace.startingSpeedMs,
        'assistRamp': pace.rampScale,
        'tuningVersion': tuningVersion,
        'variantLabel': variantLabel,
        'goldenAppleChance': goldenAppleChance,
        'dietBerryChance': dietBerryChance,
        'newPowerUps': newPowerUps,
        'rewindTaken': rewindTaken,
        'bites': [
          for (final (points, bonus) in bites) ...[points, bonus ? 1 : 0],
        ],
      };

  factory SavedRunCounters.fromJson(Map<String, dynamic> j) {
    List<int> ints(String key) => (j[key] as List).cast<int>().toList();
    Set<String> names(String key) => (j[key] as List).cast<String>().toSet();
    Map<String, int> counts(String key) =>
        Map<String, int>.from(j[key] as Map<String, dynamic>);
    final bites = ints('bites');
    return SavedRunCounters(
      runNumber: j['runNumber'] as int,
      playedMs: j['playedMs'] as int,
      foodTypes: counts('foodTypes'),
      foodPoints: j['foodPoints'] as int,
      foodTypesEaten: names('foodTypesEaten'),
      powerUpTypes: counts('powerUpTypes'),
      powerUpSeconds: j['powerUpSeconds'] as int,
      powerUpsCollected: j['powerUpsCollected'] as int,
      wallHits: j['wallHits'] as int,
      selfHits: j['selfHits'] as int,
      lateTurnSaves: j['lateTurnSaves'] as int,
      inputsAccepted: j['inputsAccepted'] as int,
      inputsRejected: j['inputsRejected'] as int,
      milestones: names('milestones'),
      pendingLevelCoins: ints('pendingLevelCoins'),
      coinsEarned: j['coinsEarned'] as int,
      revives: j['revives'] as int,
      continues: j['continues'] as int,
      timeBonuses: j['timeBonuses'] as int,
      timeLeftMs: j['timeLeftMs'] as int?,
      perkDraft: j['perkDraft'] as bool,
      perkDraftLevels: ints('perkDraftLevels'),
      perkLevelsDrafted: ints('perkLevelsDrafted').toSet(),
      firstPowerUpInMs: j['firstPowerUpInMs'] as int?,
      levelGifts: j['levelGifts'] as bool,
      levelGiftPending: j['levelGiftPending'] as bool,
      beginnerWallHoldMs: j['beginnerWallHoldMs'] as int,
      onboarding: j['onboarding'] as bool,
      pace: RunPace(
        assistLevel: j['assistLevel'] as int,
        startingSpeedMs: j['assistStart'] as int?,
        rampScale: (j['assistRamp'] as num).toDouble(),
      ),
      tuningVersion: j['tuningVersion'] as int,
      variantLabel: j['variantLabel'] as String,
      goldenAppleChance: (j['goldenAppleChance'] as num).toDouble(),
      dietBerryChance: (j['dietBerryChance'] as num).toDouble(),
      newPowerUps: j['newPowerUps'] as bool,
      rewindTaken: j['rewindTaken'] as bool,
      bites: [
        for (var i = 0; i + 1 < bites.length; i += 2)
          (bites[i], bites[i + 1] == 1),
      ],
    );
  }
}

/// The one run waiting to be continued on this device.
///
/// SharedPreferences, never synced: like replays, a half-played board
/// belongs to the phone it was played on.
class SavedRunStore {
  SavedRunStore._();

  static SavedRunStore instance = SavedRunStore._();
  static SavedRunStore createForTest() => SavedRunStore._();

  static const String _key = 'saved_run_v1';

  SharedPreferences? _prefs;
  SavedRun? _current;

  SavedRun? get current => _current;

  Future<void> initialize({SharedPreferences? prefs}) async {
    try {
      _prefs = prefs ?? await SharedPreferences.getInstance();
      final source = _prefs!.getString(_key);
      _current = source == null ? null : SavedRun.decode(source);
    } catch (e) {
      AppLogger.error('Saved run could not be read, dropped', e);
      await clear();
    }
  }

  Future<void> save(SavedRun run) async {
    try {
      final source = run.encode();
      _current = run;
      await _prefs?.setString(_key, source);
    } catch (e) {
      AppLogger.error('Saving the run failed', e);
    }
  }

  Future<void> clear() async {
    final had = _current != null || (_prefs?.containsKey(_key) ?? false);
    _current = null;
    if (!had) return;
    try {
      await _prefs?.remove(_key);
    } catch (_) {}
  }
}
