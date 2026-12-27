import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/models/battle_pass.dart';
import 'package:snake_classic/presentation/bloc/premium/battle_pass_cubit.dart';
import 'package:snake_classic/presentation/bloc/premium/premium_cubit.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/progression_service.dart';
import 'package:snake_classic/services/purchase_service.dart';
import 'package:snake_classic/services/storage_service.dart';

/// A saved row the way a sync leaves it after the free 3-day welcome Pro.
class _SyncedRow implements StorageService {
  @override
  Future<String?> getBattlePassData() async => json.encode({
        'is_active': true,
        'current_tier': 9,
        'current_xp': 0,
        'xp_for_next_tier': 100,
      });

  @override
  Future<String?> getCachedSeasonJson() async => null;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The app's one season was saved with an end date 60 days after the first
/// launch. Nothing starts another, so from day 61 Pro players could not claim
/// premium rewards any more.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final fresh = BattlePassSeason.createSampleSeason();
  final past = DateTime.now().subtract(const Duration(days: 30));
  final oldSeason = BattlePassSeason.fromJson({
    ...fresh.toJson(),
    'start_date': past.subtract(const Duration(days: 65)).toIso8601String(),
    'end_date': past.toIso8601String(),
  });

  BattlePassState stateWith({required bool pro}) => BattlePassState.initial()
      .copyWith(season: oldSeason, isActive: pro, currentTier: 9);

  test('Pro players keep their premium rewards past the saved end date', () {
    expect(oldSeason.hasEnded, isTrue);
    expect(stateWith(pro: true).isValid, isTrue);
    // Tier 5 free, tiers 3, 6 and 9 premium.
    expect(stateWith(pro: true).claimableRewardCount, 4);
  });

  test('players without Pro still cannot claim premium rewards', () {
    expect(stateWith(pro: false).isValid, isFalse);
    expect(stateWith(pro: false).claimableRewardCount, 1);
  });

  test('a synced premium flag does not outlive the free Pro', () async {
    SharedPreferences.setMockInitialValues({});
    final premium = PremiumCubit(
      purchaseService: PurchaseService(),
      storageService: StorageService(),
      analytics: AnalyticsFacade(const []),
    );
    final cubit = BattlePassCubit(
      storageService: _SyncedRow(),
      premiumCubit: premium,
      analytics: AnalyticsFacade(const []),
      progressionService: ProgressionService(),
    );
    addTearDown(() async {
      await cubit.close();
      await premium.close();
    });

    await cubit.reloadFromDrift();

    expect(premium.state.hasPremium, isFalse);
    expect(cubit.state.currentTier, 9);
    expect(cubit.state.isValid, isFalse);
    expect(await cubit.claimPremiumReward(3), isFalse);
  });
}
