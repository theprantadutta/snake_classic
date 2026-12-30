import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/models/achievement.dart';
import 'package:snake_classic/models/game_statistics.dart';
import 'package:snake_classic/models/snake_coins.dart';
import 'package:snake_classic/presentation/bloc/coins/coins_cubit.dart';
import 'package:snake_classic/presentation/bloc/game/game_cubit.dart';
import 'package:snake_classic/presentation/bloc/power_up/power_up_cubit.dart';
import 'package:snake_classic/presentation/bloc/premium/battle_pass_cubit.dart';
import 'package:snake_classic/presentation/bloc/premium/premium_cubit.dart';
import 'package:snake_classic/services/achievement_service.dart';
import 'package:snake_classic/services/analytics/analytics_client.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/audio_service.dart';
import 'package:snake_classic/services/game_end_pipeline.dart';
import 'package:snake_classic/services/haptic_service.dart';
import 'package:snake_classic/services/review_service.dart';
import 'package:snake_classic/services/statistics_service.dart';
import 'package:snake_classic/services/storage_service.dart';
import 'package:snake_classic/services/tournament_service.dart';
import 'package:snake_classic/services/unified_user_service.dart';
import 'package:snake_classic/game/assist/adaptive_assist.dart';
import 'package:snake_classic/game/perks/perk_draft.dart';
import 'package:snake_classic/game/session/saved_run.dart';
import 'package:snake_classic/models/food.dart';
import 'package:snake_classic/models/game_state.dart' as model;
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/models/power_up.dart';
import 'package:snake_classic/models/snake.dart';
import 'package:snake_classic/models/tournament.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/utils/direction.dart';

/// "Continue your game": Android closed the app mid-run, the next launch
/// brings the same board back, paused (Dec 2026).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Analytics analytics;
  late _Pipeline pipeline;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    SavedRunStore.instance = SavedRunStore.createForTest();
    await SavedRunStore.instance.initialize();
    analytics = _Analytics();
    pipeline = _Pipeline();
  });

  GameCubit cubit() => GameCubit(
    audioService: _Audio(),
    hapticService: _Haptics(),
    achievementService: _Achievements(),
    statisticsService: _Stats(),
    storageService: _Storage(),
    settingsCubit: _Settings(),
    coinsCubit: _Coins(),
    battlePassCubit: _Pass(),
    analytics: AnalyticsFacade([analytics]),
    endPipeline: pipeline,
    premiumCubit: _Premium(),
    powerUpCubit: _PowerUps(),
    reviewService: _Review(),
    tournamentService: _Tournaments(),
    userService: _User(),
  );

  void put(GameCubit game, model.GameState board) {
    // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
    game.emit(game.state.copyWith(gameState: board));
  }

  /// A run with one bite: food is put right in front of the head.
  GameCubit playedRun(FakeAsync async) {
    final game = cubit()..startGame();
    final board = game.state.gameState!;
    put(
      game,
      board.copyWith(
        food: Food(
          position: board.snake.head.move(Direction.right),
          type: FoodType.normal,
        ),
      ),
    );
    for (var i = 0; i < 40 && game.state.gameState!.score == 0; i++) {
      async.elapse(const Duration(milliseconds: 50));
    }
    expect(game.state.gameState!.score, greaterThan(0));
    return game;
  }

  /// The app was closed and opened again: only what is on disk is left.
  void relaunch(FakeAsync async) {
    async.flushMicrotasks();
    SavedRunStore.instance = SavedRunStore.createForTest();
    SavedRunStore.instance.initialize();
    async.flushMicrotasks();
  }

  test('the same board comes back paused, and plays on', () {
    fakeAsync((async) {
      final first = playedRun(async);
      first.saveRunOnAppBackground();
      final before = first.state.gameState!;
      relaunch(async);
      async.elapse(const Duration(hours: 9));

      final game = cubit();
      expect(game.continueSavedRun(), isTrue);
      final after = game.state.gameState!;
      expect(game.state.status, GamePlayStatus.paused);
      expect(after.snake.body, before.snake.body);
      expect(after.score, before.score);
      expect(after.food!.position, before.food!.position);
      expect(game.runNumber, first.runNumber);
      expect(game.continueSavedRun(), isFalse, reason: 'a run is on');

      game.resumeGame();
      async.elapse(const Duration(milliseconds: 500));
      expect(game.state.status, GamePlayStatus.playing);
      expect(game.state.gameState!.snake.head, isNot(before.snake.head));

      // It ends like any run: saved once, and nothing left to continue.
      for (var i = 0;
          i < 400 && game.state.status != GamePlayStatus.crashed;
          i++) {
        async.elapse(const Duration(milliseconds: 50));
      }
      game.settleRunOnAppBackground();
      async.elapse(const Duration(seconds: 30));
      expect(pipeline.runs, 1);
      expect(analytics.durations.single, lessThan(120),
          reason: 'the nine hours away are not play time');
      relaunch(async);
      expect(SavedRunStore.instance.current, isNull);
    });
  });

  test('a run without a bite, and a tournament run, are not kept', () {
    fakeAsync((async) {
      final game = cubit()..startGame();
      async.elapse(const Duration(milliseconds: 100));
      put(game, game.state.gameState!.copyWith(score: 0));
      game.saveRunOnAppBackground();
      relaunch(async);
      expect(SavedRunStore.instance.current, isNull);
      game.resetGame();

      game.setTournamentMode('t', TournamentGameMode.classic);
      game.startGame();
      put(game, game.state.gameState!.copyWith(score: 50));
      game.saveRunOnAppBackground();
      relaunch(async);
      expect(SavedRunStore.instance.current, isNull);
      game.resetGame();
    });
  });

  test('quitting, restarting or dying forgets the copy', () {
    for (final leave in <void Function(GameCubit, FakeAsync)>[
      (g, _) => g.resetGame(),
      (g, _) => g.startGame(),
      (g, async) {
        g.resumeGame();
        for (var i = 0;
            i < 400 && g.state.status != GamePlayStatus.crashed;
            i++) {
          async.elapse(const Duration(milliseconds: 50));
        }
        expect(g.state.status, GamePlayStatus.crashed);
      },
    ]) {
      fakeAsync((async) {
        final game = playedRun(async)..saveRunOnAppBackground();
        relaunch(async);
        expect(SavedRunStore.instance.current, isNotNull);
        leave(game, async);
        relaunch(async);
        expect(SavedRunStore.instance.current, isNull);
        game.resetGame();
        async.elapse(const Duration(seconds: 30));
      });
    }
  });

  test('NEW GAME drops the waiting run and counts it as abandoned', () {
    fakeAsync((async) {
      playedRun(async).saveRunOnAppBackground();
      relaunch(async);
      final game = cubit()..dropSavedRun();
      expect(SavedRunStore.instance.current, isNull);
      expect(analytics.abandoned, ['not_continued']);
      expect(game.continueSavedRun(), isFalse);
    });
  });

  group('the copy itself', () {
    final at = DateTime(2026, 12, 30, 12);
    SavedRun full(GameMode mode) => SavedRun(
      pausedAt: at,
      perkChoices: const [Perk.magnet, Perk.shield],
      run: SavedRunCounters(
        runNumber: 7,
        playedMs: 61000,
        foodTypes: const {'normal': 4},
        foodPoints: 40,
        foodTypesEaten: const {'normal'},
        powerUpTypes: const {'magnet': 1},
        powerUpSeconds: 10,
        powerUpsCollected: 1,
        wallHits: 2,
        selfHits: 1,
        lateTurnSaves: 3,
        inputsAccepted: 20,
        inputsRejected: 2,
        milestones: const {'score_100'},
        pendingLevelCoins: const [2, 3],
        coinsEarned: 5,
        revives: 1,
        continues: 0,
        timeBonuses: 1,
        timeLeftMs: 42000,
        perkDraft: true,
        perkDraftLevels: const [3, 6],
        perkLevelsDrafted: const {3},
        firstPowerUpInMs: null,
        levelGifts: true,
        levelGiftPending: true,
        beginnerWallHoldMs: 160,
        onboarding: false,
        pace: const RunPace(assistLevel: 1, startingSpeedMs: 325, rampScale: .85),
        tuningVersion: 7,
        variantLabel: 'x:y',
        goldenAppleChance: .03,
        dietBerryChance: .05,
        newPowerUps: true,
        rewindTaken: true,
        bites: const [(10, false), (50, true)],
      ),
      state: model.GameState.initial().copyWith(
        snake: Snake.fromPositions(
          const [Position(5, 5), Position(5, 6), Position(6, 6)],
          Direction.up,
        ),
        food: Food(
          position: const Position(1, 1),
          type: FoodType.goldenApple,
          createdAt: at.subtract(const Duration(seconds: 2)),
        ),
        foods: [Food(position: const Position(2, 2), type: FoodType.bonus, createdAt: at)],
        powerUp: PowerUp(
          position: const Position(3, 3),
          type: PowerUpType.rewind,
          createdAt: at.subtract(const Duration(seconds: 6)),
        ),
        activePowerUps: [
          ActivePowerUp(
            type: PowerUpType.magnet,
            activatedAt: at.subtract(const Duration(seconds: 4)),
          ),
        ],
        score: 340,
        level: 4,
        boardWidth: 25,
        boardHeight: 25,
        gameMode: mode,
        difficulty: Difficulty.hard,
        rampScale: .85,
        startingSpeedMs: 325,
        currentCombo: 6,
        maxCombo: 9,
        comboMultiplier: 1.5,
        comboIdleMs: 1200,
        livesRemaining: 2,
        initialLives: 3,
        gameStartTime: at.subtract(const Duration(seconds: 61)),
        visitedCells: {const Position(5, 6), const Position(9, 9)},
        rewindReady: true,
        speedPaysDouble: true,
      ),
    );

    test('survives the trip to disk in every mode', () {
      for (final mode in GameMode.values) {
        final source = full(mode).encode();
        expect(SavedRun.decode(source).encode(), source);
        expect(SavedRun.decode(source).state.gameMode, mode);
      }
    });

    test('time away costs nothing, even when the clock was set back', () {
      for (final away in const [Duration(days: 3), Duration(hours: -5)]) {
        final now = at.add(away);
        final s = SavedRun.decode(full(GameMode.classic).encode())
            .rebasedTo(now)
            .state;
        expect(s.activePowerUps.single.remainingTime,
            const Duration(seconds: 6));
        expect(s.powerUp!.secondsRemaining, 20);
        expect(now.difference(s.food!.createdAt), const Duration(seconds: 2));
        expect(now.difference(s.gameStartTime!), const Duration(seconds: 61));
      }
    });

    test('a queued turn is not restored into the neck', () {
      final snake = Snake.fromPositions(
        const [Position(5, 5), Position(4, 5), Position(3, 5)],
        Direction.right,
      )..changeDirection(Direction.up);
      final run = full(GameMode.classic);
      final back = SavedRun.decode(SavedRun(
        state: run.state.copyWith(snake: snake),
        pausedAt: at,
        run: run.run,
      ).encode());
      expect(back.state.snake.changeDirection(Direction.left), isFalse);
      expect(back.state.snake.currentDirection, Direction.right);
    });

    test('a damaged or newer copy is dropped, not half restored', () async {
      for (final bad in ['{', '{"v":99}', '{"v":1}']) {
        SharedPreferences.setMockInitialValues({'saved_run_v1': bad});
        final store = SavedRunStore.createForTest();
        await store.initialize();
        expect(store.current, isNull);
        final prefs = await SharedPreferences.getInstance();
        expect(prefs.containsKey('saved_run_v1'), isFalse);
      }
    });
  });
}

/// Anything not overridden answers with a finished future or null.
mixin _Quiet {
  @override
  dynamic noSuchMethod(Invocation invocation) => Future<void>.value();
}

class _Audio with _Quiet implements AudioService {}

class _Haptics with _Quiet implements HapticService {}

class _Achievements extends ChangeNotifier implements AchievementService {
  @override
  List<Achievement> get lastGameUnlocks => const [];
  @override
  dynamic noSuchMethod(Invocation i) => Future<void>.value();
}

class _Stats extends ChangeNotifier implements StatisticsService {
  @override
  GameStatistics get statistics => GameStatistics(totalGamesPlayed: 9);
  @override
  dynamic noSuchMethod(Invocation i) => Future<void>.value();
}

class _Storage with _Quiet implements StorageService {
  @override
  Future<DateTime?> getLastPlayDate() async => DateTime.now();
}

class _Settings with _Quiet implements GameSettingsCubit {
  @override
  GameSettingsState get state => GameSettingsState.initial();
  @override
  Future<bool> updateHighScore(int newScore) async => true;
}

class _Coins with _Quiet implements CoinsCubit {
  @override
  CoinsState get state => CoinsState.initial().copyWith(
    balance: CoinBalance(
      total: 100000,
      earned: 100000,
      spent: 0,
      purchased: 0,
      lastUpdated: DateTime.now(),
    ),
  );
}

class _Pass with _Quiet implements BattlePassCubit {}

class _Premium with _Quiet implements PremiumCubit {
  @override
  PremiumState get state => PremiumState.initial();
}

class _PowerUps with _Quiet implements PowerUpCubit {
  @override
  PowerUpState get state => const PowerUpState();
}

class _Review with _Quiet implements ReviewService {}

class _Tournaments with _Quiet implements TournamentService {}

class _User extends ChangeNotifier implements UnifiedUserService {
  @override
  String get displayName => 'Player';
  @override
  dynamic noSuchMethod(Invocation i) => Future<void>.value();
}

class _Pipeline implements GameEndPipeline {
  int runs = 0;
  @override
  dynamic noSuchMethod(Invocation i) {
    if (i.memberName == #runPostGame) runs++;
    if (i.memberName == #evaluateLocalUnlocks) return <Achievement>[];
    return Future<void>.value();
  }
}

class _Analytics implements AnalyticsClient {
  final durations = <int>[];
  final abandoned = <Object?>[];
  @override
  dynamic noSuchMethod(Invocation i) {
    if (i.memberName == #trackGameOver) {
      durations.add(i.namedArguments[#durationSeconds] as int);
    }
    if (i.memberName == #trackGameAbandoned) {
      abandoned.add(i.namedArguments[#reason]);
    }
    return Future<void>.value();
  }
}
