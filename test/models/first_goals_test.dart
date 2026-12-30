import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/models/first_goals.dart';
import 'package:snake_classic/models/game_statistics.dart';
import 'package:snake_classic/models/premium_cosmetics.dart';
import 'package:snake_classic/presentation/bloc/premium/premium_cubit.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/purchase_service.dart';
import 'package:snake_classic/services/storage_service.dart';

import '../presentation/game/game_cubit_harness.dart';

class _Stats extends FakeStats {
  @override
  GameStatistics statistics = const GameStatistics();

  void set(GameStatistics next) {
    statistics = next;
    notifyListeners();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('finishing the last goal unlocks the skin at once', () async {
    final stats = _Stats();
    final premium = PremiumCubit(
      purchaseService: PurchaseService(),
      storageService: StorageService(),
      analytics: AnalyticsFacade(const []),
      statistics: stats,
    );
    expect(premium.state.isSkinOwned(FirstGoals.rewardSkinId), isFalse);
    stats.set(const GameStatistics(
      totalFoodConsumed: 25,
      highScore: 100,
      totalPowerUpsCollected: 1,
      totalGamesPlayed: 5,
    ));
    expect(premium.state.isSkinOwned(FirstGoals.rewardSkinId), isTrue);
    await premium.close();
  });

  test('one at a time, across runs', () {
    const none = FirstGoals(GameStatistics());
    expect(none.current, FirstGoal.eatFive);
    expect(none.left, 6);

    const after = FirstGoals(GameStatistics(totalFoodConsumed: 4), food: 2);
    expect(after.isDone(FirstGoal.eatFive), isTrue);
    expect(after.current, FirstGoal.scoreFifty);
    expect(after.progress(FirstGoal.eatTwentyFive), 6);
  });

  test('a run not written down yet counts, and never twice', () {
    const waiting = FirstGoals(
      GameStatistics(totalGamesPlayed: 4, highScore: 90),
      score: 120,
      games: 1,
    );
    expect(waiting.isDone(FirstGoal.scoreHundred), isTrue);
    expect(waiting.isDone(FirstGoal.playFive), isTrue);
  });

  test('all six, and progress never runs past a target', () {
    const all = FirstGoals(GameStatistics(
      totalFoodConsumed: 400,
      highScore: 900,
      totalPowerUpsCollected: 9,
      totalGamesPlayed: 30,
    ));
    expect(all.complete, isTrue);
    expect(all.current, isNull);
    for (final goal in FirstGoal.values) {
      expect(all.progress(goal), goal.target);
    }
  });

  test('the Sprout skin comes from the goals alone', () {
    expect(SnakeSkinType.sprout.id, FirstGoals.rewardSkinId);
    expect(
      PremiumState.initial().isSkinOwned(FirstGoals.rewardSkinId),
      isFalse,
    );
    expect(
      PremiumState.initial()
          .copyWith(firstGoalsDone: true)
          .isSkinOwned(FirstGoals.rewardSkinId),
      isTrue,
    );
  });
}
