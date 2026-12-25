import 'dart:math';

import 'package:snake_classic/models/game_state.dart';
import 'package:snake_classic/models/power_up.dart';

/// Level-up perk draft (Dec 2026 features plan, track 3).
///
/// At levels 5, 10 and 15 the run pauses and the player picks one of three
/// perks. Each perk is an existing power-up with a longer clock, so the
/// draft adds a choice, not a new mechanic:
/// - [shield]: a held Rewind (the next crash goes back 2 s instead);
/// - [slow]: Slow Motion for 20 s;
/// - [doublePoints]: Score Multiplier for 20 s;
/// - [magnet]: Magnet for 20 s.
///
/// Behind the game-tuning knob `perk_draft_enabled` (experiment
/// `perk_draft_v1`). Never in tournaments or the first three games.
enum Perk {
  shield,
  slow,
  doublePoints,
  magnet;

  /// Stable id for analytics.
  String get id => switch (this) {
        Perk.shield => 'shield',
        Perk.slow => 'slow',
        Perk.doublePoints => 'double_points',
        Perk.magnet => 'magnet',
      };

  PowerUpType get powerUp => switch (this) {
        Perk.shield => PowerUpType.rewind,
        Perk.slow => PowerUpType.slowMotion,
        Perk.doublePoints => PowerUpType.scoreMultiplier,
        Perk.magnet => PowerUpType.magnet,
      };
}

class PerkDraft {
  PerkDraft._();

  /// Levels that open a draft.
  static const levels = [5, 10, 15];

  /// The draft levels when the first one comes early (tuning
  /// `perk_draft_first_level`): 3 gives 3, 6, 10, 15. Only 8% of new
  /// players reached level 5 on day 0 (Dec 2026).
  static List<int> levelsFrom(int first) =>
      first >= levels.first ? levels : [first, first + 3, 10, 15];

  /// How long the timed perks last.
  static const perkDuration = Duration(seconds: 20);

  /// The draft level crossed by going from [fromLevel] to [toLevel], or
  /// null. A bite that jumps several thresholds opens one draft (the
  /// highest), so the player is never stacked with pickers.
  static int? levelCrossed(
    int fromLevel,
    int toLevel, {
    List<int> at = levels,
  }) {
    int? crossed;
    for (final l in at) {
      if (fromLevel < l && toLevel >= l) crossed = l;
    }
    return crossed;
  }

  /// Three different perks in random order. The shield is left out while
  /// the run already holds a Rewind (a second one would do nothing) and in
  /// PerfectGame (going back over your own trail is fatal there).
  static List<Perk> choices(GameState state, {Random? random}) {
    final noShield =
        state.rewindReady || state.gameMode.enforcesNoRevisit;
    final pool = [
      for (final p in Perk.values)
        if (!(p == Perk.shield && noShield)) p,
    ]..shuffle(random ?? Random());
    return pool.take(3).toList();
  }

  /// [state] with [perk] applied. Timed perks start now; picking one whose
  /// power-up is already running replaces it, so the clock is the longer.
  static GameState apply(GameState state, Perk perk, {DateTime? now}) {
    if (perk == Perk.shield) return state.copyWith(rewindReady: true);
    return state.copyWith(
      activePowerUps: [
        for (final p in state.activePowerUps)
          if (p.type != perk.powerUp || p.isExpired) p,
        ActivePowerUp(
          type: perk.powerUp,
          activatedAt: now,
          duration: perkDuration,
        ),
      ],
    );
  }
}
