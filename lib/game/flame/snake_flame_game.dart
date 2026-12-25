import 'dart:math' as math;

import 'package:flame/components.dart';
import 'package:flame/flame.dart';
import 'package:flame/game.dart';
import 'package:flutter/widgets.dart';
import 'package:snake_classic/game/effects/effect_curves.dart';
import 'package:snake_classic/game/effects/tail_shed.dart';
import 'package:snake_classic/game/engine/tick_result.dart';
import 'package:snake_classic/game/flame/rendering/game_board_painter.dart'
    show BoardSprites;
import 'package:snake_classic/design/lb_tokens.dart' show LB;
import 'package:snake_classic/game/flame/components/board_effects_component.dart';
import 'package:snake_classic/game/flame/components/game_particles_component.dart';
import 'package:snake_classic/game/flame/components/legacy_board_component.dart';
import 'package:snake_classic/game/flame/components/snake_trail_component.dart';
import 'package:snake_classic/models/food.dart';
import 'package:snake_classic/models/game_state.dart' as model;
import 'package:snake_classic/models/power_up.dart';
import 'package:snake_classic/presentation/bloc/game/game_state.dart';
import 'package:snake_classic/presentation/bloc/premium/premium_cubit.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/game/flame/rendering/particles.dart'
    show ParticleConfig;

/// The Flame engine root for single-player gameplay.
///
/// The [GameCubit] still owns the tick loop and the [SnakeSimulation]; this
/// game receives each emitted [GameCubitState] via [syncState] and renders it.
/// Smooth inter-tick movement (and the crash death-lunge) are computed natively
/// in [update]. The component tree is: board (legacy painter reuse) → snake
/// trail → explosion particles, all in a fixed-resolution pixel-space camera
/// ([GameConstants.cellSize] px per cell) matching the legacy renderer.
class SnakeFlameGame extends FlameGame {
  SnakeFlameGame({
    required this.initialCubitState,
    required this.initialTheme,
    required this.initialPremiumState,
    this.initialTrailSystemEnabled = true,
    this.initialSnapMovement = false,
  }) {
    final gs = initialCubitState.gameState;
    boardWidth = gs?.boardWidth ?? 20;
    boardHeight = gs?.boardHeight ?? 20;
    cubitState = initialCubitState;
    theme = initialTheme;
    premiumState = initialPremiumState;
    trailSystemEnabled = initialTrailSystemEnabled;
    snapMovement = initialSnapMovement;
  }

  final GameCubitState initialCubitState;
  final GameTheme initialTheme;
  final PremiumState initialPremiumState;
  final bool initialTrailSystemEnabled;
  final bool initialSnapMovement;

  late int boardWidth;
  late int boardHeight;

  /// Latest synced state. Components read these each frame.
  late GameCubitState cubitState;
  late GameTheme theme;
  late PremiumState premiumState;
  late bool trailSystemEnabled;

  /// Render at committed cells only — no inter-tick glide. See the
  /// device preference of the same name for why a player wants this.
  late bool snapMovement;

  /// Localized label above the ghost score digits; set by the host widget,
  /// which has the BuildContext this game lacks.
  String ghostScoreLabel = 'SCORE';

  model.GameState? get gameState => cubitState.gameState;
  model.GameState? get previousGameState => cubitState.previousGameState;

  double get worldWidth => boardWidth * GameConstants.cellSize;
  double get worldHeight => boardHeight * GameConstants.cellSize;

  /// Smooth 0..1 progress between [previousGameState] and [gameState] for the
  /// current tick (or the eased death-lunge while crashed).
  double moveProgress = 0;
  double _elapsedSinceTick = 0;

  // Crash death-lunge clock (one-shot, ~200ms, matches the legacy lunge).
  // Keeps accumulating past the lunge — it doubles as the clock for the
  // rest of the in-world death sequence below.
  bool _lunging = false;
  double _lungeElapsed = 0;

  /// Seconds since the crash started, or null when not crashed. The board
  /// painter uses this to time the impact-star flash at the crash cell.
  double? get crashElapsedOrNull => _lunging ? _lungeElapsed : null;

  // ---- In-world death sequence -----------------------------------------
  // Timeline (seconds since crash): 0-0.2 lunge → 0.2-0.55 the body
  // blinks white three times → 0.55-1.5 segments disintegrate tail-to-
  // head, each emitting a small dust poof as it vanishes. The board
  // component reads [deathFlashAlpha] and [deathKeepCount] every frame;
  // the crash banner (chrome) only appears after this plays out.
  static const double _deathFlashStart = 0.2;
  static const double _deathFlashEnd = 0.55;
  static const double _deathDisintegrateEnd = 1.5;
  static const int _keepAll = 1 << 30;

  /// White-blink alpha over the snake body during the flash phase.
  double deathFlashAlpha = 0;

  /// How many leading segments (head first) of the fatal snake are still
  /// visible. [_keepAll] outside the disintegrate phase.
  int deathKeepCount = _keepAll;
  int _deathPoofEmitted = 0;

  // Last gameState processed for event detection (mirrors the legacy widget's
  // oldWidget.gameState comparison).
  model.GameState? _lastProcessed;

  GameParticlesComponent? _particles;
  BoardEffectsComponent? _effects;

  /// Reduce motion (the OS "remove animations" flag), set by the host
  /// widget, which has the MediaQuery. Turns the motion effects off (eat
  /// pop, grow ripple, pickup / crash rings, ghost score bump).
  bool reducedMotion = false;

  /// Seconds of rendered game time. Advances only while the engine runs
  /// (it is stopped while paused), so every motion effect is timed from it
  /// and freezes with the board.
  double fxClock = 0;

  /// Swallow length: the food slips into the neck and is gone.
  static final double _rippleSeconds =
      EffectCurves.swallowDuration.inMicroseconds /
          Duration.microsecondsPerSecond;
  double _rippleStart = -1e9;

  /// Tick duration of the state being synced (for timing the swallow to
  /// the end of the head's glide).
  int? cubitStateTickMs;

  /// Colour of the food being swallowed (seen travelling inside the body).
  Color swallowColor = LB.apple;

  static Color _swallowColorOf(FoodType type) => switch (type) {
        FoodType.normal => LB.apple,
        FoodType.bonus => LB.gold,
        FoodType.special => const Color(0xFFB98CFF),
        FoodType.goldenApple => LB.gold,
        FoodType.dietBerry => const Color(0xFF7A6BFF),
      };

  /// Tail pieces a diet berry took off, shrinking away behind the snake.
  final TailShed tailShed = TailShed();

  /// A soft gold band down the body after a golden apple.
  static const double _goldSweepSeconds = 1.0;
  double _goldSweepStart = -1e9;
  double? get goldSweepT {
    if (reducedMotion) return null;
    final t = (fxClock - _goldSweepStart) / _goldSweepSeconds;
    return t >= 0 && t < 1 ? t : null;
  }

  /// Slow Motion (icy) and Speed Boost show on the snake itself; both ease
  /// in and out over about a third of a second, so nothing snaps.
  double slowFx = 0;
  double speedFx = 0;

  /// Food the Magnet pulled this tick slides from here to the mouth.
  Offset? magnetFrom;

  static double _ease(double v, bool on, double dt) =>
      (v + (on ? dt : -dt) / .35).clamp(0.0, 1.0);

  /// Grow-ripple progress 0..1 after a bite, or null when no ripple runs.
  double? get growRippleT {
    if (reducedMotion) return null;
    final t = (fxClock - _rippleStart) / _rippleSeconds;
    return t >= 0 && t < 1 ? t : null;
  }

  /// Generated pickup/effect art, decoded once per game instance. Null until
  /// loaded (and stays null if loading fails) — the board painter falls back
  /// to procedural shapes, so a missing/corrupt asset can never break a run.
  BoardSprites? boardSprites;

  @override
  Future<void> onLoad() async {
    camera = CameraComponent.withFixedResolution(
      world: world,
      width: worldWidth,
      height: worldHeight,
    );
    camera.viewfinder
      ..anchor = Anchor.topLeft
      ..position = Vector2.zero();

    await _loadBoardSprites();

    _particles = GameParticlesComponent();
    _effects = BoardEffectsComponent();
    await world.addAll([
      LegacyBoardComponent(),
      SnakeTrailComponent(),
      _particles!,
      _effects!,
    ]);
  }

  Future<void> _loadBoardSprites() async {
    try {
      final images = Flame.images;
      final loaded = await Future.wait([
        images.load('food/food_apple.png'),
        images.load('food/food_golden.png'),
        images.load('food/food_star.png'),
        images.load('powerups/powerup_speed.png'),
        images.load('powerups/powerup_shield.png'),
        images.load('powerups/powerup_coin.png'),
        images.load('powerups/powerup_slow.png'),
        images.load('effects/food_shadow.png'),
        images.load('effects/impact_star.png'),
        images.load('food/food_golden_apple.png'),
        images.load('food/food_diet_berry.png'),
        images.load('powerups/powerup_magnet.png'),
        images.load('powerups/powerup_rewind.png'),
      ]);
      boardSprites = BoardSprites(
        foodApple: loaded[0],
        foodGolden: loaded[1],
        foodStar: loaded[2],
        powerUpSpeed: loaded[3],
        powerUpShield: loaded[4],
        powerUpCoin: loaded[5],
        powerUpSlow: loaded[6],
        foodShadow: loaded[7],
        impactStar: loaded[8],
        foodGoldenApple: loaded[9],
        foodDietBerry: loaded[10],
        powerUpMagnet: loaded[11],
        powerUpRewind: loaded[12],
      );
    } catch (e) {
      debugPrint('SnakeFlameGame: sprite load failed, using procedural '
          'rendering: $e');
    }
  }

  /// Push the latest cubit state, theme and cosmetics into the game. A new
  /// [model.GameState] object restarts the inter-tick interpolation clock and
  /// triggers explosion/collection particle bursts.
  void syncState(
    GameCubitState newState,
    GameTheme newTheme,
    PremiumState newPremiumState, {
    required bool trailEnabled,
    bool snapMovement = false,
  }) {
    theme = newTheme;
    this.snapMovement = snapMovement;
    premiumState = newPremiumState;
    trailSystemEnabled = trailEnabled;

    final incoming = newState.gameState;
    if (!identical(incoming, _lastProcessed)) {
      _syncPickupEffects(newState, incoming);
      cubitStateTickMs = newState.tickDurationMs;
      _emitEventParticles(newState.tickEvents, _lastProcessed, incoming);
      _lastProcessed = incoming;
      // Restart the inter-tick interpolation clock ONLY when a new tick
      // actually committed. Tick emits stamp a fresh previousGameState;
      // mid-tick emits — the periodic power-up spawn, armed power-up
      // activation — swap the gameState object WITHOUT moving the snake,
      // and resetting the clock for those snapped the rendered snake back
      // toward previousGameState and re-ran the cell animation (a visible
      // rollback every time a power-up appeared on the board).
      if (!identical(newState.previousGameState, _interpolationBasis)) {
        _interpolationBasis = newState.previousGameState;
        _elapsedSinceTick = 0;
      }
    }
    cubitState = newState;

    // Battery: while the game is paused the board is frozen behind the pause
    // overlay, so there's nothing to animate — stop the engine's update/render
    // loop entirely instead of redrawing the whole board at 60fps. The last
    // rendered frame stays on screen (the frozen board), and resuming to any
    // non-paused state restarts the loop. We don't pause on crashed/game-over
    // because the death-lunge and explosion particles still need to animate.
    final isPaused = incoming?.status == model.GameStatus.paused;
    if (isPaused && !paused) {
      pauseEngine();
    } else if (!isPaused && paused) {
      resumeEngine();
    }
  }

  /// Pickup effects that follow the snake from tick to tick.
  void _syncPickupEffects(GameCubitState s, model.GameState? incoming) {
    final prev = s.previousGameState;
    // Only a tick moves the snake (a power-up appearing does not).
    if (identical(prev, _interpolationBasis)) return;
    magnetFrom = null;
    var shed = 0;
    for (final e in s.tickEvents) {
      if (e is! FoodEatenEvent) continue;
      shed = e.shrunkBy;
      final from = e.pulledFrom;
      if (from != null) {
        magnetFrom = Offset(from.x.toDouble(), from.y.toDouble());
      }
      if (e.food.type == FoodType.goldenApple) _goldSweepStart = fxClock;
    }
    if (reducedMotion ||
        prev == null ||
        incoming == null ||
        incoming.status != model.GameStatus.playing ||
        identical(prev, incoming) ||
        prev.livesRemaining != incoming.livesRemaining) {
      tailShed.clear(); // crash, respawn, rewind
      return;
    }
    tailShed.onTick(prev.snake.body, incoming.snake.body,
        shed: shed, now: fxClock);
  }

  /// The previousGameState of the last tick whose interpolation we started.
  /// Tick emits (and only tick emits) replace previousGameState, so identity
  /// change here == "a new tick committed".
  model.GameState? _interpolationBasis;

  /// Emit particle bursts for this tick. Food / power-up bursts come straight
  /// from the simulation's [TickEvent]s carried on the cubit state — the
  /// events know exactly which food was eaten and where, so there is no
  /// state-diffing (and no way to disagree with the cubit or the screen
  /// about what happened). Crash bursts keep a status diff because the crash
  /// emit happens outside the tick path and carries no events.
  void _emitEventParticles(
    List<TickEvent> events,
    model.GameState? previous,
    model.GameState? current,
  ) {
    final particles = _particles;
    if (particles == null || current == null) return;

    for (final event in events) {
      switch (event) {
        case FoodEatenEvent():
          final at = _cellCenter(event.food.position.x, event.food.position.y);
          // No particle burst or sparks (owner: too fast, distracting). The
          // food is gulped at the mouth and a lump travels down the body.
          if (reducedMotion) {
            particles.emitAt(at, _foodConfig(event.food.type));
          } else {
            // The drawn head reaches the food one glide later (the painter
            // keeps the food there and shrinks it into the mouth meanwhile),
            // so the swallow starts when the mouth actually closes on it.
            final glide = snapMovement
                ? 0.0
                : (cubitStateTickMs ?? current.gameSpeed) / 1000.0;
            swallowColor = _swallowColorOf(event.food.type);
            _rippleStart = fxClock + glide;
          }
        case PowerUpCollectedEvent():
          final at =
              _cellCenter(event.powerUp.position.x, event.powerUp.position.y);
          particles.emitAt(at, _powerUpConfig(event.powerUp.type));
          if (!reducedMotion) {
            _effects?.pickupRing(at, event.powerUp.type.color, fxClock);
          }
        default:
          break;
      }
    }

    // Crash.
    if (previous != null &&
        current.status == model.GameStatus.crashed &&
        previous.status != model.GameStatus.crashed &&
        current.crashPosition != null) {
      final c = current.crashPosition!;
      particles.emitAt(_cellCenter(c.x, c.y), ParticleConfig.explosion);
    }
  }

  Offset _cellCenter(int x, int y) => Offset(
        x * GameConstants.cellSize + GameConstants.cellSize / 2,
        y * GameConstants.cellSize + GameConstants.cellSize / 2,
      );

  ParticleConfig _foodConfig(FoodType type) => switch (type) {
        FoodType.normal => ParticleConfig.appleFoodExplosion,
        FoodType.bonus => ParticleConfig.bonusFoodExplosion,
        FoodType.special => ParticleConfig.specialFoodExplosion,
        FoodType.goldenApple => ParticleConfig.specialFoodExplosion,
        FoodType.dietBerry => ParticleConfig.appleFoodExplosion,
      };

  ParticleConfig _powerUpConfig(PowerUpType type) => switch (type) {
        PowerUpType.speedBoost => ParticleConfig.speedBoostCollection,
        PowerUpType.invincibility => ParticleConfig.invincibilityCollection,
        PowerUpType.scoreMultiplier => ParticleConfig.scoreMultiplierCollection,
        PowerUpType.slowMotion => ParticleConfig.slowMotionCollection,
        PowerUpType.magnet => ParticleConfig.scoreMultiplierCollection,
        PowerUpType.rewind => ParticleConfig.invincibilityCollection,
      };

  @override
  void update(double dt) {
    super.update(dt);
    fxClock += dt;
    final gs = gameState;
    if (gs == null) return;
    slowFx = _ease(slowFx, gs.hasSlowMotion, dt);
    speedFx = _ease(speedFx, gs.hasSpeedBoost, dt);

    // Crashed: run the eased death-lunge once. Wall deaths lunge only partway
    // so the head presses into the wall instead of being clipped away.
    if (gs.status == model.GameStatus.crashed) {
      if (!_lunging) {
        _lunging = true;
        _lungeElapsed = 0;
        _deathPoofEmitted = gs.snake.length;
      }
      _lungeElapsed += dt;
      final lungeT = (_lungeElapsed / 0.2).clamp(0.0, 1.0);
      final target =
          gs.crashReason == model.CrashReason.wallCollision ? 0.5 : 1.0;
      moveProgress = Curves.easeOut.transform(lungeT) * target;
      _updateCrashShake();
      _updateDeathSequence(gs);
      return;
    }
    _lunging = false;
    deathFlashAlpha = 0;
    deathKeepCount = _keepAll;
    _clearCrashShake();

    if (gs.status != model.GameStatus.playing) {
      moveProgress = 0;
      return;
    }

    // Interpolate over the tick duration snapshotted at emit time — NOT the
    // live gameSpeed getter. The getter jumps the instant a speed power-up is
    // collected/expires, which used to move this denominator under an
    // in-flight interpolation and visibly slide the snake back toward its
    // previous cell (slowMotion) or snap it forward (speedBoost/level-up).
    final tickSeconds = (cubitState.tickDurationMs ?? gs.gameSpeed) / 1000.0;
    _elapsedSinceTick += dt;
    // Snap movement: the head is drawn at the cell it is IN, never on the
    // way to the next one. The board painter treats a progress of 1.0 as
    // 'use the current positions' — the glide is simply never started.
    // The crash lunge above is untouched; that one is a deliberate
    // animation, not a movement the player is trying to time.
    moveProgress = snapMovement || tickSeconds <= 0
        ? 1.0
        : (_elapsedSinceTick / tickSeconds).clamp(0.0, 1.0);
  }

  // ---- Crash camera shake ------------------------------------------------
  // A short decaying jolt of the whole board on impact, synced to the
  // death-lunge clock. Deterministic (sin/cos of elapsed time) so revive
  // replays cleanly and no Random is needed. World-space amplitude: ~6px of
  // the 20px cell at the moment of impact, gone by 0.45s.
  static const double _shakeDuration = 0.45;
  bool _shaking = false;

  void _updateCrashShake() {
    final t = _lungeElapsed;
    if (t >= _shakeDuration) {
      _clearCrashShake();
      return;
    }
    _shaking = true;
    final falloff = 1.0 - (t / _shakeDuration);
    final amp = 6.0 * falloff * falloff;
    camera.viewfinder.position = Vector2(
      math.sin(t * 85.0) * amp,
      math.cos(t * 63.0) * amp * 0.8,
    );
  }

  void _clearCrashShake() {
    if (_shaking) {
      camera.viewfinder.position = Vector2.zero();
      _shaking = false;
    }
  }

  /// Advance the flash + disintegration phases of the death sequence.
  /// Revive rebuilds the snake from the pre-crash state, so everything
  /// here is render-only — nothing mutates the game state.
  void _updateDeathSequence(model.GameState gs) {
    final t = _lungeElapsed;

    if (t >= _deathFlashStart && t < _deathFlashEnd) {
      final p =
          (t - _deathFlashStart) / (_deathFlashEnd - _deathFlashStart);
      // Three cosine blinks across the window.
      deathFlashAlpha = 0.55 * (0.5 - 0.5 * math.cos(p * math.pi * 6));
    } else {
      deathFlashAlpha = 0;
    }

    final n = gs.snake.length;
    if (t < _deathFlashEnd || n <= 2) {
      deathKeepCount = _keepAll;
      return;
    }

    final p = ((t - _deathFlashEnd) /
            (_deathDisintegrateEnd - _deathFlashEnd))
        .clamp(0.0, 1.0);
    final eased = Curves.easeIn.transform(p);
    // Disintegrate down to head + neck; the final pair stays so the crash
    // pose (head pressed into whatever killed it) remains readable under
    // the banner and the revive offer.
    final keep = (n - (n - 2) * eased).round().clamp(2, n);

    // Dust poof for each segment at the moment it vanishes. Higher index
    // = closer to the tail, so removal walks tail-to-head.
    if (keep < _deathPoofEmitted) {
      for (var i = keep; i < _deathPoofEmitted && i < n; i++) {
        final c = gs.snake.body[i];
        _particles?.emitAt(
            _cellCenter(c.x, c.y), ParticleConfig.segmentPoof);
      }
      _deathPoofEmitted = keep;
    }
    deathKeepCount = keep;
  }
}
