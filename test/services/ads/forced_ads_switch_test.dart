import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/services/ads/ad_service.dart';
import 'package:snake_classic/services/tuning/tuning_service.dart';

/// The per-platform forced-ads switch (game tuning `forced_ads_ios` /
/// `forced_ads_android`, Dec 2026). Ads are the main income, so the
/// load-bearing promises are: on by default, one platform's switch never
/// touches the other, and only a real change re-lays the banner row.
void main() {
  late TuningService original;

  Future<void> useTuning(Map<String, Object?> values) async {
    final s = TuningService.createForTest();
    await s.initialize(installId: 'i', gamesStarted: 0);
    await s.refresh(
      fetch: () async => {
        'version': 7,
        'config': {'values': values, 'experiments': const []},
      },
      installId: 'i',
      gamesStarted: 0,
    );
    TuningService.instance = s;
  }

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    original = TuningService.instance;
  });

  tearDown(() {
    TuningService.instance = original;
    debugDefaultTargetPlatformOverride = null;
  });

  test('default tuning: banner row on Android, none on iOS', () async {
    await useTuning(const {});
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final android = AdService();
    expect(android.forcedAdsAllowedByTuning, isTrue);
    expect(android.shouldReserveBannerSpace, isTrue);

    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    final ios = AdService();
    expect(ios.forcedAdsAllowedByTuning, isFalse);
    expect(ios.shouldReserveBannerSpace, isFalse);
  });

  test('a brand-new iOS install (no cached document) starts ad-free',
      () async {
    final s = TuningService.createForTest();
    await s.initialize(installId: 'i', gamesStarted: 0);
    TuningService.instance = s;
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    expect(AdService().forcedAdsAllowedByTuning, isFalse);
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    expect(AdService().forcedAdsAllowedByTuning, isTrue);
  });

  test('the dashboard can still turn iOS forced ads on', () async {
    await useTuning(const {'forced_ads_ios': true});
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    expect(AdService().forcedAdsAllowedByTuning, isTrue);
  });

  test('forced_ads_ios off: no banner row on iOS, Android unchanged',
      () async {
    await useTuning(const {'forced_ads_ios': false});

    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    final ios = AdService();
    expect(ios.forcedAdsAllowedByTuning, isFalse);
    expect(ios.shouldReserveBannerSpace, isFalse);
    expect(ios.forcedAdsEnabled, isFalse);

    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final android = AdService();
    expect(android.forcedAdsAllowedByTuning, isTrue);
    expect(android.shouldReserveBannerSpace, isTrue);
  });

  test('the change signal fires only when the switch really flips', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    await useTuning(const {'forced_ads_ios': true});
    final ads = AdService();
    var bumps = 0;
    ads.forcedAdsSettingListenable.addListener(() => bumps++);

    ads.onForcedAdsSettingChanged(); // baseline (cached document)
    expect(bumps, 0);
    ads.onForcedAdsSettingChanged(); // same value again
    expect(bumps, 0);

    await useTuning(const {'forced_ads_ios': false});
    ads.onForcedAdsSettingChanged();
    expect(bumps, 1);
    expect(ads.shouldReserveBannerSpace, isFalse);

    await useTuning(const {'forced_ads_ios': true});
    ads.onForcedAdsSettingChanged();
    expect(bumps, 2);
    expect(ads.shouldReserveBannerSpace, isTrue);
  });
}
