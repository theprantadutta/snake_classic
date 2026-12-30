import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/data/database/app_database.dart';
import 'package:snake_classic/models/snake_coins.dart';
import 'package:snake_classic/presentation/bloc/coins/coins_cubit.dart';
import 'package:snake_classic/services/storage_service.dart';

/// A player who watches an ad for coins must get them, daily cap or not.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AppDatabase db;
  late CoinsCubit coins;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    db = AppDatabase.forTesting(NativeDatabase.memory());
    await StorageService().initialize(db);
    coins = CoinsCubit();
    await coins.initialize();
  });

  tearDown(() async {
    await coins.close();
    await db.close();
  });

  Future<int> gain(CoinEarningSource source, int amount) async {
    final before = coins.state.balance.total;
    await coins.earnCoins(source, customAmount: amount);
    return coins.state.balance.total - before;
  }

  test('ad coins are paid in full at the daily cap', () async {
    final cap = coins.state.dailyEarningCap;
    expect(await gain(CoinEarningSource.gameCompleted, cap + 50), cap);
    expect(await gain(CoinEarningSource.gameCompleted, 10), 0);
    expect(await gain(CoinEarningSource.watchedAd, 25), 25);
  });

  test('ad coins leave the daily cap to playing', () async {
    final cap = coins.state.dailyEarningCap;
    expect(await gain(CoinEarningSource.watchedAd, 100), 100);
    expect(await gain(CoinEarningSource.gameCompleted, cap), cap);
  });
}
