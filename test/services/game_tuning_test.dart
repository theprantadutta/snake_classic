import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/services/tuning/game_tuning.dart';
import 'package:snake_classic/services/tuning/tuning_service.dart';

/// Server game tuning: the document the backend publishes is clamped,
/// cached and split into A/B groups on the device. The load-bearing promise
/// is that nothing the server sends (or fails to send) can break the game:
/// defaults equal the pre-tuning behaviour, values are clamped, and a
/// player never changes group.
void main() {
  group('GameTuning.fromValues', () {
    test('empty map gives the built-in defaults (pre-tuning behaviour)', () {
      final t = GameTuning.fromValues(const {});
      expect(t, GameTuning.defaults);
      expect(t.assistEnabled, isFalse);
      expect(t.onboardingStartSpeedMs, 380);
      expect(t.interstitialEveryNGames, 2);
      expect(t.interstitialMinGapSeconds, 90);
      expect(t.reviveCoinCost, 1500);
    });

    test('reads every known key', () {
      final t = GameTuning.fromValues(const {
        'assist_enabled': true,
        'assist_max_level': 2,
        'assist_window_runs': 6,
        'assist_early_death_s': 20,
        'assist_speed_step_ms': 30,
        'assist_ramp_step': 0.2,
        'assist_best_score_cap': 800,
        'onboarding_start_speed_ms': 400,
        'interstitial_every_n_games': 3,
        'interstitial_min_gap_s': 120,
        'revive_coin_cost': 1000,
      });
      expect(t.assistEnabled, isTrue);
      expect(t.assistMaxLevel, 2);
      expect(t.assistWindowRuns, 6);
      expect(t.assistEarlyDeathSeconds, 20);
      expect(t.assistSpeedStepMs, 30);
      expect(t.assistRampStep, 0.2);
      expect(t.assistBestScoreCap, 800);
      expect(t.onboardingStartSpeedMs, 400);
      expect(t.interstitialEveryNGames, 3);
      expect(t.interstitialMinGapSeconds, 120);
      expect(t.reviveCoinCost, 1000);
    });

    test('clamps out-of-range values to the playable range', () {
      final t = GameTuning.fromValues(const {
        'assist_max_level': 99,
        'assist_window_runs': 0,
        'assist_speed_step_ms': 500,
        'assist_ramp_step': 5,
        'onboarding_start_speed_ms': 50,
        'interstitial_every_n_games': 0,
        'interstitial_min_gap_s': 1,
        'revive_coin_cost': 1,
      });
      expect(t.assistMaxLevel, 3);
      expect(t.assistWindowRuns, 2);
      expect(t.assistSpeedStepMs, 40);
      expect(t.assistRampStep, 0.3);
      expect(t.onboardingStartSpeedMs, 300);
      expect(t.interstitialEveryNGames, 1);
      expect(t.interstitialMinGapSeconds, 30);
      expect(t.reviveCoinCost, 100);
    });

    test('wrong types and unknown keys fall back / are ignored', () {
      final t = GameTuning.fromValues(const {
        'assist_enabled': 1,
        'revive_coin_cost': true,
        'interstitial_every_n_games': double.nan,
        'some_future_knob': 7,
      });
      expect(t, GameTuning.defaults);
    });

    test('rounds fractional integers', () {
      expect(
        GameTuning.fromValues(const {'interstitial_every_n_games': 2.6})
            .interstitialEveryNGames,
        3,
      );
    });
  });

  group('forced ads switch (forced_ads_ios / forced_ads_android)', () {
    test('defaults: Android keeps today\'s ads, iOS starts without them', () {
      const t = GameTuning.defaults;
      expect(t.forcedAdsIos, isFalse);
      expect(t.forcedAdsAndroid, isTrue);
      expect(t.forcedAdsAllowedOn(TargetPlatform.iOS), isFalse);
      for (final p in TargetPlatform.values.where((p) => p != TargetPlatform.iOS)) {
        expect(t.forcedAdsAllowedOn(p), isTrue, reason: '$p');
      }
    });

    test('iOS off leaves Android on', () {
      final t = GameTuning.fromValues(const {'forced_ads_ios': false});
      expect(t.forcedAdsAllowedOn(TargetPlatform.iOS), isFalse);
      expect(t.forcedAdsAllowedOn(TargetPlatform.android), isTrue);
    });

    test('Android off leaves iOS as it was', () {
      final t = GameTuning.fromValues(
          const {'forced_ads_android': false, 'forced_ads_ios': true});
      expect(t.forcedAdsAllowedOn(TargetPlatform.android), isFalse);
      expect(t.forcedAdsAllowedOn(TargetPlatform.iOS), isTrue);
    });

    test('anything but a real bool keeps the platform default', () {
      for (final bad in <Object?>['false', 0, null, 'off', <int>[]]) {
        final t = GameTuning.fromValues({
          'forced_ads_ios': bad,
          'forced_ads_android': bad,
        });
        // Android: ads stay on (fail safe for income).
        expect(t.forcedAdsAndroid, isTrue, reason: '$bad');
        expect(t.forcedAdsIos, isFalse, reason: '$bad');
      }
    });

    test('the controls check is off unless the server says true', () {
      expect(GameTuning.defaults.firstGoalsEnabled, isFalse);
      expect(
        GameTuning.fromValues(const {'first_goals_enabled': true})
            .firstGoalsEnabled,
        isTrue,
      );
      expect(GameTuning.defaults.controlsCheckEnabled, isFalse);
      expect(GameTuning.knownKeys, contains('controls_check_enabled'));
      final on = GameTuning.fromValues(const {'controls_check_enabled': true});
      expect(on.controlsCheckEnabled, isTrue);
      expect(on, isNot(GameTuning.defaults));
      expect(
        GameTuning.fromValues(const {'controls_check_enabled': 1}),
        GameTuning.defaults,
      );
    });

    test('known keys include both switches', () {
      expect(GameTuning.knownKeys, contains('forced_ads_ios'));
      expect(GameTuning.knownKeys, contains('forced_ads_android'));
    });

    test('equality sees the switch', () {
      expect(
        GameTuning.fromValues(const {'forced_ads_android': false}),
        isNot(GameTuning.defaults),
      );
    });
  });

  group('Pro tab rating (pro_rating_android)', () {
    test('hidden by default and below 4.3', () {
      expect(GameTuning.defaults.proRatingAndroid, 0);
      expect(GameTuning.defaults.proRatingShownOn(TargetPlatform.android), isNull);
      expect(
        GameTuning.fromValues(const {'pro_rating_android': 4.2})
            .proRatingShownOn(TargetPlatform.android),
        isNull,
      );
    });

    test('shown from 4.3, Android only', () {
      final t = GameTuning.fromValues(const {'pro_rating_android': 4.3});
      expect(t.proRatingShownOn(TargetPlatform.android), 4.3);
      expect(t.proRatingShownOn(TargetPlatform.iOS), isNull);
    });

    test('clamped to 5 and junk falls back to hidden', () {
      expect(
        GameTuning.fromValues(const {'pro_rating_android': 9})
            .proRatingAndroid,
        5,
      );
      expect(
        GameTuning.fromValues(const {'pro_rating_android': '4.8'})
            .proRatingShownOn(TargetPlatform.android),
        isNull,
      );
      expect(GameTuning.knownKeys, contains('pro_rating_android'));
    });
  });

  group('TuningDocument.parse', () {
    test('drops malformed parts instead of throwing', () {
      final doc = TuningDocument.parse({
        'version': 4,
        'config': {
          'values': {'a': 1, 'b': 'text', 'c': true, 'd': null},
          'experiments': [
            'nonsense',
            {'key': 'one_variant', 'variants': [
              {'name': 'x', 'weight': 1},
            ]},
            {'key': 'ok', 'variants': [
              {'name': 'x', 'weight': 1},
              {'name': 'bad', 'weight': -1},
              {'name': 'y', 'weight': 1, 'values': {'assist_enabled': true}},
            ]},
          ],
        },
      });
      expect(doc.version, 4);
      expect(doc.values, {'a': 1, 'c': true});
      expect(doc.experiments, hasLength(1));
      expect(doc.experiments.single.variants.map((v) => v.name), ['x', 'y']);
    });

    test('non-map bodies give the empty document', () {
      expect(TuningDocument.parse(null).version, 0);
      expect(TuningDocument.parse([1, 2]).experiments, isEmpty);
      expect(TuningDocument.parse({'version': 3}).version, 0);
      expect(TuningDocument.tryDecode('{not json'), isNull);
    });
  });

  group('experiment assignment', () {
    test('FNV-1a matches the reference value the backend reimplements', () {
      // Published FNV-1a 32-bit test vectors.
      expect(fnv1a32(''), 0x811c9dc5);
      expect(fnv1a32('a'), 0xe40c292c);
      expect(fnv1a32('foobar'), 0xbf9cf968);
    });

    const experiment = TuningExperiment(key: 'assist_v1', variants: [
      TuningVariant(name: 'control', weight: 50),
      TuningVariant(name: 'assist', weight: 50),
    ]);

    test('is stable for an install', () {
      final first = experiment.variantFor('install-123')!.name;
      for (var i = 0; i < 5; i++) {
        expect(experiment.variantFor('install-123')!.name, first);
      }
    });

    test('splits a population close to the weights', () {
      var assist = 0;
      const n = 4000;
      for (var i = 0; i < n; i++) {
        if (experiment.variantFor('device-$i')!.name == 'assist') assist++;
      }
      expect(assist / n, closeTo(0.5, 0.04));
    });

    test('a zero-weight variant is never chosen', () {
      const lopsided = TuningExperiment(key: 'k', variants: [
        TuningVariant(name: 'never', weight: 0),
        TuningVariant(name: 'always', weight: 10),
      ]);
      for (var i = 0; i < 200; i++) {
        expect(lopsided.variantFor('d$i')!.name, 'always');
      }
    });

    test('no install id means no variant', () {
      expect(experiment.variantFor(''), isNull);
    });
  });

  group('TuningService', () {
    Map<String, Object?> body({
      int version = 2,
      Map<String, Object?> values = const {},
      List<Object?> experiments = const [],
    }) =>
        {
          'version': version,
          'config': {'values': values, 'experiments': experiments},
        };

    Map<String, Object?> assistExperiment({String audience = 'new'}) => {
          'key': 'assist_v1',
          'audience': audience,
          'variants': [
            {'name': 'control', 'weight': 0, 'values': {}},
            {'name': 'assist', 'weight': 1, 'values': {'assist_enabled': true}},
          ],
        };

    setUp(() => SharedPreferences.setMockInitialValues({}));

    test('starts on defaults with no cache and no network', () async {
      final s = TuningService.createForTest();
      await s.initialize(installId: 'i', gamesStarted: 0);
      expect(s.current, GameTuning.defaults);
      expect(s.version, 0);
      expect(s.variantLabel, isEmpty);
    });

    test('refresh applies, caches, and survives a restart offline', () async {
      final prefs = await SharedPreferences.getInstance();
      final s = TuningService.createForTest();
      await s.initialize(installId: 'i', gamesStarted: 5, prefs: prefs);
      await s.refresh(
        fetch: () async => body(values: {'interstitial_every_n_games': 3}),
        installId: 'i',
        gamesStarted: 5,
      );
      expect(s.current.interstitialEveryNGames, 3);
      expect(s.version, 2);

      final restarted = TuningService.createForTest();
      await restarted.initialize(installId: 'i', gamesStarted: 5, prefs: prefs);
      expect(restarted.current.interstitialEveryNGames, 3);
    });

    test('a failed or malformed fetch keeps what is in use', () async {
      final s = TuningService.createForTest();
      await s.initialize(installId: 'i', gamesStarted: 0);
      await s.refresh(
        fetch: () async => body(values: {'revive_coin_cost': 900}),
        installId: 'i',
        gamesStarted: 0,
      );
      await s.refresh(
          fetch: () async => null, installId: 'i', gamesStarted: 0);
      await s.refresh(
          fetch: () async => {'error': 'x'}, installId: 'i', gamesStarted: 0);
      await s.refresh(
          fetch: () async => throw Exception('offline'),
          installId: 'i',
          gamesStarted: 0);
      expect(s.current.reviveCoinCost, 900);
    });

    test('new install is enrolled and gets the variant values', () async {
      final s = TuningService.createForTest();
      await s.initialize(installId: 'fresh', gamesStarted: 0);
      await s.refresh(
        fetch: () async => body(experiments: [assistExperiment()]),
        installId: 'fresh',
        gamesStarted: 0,
      );
      expect(s.current.assistEnabled, isTrue);
      expect(s.variants, {'assist_v1': 'assist'});
      expect(s.variantLabel, 'assist_v1:assist');
    });

    test('an existing player is excluded from a new-players experiment, '
        'and stays excluded', () async {
      final prefs = await SharedPreferences.getInstance();
      final s = TuningService.createForTest();
      await s.initialize(installId: 'veteran', gamesStarted: 12, prefs: prefs);
      await s.refresh(
        fetch: () async => body(experiments: [assistExperiment()]),
        installId: 'veteran',
        gamesStarted: 12,
      );
      expect(s.current.assistEnabled, isFalse);
      expect(s.variants, isEmpty);
    });

    test('audience "all" enrols existing players too', () async {
      final s = TuningService.createForTest();
      await s.initialize(installId: 'veteran', gamesStarted: 12);
      await s.refresh(
        fetch: () async => body(experiments: [assistExperiment(audience: 'all')]),
        installId: 'veteran',
        gamesStarted: 12,
      );
      expect(s.current.assistEnabled, isTrue);
    });

    test('enrolment is sticky: re-weighting never moves a player', () async {
      final prefs = await SharedPreferences.getInstance();
      final s = TuningService.createForTest();
      await s.initialize(installId: 'p', gamesStarted: 0, prefs: prefs);
      await s.refresh(
        fetch: () async => body(experiments: [assistExperiment()]),
        installId: 'p',
        gamesStarted: 0,
      );
      expect(s.variants['assist_v1'], 'assist');

      // The operator flips the weights so every NEW player gets control.
      final flipped = {
        'key': 'assist_v1',
        'audience': 'new',
        'variants': [
          {'name': 'control', 'weight': 1, 'values': {}},
          {'name': 'assist', 'weight': 0, 'values': {'assist_enabled': true}},
        ],
      };
      await s.refresh(
        fetch: () async => body(experiments: [flipped]),
        installId: 'p',
        gamesStarted: 4,
      );
      expect(s.variants['assist_v1'], 'assist');
      expect(s.current.assistEnabled, isTrue);
    });

    test('a disabled experiment applies nothing', () async {
      final s = TuningService.createForTest();
      await s.initialize(installId: 'p', gamesStarted: 0);
      await s.refresh(
        fetch: () async => body(experiments: [
          {...assistExperiment(), 'enabled': false},
        ]),
        installId: 'p',
        gamesStarted: 0,
      );
      expect(s.current.assistEnabled, isFalse);
      expect(s.variants, isEmpty);
    });

    group('platform-scoped experiment', () {
      // The Android forced-ads test: 'ads_off' gets every new install.
      Map<String, Object?> androidAdsTest() => {
            'key': 'forced_ads_android_v1',
            'audience': 'new',
            'platform': 'android',
            'variants': [
              {'name': 'control', 'weight': 0, 'values': {}},
              {
                'name': 'ads_off',
                'weight': 1,
                'values': {'forced_ads_android': false},
              },
            ],
          };

      tearDown(() => debugDefaultTargetPlatformOverride = null);

      test('enrols installs on its platform', () async {
        debugDefaultTargetPlatformOverride = TargetPlatform.android;
        final s = TuningService.createForTest();
        await s.initialize(installId: 'p', gamesStarted: 0);
        await s.refresh(
          fetch: () async => body(experiments: [androidAdsTest()]),
          installId: 'p',
          gamesStarted: 0,
        );
        expect(s.variants, {'forced_ads_android_v1': 'ads_off'});
        expect(s.current.forcedAdsAndroid, isFalse);
      });

      test('leaves other platforms out and stores nothing', () async {
        debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
        final prefs = await SharedPreferences.getInstance();
        final s = TuningService.createForTest();
        await s.initialize(installId: 'p', gamesStarted: 0, prefs: prefs);
        await s.refresh(
          fetch: () async => body(experiments: [androidAdsTest()]),
          installId: 'p',
          gamesStarted: 0,
        );
        expect(s.variants, isEmpty);
        expect(s.variantLabel, isEmpty);
        expect(prefs.getString('tuning_exp_forced_ads_android_v1'), isNull);
      });

      test('an unknown platform value enrols nobody', () {
        const e = TuningExperiment(
          key: 'k',
          platform: 'windows_phone',
          variants: [
            TuningVariant(name: 'a', weight: 1),
            TuningVariant(name: 'b', weight: 1),
          ],
        );
        for (final p in TargetPlatform.values) {
          expect(e.appliesTo(p), isFalse, reason: '$p');
        }
      });

      test('no platform = every platform', () {
        final doc = TuningDocument.parse(body(experiments: [assistExperiment()]));
        final e = doc.experiments.single;
        expect(e.platform, isNull);
        expect(e.appliesTo(TargetPlatform.iOS), isTrue);
        expect(e.appliesTo(TargetPlatform.android), isTrue);
      });
    });

    test('variant values override the base values', () async {
      final s = TuningService.createForTest();
      await s.initialize(installId: 'p', gamesStarted: 0);
      await s.refresh(
        fetch: () async => body(
          values: {'assist_enabled': false, 'revive_coin_cost': 1200},
          experiments: [assistExperiment()],
        ),
        installId: 'p',
        gamesStarted: 0,
      );
      expect(s.current.assistEnabled, isTrue);
      expect(s.current.reviveCoinCost, 1200);
    });
  });
}
