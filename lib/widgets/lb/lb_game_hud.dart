import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/lb_motion.dart';
import 'package:snake_classic/game/effects/effect_curves.dart';
import 'package:snake_classic/game/engine/tick_result.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/l10n/catalog_l10n.dart';
import 'package:snake_classic/models/game_state.dart';
import 'package:snake_classic/models/power_up.dart';
import 'package:snake_classic/models/tournament.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/utils/upper_case.dart';

/// Largest text scale the gameplay HUD bands take. They are fixed-height
/// strips above and below the board (the board must never move), and their
/// text is glanceable readouts already sized for play; past this the
/// callouts and chips would spill onto the board. Everything off the
/// gameplay screen follows the app-wide 1.6x cap instead.
const double hudMaxTextScale = 1.3;

/// Gameplay top bar (Living Board screens 04–05): `LV n` on the left, the
/// combo chip in the middle (or the tournament badge when there is no
/// combo), the pause block on the right.
class LBGameTopBar extends StatelessWidget {
  const LBGameTopBar({
    super.key,
    required this.gameState,
    required this.onPause,
    this.pauseButtonKey,
    this.tournamentMode,
    this.tickEvents = const [],
    this.horizontalPadding,
  });

  final GameState gameState;
  final VoidCallback onPause;

  /// Side padding of the strip. Defaults to the screen gutter, which on a
  /// tablet includes the centered-column inset; a caller placing the bar in
  /// a narrow column (landscape control column) passes its own, or that
  /// inset swallows the whole row.
  final double? horizontalPadding;

  /// The events of the tick that produced [gameState] (the cubit state's
  /// `tickEvents`). The combo chip pops from these, never from diffing
  /// two states.
  final List<TickEvent> tickEvents;
  final Key? pauseButtonKey;
  final TournamentGameMode? tournamentMode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final cell = context.lbCell;
    final playing = gameState.status == GameStatus.playing;
    final maze = gameState.maze;
    // What stands where the level does: a maze's name, or Step mode's moves.
    final special = maze != null
        ? l10n.mazeName('${maze.number}')
        : gameState.movesLeft != null
        ? l10n.stepMoves(gameState.movesLeft!)
        : null;
    final levelStyle = LBText.button(
      p,
      color: (gameState.movesLeft ?? 9) <= 3 ? LB.bonk : p.lime,
      size: 14,
    ).copyWith(letterSpacing: 2);
    return SizedBox(
      height: cell * 2.4,
      child: MediaQuery.withClampedTextScaling(
        maxScaleFactor: hudMaxTextScale,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding ?? context.lbGutter,
          ),
          child: Row(
            children: [
              SizedBox(
                width: cell * 3.5,
                child: Semantics(
                  liveRegion: true,
                  label:
                      '${special ?? l10n.lbLevelShort('${gameState.level}')}, '
                      '${l10n.lbScoreLabel} ${gameState.score}',
                  excludeSemantics: true,
                  child: special == null
                      ? LBLevelLabel(level: gameState.level, style: levelStyle)
                      : _FitLine(
                          child: Text(
                            special,
                            maxLines: 1,
                            style: levelStyle,
                          ),
                        ),
                ),
              ),
              Expanded(
                child: Center(
                  // The chip springs in on its own (LBComboChip) and fades out
                  // here when the streak times out or breaks.
                  child: AnimatedSwitcher(
                    duration: LBMotion.of(context, LBMotion.base),
                    switchInCurve: LBMotion.easeOutSoft,
                    switchOutCurve: LBMotion.exit,
                    child: gameState.currentCombo >= 2
                        ? LBComboChip(
                            key: const ValueKey('combo'),
                            gameState: gameState,
                            tickEvents: tickEvents,
                          )
                        : tournamentMode != null
                        ? LBChip(
                            key: const ValueKey('tournament'),
                            label:
                                '${l10n.hudTournamentBadge} · '
                                '${tournamentMode!.localizedName(l10n).upper}',
                            kind: LBChipKind.gold,
                            icon: LBIcon.trophy,
                            height: 26,
                          )
                        : const SizedBox.shrink(key: ValueKey('none')),
                  ),
                ),
              ),
              SizedBox(
                width: cell * 3.5,
                child: Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: KeyedSubtree(
                    key: pauseButtonKey,
                    child: LBIconBlock(
                      icon: playing ? LBIcon.pause : LBIcon.play,
                      semanticLabel: playing
                          ? l10n.gamePauseGame
                          : l10n.gameResumeGame,
                      size: cell * 2,
                      // Looks 2 cells; takes taps across the 48 dp minimum.
                      minHitSize: 48,
                      onTap: onPause,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The combo chip with its decay warning: `×3 HOT · KEEP EATING`, turning
/// red with `EAT SOMETHING. NOW.` in the last 1.5 s before the streak
/// breaks. Springs in (LBMotion.springPop over `gentle`), pops again on each
/// streak step, and rests a little larger per step (capped at +12%, see
/// [EffectCurves.comboBaseScale]). Self-ticking, because the decay clock
/// advances between HUD rebuilds.
class LBComboChip extends StatefulWidget {
  const LBComboChip({
    super.key,
    required this.gameState,
    this.tickEvents = const [],
  });

  final GameState gameState;

  /// Events of the tick behind [gameState]; a bite that grows the streak
  /// pops the chip.
  final List<TickEvent> tickEvents;

  @override
  State<LBComboChip> createState() => _LBComboChipState();
}

class _LBComboChipState extends State<LBComboChip>
    with TickerProviderStateMixin {
  static const int _dangerMs = 1500;
  late final AnimationController _ticker = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 1),
  )..repeat();
  late final AnimationController _pop = AnimationController(
    vsync: this,
    duration: LBMotion.gentle,
  );

  /// Where the current pop springs from: small on entrance, near full size
  /// on a streak step.
  double _popFrom = .6;

  @override
  void initState() {
    super.initState();
    _pop.forward(from: 0);
  }

  @override
  void didUpdateWidget(LBComboChip oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Keyed on the tick (state identity), read from its events.
    if (identical(widget.gameState, oldWidget.gameState)) return;
    for (final e in widget.tickEvents) {
      if (e is FoodEatenEvent && e.newCombo >= 2) {
        _popFrom = .9;
        _pop.forward(from: 0);
        break;
      }
    }
  }

  @override
  void dispose() {
    _ticker.dispose();
    _pop.dispose();
    super.dispose();
  }

  /// Milliseconds left before the combo breaks, extrapolated with wall time
  /// between ticks (game time and wall time advance 1:1 in live play).
  int? _remainingMs() {
    final gs = widget.gameState;
    if (gs.currentCombo <= 0 || gs.gameMode == GameMode.zen) return null;
    var idle = gs.comboIdleMs;
    if (gs.status == GameStatus.playing &&
        gs.pausedAt == null &&
        gs.lastMoveTime != null) {
      idle += DateTime.now()
          .difference(gs.lastMoveTime!)
          .inMilliseconds
          .clamp(0, 1000);
    }
    return GameConstants.comboDecayMs - idle;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final combo = widget.gameState.currentCombo;
    final mult = '$combo';
    final reduced = LBMotion.reduced(context);
    return AnimatedBuilder(
      animation: Listenable.merge([_ticker, _pop]),
      builder: (context, _) {
        final remaining = _remainingMs();
        final danger = remaining != null && remaining <= _dangerMs;
        final label = danger
            ? l10n.lbComboDecay
            : combo >= 5
            ? l10n.lbComboFire(mult)
            : combo >= 3
            ? l10n.lbComboHot(mult)
            : l10n.lbComboWarm(mult);
        final popScale = reduced
            ? 1.0
            : EffectCurves.comboBaseScale(combo) *
                  (_pop.isAnimating
                      ? EffectCurves.comboPopScale(_pop.value, from: _popFrom)
                      : 1.0);
        final shake = danger
            ? math.sin(_ticker.value * math.pi * 16) * 1.5
            : 0.0;
        return Transform.translate(
          offset: Offset(shake, 0),
          child: Transform.scale(
            scale: popScale,
            child: LBChip(
              label: label,
              kind: danger ? LBChipKind.danger : LBChipKind.gold,
              icon: LBIcon.flame,
              height: 26,
            ),
          ),
        );
      },
    );
  }
}

/// The level meter above the board, which doubles as its top wall: the
/// snake meter (Dec 2026, see [LBMeter]). A little snake grows along the
/// wall with every bite; the next level waits at the far end as an apple.
///
/// A level-up is the snake eating that apple: it runs on to it, chomps
/// (crumbs fly), glows gold, and fades as the next level's snake appears
/// and a new apple drops into place. The `LV` label in the top bar pops at
/// the same moment ([LBLevelLabel]), and the info row under the board says
/// which level began.
class LBLevelWall extends StatefulWidget {
  const LBLevelWall({
    super.key,
    required this.gameState,
    required this.width,
    this.tickEvents = const [],
  });

  final GameState gameState;
  final double width;

  /// Events of the tick behind [gameState]; a [LeveledUpEvent] starts the
  /// level-up.
  final List<TickEvent> tickEvents;

  /// Height the meter takes above the board, for the screen's layout.
  static double heightOf(BuildContext context) => LBMeter.heightOf(context);

  /// The level-up, end to end.
  static const Duration levelUpDuration = Duration(milliseconds: 1500);

  @override
  State<LBLevelWall> createState() => _LBLevelWallState();
}

class _LBLevelWallState extends State<LBLevelWall>
    with TickerProviderStateMixin {
  /// The snake's length as drawn, eased toward the level's progress.
  late final AnimationController _grow = AnimationController(
    vsync: this,
    duration: LBMotion.lingering,
  );
  late Animation<double> _length = AlwaysStoppedAnimation(
    widget.gameState.levelProgress,
  );

  late final AnimationController _levelUp = AnimationController(
    vsync: this,
    duration: LBLevelWall.levelUpDuration,
    value: 1,
  );

  /// The idle slither.
  late final AnimationController _slither = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3600),
  );

  /// The snake's length when the level-up began, and the level it left.
  double _levelUpFrom = 0;
  int _levelBefore = 1;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (LBMotion.reduced(context)) {
      _slither.stop();
    } else if (!_slither.isAnimating) {
      _slither.repeat();
    }
  }

  @override
  void didUpdateWidget(LBLevelWall oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (identical(widget.gameState, oldWidget.gameState)) return;
    final target = widget.gameState.levelProgress;
    final leveled = widget.tickEvents.any((e) => e is LeveledUpEvent);
    if (leveled && !LBMotion.reduced(context)) {
      _levelUpFrom = _levelUp.isAnimating ? 0 : _length.value;
      _levelBefore = oldWidget.gameState.level;
      _grow.stop();
      _length = AlwaysStoppedAnimation(target);
      _levelUp.forward(from: 0);
      return;
    }
    if ((target - _length.value).abs() < 1e-6) return;
    if (LBMotion.reduced(context) || _levelUp.isAnimating) {
      _length = AlwaysStoppedAnimation(target);
      return;
    }
    _length = Tween(begin: _length.value, end: target).animate(
      CurvedAnimation(parent: _grow, curve: Curves.easeInOutCubic),
    );
    _grow.forward(from: 0);
  }

  @override
  void dispose() {
    _grow.dispose();
    _levelUp.dispose();
    _slither.dispose();
    super.dispose();
  }

  static double _phase(double t, double from, double to) =>
      ((t - from) / (to - from)).clamp(0.0, 1.0);

  @override
  Widget build(BuildContext context) {
    final p = context.lb;
    final gs = widget.gameState;
    return Semantics(
      label: gs.maze != null
          ? '${gs.mazeEaten}/${gs.maze!.target}'
          : gs.isStep
          ? AppLocalizations.of(context)!.stepMoves(gs.movesLeft!)
          : AppLocalizations.of(context)!.lbLevelShort('${gs.level}'),
      child: RepaintBoundary(
        child: SizedBox(
          width: widget.width,
          height: LBMeter.heightOf(context),
          child: AnimatedBuilder(
            animation: Listenable.merge([_grow, _levelUp, _slither]),
            builder: (context, _) {
              final wave = _slither.value * 2 * math.pi;
              final t = _levelUp.value;
              if (t >= 1) {
                return CustomPaint(
                  painter: LBSnakeMeterPainter.level(
                    palette: p,
                    // Step mode counts its apples; the meter runs down.
                    level: gs.isStep
                        ? gs.stepEaten
                        : gs.maze == null
                        ? gs.level
                        : gs.mazeEaten,
                    goal: gs.maze?.target,
                    progress: _length.value,
                    wave: wave,
                  ),
                );
              }
              // .00–.18 run on to the apple · .18–.34 chomp · .20–.60
              // crumbs · .30–.65 gold glow · .60–.80 the fed snake fades ·
              // .70–1 the next apple drops in · .75–1 the new snake appears.
              final run = LBMotion.easeOutSoft.transform(_phase(t, 0, .18));
              final glowT = _phase(t, .30, .65);
              return CustomPaint(
                painter: LBSnakeMeterPainter.level(
                  palette: p,
                  level: _levelBefore,
                  progress: _length.value,
                  oldProgress: _levelUpFrom + (1 - _levelUpFrom) * run,
                  wave: wave,
                  levelUp: true,
                  beat: LBMeterBeat(
                    chomp: Curves.easeIn.transform(_phase(t, .18, .34)),
                    burst: _phase(t, .20, .60),
                    glow: math.sin(math.pi * glowT),
                    oldFade: Curves.easeIn.transform(_phase(t, .60, .80)),
                    newIn: Curves.easeOut.transform(_phase(t, .75, 1)),
                    appleDrop: t < .70
                        ? 0
                        : LBMotion.springSoft.transform(_phase(t, .70, 1)),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

/// `LV n` in the gameplay top bar: pops (a quick scale-up in gold, then
/// settles back to lime) when the level changes, in step with the meter's
/// flare.
class LBLevelLabel extends StatefulWidget {
  const LBLevelLabel({super.key, required this.level, required this.style});

  final int level;
  final TextStyle style;

  @override
  State<LBLevelLabel> createState() => _LBLevelLabelState();
}

class _LBLevelLabelState extends State<LBLevelLabel>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pop = AnimationController(
    vsync: this,
    duration: LBMotion.slow,
    value: 1,
  );

  @override
  void didUpdateWidget(LBLevelLabel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.level > oldWidget.level && !LBMotion.reduced(context)) {
      // Lands with the meter's flare (a quarter into its beat).
      _pop.forward(from: -.35);
    }
  }

  @override
  void dispose() {
    _pop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = AppLocalizations.of(context)!.lbLevelShort('${widget.level}');
    return AnimatedBuilder(
      animation: _pop,
      builder: (context, child) {
        final t = _pop.value.clamp(0.0, 1.0);
        if (t >= 1 || _pop.value < 0) {
          return Text(text, maxLines: 1, style: widget.style);
        }
        // Up to 1.35x by a third of the way, then a soft settle.
        final up = t < .3 ? LBMotion.easeOutSoft.transform(t / .3) : 1.0;
        final down = t < .3 ? 0.0 : LBMotion.springSoft.transform((t - .3) / .7);
        final scale = 1 + .35 * up - .35 * down;
        final gold = t < .3 ? up : 1 - down;
        return Transform.scale(
          scale: scale,
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            text,
            maxLines: 1,
            style: widget.style.copyWith(
              color: Color.lerp(widget.style.color, LB.gold, gold),
            ),
          ),
        );
      },
    );
  }
}

/// The strip under the board: what is running (power-up, Time Attack clock,
/// Survival lives) on the left, `LEN n · SPEED` on the right. Self-ticking so
/// countdowns move between ticks.
class LBGameInfoRow extends StatefulWidget {
  const LBGameInfoRow({
    super.key,
    required this.gameState,
    this.showJoke = true,
    this.callout,
    this.horizontalPadding,
    this.stacked = false,
    this.raceGap,
    this.dailyBest,
  });

  final GameState gameState;

  /// Race Your Best: points ahead of or behind the rival right now, asked
  /// every frame; null means this run sets the pace. Null callback = no race.
  final int? Function()? raceGap;

  /// Set on the shared daily board, instead of [raceGap]: the player's best
  /// there today before this run, 0 on the first try.
  final int? dailyBest;

  /// For the narrow landscape column: length and speed on their own line, so
  /// the readouts and pickup hints below get the full width.
  final bool stacked;

  /// Side padding; defaults to the screen gutter. See
  /// [LBGameTopBar.horizontalPadding].
  final double? horizontalPadding;

  /// A short-lived event line (level up, life lost…) shown in place of the
  /// power-up readout while it is non-null.
  final ValueListenable<String?>? callout;

  /// Room for the power-up's secondary line (swipe players, no controls).
  final bool showJoke;

  @override
  State<LBGameInfoRow> createState() => _LBGameInfoRowState();
}

class _LBGameInfoRowState extends State<LBGameInfoRow>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ticker = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 1),
  )..repeat();

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  static String speedLabel(AppLocalizations l10n, int gameSpeed) {
    if (gameSpeed >= 280) return l10n.gbSpeedNormal;
    if (gameSpeed >= 230) return l10n.gbSpeedFast;
    if (gameSpeed >= 180) return l10n.gbSpeedFaster;
    if (gameSpeed >= 130) return l10n.gbSpeedBlazing;
    if (gameSpeed >= 80) return l10n.gbSpeedInsane;
    return l10n.gbSpeedMax;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final gs = widget.gameState;
    return SizedBox(
      height: context.lbCell * (widget.stacked ? 3 : 2),
      child: MediaQuery.withClampedTextScaling(
        maxScaleFactor: hudMaxTextScale,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: widget.horizontalPadding ?? context.lbGutter,
          ),
          child: AnimatedBuilder(
            animation: Listenable.merge([_ticker, widget.callout]),
            builder: (context, _) {
              final left = <Widget>[];
              final callout = widget.callout?.value;
              if (gs.gameMode.timeLimit != null) {
                final s = gs.timeAttackSecondsRemaining;
                final low = s <= 10;
                left.add(
                  _Readout(
                    text: '${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}',
                    color: low ? LB.bonk : LB.gold,
                    icon: LBIcon.hourglass,
                  ),
                );
              }
              if (gs.initialLives > 1) {
                left.add(
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (var i = 0; i < gs.initialLives; i++)
                        Padding(
                          padding: const EdgeInsetsDirectional.only(end: 3),
                          child: LBPixelIcon(
                            LBIcon.heart,
                            cell: 2.6,
                            color: i < gs.livesRemaining
                                ? LB.bonk
                                : LB.bonk.withValues(alpha: .25),
                          ),
                        ),
                    ],
                  ),
                );
              }
              if (gs.maze case final maze?) {
                left.add(
                  _Readout(
                    text: '${gs.mazeEaten}/${maze.target}',
                    color: p.lime,
                    icon: LBIcon.apple,
                  ),
                );
              }
              final active = gs.activePowerUps
                  .where((x) => !x.isExpired)
                  .toList();
              final raceGap = widget.raceGap;
              if (raceGap != null && callout == null) {
                final gap = raceGap();
                left.add(
                  _Readout(
                    text: gap == null
                        ? l10n.raceSetPace
                        : gap > 0
                            ? l10n.raceAhead('$gap')
                            : gap < 0
                                ? l10n.raceBehind('${-gap}')
                                : l10n.raceEven,
                    color: gap == null || gap >= 0 ? p.lime : LB.gold,
                    icon: LBIcon.flame,
                  ),
                );
              }
              final dailyBest = widget.dailyBest;
              if (dailyBest != null && callout == null) {
                left.add(
                  _Readout(
                    text: dailyBest > 0
                        ? l10n.dailyBoardBest('$dailyBest')
                        : l10n.dailyBoardTitle.upper,
                    color: p.lime,
                    icon: LBIcon.trophy,
                  ),
                );
              }
              if (callout != null) {
                // Two lines: callouts ("COMBO MISSED · IT HAPPENS") are short
                // jokes that lose the punchline to an ellipsis on one line.
                // The row is two cells tall, so the second line costs no
                // height and the board does not move.
                left.add(
                  Text(
                    callout,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: LBText.button(
                      p,
                      color: p.lime,
                      size: 12.5,
                    ).copyWith(letterSpacing: 1.6, height: 1.2),
                  ),
                );
              } else if (active.isNotEmpty) {
                left.add(
                  _PowerUpReadout(
                    powerUp: active.last,
                    oneLine: gs.rewindReady || left.isNotEmpty,
                    speedPaysDouble: gs.speedPaysDouble,
                    showJoke: widget.showJoke && left.isEmpty && !gs.rewindReady,
                  ),
                );
              }
              if (gs.rewindReady && callout == null) {
                left.add(
                  _Readout(
                    text: l10n.lbRewindReady,
                    color: PowerUpType.rewind.color,
                    icon: LBIcon.restart,
                  ),
                );
              }
              final readouts = Wrap(
                spacing: 14,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: left,
              );
              final lengthAndSpeed = Text(
                gs.isStep
                    ? l10n.lbHudLen('${gs.snake.length}')
                    : '${l10n.lbHudLen('${gs.snake.length}')} · ${speedLabel(l10n, gs.gameSpeed).upper}',
                maxLines: 1,
                style: LBText.label(
                  p,
                  color: p.inkMuted,
                ).copyWith(fontSize: 10.5, letterSpacing: 1.6),
              );
              if (widget.stacked) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    lengthAndSpeed,
                    const SizedBox(height: 6),
                    Expanded(child: readouts),
                  ],
                );
              }
              // At most half the strip, or a long "TAILLE 128 · FULGURANTE"
              // leaves the readouts no room with large system text.
              return LayoutBuilder(
                builder: (context, box) => Row(
                  children: [
                    Expanded(child: readouts),
                    const SizedBox(width: 10),
                    ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: box.maxWidth / 2),
                      child: _FitLine(child: lengthAndSpeed),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _Readout extends StatelessWidget {
  const _Readout({required this.text, required this.color, required this.icon});

  final String text;
  final Color color;
  final LBIcon icon;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      LBPixelIcon(icon, cell: 2.6, color: color),
      const SizedBox(width: 6),
      Flexible(
        child: _FitLine(
          child: Text(
            text,
            maxLines: 1,
            style: LBText.button(
              context.lb,
              color: color,
              size: 13,
            ).copyWith(fontFeatures: const [FontFeature.tabularFigures()]),
          ),
        ),
      ),
    ],
  );
}

/// One line that shrinks when the room beside `LEN · SPEED` runs out (long
/// languages with large system text) instead of overflowing or breaking a
/// word. Full size whenever it fits.
class _FitLine extends StatelessWidget {
  const _FitLine({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => FittedBox(
    fit: BoxFit.scaleDown,
    alignment: AlignmentDirectional.centerStart,
    child: child,
  );
}

class _PowerUpReadout extends StatelessWidget {
  const _PowerUpReadout({
    required this.powerUp,
    required this.oneLine,
    required this.showJoke,
    required this.speedPaysDouble,
  });

  final ActivePowerUp powerUp;

  /// Another readout shares the strip, so this one has a single line even
  /// for the longer "ending" text.
  final bool oneLine;
  final bool showJoke;
  final bool speedPaysDouble;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final secs = powerUp.remainingTime.inSeconds + 1;
    final ending = powerUp.remainingTime.inSeconds < 5;
    final (
      String name,
      String full,
      String joke,
      LBIcon icon,
    ) = switch (powerUp.type) {
      PowerUpType.invincibility => (
        l10n.puInvincibility,
        l10n.lbPowerInvincible('$secs'),
        l10n.lbPowerInvincibleLine,
        LBIcon.shield,
      ),
      PowerUpType.speedBoost => (
        l10n.puSpeedBoost,
        speedPaysDouble
            ? l10n.lbPowerSpeedDouble('$secs')
            : l10n.lbPowerSpeed('$secs'),
        speedPaysDouble ? '' : l10n.lbPowerSpeedLine,
        LBIcon.bolt,
      ),
      PowerUpType.slowMotion => (
        l10n.puSlowMotion,
        l10n.lbPowerSlow('$secs'),
        l10n.lbPowerSlowLine,
        LBIcon.hourglass,
      ),
      PowerUpType.scoreMultiplier => (
        l10n.puScoreMultiplier,
        l10n.lbPowerScore('$secs'),
        '',
        LBIcon.star,
      ),
      PowerUpType.magnet => (
        l10n.puMagnet,
        l10n.lbPowerMagnet('$secs'),
        '',
        LBIcon.target,
      ),
      // Never active (held as GameState.rewindReady); here for the switch.
      PowerUpType.rewind => (
        l10n.puRewind,
        l10n.lbRewindReady,
        '',
        LBIcon.restart,
      ),
    };
    // The ending line uses the chip's short name (SPEED, SLOW-MO…): the
    // full catalogue name ("SCORE MULTIPLIER ENDING · 3") ran ~30 dp past
    // the room beside LEN · SPEED on a 384 dp phone.
    final short = full.contains(' · ')
        ? full.split(' · ').first
        : name.upper;
    final label = ending ? l10n.lbPowerEnding(short, '$secs') : full;
    final color = ending ? LB.bonk : LB.gold;
    final singleLine = oneLine || !ending;
    final text = Text(
      label,
      maxLines: singleLine ? 1 : 2,
      overflow: TextOverflow.ellipsis,
      style: LBText.button(
        p,
        color: color,
        size: 12.5,
      ).copyWith(letterSpacing: 1.6, height: 1.2),
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        LBPixelIcon(icon, cell: 2.6, color: color),
        const SizedBox(width: 6),
        Flexible(flex: 3, child: singleLine ? _FitLine(child: text) : text),
        if (showJoke && joke.isNotEmpty && !ending) ...[
          const SizedBox(width: 10),
          Flexible(
            flex: 2,
            child: Text(
              joke.upper,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: LBText.label(
                p,
                color: LB.gold.withValues(alpha: .7),
              ).copyWith(fontSize: 8.5),
            ),
          ),
        ],
      ],
    );
  }
}
