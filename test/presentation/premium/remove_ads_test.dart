import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/presentation/bloc/premium/premium_cubit.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/purchase_service.dart';
import 'package:snake_classic/services/storage_service.dart';

/// One-time Remove Ads: owned via the bare id in ownedBundles, which the
/// server reports in premium-content's owned_bundles (and drops on refund).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('product id is the prefixed remove_ads and is non-consumable', () {
    expect(ProductIds.removeAds, 'com.pranta.snakeclassic.remove_ads');
    expect(ProductIds.stripPrefix(ProductIds.removeAds), PremiumState.removeAdsId);
    expect(ProductIds.allProductIds, contains(ProductIds.removeAds));
    expect(ProductIds.isConsumable(ProductIds.removeAds), isFalse);
    expect(ProductIds.isSubscription(ProductIds.removeAds), isFalse);
  });

  test('state: owned only when remove_ads is in ownedBundles', () {
    expect(const PremiumState().hasRemoveAds, isFalse);
    expect(
      const PremiumState(ownedBundles: {'remove_ads'}).hasRemoveAds,
      isTrue,
    );
  });

  group('backend entitlement apply', () {
    late PremiumCubit cubit;

    setUp(() {
      SharedPreferences.setMockInitialValues({});
      cubit = PremiumCubit(
        purchaseService: PurchaseService(),
        storageService: StorageService(),
        analytics: AnalyticsFacade(const []),
      );
    });

    tearDown(() => cubit.close());

    test('owned_bundles grants it, and a later refund revokes it', () async {
      await cubit.applyBackendEntitlementsForTest({
        'owned_bundles': ['remove_ads'],
      });
      expect(cubit.state.hasRemoveAds, isTrue);

      await cubit.applyBackendEntitlementsForTest({
        'owned_bundles': <String>[],
      });
      expect(cubit.state.hasRemoveAds, isFalse);
    });

    test('a response without owned_bundles leaves it alone', () async {
      await cubit.applyBackendEntitlementsForTest({
        'owned_bundles': ['remove_ads'],
      });
      await cubit.applyBackendEntitlementsForTest({'is_premium': false});
      expect(cubit.state.hasRemoveAds, isTrue);
    });
  });
}
