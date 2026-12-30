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

/// Closing the app on a crash (death animation or revive offer) used to
/// throw the whole run away: nothing was saved until game over (Dec 2026).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Analytics analytics;
  late _Pipeline pipeline;
  late _Haptics haptics;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    analytics = _Analytics();
    pipeline = _Pipeline();
    haptics = _Haptics();
  });

  GameCubit cubit() => GameCubit(
    audioService: _Audio(),
    hapticService: haptics,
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

  /// Starts a run and lets the snake drive into the wall.
  void crash(FakeAsync async, GameCubit game) {
    game.startGame();
    for (var i = 0; i < 400 && game.state.status != GamePlayStatus.crashed; i++) {
      async.elapse(const Duration(milliseconds: 50));
    }
    expect(game.state.status, GamePlayStatus.crashed);
  }

  void settled(GameCubit game) {
    expect(game.state.status, GamePlayStatus.gameOver);
    expect(game.state.offeringRevive, isFalse);
    expect(analytics.endTriggers, ['background']);
    expect(pipeline.runs, 1);
    expect(game.canContinueFromGameOver, isFalse);
  }

  test('closing the app on the revive offer saves the run, once', () {
    fakeAsync((async) {
      final game = cubit();
      crash(async, game);
      async.elapse(const Duration(seconds: 2));
      expect(game.state.offeringRevive, isTrue);
      expect(pipeline.runs, 0);

      // `hidden`, then `paused`: both reach the cubit.
      game.settleRunOnAppBackground();
      game.settleRunOnAppBackground();
      async.flushMicrotasks();
      settled(game);
      expect(haptics.gameOvers, 0, reason: 'no buzz after leaving');

      async.elapse(const Duration(seconds: 30));
      settled(game);
    });
  });

  test('closing the app during the death animation saves it too', () {
    fakeAsync((async) {
      final game = cubit();
      crash(async, game);
      game.settleRunOnAppBackground();
      async.elapse(const Duration(seconds: 30));
      settled(game);
    });
  });

  test('the revive ad backgrounds the app: the run stays open', () {
    fakeAsync((async) {
      final game = cubit();
      crash(async, game);
      async.elapse(const Duration(seconds: 2));
      game.holdOfferWhile(() async {
        await Future<void>.delayed(const Duration(seconds: 30));
        game.revive();
      });
      async.elapse(const Duration(seconds: 1));
      game.settleRunOnAppBackground();
      async.flushMicrotasks();
      expect(game.state.status, GamePlayStatus.crashed);
      expect(pipeline.runs, 0);
      async.elapse(const Duration(seconds: 29, milliseconds: 100));
      expect(game.state.status, GamePlayStatus.playing);
      game.resetGame();
    });
  });

  test('Back on the revive offer shows the score and saves the run', () {
    fakeAsync((async) {
      final game = cubit();
      crash(async, game);
      expect(game.handleBackAfterRunEnd(), isTrue);
      expect(game.state.status, GamePlayStatus.crashed);
      async.elapse(const Duration(seconds: 2));
      expect(game.state.offeringRevive, isTrue);
      expect(game.handleBackAfterRunEnd(), isTrue);
      async.flushMicrotasks();
      expect(game.state.status, GamePlayStatus.gameOver);
      async.elapse(const Duration(seconds: 30));
      expect(pipeline.runs, 1);
    });
  });

  test('closing the app on the +30 s offer saves the Time Attack run', () {
    fakeAsync((async) {
      final game = cubit()..startGame();
      async.elapse(const Duration(milliseconds: 600));
      game.pauseGame();
      // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
      game.emit(game.state.copyWith(offeringTimeBonus: true));
      game.settleRunOnAppBackground();
      async.elapse(const Duration(seconds: 30));
      settled(game);
      expect(game.state.offeringTimeBonus, isFalse);
    });
  });

  test('a run still being played is left alone', () {
    fakeAsync((async) {
      final game = cubit()..startGame();
      async.elapse(const Duration(milliseconds: 600));
      expect(game.handleBackAfterRunEnd(), isFalse);
      game.settleRunOnAppBackground();
      async.flushMicrotasks();
      expect(game.state.status, GamePlayStatus.playing);
      expect(pipeline.runs, 0);
      game.resetGame();
    });
  });
}

/// Anything not overridden answers with a finished future or null.
mixin _Quiet {
  @override
  dynamic noSuchMethod(Invocation invocation) => Future<void>.value();
}

class _Audio with _Quiet implements AudioService {}

class _Haptics with _Quiet implements HapticService {
  int gameOvers = 0;
  @override
  Future<void> gameOver() async => gameOvers++;
}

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
  // The snake may eat on its way to the wall and set a best score.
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
  final endTriggers = <Object?>[];
  @override
  dynamic noSuchMethod(Invocation i) {
    if (i.memberName == #trackGameOver) {
      endTriggers.add(i.namedArguments[#endTrigger]);
    }
    return Future<void>.value();
  }
}
