import 'dart:convert';

import 'package:flutter/foundation.dart';

/// Game tuning values: pacing, adaptive assist, ad cadence and revive price.
///
/// The backend publishes a JSON document (`GET /game-tuning`, edited on the
/// dashboard's Game tuning page) and this class is the only reader of it.
/// Every value is clamped to a range the game is known to be playable in, and
/// anything missing, malformed or out of range falls back to the built-in
/// default below. The defaults are exactly what the game did before tuning
/// existed, so a device that never reaches the server plays as it always has.
///
/// Keep [knownKeys] and the dashboard's reference table
/// (snake-classic-backend/dashboard/src/routes/(dashboard)/game-tuning) in
/// step when adding a knob.
class GameTuning {
  const GameTuning({
    this.assistEnabled = false,
    this.assistMaxLevel = 3,
    this.assistWindowRuns = 5,
    this.assistEarlyDeathSeconds = 15,
    this.assistSpeedStepMs = 25,
    this.assistRampStep = 0.15,
    this.assistBestScoreCap = 500,
    this.onboardingStartSpeedMs = 380,
    this.interstitialEveryNGames = 2,
    this.interstitialMinGapSeconds = 90,
    this.reviveCoinCost = 1500,
    this.sleightherEnabled = true,
    this.sleightherStart = defaultSleightherStart,
    this.sleightherEnd = defaultSleightherEnd,
    this.goldenAppleChance = defaultGoldenAppleChance,
    this.dietBerryChance = defaultDietBerryChance,
    this.newPowerUpsEnabled = true,
    this.perkDraftEnabled = false,
    this.forcedAdsIos = false,
    this.forcedAdsAndroid = true,
    this.proRatingAndroid = 0,
    this.firstPowerUpSeconds = 12,
    this.levelGiftEnabled = true,
    this.speedBoostDoublePoints = true,
    this.beginnerWallHoldMs = 160,
    this.perkDraftFirstLevel = 5,
    this.controlsCheckEnabled = false,
    this.firstGoalsEnabled = false,
  });

  /// Adaptive assist on/off. Off by default: the first rollout is an A/B
  /// experiment that turns it on for half of new installs.
  final bool assistEnabled;

  /// Strongest assist level (0-3). 0 keeps tracking but applies nothing.
  final int assistMaxLevel;

  /// How many recent runs the assist level is computed from.
  final int assistWindowRuns;

  /// A run shorter than this (seconds) counts as an early death.
  final int assistEarlyDeathSeconds;

  /// Milliseconds added to the starting tick per assist level.
  final int assistSpeedStepMs;

  /// How much each assist level softens the speed ramp (0-0.3).
  final double assistRampStep;

  /// No assist once the player's best score reaches this.
  final int assistBestScoreCap;

  /// Starting tick for the first three (onboarding) games on Normal.
  final int onboardingStartSpeedMs;

  /// Game-over interstitial cadence (every N games).
  final int interstitialEveryNGames;

  /// Minimum seconds between two interstitials.
  final int interstitialMinGapSeconds;

  /// Coin price of the first revive / continue in a run.
  final int reviveCoinCost;

  /// Sleighther (limited free winter theme) kill switch. False hides the
  /// theme everywhere at once, and anyone wearing it falls back.
  final bool sleightherEnabled;

  /// First local day Sleighther is available, as yyyymmdd.
  final int sleightherStart;

  /// LAST local day Sleighther is available (inclusive), as yyyymmdd.
  final int sleightherEnd;

  /// Share of food spawns that are a golden apple (rare, 100 points, gone
  /// after a few seconds). 0 turns the food off.
  final double goldenAppleChance;

  /// Share of food spawns that are a diet berry (shrinks the snake by 3,
  /// never below 3). Only rolled once the snake is long enough to shrink.
  /// 0 turns the food off.
  final double dietBerryChance;

  /// Magnet and Rewind power-ups (Dec 2026) can spawn. False keeps the
  /// original four.
  final bool newPowerUpsEnabled;

  /// Level-up perk draft (pick 1 of 3 perks at levels 5, 10 and 15). Off
  /// by default: experiment `perk_draft_v1` turns it on for half of new
  /// installs.
  final bool perkDraftEnabled;

  /// Forced ads (banner, interstitial, the game-over ad, App Open) per
  /// platform. Off = none of those on that platform; the opt-in rewarded
  /// ads (2x coins, revive, ...) stay. Owner, Dec 2026: iOS earned ~$1 a
  /// month in ads, so forced ads there cost ratings for nothing.
  ///
  /// iOS defaults OFF (from the release after 9.2.0): a brand-new install has
  /// no cached document, and with an "on" default its first seconds (the
  /// first impression the switch exists to protect) could load a banner
  /// before the fetch said off. The dashboard can still turn it on. Android
  /// defaults on: exactly the ads every earlier build showed.
  final bool forcedAdsIos;
  final bool forcedAdsAndroid;

  /// The Google Play rating the Pro tab may quote, typed in by the owner on
  /// the dashboard (Play has no API for the aggregate). 0 = unset. The app
  /// shows it only at or above [proRatingMinShown], on Android only.
  final double proRatingAndroid;

  /// Seconds of play after which the first power-up of a run appears for
  /// certain (the normal roll is a coin flip every 25 s, and 47% of players
  /// never met one, Dec 2026). 0 = off. Never in tournaments.
  final int firstPowerUpSeconds;

  /// A level-up drops a power-up on the board. Never in tournaments.
  final bool levelGiftEnabled;

  /// Speed Boost pays 2x points while it runs (it does not stack with the
  /// Score Multiplier). Never in tournaments.
  final bool speedBoostDoublePoints;

  /// How long a move into a wall is held in the first
  /// [beginnerWallGames] games, so a new player can still turn away. Shorter
  /// than the normal late-turn hold = the normal hold. Never in tournaments.
  final int beginnerWallHoldMs;

  /// First level that opens the perk draft (5 = the original 5/10/15). Has
  /// no effect while [perkDraftEnabled] is false.
  final int perkDraftFirstLevel;

  /// Ask "How do the controls feel?" once on an early game over
  /// (ControlsCheck). Off by default: turn it on through an experiment.
  final bool controlsCheckEnabled;

  /// Shows the six first goals on game over, in NEXT UP's place, until they
  /// are done. The skin they earn does not depend on this.
  final bool firstGoalsEnabled;

  /// Games started on this device that count as "new player" for
  /// [beginnerWallHoldMs].
  static const int beginnerWallGames = 5;

  /// Below this the rating is not worth quoting (owner, 2026-12-17).
  static const double proRatingMinShown = 4.3;

  /// The rating to show on the Pro tab for [platform], or null.
  double? proRatingShownOn(TargetPlatform platform) =>
      platform == TargetPlatform.android &&
              proRatingAndroid >= proRatingMinShown
          ? proRatingAndroid
          : null;

  /// [forcedAdsIos] / [forcedAdsAndroid] for [platform]; true elsewhere
  /// (nothing else shows ads).
  bool forcedAdsAllowedOn(TargetPlatform platform) => switch (platform) {
        TargetPlatform.iOS => forcedAdsIos,
        TargetPlatform.android => forcedAdsAndroid,
        _ => true,
      };

  /// Built-in food rates (Dec 2026 food track): about 1 spawn in 40 is a
  /// golden apple and 1 in 20 a diet berry. Unlike the older knobs these are
  /// the rates this build ships with, so the server can only dial them.
  static const double defaultGoldenAppleChance = 0.025;
  static const double defaultDietBerryChance = 0.05;
  static const double maxGoldenAppleChance = 0.10;
  static const double maxDietBerryChance = 0.15;

  /// Built-in Sleighther window: Dec 15 2026 through Jan 1 2027, local.
  static const int defaultSleightherStart = 20261215;
  static const int defaultSleightherEnd = 20270101;

  /// Range a yyyymmdd knob is clamped to.
  static const int minYmd = 20260101;
  static const int maxYmd = 20991231;

  static const GameTuning defaults = GameTuning();

  static const Set<String> knownKeys = {
    'assist_enabled',
    'assist_max_level',
    'assist_window_runs',
    'assist_early_death_s',
    'assist_speed_step_ms',
    'assist_ramp_step',
    'assist_best_score_cap',
    'onboarding_start_speed_ms',
    'interstitial_every_n_games',
    'interstitial_min_gap_s',
    'revive_coin_cost',
    'sleighther_enabled',
    'sleighther_start',
    'sleighther_end',
    'golden_apple_chance',
    'diet_berry_chance',
    'new_power_ups_enabled',
    'perk_draft_enabled',
    'forced_ads_ios',
    'forced_ads_android',
    'pro_rating_android',
    'first_power_up_s',
    'level_gift_enabled',
    'speed_boost_double_points',
    'beginner_wall_hold_ms',
    'perk_draft_first_level',
    'controls_check_enabled',
    'first_goals_enabled',
  };

  /// Builds tuning from a flat `{key: number|bool}` map, clamping each value
  /// and falling back to the default for anything missing or of the wrong
  /// type. Unknown keys are ignored (a newer dashboard may know more knobs
  /// than this build).
  factory GameTuning.fromValues(Map<String, Object?> values) {
    const d = defaults;
    return GameTuning(
      assistEnabled: _bool(values['assist_enabled'], d.assistEnabled),
      assistMaxLevel: _int(values['assist_max_level'], d.assistMaxLevel, 0, 3),
      assistWindowRuns:
          _int(values['assist_window_runs'], d.assistWindowRuns, 2, 10),
      assistEarlyDeathSeconds: _int(
          values['assist_early_death_s'], d.assistEarlyDeathSeconds, 5, 60),
      assistSpeedStepMs:
          _int(values['assist_speed_step_ms'], d.assistSpeedStepMs, 0, 40),
      assistRampStep:
          _double(values['assist_ramp_step'], d.assistRampStep, 0, 0.3),
      assistBestScoreCap: _int(
          values['assist_best_score_cap'], d.assistBestScoreCap, 0, 100000),
      onboardingStartSpeedMs: _int(values['onboarding_start_speed_ms'],
          d.onboardingStartSpeedMs, 300, 450),
      interstitialEveryNGames: _int(values['interstitial_every_n_games'],
          d.interstitialEveryNGames, 1, 10),
      interstitialMinGapSeconds: _int(values['interstitial_min_gap_s'],
          d.interstitialMinGapSeconds, 30, 600),
      reviveCoinCost:
          _int(values['revive_coin_cost'], d.reviveCoinCost, 100, 10000),
      sleightherEnabled:
          _bool(values['sleighther_enabled'], d.sleightherEnabled),
      sleightherStart: _ymd(values['sleighther_start'], d.sleightherStart),
      sleightherEnd: _ymd(values['sleighther_end'], d.sleightherEnd),
      goldenAppleChance: _double(values['golden_apple_chance'],
          d.goldenAppleChance, 0, maxGoldenAppleChance),
      dietBerryChance: _double(values['diet_berry_chance'], d.dietBerryChance,
          0, maxDietBerryChance),
      newPowerUpsEnabled:
          _bool(values['new_power_ups_enabled'], d.newPowerUpsEnabled),
      perkDraftEnabled:
          _bool(values['perk_draft_enabled'], d.perkDraftEnabled),
      forcedAdsIos: _bool(values['forced_ads_ios'], d.forcedAdsIos),
      forcedAdsAndroid:
          _bool(values['forced_ads_android'], d.forcedAdsAndroid),
      proRatingAndroid:
          _double(values['pro_rating_android'], d.proRatingAndroid, 0, 5),
      firstPowerUpSeconds: _int(values['first_power_up_s'], d.firstPowerUpSeconds, 0, 60),
      levelGiftEnabled: _bool(values['level_gift_enabled'], d.levelGiftEnabled),
      speedBoostDoublePoints: _bool(values['speed_boost_double_points'], d.speedBoostDoublePoints),
      beginnerWallHoldMs: _int(values['beginner_wall_hold_ms'], d.beginnerWallHoldMs, 0, 800),
      perkDraftFirstLevel: _int(values['perk_draft_first_level'], d.perkDraftFirstLevel, 2, 5),
      controlsCheckEnabled: _bool(values['controls_check_enabled'], d.controlsCheckEnabled),
      firstGoalsEnabled: _bool(values['first_goals_enabled'], d.firstGoalsEnabled),
    );
  }

  /// A yyyymmdd date knob: a whole number naming a real calendar day inside
  /// [minYmd]..[maxYmd], else [fallback] (20261332 or 2026-12-15 as a
  /// string never move the window).
  static int _ymd(Object? raw, int fallback) {
    if (raw is! num || raw.isNaN || raw.isInfinite || raw != raw.roundToDouble()) {
      return fallback;
    }
    final v = raw.toInt();
    if (v < minYmd || v > maxYmd) return fallback;
    return dateFromYmd(v) == null ? fallback : v;
  }

  /// The local midnight that starts day [ymd] (yyyymmdd), or null when it
  /// isn't a real calendar day.
  static DateTime? dateFromYmd(int ymd) {
    final y = ymd ~/ 10000, m = ymd ~/ 100 % 100, d = ymd % 100;
    if (m < 1 || m > 12 || d < 1 || d > 31) return null;
    final date = DateTime(y, m, d);
    return date.year == y && date.month == m && date.day == d ? date : null;
  }

  static bool _bool(Object? raw, bool fallback) => raw is bool ? raw : fallback;

  static int _int(Object? raw, int fallback, int min, int max) {
    if (raw is! num || raw.isNaN || raw.isInfinite) return fallback;
    return raw.round().clamp(min, max);
  }

  static double _double(Object? raw, double fallback, double min, double max) {
    if (raw is! num || raw.isNaN || raw.isInfinite) return fallback;
    return raw.toDouble().clamp(min, max);
  }

  @override
  bool operator ==(Object other) =>
      other is GameTuning &&
      other.assistEnabled == assistEnabled &&
      other.assistMaxLevel == assistMaxLevel &&
      other.assistWindowRuns == assistWindowRuns &&
      other.assistEarlyDeathSeconds == assistEarlyDeathSeconds &&
      other.assistSpeedStepMs == assistSpeedStepMs &&
      other.assistRampStep == assistRampStep &&
      other.assistBestScoreCap == assistBestScoreCap &&
      other.onboardingStartSpeedMs == onboardingStartSpeedMs &&
      other.interstitialEveryNGames == interstitialEveryNGames &&
      other.interstitialMinGapSeconds == interstitialMinGapSeconds &&
      other.reviveCoinCost == reviveCoinCost &&
      other.sleightherEnabled == sleightherEnabled &&
      other.sleightherStart == sleightherStart &&
      other.sleightherEnd == sleightherEnd &&
      other.goldenAppleChance == goldenAppleChance &&
      other.dietBerryChance == dietBerryChance &&
      other.newPowerUpsEnabled == newPowerUpsEnabled &&
      other.perkDraftEnabled == perkDraftEnabled &&
      other.forcedAdsIos == forcedAdsIos &&
      other.forcedAdsAndroid == forcedAdsAndroid &&
      other.proRatingAndroid == proRatingAndroid &&
      other.firstPowerUpSeconds == firstPowerUpSeconds &&
      other.levelGiftEnabled == levelGiftEnabled &&
      other.speedBoostDoublePoints == speedBoostDoublePoints &&
      other.beginnerWallHoldMs == beginnerWallHoldMs &&
      other.perkDraftFirstLevel == perkDraftFirstLevel &&
      other.controlsCheckEnabled == controlsCheckEnabled &&
      other.firstGoalsEnabled == firstGoalsEnabled;

  @override
  int get hashCode => Object.hashAll([
        assistEnabled,
        assistMaxLevel,
        assistWindowRuns,
        assistEarlyDeathSeconds,
        assistSpeedStepMs,
        assistRampStep,
        assistBestScoreCap,
        onboardingStartSpeedMs,
        interstitialEveryNGames,
        interstitialMinGapSeconds,
        reviveCoinCost,
        sleightherEnabled,
        sleightherStart,
        sleightherEnd,
        goldenAppleChance,
        dietBerryChance,
        newPowerUpsEnabled,
        perkDraftEnabled,
        forcedAdsIos,
        forcedAdsAndroid,
        proRatingAndroid,
        firstPowerUpSeconds,
        levelGiftEnabled,
        speedBoostDoublePoints,
        beginnerWallHoldMs,
        perkDraftFirstLevel,
        controlsCheckEnabled,
        firstGoalsEnabled,
      ]);
}

/// One experiment from the tuning document.
class TuningExperiment {
  const TuningExperiment({
    required this.key,
    required this.variants,
    this.newPlayersOnly = false,
    this.enabled = true,
    this.platform,
  });

  final String key;
  final List<TuningVariant> variants;

  /// `platform: "android"` / `"ios"`: only installs on that platform are
  /// enrolled; the others are left out entirely (no variant, nothing stored),
  /// so an Android-only test never labels iPhones. Null = every platform.
  /// Builds up to 9.2.0 (99) ignore it and enrol everyone.
  final String? platform;

  /// Whether an install on [target] takes part.
  bool appliesTo(TargetPlatform target) => switch (platform) {
        null => true,
        'android' => target == TargetPlatform.android,
        'ios' => target == TargetPlatform.iOS,
        // Unknown value: nobody, rather than everybody.
        _ => false,
      };

  /// `audience: "new"` — only installs that had not started a game when
  /// they first saw this experiment are enrolled. Everyone else keeps the
  /// base values, so the comparison is between two groups of new players.
  final bool newPlayersOnly;
  final bool enabled;

  int get totalWeight => variants.fold(0, (sum, v) => sum + v.weight);

  /// The variant for [installId]: a stable hash of `key:installId` placed on
  /// the cumulative weights. Stable across launches and app versions, so a
  /// player never switches group, and the backend can recompute any
  /// install's group from telemetry with the same function.
  TuningVariant? variantFor(String installId) {
    final total = totalWeight;
    if (total <= 0 || installId.isEmpty) return null;
    final bucket = fnv1a32('$key:$installId') % total;
    var cumulative = 0;
    for (final v in variants) {
      cumulative += v.weight;
      if (bucket < cumulative) return v;
    }
    return variants.last;
  }
}

class TuningVariant {
  const TuningVariant({
    required this.name,
    required this.weight,
    this.values = const {},
  });

  final String name;
  final int weight;
  final Map<String, Object?> values;
}

/// The parsed tuning document.
class TuningDocument {
  const TuningDocument({
    this.version = 0,
    this.values = const {},
    this.experiments = const [],
  });

  final int version;
  final Map<String, Object?> values;
  final List<TuningExperiment> experiments;

  static const TuningDocument empty = TuningDocument();

  /// Parses the `GET /game-tuning` body (`{version, config: {values,
  /// experiments}}`). Malformed parts are dropped, never thrown: a broken
  /// document must degrade to the defaults, not to a crash at launch.
  static TuningDocument parse(Object? body) {
    if (body is! Map) return empty;
    final version = body['version'];
    final config = body['config'];
    if (config is! Map) return empty;

    final experiments = <TuningExperiment>[];
    final rawExperiments = config['experiments'];
    if (rawExperiments is List) {
      for (final raw in rawExperiments) {
        final parsed = _parseExperiment(raw);
        if (parsed != null) experiments.add(parsed);
      }
    }

    return TuningDocument(
      version: version is int ? version : 0,
      values: _flatValues(config['values']),
      experiments: experiments,
    );
  }

  static TuningDocument? tryDecode(String? json) {
    if (json == null || json.isEmpty) return null;
    try {
      return parse(jsonDecode(json));
    } catch (_) {
      return null;
    }
  }

  static TuningExperiment? _parseExperiment(Object? raw) {
    if (raw is! Map) return null;
    final key = raw['key'];
    final rawVariants = raw['variants'];
    if (key is! String || key.isEmpty || rawVariants is! List) return null;

    final variants = <TuningVariant>[];
    for (final v in rawVariants) {
      if (v is! Map) continue;
      final name = v['name'];
      final weight = v['weight'];
      if (name is! String || name.isEmpty || weight is! num || weight < 0) {
        continue;
      }
      variants.add(TuningVariant(
        name: name,
        weight: weight.round(),
        values: _flatValues(v['values']),
      ));
    }
    if (variants.length < 2) return null;

    return TuningExperiment(
      key: key,
      variants: variants,
      newPlayersOnly: raw['audience'] == 'new',
      enabled: raw['enabled'] != false,
      platform: raw['platform'] is String ? raw['platform'] as String : null,
    );
  }

  static Map<String, Object?> _flatValues(Object? raw) {
    if (raw is! Map) return const {};
    final out = <String, Object?>{};
    raw.forEach((k, v) {
      if (k is String && (v is num || v is bool)) out[k] = v;
    });
    return out;
  }
}

/// 32-bit FNV-1a over the UTF-8 bytes of [input]. Small, stable and easy to
/// reimplement server-side (C#: uint hash = 2166136261; foreach byte:
/// hash ^= b; hash *= 16777619).
int fnv1a32(String input) {
  var hash = 0x811c9dc5;
  for (final b in utf8.encode(input)) {
    hash ^= b;
    hash = (hash * 0x01000193) & 0xFFFFFFFF;
  }
  return hash;
}
