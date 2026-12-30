import 'package:flutter/foundation.dart';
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

/// A real [GameCubit] with stand-in services, for tests of a whole run.
GameCubit testGameCubit({
  FakeStats? stats,
  FakePipeline? pipeline,
  FakeAnalytics? analytics,
}) => GameCubit(
  audioService: FakeAudio(),
  hapticService: FakeHaptics(),
  achievementService: FakeAchievements(),
  statisticsService: stats ?? FakeStats(),
  storageService: FakeStorage(),
  settingsCubit: FakeSettings(),
  coinsCubit: FakeCoins(),
  battlePassCubit: FakePass(),
  analytics: AnalyticsFacade([analytics ?? FakeAnalytics()]),
  endPipeline: pipeline ?? FakePipeline(),
  premiumCubit: FakePremium(),
  powerUpCubit: FakePowerUps(),
  reviewService: FakeReview(),
  tournamentService: FakeTournaments(),
  userService: FakeUser(),
);

/// Anything not overridden answers with a finished future or null.
mixin FakeQuiet {
  @override
  dynamic noSuchMethod(Invocation invocation) => Future<void>.value();
}

class FakeAudio with FakeQuiet implements AudioService {}

class FakeHaptics with FakeQuiet implements HapticService {}

class FakeAchievements extends ChangeNotifier implements AchievementService {
  @override
  List<Achievement> get lastGameUnlocks => const [];
  @override
  dynamic noSuchMethod(Invocation i) => Future<void>.value();
}

class FakeStats extends ChangeNotifier implements StatisticsService {
  final Map<String, int> mazeStars = {};
  @override
  Future<void> recordMazeStars(int maze, int stars) async =>
      mazeStars['$maze'] = stars;
  @override
  GameStatistics get statistics =>
      GameStatistics(totalGamesPlayed: 9, mazeStars: mazeStars);
  @override
  dynamic noSuchMethod(Invocation i) => Future<void>.value();
}

class FakeStorage with FakeQuiet implements StorageService {
  @override
  Future<DateTime?> getLastPlayDate() async => DateTime.now();
}

class FakeSettings with FakeQuiet implements GameSettingsCubit {
  @override
  GameSettingsState get state => GameSettingsState.initial();
  @override
  Future<bool> updateHighScore(int newScore) async => true;
}

class FakeCoins with FakeQuiet implements CoinsCubit {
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

class FakePass with FakeQuiet implements BattlePassCubit {}

class FakePremium with FakeQuiet implements PremiumCubit {
  @override
  PremiumState get state => PremiumState.initial();
}

class FakePowerUps with FakeQuiet implements PowerUpCubit {
  @override
  PowerUpState get state => const PowerUpState();
}

class FakeReview with FakeQuiet implements ReviewService {}

class FakeTournaments with FakeQuiet implements TournamentService {}

class FakeUser extends ChangeNotifier implements UnifiedUserService {
  @override
  String get displayName => 'Player';
  @override
  dynamic noSuchMethod(Invocation i) => Future<void>.value();
}

class FakePipeline implements GameEndPipeline {
  int runs = 0;
  @override
  dynamic noSuchMethod(Invocation i) {
    if (i.memberName == #runPostGame) runs++;
    if (i.memberName == #evaluateLocalUnlocks) return <Achievement>[];
    return Future<void>.value();
  }
}

class FakeAnalytics implements AnalyticsClient {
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
