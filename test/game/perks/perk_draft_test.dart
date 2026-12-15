import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/game/perks/perk_draft.dart';
import 'package:snake_classic/models/power_up.dart';
import 'package:snake_classic/services/tuning/game_tuning.dart';
import 'package:snake_classic/utils/constants.dart';

import '../engine/sim_test_utils.dart';

/// Level-up perk draft (Dec 2026 features plan, track 3).
void main() {
  group('levelCrossed', () {
    test('opens at 5, 10 and 15 only', () {
      expect(PerkDraft.levelCrossed(4, 5), 5);
      expect(PerkDraft.levelCrossed(9, 10), 10);
      expect(PerkDraft.levelCrossed(14, 15), 15);
      expect(PerkDraft.levelCrossed(5, 6), isNull);
      expect(PerkDraft.levelCrossed(15, 16), isNull);
      expect(PerkDraft.levelCrossed(1, 4), isNull);
    });

    test('a bite over several thresholds opens one draft, the highest', () {
      expect(PerkDraft.levelCrossed(4, 11), 10);
    });

    test('custom levels (debug test mode)', () {
      expect(PerkDraft.levelCrossed(1, 2, at: const [2, 3, 4]), 2);
    });
  });

  group('choices', () {
    test('three different perks', () {
      final state = makeState(snake: makeSnake());
      for (var seed = 0; seed < 20; seed++) {
        final c = PerkDraft.choices(state, random: Random(seed));
        expect(c, hasLength(3));
        expect(c.toSet(), hasLength(3));
      }
    });

    test('no shield while a Rewind is held, or in PerfectGame', () {
      final holding = makeState(snake: makeSnake()).copyWith(rewindReady: true);
      final perfect =
          makeState(snake: makeSnake(), gameMode: GameMode.perfectGame);
      for (var seed = 0; seed < 20; seed++) {
        expect(PerkDraft.choices(holding, random: Random(seed)),
            isNot(contains(Perk.shield)));
        expect(PerkDraft.choices(perfect, random: Random(seed)),
            isNot(contains(Perk.shield)));
      }
    });

    test('every perk can come up', () {
      final state = makeState(snake: makeSnake());
      final seen = <Perk>{};
      for (var seed = 0; seed < 40; seed++) {
        seen.addAll(PerkDraft.choices(state, random: Random(seed)));
      }
      expect(seen, Perk.values.toSet());
    });
  });

  group('apply', () {
    final now = DateTime(2026, 12, 15, 12);

    test('shield holds a Rewind', () {
      final s = PerkDraft.apply(makeState(snake: makeSnake()), Perk.shield);
      expect(s.rewindReady, isTrue);
      expect(s.activePowerUps, isEmpty);
    });

    test('timed perks run their power-up for 20 s', () {
      for (final perk in [Perk.slow, Perk.doublePoints, Perk.magnet]) {
        final s = PerkDraft.apply(makeState(snake: makeSnake()), perk, now: now);
        final p = s.activePowerUps.single;
        expect(p.type, perk.powerUp);
        expect(p.duration, PerkDraft.perkDuration);
        expect(p.activatedAt, now);
      }
    });

    test('replaces the same power-up already running, keeps others', () {
      final state = makeState(
        snake: makeSnake(),
        activePowerUps: [
          ActivePowerUp(type: PowerUpType.magnet, duration: const Duration(seconds: 2)),
          ActivePowerUp(type: PowerUpType.speedBoost),
        ],
      );
      final s = PerkDraft.apply(state, Perk.magnet, now: DateTime.now());
      expect(s.activePowerUps.map((p) => p.type),
          unorderedEquals([PowerUpType.speedBoost, PowerUpType.magnet]));
      expect(
          s.activePowerUps.firstWhere((p) => p.type == PowerUpType.magnet).duration,
          PerkDraft.perkDuration);
      expect(s.hasMagnet, isTrue);
    });
  });

  test('tuning: off by default, the experiment turns it on', () {
    expect(GameTuning.defaults.perkDraftEnabled, isFalse);
    expect(GameTuning.knownKeys, contains('perk_draft_enabled'));
    expect(GameTuning.fromValues({'perk_draft_enabled': true}).perkDraftEnabled,
        isTrue);
  });
}
