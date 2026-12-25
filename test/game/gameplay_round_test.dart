import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/game/engine/late_turn_grace.dart';
import 'package:snake_classic/game/engine/snake_simulation.dart';
import 'package:snake_classic/game/engine/tick_result.dart';
import 'package:snake_classic/game/perks/perk_draft.dart';
import 'package:snake_classic/l10n/app_localizations_en.dart';
import 'package:snake_classic/models/food.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/models/power_up.dart';
import 'package:snake_classic/services/mode_suggestion.dart';
import 'package:snake_classic/services/pickup_hints.dart';
import 'package:snake_classic/services/tuning/game_tuning.dart';
import 'package:snake_classic/utils/constants.dart';

import 'engine/sim_test_utils.dart';

/// The Dec 2026 gameplay round: pickups that explain themselves, a certain
/// first power-up, Speed Boost that pays, a softer wall, mode suggestions.
void main() {
  int bite({required bool pays, required List<PowerUpType> active}) {
    final s = makeState(
      snake: makeSnake(head: const Position(5, 5)),
      food: foodAt(const Position(6, 5)),
      activePowerUps: [for (final t in active) ActivePowerUp(type: t)],
    ).copyWith(speedPaysDouble: pays);
    return SnakeSimulation().step(s).nextState!.score;
  }

  test('Speed Boost pays double, only when the run says so, never 4x', () {
    expect(bite(pays: true, active: [PowerUpType.speedBoost]), 20);
    expect(bite(pays: false, active: [PowerUpType.speedBoost]), 10);
    expect(
      bite(pays: true, active: [PowerUpType.speedBoost, PowerUpType.scoreMultiplier]),
      20,
    );
  });

  test('the certain power-up always comes; gentle never gives Speed Boost', () {
    final sim = SnakeSimulation();
    final s = makeState(snake: makeSnake());
    for (var i = 0; i < 200; i++) {
      expect(sim.spawnPowerUp(s, gentle: true)!.type, isNot(PowerUpType.speedBoost));
    }
  });

  test('wall hold: longer for beginners, normal otherwise', () {
    expect(LateTurnGrace.wallHoldMs(300, 450), 450);
    expect(LateTurnGrace.wallHoldMs(300, 0), LateTurnGrace.holdMs(300));
  });

  test('perk levels', () {
    expect(PerkDraft.levelsFrom(5), PerkDraft.levels);
    expect(PerkDraft.levelsFrom(3), [3, 6, 10, 15]);
  });

  test('tuning: defaults, clamps, off switches', () {
    const d = GameTuning.defaults;
    expect(d.firstPowerUpSeconds, 12);
    expect(d.perkDraftFirstLevel, 5);
    final t = GameTuning.fromValues(const {
      'first_power_up_s': 0,
      'level_gift_enabled': false,
      'speed_boost_double_points': false,
      'beginner_wall_hold_ms': 9999,
      'perk_draft_first_level': 1,
    });
    expect(t.firstPowerUpSeconds, 0);
    expect(t.levelGiftEnabled, isFalse);
    expect(t.speedBoostDoublePoints, isFalse);
    expect(t.beginnerWallHoldMs, 800);
    expect(t.perkDraftFirstLevel, 2);
  });

  test('a pickup explains itself three times, then stays quiet', () async {
    SharedPreferences.setMockInitialValues({});
    await PickupHints.instance.load();
    final l10n = AppLocalizationsEn();
    final e = PowerUpCollectedEvent(
      PowerUp(position: const Position(1, 1), type: PowerUpType.magnet),
    );
    for (var i = 0; i < PickupHints.timesShown; i++) {
      expect(PickupHints.instance.take(e, l10n), l10n.hintMagnet);
    }
    expect(PickupHints.instance.take(e, l10n), isNull);
    expect(
      PickupHints.instance.take(
        FoodEatenEvent(
          food: foodAt(const Position(1, 1), type: FoodType.normal),
          basePoints: 10,
          awardedPoints: 10,
          newCombo: 1,
          newMultiplier: 1,
          comboTierIncreased: false,
        ),
        l10n,
      ),
      isNull,
    );
  });

  test('mode tip: after a few Classic runs, never for a mode played', () async {
    SharedPreferences.setMockInitialValues({});
    final got = <GameMode?>[];
    for (var i = 0; i < 7; i++) {
      got.add(await ModeSuggestion.onRunFinished(GameMode.classic));
    }
    expect(got, [null, null, null, null, GameMode.powerUpMadness, GameMode.powerUpMadness, null]);
    await ModeSuggestion.onRunFinished(GameMode.multiFood);
    for (var i = 0; i < 5; i++) {
      expect(await ModeSuggestion.onRunFinished(GameMode.classic), isNull);
    }
  });
}
