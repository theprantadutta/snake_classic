import 'dart:math' as math;

import 'package:snake_classic/models/game_statistics.dart';

/// The six small goals a new player works through, one at a time, across
/// runs. Read from the lifetime statistics, so a failed run still counts
/// and nothing new is stored or synced.
///
/// Order matters: it is the order they are shown in.
enum FirstGoal {
  eatFive(5),
  scoreFifty(50),
  eatTwentyFive(25),
  grabPowerUp(1),
  scoreHundred(100),
  playFive(5);

  const FirstGoal(this.target);

  final int target;
}

/// Where a player stands on the [FirstGoal]s.
class FirstGoals {
  /// [food], [score], [powerUps] and [games] are a run that is over but not
  /// in [stats] yet (it is written down a moment after game over opens).
  const FirstGoals(
    this.stats, {
    this.food = 0,
    this.score = 0,
    this.powerUps = 0,
    this.games = 0,
  });

  final GameStatistics stats;
  final int food;
  final int score;
  final int powerUps;
  final int games;

  /// The skin finishing them all unlocks (`SnakeSkinType.sprout`).
  static const String rewardSkinId = 'sprout';

  /// How far along [goal] is, never above its target.
  int progress(FirstGoal goal) => math.min(
    goal.target,
    switch (goal) {
      FirstGoal.eatFive ||
      FirstGoal.eatTwentyFive => stats.totalFoodConsumed + food,
      FirstGoal.scoreFifty ||
      FirstGoal.scoreHundred => math.max(stats.highScore, score),
      FirstGoal.grabPowerUp => stats.totalPowerUpsCollected + powerUps,
      FirstGoal.playFive => stats.totalGamesPlayed + games,
    },
  );

  bool isDone(FirstGoal goal) => progress(goal) >= goal.target;

  /// The goal to show now: the first one not done. Null when all are.
  FirstGoal? get current =>
      FirstGoal.values.where((g) => !isDone(g)).firstOrNull;

  int get done => FirstGoal.values.where(isDone).length;

  int get left => FirstGoal.values.length - done;

  bool get complete => left == 0;
}
