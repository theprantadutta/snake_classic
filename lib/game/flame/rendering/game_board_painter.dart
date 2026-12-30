import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart' show setEquals;
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/scenes/scenes.dart';
import 'package:snake_classic/design/lb_tokens.dart';
import 'package:snake_classic/game/effects/effect_curves.dart';
import 'package:snake_classic/game/effects/tail_shed.dart';
import 'package:snake_classic/models/game_state.dart';
import 'package:snake_classic/models/food.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/models/power_up.dart';
import 'package:snake_classic/models/premium_power_up.dart';
import 'package:snake_classic/presentation/bloc/premium/premium_cubit.dart';
import 'package:snake_classic/models/premium_cosmetics.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/utils/direction.dart';

/// Decoded sprite images for board pickups and effects (generated art from
/// assets/images/). All nullable — the painter falls back to the original
/// procedural shapes for anything missing, so rendering never depends on
/// asset loading having finished (or existing at all, e.g. in tests).
class BoardSprites {
  const BoardSprites({
    this.foodApple,
    this.foodGolden,
    this.foodStar,
    this.foodGoldenApple,
    this.foodDietBerry,
    this.powerUpSpeed,
    this.powerUpShield,
    this.powerUpCoin,
    this.powerUpSlow,
    this.powerUpMagnet,
    this.powerUpRewind,
    this.foodShadow,
    this.impactStar,
  });

  final ui.Image? foodApple;
  final ui.Image? foodGolden;
  final ui.Image? foodStar;
  final ui.Image? foodGoldenApple;
  final ui.Image? foodDietBerry;
  final ui.Image? powerUpSpeed;
  final ui.Image? powerUpShield;
  final ui.Image? powerUpCoin;
  final ui.Image? powerUpSlow;
  final ui.Image? powerUpMagnet;
  final ui.Image? powerUpRewind;
  final ui.Image? foodShadow;
  final ui.Image? impactStar;

  ui.Image? foodImage(FoodType type) => switch (type) {
        FoodType.normal => foodApple,
        FoodType.bonus => foodGolden,
        FoodType.special => foodStar,
        FoodType.goldenApple => foodGoldenApple,
        FoodType.dietBerry => foodDietBerry,
      };

  ui.Image? powerUpImage(PowerUpType type) => switch (type) {
        PowerUpType.speedBoost => powerUpSpeed,
        PowerUpType.invincibility => powerUpShield,
        PowerUpType.scoreMultiplier => powerUpCoin,
        PowerUpType.slowMotion => powerUpSlow,
        PowerUpType.magnet => powerUpMagnet,
        PowerUpType.rewind => powerUpRewind,
      };
}

class OptimizedGameBoardPainter extends CustomPainter {
  final GameState gameState;
  final GameTheme theme;
  final Animation<double> pulseAnimation;
  final double moveProgress;
  final GameState? previousGameState;
  final PremiumState premiumState;
  final int
  animationTimeMs; // Passed once per frame to avoid DateTime.now() in paint
  // Intent shimmer driver. When the cubit stamps lastAcceptedInputAt
  // within the last ~140ms, the painter draws a thin white highlight on
  // the snake head's leading edge — closes the "did my input land?" gap
  // during slow ticks. Rides the painter's existing 60fps repaint so
  // it's effectively free (one drawLine per frame while active).
  final Direction? recentInputDirection;
  final double recentInputShimmerAge; // 0.0 = fresh, 1.0 = stale

  /// Turn feedback: the direction just accepted and its progress 0..1
  /// (1 = idle). Drives the head squash-and-stretch and the chevrons.
  final Direction? turnDirection;
  final double turnAge;

  /// Optional sprite art for food/power-ups/effects. Null (or any null
  /// member) falls back to the procedural shapes.
  final BoardSprites? sprites;

  /// Seconds since the crash started (null when not crashed). Times the
  /// impact-star flash at the crash cell.
  final double? crashElapsedSeconds;

  /// Grow-ripple progress 0..1 after a bite (null = no ripple). A bright
  /// band travels head to tail; see [EffectCurves.rippleIntensity].
  final double? growRippleT;

  /// Colour of the food being swallowed (seen inside the body while
  /// [growRippleT] runs).
  final Color swallowColor;

  /// Tail pieces a diet berry took off (null = none), and the effect clock
  /// they are timed by.
  final TailShed? tailShed;
  final double fxClock;

  /// Golden-apple band progress down the body (null = none).
  final double? goldSweepT;

  /// Strength 0..1 of the Slow Motion (icy) and Speed Boost (streaks) looks.
  final double slowFx;
  final double speedFx;

  /// Cell the Magnet pulled this tick's food from (null = plain bite).
  final Offset? magnetFrom;

  static const Color berryBlue = Color(0xFF7A6BFF);
  static const Color iceBlue = Color(0xFF7FD8FF);

  /// Snap movement (cell by cell, no glide). Elbows are only rounded then.
  final bool snapMovement;

  // Shared paint for sprite draws; filterQuality gives clean minification
  // from the 512px source art down to cell size.
  final Paint _spritePaint = Paint()
    ..isAntiAlias = true
    ..filterQuality = FilterQuality.medium;

  // Performance: Paint objects are now passed from _GameBoardState where they
  // persist across frames, instead of being recreated 60 times/sec.
  final Paint _snakeHeadPaint;
  final Paint _snakeBodyPaint;
  final Paint _foodPaint;
  final Paint _crashPaint;
  final Paint _collisionPaint;

  OptimizedGameBoardPainter({
    required this.gameState,
    required this.theme,
    required this.pulseAnimation,
    this.moveProgress = 0.0,
    this.previousGameState,
    required this.premiumState,
    this.animationTimeMs = 0,
    this.recentInputDirection,
    this.recentInputShimmerAge = 1.0,
    this.turnDirection,
    this.turnAge = 1.0,
    this.sprites,
    this.crashElapsedSeconds,
    this.growRippleT,
    this.swallowColor = LB.apple,
    this.snapMovement = false,
    this.tailShed,
    this.fxClock = 0,
    this.goldSweepT,
    this.slowFx = 0,
    this.speedFx = 0,
    this.magnetFrom,
    // Cached paints from _GameBoardState
    Paint? cachedSnakeHeadPaint,
    Paint? cachedSnakeBodyPaint,
    Paint? cachedFoodPaint,
    Paint? cachedCrashPaint,
    Paint? cachedCollisionPaint,
  })  : _snakeHeadPaint = cachedSnakeHeadPaint ?? (Paint()..isAntiAlias = true),
        _snakeBodyPaint = cachedSnakeBodyPaint ?? (Paint()..isAntiAlias = true),
        _foodPaint = cachedFoodPaint ?? (Paint()..isAntiAlias = true),
        _crashPaint = cachedCrashPaint ?? (Paint()
          ..isAntiAlias = true
          ..style = PaintingStyle.fill),
        _collisionPaint = cachedCollisionPaint ?? (Paint()
          ..isAntiAlias = true
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3.0),
        super(repaint: pulseAnimation);

  @override
  void paint(Canvas canvas, Size size) {
    final cellWidth = size.width / gameState.boardWidth;
    final cellHeight = size.height / gameState.boardHeight;

    // Draw in optimal order (back to front).
    //
    // No grid here: GameBoardBackgroundPainter already draws a cell-aligned
    // grid underneath us on EVERY theme. This painter used to draw a second
    // one on neon/cyberpunk only, exactly on top of it, with a different
    // stroke width (0.5 vs 1.0) and anti-aliasing disabled where the other
    // has it on — so those two themes got a doubled, uneven, visibly heavier
    // line than every other theme, plus a redundant full-board path per
    // frame.

    // Draw wall warning if snake is near edges (visual safety indicator).
    // Only in modes with walls: in Zen the snake wraps around, so a red
    // "danger" glow at the edge warned about a crash that cannot happen
    // (a player asked in a Play review why Zen's walls glow).
    if (gameState.status == GameStatus.playing && gameState.gameMode.hasWalls) {
      _drawWallWarning(canvas, size, cellWidth, cellHeight);
    }

    // PerfectGame trail overlay — every cell the head has occupied this run
    // painted as a dim ghost so the player can plan around the no-revisit
    // rule. Empty set out of mode = no work.
    if (gameState.gameMode.enforcesNoRevisit &&
        gameState.visitedCells.isNotEmpty) {
      _drawVisitedTrail(canvas, cellWidth, cellHeight);
    }

    _drawFood(canvas, cellWidth, cellHeight);
    _drawPowerUp(canvas, cellWidth, cellHeight);
    _drawSnake(canvas, cellWidth, cellHeight);

    // Draw crash indicators on top if crashed
    if (gameState.status == GameStatus.crashed &&
        gameState.crashPosition != null) {
      _drawCrashIndicators(canvas, cellWidth, cellHeight);
    }
  }

  // Draw warning glow when snake head approaches walls
  void _drawWallWarning(
    Canvas canvas,
    Size size,
    double cellWidth,
    double cellHeight,
  ) {
    final headPosition = gameState.snake.head;

    // Calculate distances to each wall
    final distanceLeft = headPosition.x;
    final distanceRight = gameState.boardWidth - 1 - headPosition.x;
    final distanceTop = headPosition.y;
    final distanceBottom = gameState.boardHeight - 1 - headPosition.y;

    // Warning threshold from constants
    const threshold = GameConstants.wallWarningThreshold;

    // Calculate intensity for each edge (0.0 = safe, 1.0 = danger)
    final leftIntensity = _calculateWarningIntensity(distanceLeft, threshold);
    final rightIntensity = _calculateWarningIntensity(distanceRight, threshold);
    final topIntensity = _calculateWarningIntensity(distanceTop, threshold);
    final bottomIntensity = _calculateWarningIntensity(
      distanceBottom,
      threshold,
    );

    // Draw warning glows where needed
    if (leftIntensity > 0) {
      _drawEdgeGlow(canvas, size, 'left', leftIntensity);
    }
    if (rightIntensity > 0) {
      _drawEdgeGlow(canvas, size, 'right', rightIntensity);
    }
    if (topIntensity > 0) {
      _drawEdgeGlow(canvas, size, 'top', topIntensity);
    }
    if (bottomIntensity > 0) {
      _drawEdgeGlow(canvas, size, 'bottom', bottomIntensity);
    }
  }

  double _calculateWarningIntensity(int distance, int threshold) {
    if (distance > threshold) return 0.0;
    if (distance <= 0) return GameConstants.wallWarningMaxIntensity;
    return GameConstants.wallWarningMaxIntensity *
        (1.0 - (distance / threshold));
  }

  void _drawEdgeGlow(Canvas canvas, Size size, String edge, double intensity) {
    // Warning color blends orange to red based on intensity
    final warningColor = LB.bonk.withValues(alpha: (intensity * .55).clamp(0.0, 1.0));

    // Glow width based on intensity
    final glowWidth = 20.0 + (intensity * 15.0);

    Rect glowRect;
    Alignment gradientStart;
    Alignment gradientEnd;

    switch (edge) {
      case 'left':
        glowRect = Rect.fromLTWH(0, 0, glowWidth, size.height);
        gradientStart = Alignment.centerLeft;
        gradientEnd = Alignment.centerRight;
        break;
      case 'right':
        glowRect = Rect.fromLTWH(
          size.width - glowWidth,
          0,
          glowWidth,
          size.height,
        );
        gradientStart = Alignment.centerRight;
        gradientEnd = Alignment.centerLeft;
        break;
      case 'top':
        glowRect = Rect.fromLTWH(0, 0, size.width, glowWidth);
        gradientStart = Alignment.topCenter;
        gradientEnd = Alignment.bottomCenter;
        break;
      case 'bottom':
        glowRect = Rect.fromLTWH(
          0,
          size.height - glowWidth,
          size.width,
          glowWidth,
        );
        gradientStart = Alignment.bottomCenter;
        gradientEnd = Alignment.topCenter;
        break;
      default:
        return;
    }

    final paint = Paint()
      ..shader = LinearGradient(
        begin: gradientStart,
        end: gradientEnd,
        colors: [warningColor, warningColor.withValues(alpha: 0)],
      ).createShader(glowRect);

    canvas.drawRect(glowRect, paint);
  }

  /// PerfectGame visited-trail overlay. Paints every cell the snake's head
  /// has ever occupied this run as a rounded rect at 8% alpha of the theme
  /// accent color. Cells currently under the snake body are skipped — they
  /// already render as part of the snake, doubling them up just adds noise.
  void _drawVisitedTrail(
    Canvas canvas,
    double cellWidth,
    double cellHeight,
  ) {
    final accent = theme.accentColor;
    final paint = Paint()
      ..color = accent.withValues(alpha: 0.10)
      ..style = PaintingStyle.fill;
    final snakeBody = gameState.snake.body.toSet();
    for (final cell in gameState.visitedCells) {
      if (snakeBody.contains(cell)) continue;
      final rect = Rect.fromLTWH(
        cell.x * cellWidth + cellWidth * 0.12,
        cell.y * cellHeight + cellHeight * 0.12,
        cellWidth * 0.76,
        cellHeight * 0.76,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, Radius.circular(cellWidth * 0.15)),
        paint,
      );
    }
  }

  void _drawSnake(Canvas canvas, double cellWidth, double cellHeight) {
    final snake = gameState.snake;
    final snakeLength = snake.body.length;
    final previousSnake = previousGameState?.snake;

    // Phase 1: Collect interpolated center positions for all segments.
    // These are needed for corner joint detection and drawing.
    final List<Offset> segmentCenters = List.filled(snakeLength, Offset.zero);
    final List<Rect> segmentRects = List.filled(snakeLength, Rect.zero);
    final padding = cellWidth * 0.05;

    for (int i = 0; i < snakeLength; i++) {
      final currentPosition = snake.body[i];

      if (previousSnake != null &&
          i < previousSnake.body.length &&
          moveProgress < 1.0) {
        final previousPosition = previousSnake.body[i];
        final deltaX = currentPosition.x - previousPosition.x;
        final deltaY = currentPosition.y - previousPosition.y;
        final exactX = previousPosition.x + deltaX * moveProgress;
        final exactY = previousPosition.y + deltaY * moveProgress;

        segmentCenters[i] = Offset(
          exactX * cellWidth + cellWidth / 2,
          exactY * cellHeight + cellHeight / 2,
        );
        segmentRects[i] = Rect.fromLTWH(
          exactX * cellWidth + padding,
          exactY * cellHeight + padding,
          cellWidth - padding * 2,
          cellHeight - padding * 2,
        );
      } else {
        segmentCenters[i] = Offset(
          currentPosition.x * cellWidth + cellWidth / 2,
          currentPosition.y * cellHeight + cellHeight / 2,
        );
        segmentRects[i] = Rect.fromLTWH(
          currentPosition.x * cellWidth + padding,
          currentPosition.y * cellHeight + padding,
          cellWidth - padding * 2,
          cellHeight - padding * 2,
        );
      }
    }

    _drawTailShed(canvas, cellWidth);
    _drawSpeedStreaks(canvas, segmentRects, cellWidth);

    // Living Board look for the classic skin (DESIGN_SPEC §5): separate
    // rounded cells with the board's 2-unit gap, opacity ramping head to
    // tail. Premium skins keep their own renderer below, untouched.
    if (_usesLivingBoardSnake) {
      _drawLivingBoardSnake(canvas, segmentRects, cellWidth, _glideDirection());
      _drawRewindBadge(canvas, segmentRects, cellWidth);
      return;
    }

    // Phase 2: Draw corner joints BEFORE body segments so that the
    // rounded-rect segments overlay the circle edges cleanly.
    _drawCornerJoints(canvas, segmentCenters, cellWidth, cellHeight, snakeLength);

    // Phase 3: Draw snake body segments with enhanced visuals
    for (int i = 0; i < snakeLength; i++) {
      final isHead = i == 0;
      final isTail = i == snakeLength - 1;

      if (isHead) {
        _drawSnakeHead(canvas, segmentRects[i], _glideDirection());
        // Intent shimmer: when a fresh direction change is queued, paint a
        // brief highlight on the head's leading edge so the player sees the
        // input register before the tick actually fires.
        if (recentInputDirection != null && recentInputShimmerAge < 1.0) {
          _drawHeadIntentShimmer(canvas, segmentRects[i]);
        }
      } else {
        _drawSnakeBody(canvas, segmentRects[i], i, snakeLength, isTail);
      }
    }

    // Premium skins keep their own look; the effect is a wash over it.
    if (slowFx > 0 || goldSweepT != null) {
      final wash = Paint();
      for (var i = snakeLength - 1; i >= 1; i--) {
        final g = _goldAt(i, snakeLength);
        final a = math.max(.45 * slowFx, .6 * g);
        if (a <= .01) continue;
        wash.color =
            Color.lerp(iceBlue, LB.gold, g)!.withValues(alpha: a);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
              segmentRects[i], Radius.circular(cellWidth * .2)),
          wash,
        );
      }
    }
    _drawRewindBadge(canvas, segmentRects, cellWidth);

    // Premium skins: the swallowed food travels inside the body too (no
    // white wash: the owner found the old flash distracting).
    final ripple = growRippleT;
    if (ripple != null) {
      _drawSwallowedFood(canvas, segmentRects, cellWidth, ripple, null);
    }
  }

  double _goldAt(int i, int n) {
    final t = goldSweepT;
    return t == null ? 0 : EffectCurves.rippleIntensity(t, i, n);
  }

  /// The pieces a diet berry took off: blue, still following the tail,
  /// shrinking away one by one.
  void _drawTailShed(Canvas canvas, double cell) {
    final shed = tailShed;
    if (shed == null || shed.isEmpty) return;
    final palette = LBPalette.of(theme);
    // From the tail's own faded colour, so nothing lights up first.
    final tail =
        Color.alphaBlend(palette.lime.withValues(alpha: .6), palette.board);
    final color = Color.lerp(tail, berryBlue, shed.tint(fxClock))!;
    final paint = Paint()
      ..isAntiAlias = true
      ..color = color;
    for (var k = shed.length - 1; k >= 0; k--) {
      final s = shed.scaleOf(k, fxClock);
      if (s <= .02) continue;
      final (x, y) = shed.centerOf(k, moveProgress);
      final side = cell * .9 * s;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
              center: Offset(x * cell, y * cell), width: side, height: side),
          Radius.circular(side * .17),
        ),
        paint,
      );
    }
  }

  /// Speed Boost: thin lines sliding back along the sides of the body.
  void _drawSpeedStreaks(Canvas canvas, List<Rect> rects, double cell) {
    if (speedFx <= .01 || rects.length < 2) return;
    final color = PowerUpType.speedBoost.color;
    final paint = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = cell * .12;
    final count = math.min(rects.length - 1, 6);
    for (var i = 1; i <= count; i++) {
      final from = rects[i].center, to = rects[i - 1].center;
      final d = to - from;
      final len = d.distance;
      // Skip bends mid-glide and the jump when the snake wraps.
      if (len < cell * .5 || len > cell * 1.5) continue;
      if (d.dx.abs() > cell * .1 && d.dy.abs() > cell * .1) continue;
      final u = d / len;
      final side = Offset(-u.dy, u.dx) * cell * .62;
      final slide = (fxClock * 2.2 + i * .37) % 1.0;
      final fade = math.sin(math.pi * slide);
      paint.color =
          color.withValues(alpha: .9 * speedFx * fade * (1 - i / (count + 2)));
      final a = from - u * (cell * (slide - .2));
      final b = a - u * (cell * .55);
      canvas
        ..drawLine(a + side, b + side, paint)
        ..drawLine(a - side, b - side, paint);
    }
  }

  /// A held Rewind rides on the neck, so the player knows it is there.
  void _drawRewindBadge(Canvas canvas, List<Rect> rects, double cell) {
    if (!gameState.rewindReady || rects.length < 2) return;
    if (gameState.status == GameStatus.crashed) return;
    final img = sprites?.powerUpRewind;
    if (img == null) return;
    canvas.drawImageRect(
      img,
      Rect.fromLTWH(0, 0, img.width.toDouble(), img.height.toDouble()),
      Rect.fromCenter(
          center: rects[1].center, width: cell * .82, height: cell * .82),
      _spritePaint,
    );
  }

  /// The shield's colour: gold, breathing slowly back to the snake's own
  /// colour in its last two seconds, so its end is never a surprise.
  double _shieldStrength() {
    var left = Duration.zero;
    for (final p in gameState.activePowerUps) {
      final shield = p is PremiumActivePowerUp
          ? p.premiumType.basicEffect == PowerUpType.invincibility
          : p.type == PowerUpType.invincibility;
      if (shield && !p.isExpired && p.remainingTime > left) {
        left = p.remainingTime;
      }
    }
    final s = left.inMilliseconds / 1000;
    if (s <= 0 || s >= 2) return 1;
    return .6 + .4 * math.cos((2 - s) * math.pi * 2);
  }

  /// The eaten food slipping inside: a dot in the food's colour that passes
  /// the mouth into the neck (about two segments) and fades out. Only "it
  /// went in", not a trip down the snake (owner, 2026-11-21). One or two
  /// circles a frame; no flashes, no brightness change.
  void _drawSwallowedFood(Canvas canvas, List<Rect> rects, double cell,
      double t, Color? body) {
    final n = rects.length;
    if (n < 2) return;
    final alpha = EffectCurves.swallowDotAlpha(t);
    if (alpha <= .01) return;
    // Position in segments behind the head (head = 0), clamped to the body.
    final f = EffectCurves.swallowSegment(t).clamp(0.0, (n - 1).toDouble());
    final i0 = f.floor().clamp(0, n - 1);
    final i1 = math.min(i0 + 1, n - 1);
    final c = Offset.lerp(rects[i0].center, rects[i1].center, f - i0)!;
    final r = cell * EffectCurves.swallowDotRadius(t);
    // A dark rim (a shadow seen through the skin) then the food itself, so
    // it reads on any body colour, including a red body eating a red apple.
    final rim = Color.lerp(body ?? swallowColor, const Color(0xFF000000), .45)!;
    canvas.drawCircle(
        c, r * 1.25, _swallowPaint..color = rim.withValues(alpha: .6 * alpha));
    canvas.drawCircle(
        c, r, _swallowPaint..color = swallowColor.withValues(alpha: .95 * alpha));
  }

  static final Paint _swallowPaint = Paint()..isAntiAlias = true;

  /// The way the drawn head is actually moving: from the previous head cell
  /// to the current one. currentDirection already holds a queued turn while
  /// the head still glides straight, so the eyes and mouth faced the side
  /// and the open mouth looked shut from the food's side (owner,
  /// 2026-11-21: "it closes its mouth before the food goes in").
  Direction _glideDirection() {
    final snake = gameState.snake;
    final prev = previousGameState?.snake;
    if (prev == null || moveProgress >= 1 || prev.body.isEmpty) {
      return snake.currentDirection;
    }
    final dx = snake.head.x - prev.head.x;
    final dy = snake.head.y - prev.head.y;
    if (dx.abs() + dy.abs() != 1) return snake.currentDirection; // wrap
    if (dx == 1) return Direction.right;
    if (dx == -1) return Direction.left;
    if (dy == 1) return Direction.down;
    return Direction.up;
  }

  /// True when no owned premium skin is selected — the classic skin, which
  /// the Living Board redraws.
  bool get _usesLivingBoardSnake =>
      premiumState.selectedSkinId == 'classic' ||
      !premiumState.isSkinUsable(premiumState.selectedSkinId);

  /// The Living Board snake: cell − 2 rounded squares (radius 3/20 of a
  /// cell, head 5/20), body alpha 100% → 45% toward the tail, a glowing head
  /// with two eyes looking where it is going. Invincibility turns it gold;
  /// a crash turns the head red with a cross.
  void _drawLivingBoardSnake(
    Canvas canvas,
    List<Rect> rects,
    double cell,
    Direction direction,
  ) {
    final palette = LBPalette.of(theme);
    final n = rects.length;
    if (n == 0) return;
    final invincible = gameState.hasInvincibility;
    final crashed = gameState.status == GameStatus.crashed;
    final bodyColor = invincible
        ? Color.lerp(palette.lime, LB.gold, _shieldStrength())!
        : palette.lime;

    _snakeBodyPaint
      ..shader = null
      ..maskFilter = null;
    final bodyRadius = Radius.circular(cell * .15);
    // Themes with a scene dress the body (gradient, edge, shine).
    final style = invincible ? null : ThemeScenes.of(theme)?.snakeStyle;
    final ripple = growRippleT;
    // Segment colour, faded toward the tail but OPAQUE (the fade is
    // pre-blended with the board): translucent squares overlapping at a
    // bend doubled up into a bright patch that jumped every move.
    Color segColor(int i) {
      final t = n <= 1 ? 0.0 : i / (n - 1);
      final c = style != null
          ? style
              .segmentColor(i, t, bodyColor)
              .withValues(alpha: 1 - style.tailFade * t)
          : bodyColor.withValues(alpha: 1 - .4 * t);
      var out = Color.alphaBlend(c, palette.board);
      if (slowFx > 0) out = Color.lerp(out, iceBlue, .6 * slowFx)!;
      final g = _goldAt(i, n);
      if (g > 0) out = Color.lerp(out, LB.gold, .85 * g)!;
      return out;
    }

    // Smooth glide: a fixed square on every bend cell. Mid-move the square
    // entering a bend and the one leaving it slide at right angles, so the
    // corner flipped between a solid L and a notched stagger on every move,
    // at every bend (owner, 2026-11-21: "the snake itself flickers").
    if (!snapMovement && moveProgress < 1 && n > 2) {
      final body = gameState.snake.body;
      final pad = cell * .05;
      for (var i = 1; i < n - 1 && i < body.length - 1; i++) {
        final p = body[i], a = body[i - 1], b = body[i + 1];
        final ax = a.x - p.x, ay = a.y - p.y, bx = b.x - p.x, by = b.y - p.y;
        if (ax.abs() + ay.abs() != 1 || bx.abs() + by.abs() != 1) continue;
        if (ax == -bx && ay == -by) continue; // straight
        _snakeBodyPaint.color = segColor(i);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(p.x * cell + pad, p.y * cell + pad, cell - pad * 2,
                cell - pad * 2),
            bodyRadius,
          ),
          _snakeBodyPaint,
        );
      }
    }

    for (var i = n - 1; i >= 1; i--) {
      var color = segColor(i);
      var rect = rects[i];
      // Swallow: the body swells softly around the food as it passes,
      // easing off toward the tail. Shape only: the colour never changes
      // (the old brighten read as a flash, owner 2026-11-21).
      if (ripple != null) {
        final k = EffectCurves.swallowBulge(ripple, i);
        if (k > 0) rect = rect.inflate(cell * .16 * k);
      }
      _snakeBodyPaint.color = color;
      canvas.drawRRect(_elbowRRect(rect, i, bodyRadius, cell), _snakeBodyPaint);
    }

    // Scene themes: a soft top highlight per segment. No outline: a light
    // ring round every segment looked busy on every painted theme (owner,
    // 2026-12-17); Classic never had one.
    if (style != null && style.shine > 0) {
      final shine = Paint()..color = Colors.white.withValues(alpha: style.shine);
      for (var i = n - 1; i >= 1; i--) {
        final r = rects[i];
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(r.left + r.width * .18, r.top + r.height * .14,
                r.width * .64, r.height * .16),
            Radius.circular(r.height * .08),
          ),
          shine,
        );
      }
    }

    // The food inside the body, over the segments and under the head.
    if (ripple != null && !crashed) {
      _drawSwallowedFood(canvas, rects, cell, ripple,
          style?.bodyAt(.5, bodyColor) ?? bodyColor);
    }

    var head = rects.first;
    final headColor = crashed
        ? LB.bonk
        : (invincible ? LB.goldHead : (style?.head ?? palette.head));
    // Chomp: the head squeezes once as it bites. Replaces the white eat
    // flash (owner: the old eating animation was "flashing").
    if (ripple != null && !crashed) {
      final c = EffectCurves.chomp(ripple);
      if (c > 0) head = head.deflate(cell * .07 * c);
    }
    // Turn: faint chevrons ahead of the head. No head stretch: the head is
    // still gliding the old way for the rest of the move, so stretching it
    // toward the new direction read as a sideways jerk on every turn
    // (owner, 2026-11-21: "the direction change isn't smooth").
    final turn = turnDirection;
    if (turn != null && turnAge < 1 && !crashed) {
      _drawTurnChevrons(canvas, head, turn, cell, palette.head);
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(head.inflate(cell * .12), Radius.circular(cell * .3)),
      Paint()
        ..color = headColor.withValues(alpha: .45)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, cell * .3),
    );
    _snakeHeadPaint
      ..shader = null
      ..maskFilter = null
      ..color = headColor;
    canvas.drawRRect(
      RRect.fromRectAndRadius(head, Radius.circular(cell * .25)),
      _snakeHeadPaint,
    );

    final ink = Paint()..color = palette.onLime;
    if (crashed) {
      final c = head.center;
      final r = head.width * .2;
      final x = Paint()
        ..color = const Color(0xFF2A0705)
        ..strokeWidth = head.width * .12
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(c + Offset(-r, -r), c + Offset(r, r), x);
      canvas.drawLine(c + Offset(r, -r), c + Offset(-r, r), x);
      return;
    }

    final mouthOpen = _mouthOpenAmount();
    if (mouthOpen > 0.02) _drawMouth(canvas, head, direction, mouthOpen);

    final eyeR = head.width * .085;
    final f = head.width * .2;
    final sp = head.width * .19;
    final c = head.center;
    final (Offset a, Offset b) = switch (direction) {
      Direction.right => (c + Offset(f, -sp), c + Offset(f, sp)),
      Direction.left => (c + Offset(-f, -sp), c + Offset(-f, sp)),
      Direction.up => (c + Offset(-sp, -f), c + Offset(sp, -f)),
      Direction.down => (c + Offset(-sp, f), c + Offset(sp, f)),
    };
    canvas.drawCircle(a, eyeR, ink);
    canvas.drawCircle(b, eyeR, ink);

    if (recentInputDirection != null && recentInputShimmerAge < 1.0) {
      _drawHeadIntentShimmer(canvas, head);
    }
  }

  /// Body segment [i] as a rounded rect; where the body bends, the outer
  /// corner gets a big radius so turns read as a smooth elbow.
  ///
  /// Snap movement only. With the smooth glide every segment slides between
  /// cells, and the rounded corner hopped to the next segment on every
  /// tick: a pop at each bend, the whole length of the snake, worst right
  /// after a turn (owner, 2026-11-21: "the snake itself flickers a lot").
  RRect _elbowRRect(Rect r, int i, Radius base, double cell) {
    final body = gameState.snake.body;
    if (!snapMovement) return RRect.fromRectAndRadius(r, base);
    if (i <= 0 || i >= body.length - 1) return RRect.fromRectAndRadius(r, base);
    final p = body[i], a = body[i - 1], b = body[i + 1];
    final ax = a.x - p.x, ay = a.y - p.y, bx = b.x - p.x, by = b.y - p.y;
    // Straight, or a wrap-around jump: plain segment.
    if (ax.abs() + ay.abs() != 1 || bx.abs() + by.abs() != 1) {
      return RRect.fromRectAndRadius(r, base);
    }
    if (ax == -bx && ay == -by) return RRect.fromRectAndRadius(r, base);
    // The outer corner points away from both neighbours.
    final ox = -(ax + bx), oy = -(ay + by);
    final big = Radius.circular(cell * .45);
    return RRect.fromRectAndCorners(
      r,
      topLeft: ox < 0 && oy < 0 ? big : base,
      topRight: ox > 0 && oy < 0 ? big : base,
      bottomLeft: ox < 0 && oy > 0 ? big : base,
      bottomRight: ox > 0 && oy > 0 ? big : base,
    );
  }

  /// Two soft chevrons gliding out ahead of the head in the new direction.
  void _drawTurnChevrons(
      Canvas canvas, Rect head, Direction d, double cell, Color color) {
    final alpha = EffectCurves.chevronAlpha(turnAge);
    if (alpha <= .02) return;
    final (dx, dy) = switch (d) {
      Direction.right => (1.0, 0.0),
      Direction.left => (-1.0, 0.0),
      Direction.down => (0.0, 1.0),
      Direction.up => (0.0, -1.0),
    };
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = cell * .11
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final half = cell * .2;
    for (var k = 0; k < 2; k++) {
      final dist = cell * (EffectCurves.chevronTravel(turnAge) + k * .45);
      final tip = head.center + Offset(dx, dy) * dist;
      // Arms trail back from the tip, spread across the direction.
      final back = Offset(-dx, -dy) * half;
      final side = Offset(-dy, dx) * half;
      // Faint: a hint that the turn registered, not an event.
      paint.color = color.withValues(alpha: .55 * alpha * (k == 0 ? 1 : .55));
      canvas.drawPath(
        Path()
          ..moveTo((tip + back + side).dx, (tip + back + side).dy)
          ..lineTo(tip.dx, tip.dy)
          ..lineTo((tip + back - side).dx, (tip + back - side).dy),
        paint,
      );
    }
  }

  /// Paints a thin colored highlight on the snake-head edge facing the new
  /// direction. Fades over the ~140ms input-age window. Cheap — one
  /// drawLine + one Paint per frame while active, zero cost when idle.
  void _drawHeadIntentShimmer(Canvas canvas, Rect headRect) {
    final dir = recentInputDirection!;
    final t = recentInputShimmerAge.clamp(0.0, 1.0);
    final alpha = (1.0 - t) * 0.9;
    if (alpha <= 0.02) return;
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: alpha)
      ..style = PaintingStyle.stroke
      ..strokeWidth = headRect.width * 0.18
      ..strokeCap = StrokeCap.round;
    final inset = headRect.width * 0.12;
    switch (dir) {
      case Direction.up:
        canvas.drawLine(
          Offset(headRect.left + inset, headRect.top + inset),
          Offset(headRect.right - inset, headRect.top + inset),
          paint,
        );
        break;
      case Direction.down:
        canvas.drawLine(
          Offset(headRect.left + inset, headRect.bottom - inset),
          Offset(headRect.right - inset, headRect.bottom - inset),
          paint,
        );
        break;
      case Direction.left:
        canvas.drawLine(
          Offset(headRect.left + inset, headRect.top + inset),
          Offset(headRect.left + inset, headRect.bottom - inset),
          paint,
        );
        break;
      case Direction.right:
        canvas.drawLine(
          Offset(headRect.right - inset, headRect.top + inset),
          Offset(headRect.right - inset, headRect.bottom - inset),
          paint,
        );
        break;
    }
  }

  /// Draws filled circles at each corner/turn point between adjacent segments
  /// to seamlessly fill the diagonal gaps left by the rounded-rect segments.
  void _drawCornerJoints(
    Canvas canvas,
    List<Offset> centers,
    double cellWidth,
    double cellHeight,
    int snakeLength,
  ) {
    if (centers.length < 3) return;

    // Max distance (in pixels) for two segments to be considered adjacent.
    // This prevents false corner detection when segments wrap around the board.
    final maxAdjacentDistance = cellWidth * 1.6;
    // Joint radius matches the body segment width (cell minus 10% padding)
    final jointRadius = (cellWidth - cellWidth * 0.10) / 2;

    for (int i = 1; i < centers.length - 1; i++) {
      final prev = centers[i - 1];
      final curr = centers[i];
      final next = centers[i + 1];

      // Skip if segments are too far apart (wrap-around in no-walls mode)
      final distToPrev = (curr - prev).distance;
      final distToNext = (curr - next).distance;
      if (distToPrev > maxAdjacentDistance || distToNext > maxAdjacentDistance) {
        continue;
      }

      // Direction vectors from prev→curr and curr→next
      final dx1 = (curr.dx - prev.dx);
      final dy1 = (curr.dy - prev.dy);
      final dx2 = (next.dx - curr.dx);
      final dy2 = (next.dy - curr.dy);

      // A corner exists when the movement direction changes axis
      // (horizontal→vertical or vertical→horizontal)
      final isCorner = (dx1.abs() > 0.1 && dy2.abs() > 0.1) ||
          (dy1.abs() > 0.1 && dx2.abs() > 0.1);

      if (isCorner) {
        // Match the body segment's color and style at this index
        final fadeRatio = (snakeLength - i) / snakeLength;
        final opacity = (0.6 + 0.4 * fadeRatio);
        _snakeBodyPaint.color = _getBodyColor(opacity, i, snakeLength);
        _snakeBodyPaint.maskFilter = _getBodyMaskFilter();

        canvas.drawCircle(curr, jointRadius, _snakeBodyPaint);
      }
    }

    // Also check the joint between head (index 0) and first body segment (index 1)
    // to prevent a gap right behind the head during turns
    if (centers.length >= 2) {
      final head = centers[0];
      final firstBody = centers[1];
      final distHeadToBody = (firstBody - head).distance;

      if (distHeadToBody <= maxAdjacentDistance && centers.length >= 3) {
        final secondBody = centers[2];
        final dx1 = (firstBody.dx - head.dx);
        final dy1 = (firstBody.dy - head.dy);
        final dx2 = (secondBody.dx - firstBody.dx);
        final dy2 = (secondBody.dy - firstBody.dy);

        final isCornerAtBody = (dx1.abs() > 0.1 && dy2.abs() > 0.1) ||
            (dy1.abs() > 0.1 && dx2.abs() > 0.1);

        if (isCornerAtBody) {
          // Draw joint at first body segment position (behind head)
          final fadeRatio = (snakeLength - 1) / snakeLength;
          final opacity = (0.6 + 0.4 * fadeRatio);
          _snakeBodyPaint.color = _getBodyColor(opacity, 1, snakeLength);
          _snakeBodyPaint.maskFilter = _getBodyMaskFilter();
          canvas.drawCircle(firstBody, jointRadius, _snakeBodyPaint);
        }
      }
    }
  }

  void _drawSnakeHead(Canvas canvas, Rect rect, Direction direction) {
    // Breathing animation - subtle size variation
    final breathingScale =
        1.0 +
        0.03 *
            math.sin(
              pulseAnimation.value * 2 * math.pi * 2.5,
            ); // 2.5 breaths per second
    final breathingRect = Rect.fromCenter(
      center: rect.center,
      width: rect.width * breathingScale,
      height: rect.height * breathingScale,
    );

    // Enhanced shadow for depth - drawn first
    _drawEnhancedHeadShadow(canvas, breathingRect);

    // Enhanced head with better gradient and glow effect
    final gradient = RadialGradient(
      center: Alignment.center,
      radius: 0.8,
      colors: _getHeadGradientColors(),
      stops: const [0.0, 0.6, 1.0],
    );

    _snakeHeadPaint.shader = gradient.createShader(breathingRect);

    // Enhanced glow effects based on theme
    _snakeHeadPaint.maskFilter = _getHeadMaskFilter();

    // Draw glow background for neon theme with breathing effect
    if (theme == GameTheme.neon) {
      _drawNeonGlow(
        canvas,
        breathingRect,
        theme.snakeColor,
        8.0 * breathingScale,
      );
    }

    // Enhanced head shape with better radius
    final radius = Radius.circular(breathingRect.width * 0.3);
    canvas.drawRRect(
      RRect.fromRectAndRadius(breathingRect, radius),
      _snakeHeadPaint,
    );

    // Per-skin signature overlay — paints fire/electric/galaxy/etc.
    // signature on top of the base head before eyes go in, so the
    // eyes remain the focal point. Head index = 0, special-cased
    // inside the helper for slightly punchier head variants.
    _drawSkinSignature(canvas, breathingRect, isHead: true,
        segmentIndex: 0, totalLength: 1);

    // Nokia-style mouth: a wedge notch that opens toward food/power-ups as
    // the head approaches them and chomps shut on the bite.
    final mouthOpen = _mouthOpenAmount();
    if (mouthOpen > 0.02) {
      _drawMouth(canvas, breathingRect, direction, mouthOpen);
    }

    // Draw enhanced snake eyes with breathing
    _drawSnakeEyes(canvas, breathingRect, direction);

    // Add directional indicator (small triangle) — hidden while the mouth
    // is open, it occupies the same leading edge.
    if (mouthOpen <= 0.3) {
      _drawDirectionIndicator(canvas, breathingRect, direction);
    }

    // Add breathing highlight effect
    _drawBreathingHighlight(canvas, breathingRect, breathingScale);
  }

  /// How far the mouth is open, 0..1.
  ///
  /// Timeline of a bite (one cell per tick):
  /// - food two cells ahead → mouth cracks open and widens while moving;
  /// - food one cell ahead → wide open (the head visibly lunges at it);
  /// - the tick right after the bite → snaps shut over the first ~35% of the
  ///   move (the "chomp"), with the particle burst covering the swallow.
  double _mouthOpenAmount() {
    if (gameState.status != GameStatus.playing) return 0.0;

    // The bite landed on this tick's state, but the drawn head is still
    // gliding onto the food: keep the mouth wide open the whole way. It
    // closes only after the head has covered the food (below), so it never
    // shuts before the food is in (owner, 2026-11-21, twice).
    final prev = previousGameState;
    if (prev != null &&
        (gameState.score > prev.score ||
            (prev.powerUp != null && gameState.powerUp == null))) {
      return 1.0;
    }
    final swallow = growRippleT;
    if (swallow != null && swallow < EffectCurves.mouthCloseFraction) {
      return EffectCurves.mouthAfterBite(swallow);
    }

    final head = gameState.snake.head;
    final (dx, dy) = switch (gameState.snake.currentDirection) {
      Direction.up => (0, -1),
      Direction.down => (0, 1),
      Direction.left => (-1, 0),
      Direction.right => (1, 0),
    };

    for (var dist = 1; dist <= 2; dist++) {
      final cell = Position(head.x + dx * dist, head.y + dy * dist);
      if (_isEdibleAt(cell)) {
        // One cell out: wide open with a hungry little quiver.
        if (dist == 1) {
          return 0.85 + 0.15 * math.sin(animationTimeMs / 50.0);
        }
        // Two cells out: opening as we travel toward it.
        return 0.3 + 0.35 * moveProgress;
      }
    }
    return 0.0;
  }

  bool _isEdibleAt(Position cell) {
    if (gameState.food?.position == cell) return true;
    if (gameState.powerUp?.position == cell) return true;
    for (final f in gameState.foods) {
      if (f.position == cell) return true;
    }
    return false;
  }

  /// Cut the mouth wedge out of the head: a background-colored notch from
  /// just behind the head's center to the leading edge, with a darker lip
  /// line so it reads as an open jaw and not a rendering hole.
  void _drawMouth(Canvas canvas, Rect rect, Direction direction, double open) {
    final center = rect.center;
    final halfSpread = rect.height * 0.40 * open.clamp(0.0, 1.0);
    final overshoot = rect.width * 0.10;

    Offset tip;
    Offset lipA;
    Offset lipB;
    switch (direction) {
      case Direction.right:
        tip = Offset(center.dx - rect.width * 0.08, center.dy);
        lipA = Offset(rect.right + overshoot, center.dy - halfSpread);
        lipB = Offset(rect.right + overshoot, center.dy + halfSpread);
        break;
      case Direction.left:
        tip = Offset(center.dx + rect.width * 0.08, center.dy);
        lipA = Offset(rect.left - overshoot, center.dy - halfSpread);
        lipB = Offset(rect.left - overshoot, center.dy + halfSpread);
        break;
      case Direction.up:
        tip = Offset(center.dx, center.dy + rect.height * 0.08);
        lipA = Offset(center.dx - halfSpread, rect.top - overshoot);
        lipB = Offset(center.dx + halfSpread, rect.top - overshoot);
        break;
      case Direction.down:
        tip = Offset(center.dx, center.dy - rect.height * 0.08);
        lipA = Offset(center.dx - halfSpread, rect.bottom + overshoot);
        lipB = Offset(center.dx + halfSpread, rect.bottom + overshoot);
        break;
    }

    final wedge = Path()
      ..moveTo(tip.dx, tip.dy)
      ..lineTo(lipA.dx, lipA.dy)
      ..lineTo(lipB.dx, lipB.dy)
      ..close();

    final mouthPaint = Paint()
      ..color = theme.backgroundColor
      ..isAntiAlias = true;
    canvas.drawPath(wedge, mouthPaint);

    // Lip definition: stroke only the two jaw edges (not the outer closing
    // edge, which sits outside the head).
    final lipPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = rect.width * 0.05
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;
    canvas.drawLine(tip, lipA, lipPaint);
    canvas.drawLine(tip, lipB, lipPaint);
  }

  /// Lightens a colour toward white so the head reads as a distinct value
  /// against the body, not merely a more opaque version of it.
  ///
  /// The head used to be the SAME hue at alpha 1.0/0.8/0.6 while the body ran
  /// 0.5–1.0 of that identical colour. Over a dark board the two overlapped
  /// almost completely, so on a moving snake the only thing marking the head
  /// was a pair of ~2px eye dots. In a game whose entire failure condition is
  /// running into your own body, "which end am I steering?" has to be readable
  /// at a glance and at speed.
  ///
  /// Lightening rather than recolouring keeps every theme's and skin's own
  /// identity intact — a Fire skin head is still fire-coloured, just brighter
  /// than its own body.
  static Color _headTint(Color base) =>
      Color.lerp(base, Colors.white, 0.34) ?? base;

  List<Color> _getHeadGradientColors() {
    // Use selected skin colors if available, otherwise fall back to theme colors
    final skinColors = _getSelectedSkinColors();

    if (skinColors.isNotEmpty && premiumState.selectedSkinId != 'classic' &&
        premiumState.isSkinUsable(premiumState.selectedSkinId)) {
      // Use skin colors for premium skins
      if (skinColors.length == 1) {
        final tinted = _headTint(skinColors[0]);
        return [
          tinted,
          tinted.withValues(alpha: 0.92),
          skinColors[0],
        ];
      } else {
        // For multi-color skins, use the colors directly — but lift the
        // leading stop so the head still out-values the body it sits on.
        // Always exactly three: the gradient above has three stops, and a
        // two-colour skin (Golden) fed straight in threw "colors and
        // colorStops must have equal length" on every frame of every run
        // for everyone who owned it — the top crash of 6.4.2.
        return headGradientFromSkin(skinColors, tint: _headTint);
      }
    }

    // Fall back to original theme-based colors for classic skin
    switch (theme) {
      case GameTheme.classic:
        return [
          _headTint(theme.snakeColor),
          theme.snakeColor.withValues(alpha: 0.8),
          theme.snakeColor.withValues(alpha: 0.6),
        ];
      case GameTheme.modern:
        return [
          _headTint(theme.snakeColor),
          theme.snakeColor.withValues(alpha: 0.9),
          theme.snakeColor.withValues(alpha: 0.7),
        ];
      case GameTheme.neon:
      case GameTheme.miamiNights:
        return [
          _headTint(theme.snakeColor),
          theme.snakeColor.withValues(alpha: 0.9),
          theme.accentColor.withValues(alpha: 0.8),
        ];
      case GameTheme.retro:
        return [
          _headTint(theme.snakeColor),
          theme.snakeColor.withValues(alpha: 0.8),
          theme.foodColor.withValues(alpha: 0.6),
        ];
      case GameTheme.space:
        return [
          theme.snakeColor.withValues(alpha: 1.0),
          theme.snakeColor.withValues(alpha: 0.9),
          theme.accentColor.withValues(alpha: 0.7),
        ];
      case GameTheme.ocean:
        return [
          theme.snakeColor.withValues(alpha: 1.0),
          theme.snakeColor.withValues(alpha: 0.9),
          theme.accentColor.withValues(alpha: 0.8),
        ];
      case GameTheme.cyberpunk:
        return [
          theme.snakeColor.withValues(alpha: 1.0),
          theme.snakeColor.withValues(alpha: 0.9),
          theme.accentColor.withValues(alpha: 0.8),
        ];
      case GameTheme.forest:
      case GameTheme.sleighther:
        return [
          theme.snakeColor.withValues(alpha: 1.0),
          theme.snakeColor.withValues(alpha: 0.9),
          theme.accentColor.withValues(alpha: 0.7),
        ];
      case GameTheme.desert:
        return [
          theme.snakeColor.withValues(alpha: 1.0),
          theme.snakeColor.withValues(alpha: 0.8),
          theme.foodColor.withValues(alpha: 0.6),
        ];
      case GameTheme.crystal:
        return [
          theme.snakeColor.withValues(alpha: 1.0),
          theme.snakeColor.withValues(alpha: 0.9),
          theme.accentColor.withValues(alpha: 0.8),
        ];
    }
  }

  MaskFilter? _getHeadMaskFilter() {
    switch (theme) {
      case GameTheme.classic:
        return null;
      case GameTheme.modern:
        return const MaskFilter.blur(BlurStyle.normal, 1.5);
      case GameTheme.neon:
      case GameTheme.miamiNights:
        return const MaskFilter.blur(BlurStyle.normal, 4.0);
      case GameTheme.retro:
        return const MaskFilter.blur(BlurStyle.normal, 1.0);
      case GameTheme.space:
        return const MaskFilter.blur(BlurStyle.normal, 3.0);
      case GameTheme.ocean:
        return const MaskFilter.blur(BlurStyle.normal, 2.0);
      case GameTheme.cyberpunk:
        return const MaskFilter.blur(BlurStyle.normal, 3.0);
      case GameTheme.forest:
      case GameTheme.sleighther:
        return const MaskFilter.blur(BlurStyle.normal, 1.5);
      case GameTheme.desert:
        return const MaskFilter.blur(BlurStyle.normal, 1.0);
      case GameTheme.crystal:
        return const MaskFilter.blur(BlurStyle.normal, 4.0);
    }
  }

  void _drawNeonGlow(Canvas canvas, Rect rect, Color color, double intensity) {
    final glowPaint = Paint()
      ..color = color.withValues(alpha: 0.3)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, intensity)
      ..isAntiAlias = true;

    // Draw multiple glow layers for more intense effect
    for (int i = 0; i < 3; i++) {
      final glowRect = Rect.fromCenter(
        center: rect.center,
        width: rect.width + (i + 1) * 4,
        height: rect.height + (i + 1) * 4,
      );
      canvas.drawOval(glowRect, glowPaint);
    }
  }

  void _drawSnakeBody(
    Canvas canvas,
    Rect rect,
    int index,
    int totalLength,
    bool isTail,
  ) {
    // Calculate opacity based on position (head to tail fade)
    final fadeRatio = (totalLength - index) / totalLength;
    final opacity = isTail ? 0.5 : (0.6 + 0.4 * fadeRatio);

    // Add breathing effect to body segments near head
    final breathingIntensity = math.max(
      0.0,
      (5 - index) / 5.0,
    ); // First 5 segments get breathing
    final breathingScale =
        1.0 +
        (0.02 *
            breathingIntensity *
            math.sin(pulseAnimation.value * 2 * math.pi * 2.5));

    final breathingRect = Rect.fromCenter(
      center: rect.center,
      width: rect.width * breathingScale,
      height: rect.height * breathingScale,
    );

    // Draw enhanced shadow for body segments
    if (!isTail) {
      _drawBodyShadow(canvas, breathingRect, fadeRatio);
    }

    // Theme-specific body styling
    _snakeBodyPaint.color = _getBodyColor(opacity, index, totalLength);
    _snakeBodyPaint.maskFilter = _getBodyMaskFilter();

    // Draw neon glow for body segments with breathing effect
    if (theme == GameTheme.neon && !isTail) {
      _drawNeonGlow(
        canvas,
        breathingRect,
        theme.snakeColor,
        4.0 * fadeRatio * breathingScale,
      );
    }

    // Enhanced body shape with smooth curves
    final radius = _getBodyRadius(breathingRect);
    canvas.drawRRect(
      RRect.fromRectAndRadius(breathingRect, radius),
      _snakeBodyPaint,
    );

    // Add theme-specific highlights with breathing
    _drawBodyHighlight(
      canvas,
      breathingRect,
      isTail,
      fadeRatio * breathingScale,
    );

    // Per-skin signature overlay — adds the distinctive look that
    // makes Fire Snake feel like fire, Galaxy feel cosmic, etc.,
    // beyond just the base color gradient. Drawn last so it sits on
    // top of the body paint + highlight.
    _drawSkinSignature(canvas, breathingRect, isHead: false,
        segmentIndex: index, totalLength: totalLength);
  }

  Color _getBodyColor(double opacity, int index, int totalLength) {
    // Use selected skin colors if available, otherwise fall back to theme colors
    final skinColors = _getSelectedSkinColors();

    if (skinColors.isNotEmpty && premiumState.selectedSkinId != 'classic' &&
        premiumState.isSkinUsable(premiumState.selectedSkinId)) {
      // Single-color skin → just apply alpha by segment fade.
      if (skinColors.length == 1) {
        return skinColors[0].withValues(alpha: opacity);
      }

      // Multi-color skin → render a gradient ACROSS the body so the snake
      // visually wears its skin (e.g. Fire shows red→orange→yellow head-
      // to-tail), not just its head. Animation time rotates the gradient
      // origin so the colors visibly flow along the body — same vibe as
      // the previous cycling behavior but distributed spatially.
      final safeLength = totalLength <= 1 ? 1 : totalLength - 1;
      final rotation = (animationTimeMs /
              GameConstants.colorCycleIntervalMs.toDouble()) %
          1.0;
      final position =
          ((index / safeLength) + rotation) % 1.0; // 0.0..1.0
      final scaled = position * (skinColors.length - 1);
      final lower = scaled.floor();
      final upper = (lower + 1) % skinColors.length;
      final t = scaled - lower;
      final blended =
          Color.lerp(skinColors[lower], skinColors[upper], t) ??
              skinColors[lower];
      return blended.withValues(alpha: opacity);
    }

    // Fall back to original theme-based colors for classic skin
    switch (theme) {
      case GameTheme.classic:
        return theme.snakeColor.withValues(alpha: opacity);
      case GameTheme.modern:
        return theme.snakeColor.withValues(alpha: opacity * 0.9);
      case GameTheme.neon:
      case GameTheme.miamiNights:
        return theme.snakeColor.withValues(alpha: opacity);
      case GameTheme.retro:
        return theme.snakeColor.withValues(alpha: opacity * 0.95);
      case GameTheme.space:
        return theme.snakeColor.withValues(alpha: opacity);
      case GameTheme.ocean:
        return theme.snakeColor.withValues(alpha: opacity * 0.9);
      case GameTheme.cyberpunk:
        return theme.snakeColor.withValues(alpha: opacity);
      case GameTheme.forest:
      case GameTheme.sleighther:
        return theme.snakeColor.withValues(alpha: opacity * 0.9);
      case GameTheme.desert:
        return theme.snakeColor.withValues(alpha: opacity * 0.95);
      case GameTheme.crystal:
        return theme.snakeColor.withValues(alpha: opacity);
    }
  }

  MaskFilter? _getBodyMaskFilter() {
    switch (theme) {
      case GameTheme.classic:
        return null;
      case GameTheme.modern:
        return const MaskFilter.blur(BlurStyle.normal, 0.5);
      case GameTheme.neon:
      case GameTheme.miamiNights:
        return const MaskFilter.blur(BlurStyle.normal, 2.0);
      case GameTheme.retro:
        return null;
      case GameTheme.space:
        return const MaskFilter.blur(BlurStyle.normal, 1.5);
      case GameTheme.ocean:
        return const MaskFilter.blur(BlurStyle.normal, 1.0);
      case GameTheme.cyberpunk:
        return const MaskFilter.blur(BlurStyle.normal, 2.5);
      case GameTheme.forest:
      case GameTheme.sleighther:
        return const MaskFilter.blur(BlurStyle.normal, 0.8);
      case GameTheme.desert:
        return null;
      case GameTheme.crystal:
        return const MaskFilter.blur(BlurStyle.normal, 3.0);
    }
  }

  Radius _getBodyRadius(Rect rect) {
    switch (theme) {
      case GameTheme.classic:
        return Radius.circular(rect.width * 0.15);
      case GameTheme.modern:
        return Radius.circular(rect.width * 0.25);
      case GameTheme.neon:
      case GameTheme.miamiNights:
        return Radius.circular(rect.width * 0.3);
      case GameTheme.retro:
        return Radius.circular(rect.width * 0.2);
      case GameTheme.space:
        return Radius.circular(rect.width * 0.3);
      case GameTheme.ocean:
        return Radius.circular(rect.width * 0.25);
      case GameTheme.cyberpunk:
        return Radius.circular(rect.width * 0.2);
      case GameTheme.forest:
      case GameTheme.sleighther:
        return Radius.circular(rect.width * 0.3);
      case GameTheme.desert:
        return Radius.circular(rect.width * 0.15);
      case GameTheme.crystal:
        return Radius.circular(rect.width * 0.35);
    }
  }

  void _drawBodyHighlight(
    Canvas canvas,
    Rect rect,
    bool isTail,
    double fadeRatio,
  ) {
    if (isTail) return;

    switch (theme) {
      case GameTheme.classic:
        // No highlight for classic theme
        break;
      case GameTheme.modern:
        final highlightRect = Rect.fromLTWH(
          rect.left + rect.width * 0.2,
          rect.top + rect.height * 0.2,
          rect.width * 0.3,
          rect.height * 0.3,
        );

        final highlightPaint = Paint()
          ..color = Colors.white.withValues(alpha: 0.2 * fadeRatio)
          ..isAntiAlias = true;

        canvas.drawOval(highlightRect, highlightPaint);
        break;
      case GameTheme.neon:
      case GameTheme.miamiNights:
        // Core bright spot for neon effect
        final coreRect = Rect.fromLTWH(
          rect.left + rect.width * 0.3,
          rect.top + rect.height * 0.3,
          rect.width * 0.4,
          rect.height * 0.4,
        );

        final corePaint = Paint()
          ..color = theme.accentColor.withValues(alpha: 0.6 * fadeRatio)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.0)
          ..isAntiAlias = true;

        canvas.drawOval(coreRect, corePaint);
        break;
      case GameTheme.retro:
        // Warm highlight for retro theme
        final highlightRect = Rect.fromLTWH(
          rect.left + rect.width * 0.2,
          rect.top + rect.height * 0.2,
          rect.width * 0.4,
          rect.height * 0.4,
        );

        final highlightPaint = Paint()
          ..color = theme.foodColor.withValues(alpha: 0.3 * fadeRatio)
          ..isAntiAlias = true;

        canvas.drawOval(highlightRect, highlightPaint);
        break;
      case GameTheme.space:
        // Cosmic glow for space theme
        final glowRect = Rect.fromLTWH(
          rect.left + rect.width * 0.25,
          rect.top + rect.height * 0.25,
          rect.width * 0.5,
          rect.height * 0.5,
        );

        final glowPaint = Paint()
          ..color = theme.accentColor.withValues(alpha: 0.4 * fadeRatio)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.0)
          ..isAntiAlias = true;

        canvas.drawOval(glowRect, glowPaint);
        break;
      case GameTheme.ocean:
        // Aquatic shimmer for ocean theme
        final shimmerRect = Rect.fromLTWH(
          rect.left + rect.width * 0.15,
          rect.top + rect.height * 0.15,
          rect.width * 0.7,
          rect.height * 0.7,
        );

        final shimmerPaint = Paint()
          ..color = Colors.white.withValues(alpha: 0.25 * fadeRatio)
          ..isAntiAlias = true;

        canvas.drawOval(shimmerRect, shimmerPaint);
        break;
      case GameTheme.cyberpunk:
        // Digital matrix highlight for cyberpunk theme
        final highlightRect = Rect.fromLTWH(
          rect.left + rect.width * 0.2,
          rect.top + rect.height * 0.2,
          rect.width * 0.6,
          rect.height * 0.6,
        );

        final highlightPaint = Paint()
          ..color = theme.accentColor.withValues(alpha: 0.3 * fadeRatio)
          ..isAntiAlias = true;

        canvas.drawRect(highlightRect, highlightPaint);
        break;
      case GameTheme.forest:
      case GameTheme.sleighther:
        // Natural organic highlight for forest theme
        final highlightRect = Rect.fromLTWH(
          rect.left + rect.width * 0.25,
          rect.top + rect.height * 0.25,
          rect.width * 0.5,
          rect.height * 0.5,
        );

        final highlightPaint = Paint()
          ..color = theme.foodColor.withValues(alpha: 0.4 * fadeRatio)
          ..isAntiAlias = true;

        canvas.drawOval(highlightRect, highlightPaint);
        break;
      case GameTheme.desert:
        // Sandy shimmer highlight for desert theme
        final highlightRect = Rect.fromLTWH(
          rect.left + rect.width * 0.3,
          rect.top + rect.height * 0.3,
          rect.width * 0.4,
          rect.height * 0.4,
        );

        final highlightPaint = Paint()
          ..color = theme.accentColor.withValues(alpha: 0.35 * fadeRatio)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.5)
          ..isAntiAlias = true;

        canvas.drawOval(highlightRect, highlightPaint);
        break;
      case GameTheme.crystal:
        // Crystalline refraction highlight
        final highlightRect = Rect.fromLTWH(
          rect.left + rect.width * 0.2,
          rect.top + rect.height * 0.2,
          rect.width * 0.6,
          rect.height * 0.6,
        );

        final highlightPaint = Paint()
          ..color = Colors.white.withValues(alpha: 0.5 * fadeRatio)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.0)
          ..isAntiAlias = true;

        canvas.drawOval(highlightRect, highlightPaint);
        break;
    }
  }

  void _drawPowerUp(Canvas canvas, double cellWidth, double cellHeight) {
    final powerUp = gameState.powerUp;
    if (powerUp == null) return;

    // Force square power-up by using the smaller dimension
    final cellSize = math.min(cellWidth, cellHeight);
    final padding = cellSize * 0.05;

    // Center the square power-up in the cell
    final powerUpSize = cellSize - padding * 2;
    final centerX = powerUp.position.x * cellWidth + cellWidth / 2;
    final centerY = powerUp.position.y * cellHeight + cellHeight / 2;

    final rect = Rect.fromCenter(
      center: Offset(centerX, centerY),
      width: powerUpSize,
      height: powerUpSize,
    );

    // Draw expiration warning ring if power-up is about to expire
    if (powerUp.isExpiringSoon) {
      _drawExpirationWarning(canvas, rect, powerUp.warningIntensity);
    }

    // Sprite path: token-style generated art (dark badge + bright icon +
    // rim glow) that stays readable on every theme — the procedural shapes
    // used raw material colors that disappeared on same-hue backgrounds
    // (blue shield on space/ocean, purple spiral on cyberpunk/crystal).
    // Keeps the existing pulse phase and the expiration ring above.
    final sprite = sprites?.powerUpImage(powerUp.type);
    if (sprite != null) {
      // Same full-cell sizing rationale as the food sprites: the token art
      // has its own transparent margin, so it draws slightly oversize to
      // land the visible badge near cell size.
      final pulseScale = 0.92 + 0.1 * powerUp.pulsePhase;
      final spriteRect = Rect.fromCenter(
        center: rect.center,
        width: cellSize * 1.25,
        height: cellSize * 1.25,
      );
      _drawGroundedSprite(canvas, sprite, spriteRect, scale: pulseScale);
      return;
    }

    switch (powerUp.type) {
      case PowerUpType.speedBoost:
        _drawSpeedBoostPowerUp(canvas, rect, powerUp);
        break;
      case PowerUpType.invincibility:
        _drawInvincibilityPowerUp(canvas, rect, powerUp);
        break;
      case PowerUpType.scoreMultiplier:
        _drawScoreMultiplierPowerUp(canvas, rect, powerUp);
        break;
      case PowerUpType.slowMotion:
        _drawSlowMotionPowerUp(canvas, rect, powerUp);
        break;
      // No hand-drawn fallback for the Dec 2026 pair: a plain disc in the
      // type colour until the sprites load.
      case PowerUpType.magnet:
      case PowerUpType.rewind:
        canvas.drawCircle(
          rect.center,
          rect.width * .38,
          Paint()..color = powerUp.type.color,
        );
    }
  }

  // Draw flashing warning ring around power-up about to expire
  void _drawExpirationWarning(Canvas canvas, Rect rect, double intensity) {
    // Rapid flashing effect using animation time
    final flashPhase = (animationTimeMs ~/ 200) % 2;
    final flashAlpha = flashPhase == 0 ? intensity : intensity * 0.3;

    // Warning color blends from orange to red
    final warningColor = Color.lerp(
      Colors.orange,
      Colors.red,
      intensity,
    )!.withValues(alpha: flashAlpha * 0.8);

    // Draw expanding ring
    final expandedRect = Rect.fromCenter(
      center: rect.center,
      width: rect.width * (1.3 + intensity * 0.2),
      height: rect.height * (1.3 + intensity * 0.2),
    );

    final warningPaint = Paint()
      ..color = warningColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0 + intensity * 2.0
      ..isAntiAlias = true;

    // Draw warning ring
    canvas.drawOval(expandedRect, warningPaint);

    // Draw inner glow for high intensity
    if (intensity > 0.5) {
      final glowPaint = Paint()
        ..color = warningColor.withValues(alpha: (intensity - 0.5) * 0.4)
        ..style = PaintingStyle.fill
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4.0);

      canvas.drawOval(expandedRect, glowPaint);
    }
  }

  void _drawSpeedBoostPowerUp(Canvas canvas, Rect rect, PowerUp powerUp) {
    final pulseScale = 0.9 + 0.1 * powerUp.pulsePhase;
    final scaledRect = Rect.fromCenter(
      center: rect.center,
      width: rect.width * pulseScale,
      height: rect.height * pulseScale,
    );

    // Lightning bolt effect
    final paint = Paint()
      ..color = PowerUpType.speedBoost.color
      ..isAntiAlias = true
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.0);

    // Draw glow effect for certain themes
    if (theme == GameTheme.neon) {
      _drawNeonGlow(canvas, scaledRect, PowerUpType.speedBoost.color, 8.0);
    }

    // Draw lightning bolt shape
    _drawLightningBolt(canvas, scaledRect, paint);
  }

  void _drawInvincibilityPowerUp(Canvas canvas, Rect rect, PowerUp powerUp) {
    final pulseScale = 0.9 + 0.1 * powerUp.pulsePhase;
    final scaledRect = Rect.fromCenter(
      center: rect.center,
      width: rect.width * pulseScale,
      height: rect.height * pulseScale,
    );

    // Shield effect with gradient
    final gradient = RadialGradient(
      colors: [
        PowerUpType.invincibility.color.withValues(alpha: 1.0),
        PowerUpType.invincibility.color.withValues(alpha: 0.3),
      ],
    );

    final paint = Paint()
      ..shader = gradient.createShader(scaledRect)
      ..isAntiAlias = true;

    if (theme == GameTheme.neon) {
      _drawNeonGlow(canvas, scaledRect, PowerUpType.invincibility.color, 10.0);
    }

    // Draw shield shape
    _drawShield(canvas, scaledRect, paint);
  }

  void _drawScoreMultiplierPowerUp(Canvas canvas, Rect rect, PowerUp powerUp) {
    final pulseScale = 0.9 + 0.1 * powerUp.pulsePhase;
    final scaledRect = Rect.fromCenter(
      center: rect.center,
      width: rect.width * pulseScale,
      height: rect.height * pulseScale,
    );

    // Golden coin effect
    final paint = Paint()
      ..color = PowerUpType.scoreMultiplier.color
      ..isAntiAlias = true
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.5);

    if (theme == GameTheme.neon) {
      _drawNeonGlow(canvas, scaledRect, PowerUpType.scoreMultiplier.color, 6.0);
    }

    // Draw coin with dollar sign
    _drawCoin(canvas, scaledRect, paint);
  }

  void _drawSlowMotionPowerUp(Canvas canvas, Rect rect, PowerUp powerUp) {
    final pulseScale = 0.9 + 0.1 * powerUp.pulsePhase;
    final scaledRect = Rect.fromCenter(
      center: rect.center,
      width: rect.width * pulseScale,
      height: rect.height * pulseScale,
    );

    // Spiral/clock effect with gradient
    final gradient = RadialGradient(
      colors: [
        PowerUpType.slowMotion.color.withValues(alpha: 1.0),
        PowerUpType.slowMotion.color.withValues(alpha: 0.5),
      ],
    );

    final paint = Paint()
      ..shader = gradient.createShader(scaledRect)
      ..isAntiAlias = true;

    if (theme == GameTheme.neon) {
      _drawNeonGlow(canvas, scaledRect, PowerUpType.slowMotion.color, 7.0);
    }

    // Draw clock/spiral shape
    _drawSpiral(canvas, scaledRect, paint);
  }

  void _drawLightningBolt(Canvas canvas, Rect rect, Paint paint) {
    final path = Path();
    final center = rect.center;
    final width = rect.width * 0.6;
    final height = rect.height * 0.8;

    // Create zigzag lightning bolt
    path.moveTo(center.dx - width * 0.3, center.dy - height * 0.5);
    path.lineTo(center.dx + width * 0.1, center.dy - height * 0.1);
    path.lineTo(center.dx - width * 0.1, center.dy - height * 0.1);
    path.lineTo(center.dx + width * 0.3, center.dy + height * 0.5);
    path.lineTo(center.dx - width * 0.1, center.dy + height * 0.1);
    path.lineTo(center.dx + width * 0.1, center.dy + height * 0.1);
    path.close();

    canvas.drawPath(path, paint);
  }

  void _drawShield(Canvas canvas, Rect rect, Paint paint) {
    final path = Path();
    final center = rect.center;
    final width = rect.width * 0.7;
    final height = rect.height * 0.8;

    // Create shield shape
    path.moveTo(center.dx, center.dy - height * 0.5);
    path.quadraticBezierTo(
      center.dx + width * 0.5,
      center.dy - height * 0.3,
      center.dx + width * 0.5,
      center.dy,
    );
    path.quadraticBezierTo(
      center.dx + width * 0.5,
      center.dy + height * 0.3,
      center.dx,
      center.dy + height * 0.5,
    );
    path.quadraticBezierTo(
      center.dx - width * 0.5,
      center.dy + height * 0.3,
      center.dx - width * 0.5,
      center.dy,
    );
    path.quadraticBezierTo(
      center.dx - width * 0.5,
      center.dy - height * 0.3,
      center.dx,
      center.dy - height * 0.5,
    );

    canvas.drawPath(path, paint);
  }

  void _drawCoin(Canvas canvas, Rect rect, Paint paint) {
    // Draw circular coin
    canvas.drawOval(rect, paint);

    // Draw dollar sign
    final center = rect.center;
    final textPaint = Paint()
      ..color = Colors.white
      ..isAntiAlias = true;

    final path = Path();
    final size = rect.width * 0.4;

    // Simple dollar sign shape
    path.moveTo(center.dx - size * 0.2, center.dy - size * 0.3);
    path.quadraticBezierTo(
      center.dx - size * 0.3,
      center.dy - size * 0.1,
      center.dx,
      center.dy,
    );
    path.quadraticBezierTo(
      center.dx + size * 0.3,
      center.dy + size * 0.1,
      center.dx - size * 0.2,
      center.dy + size * 0.3,
    );

    // Vertical line
    path.moveTo(center.dx, center.dy - size * 0.4);
    path.lineTo(center.dx, center.dy + size * 0.4);

    textPaint.strokeWidth = 2.0;
    textPaint.style = PaintingStyle.stroke;
    canvas.drawPath(path, textPaint);
  }

  void _drawSpiral(Canvas canvas, Rect rect, Paint paint) {
    final center = rect.center;
    final maxRadius = rect.width * 0.4;

    final path = Path();
    const turns = 2.5;
    const points = 60;

    for (int i = 0; i <= points; i++) {
      final t = i / points;
      final angle = t * turns * 2 * math.pi;
      final radius = maxRadius * t;

      final x = center.dx + radius * math.cos(angle);
      final y = center.dy + radius * math.sin(angle);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 3.0;
    canvas.drawPath(path, paint);
  }

  void _drawSnakeEyes(Canvas canvas, Rect rect, Direction direction) {
    final eyeSize = rect.width * 0.08;
    final eyePaint = Paint()
      ..color = Colors.white
      ..isAntiAlias = true;
    final pupilPaint = Paint()
      ..color = Colors.black
      ..isAntiAlias = true;

    late Offset leftEye, rightEye;

    switch (direction) {
      case Direction.up:
        leftEye = Offset(
          rect.center.dx - rect.width * 0.15,
          rect.top + rect.height * 0.25,
        );
        rightEye = Offset(
          rect.center.dx + rect.width * 0.15,
          rect.top + rect.height * 0.25,
        );
        break;
      case Direction.down:
        leftEye = Offset(
          rect.center.dx - rect.width * 0.15,
          rect.bottom - rect.height * 0.25,
        );
        rightEye = Offset(
          rect.center.dx + rect.width * 0.15,
          rect.bottom - rect.height * 0.25,
        );
        break;
      case Direction.left:
        leftEye = Offset(
          rect.left + rect.width * 0.25,
          rect.center.dy - rect.height * 0.15,
        );
        rightEye = Offset(
          rect.left + rect.width * 0.25,
          rect.center.dy + rect.height * 0.15,
        );
        break;
      case Direction.right:
        leftEye = Offset(
          rect.right - rect.width * 0.25,
          rect.center.dy - rect.height * 0.15,
        );
        rightEye = Offset(
          rect.right - rect.width * 0.25,
          rect.center.dy + rect.height * 0.15,
        );
        break;
    }

    // Draw eyes
    canvas.drawCircle(leftEye, eyeSize, eyePaint);
    canvas.drawCircle(rightEye, eyeSize, eyePaint);
    canvas.drawCircle(leftEye, eyeSize * 0.6, pupilPaint);
    canvas.drawCircle(rightEye, eyeSize * 0.6, pupilPaint);
  }

  void _drawDirectionIndicator(Canvas canvas, Rect rect, Direction direction) {
    final indicatorPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.6)
      ..isAntiAlias = true;

    final path = Path();
    final center = rect.center;
    final size = rect.width * 0.1;

    switch (direction) {
      case Direction.up:
        path.moveTo(center.dx, rect.top + rect.height * 0.1);
        path.lineTo(center.dx - size, rect.top + rect.height * 0.25);
        path.lineTo(center.dx + size, rect.top + rect.height * 0.25);
        break;
      case Direction.down:
        path.moveTo(center.dx, rect.bottom - rect.height * 0.1);
        path.lineTo(center.dx - size, rect.bottom - rect.height * 0.25);
        path.lineTo(center.dx + size, rect.bottom - rect.height * 0.25);
        break;
      case Direction.left:
        path.moveTo(rect.left + rect.width * 0.1, center.dy);
        path.lineTo(rect.left + rect.width * 0.25, center.dy - size);
        path.lineTo(rect.left + rect.width * 0.25, center.dy + size);
        break;
      case Direction.right:
        path.moveTo(rect.right - rect.width * 0.1, center.dy);
        path.lineTo(rect.right - rect.width * 0.25, center.dy - size);
        path.lineTo(rect.right - rect.width * 0.25, center.dy + size);
        break;
    }

    path.close();
    canvas.drawPath(path, indicatorPaint);
  }

  void _drawEnhancedHeadShadow(Canvas canvas, Rect rect) {
    // Create shadow with multiple layers for more realistic depth
    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.3)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3.0)
      ..isAntiAlias = true;

    // Main shadow - offset down and right slightly
    final shadowRect = Rect.fromLTWH(
      rect.left + 2,
      rect.top + 3,
      rect.width,
      rect.height,
    );

    final radius = Radius.circular(rect.width * 0.3);
    canvas.drawRRect(RRect.fromRectAndRadius(shadowRect, radius), shadowPaint);

    // Deeper shadow for more dramatic effect on certain themes
    if (theme == GameTheme.neon ||
        theme == GameTheme.space ||
        theme == GameTheme.cyberpunk) {
      final deepShadowPaint = Paint()
        ..color = Colors.black.withValues(alpha: 0.15)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6.0)
        ..isAntiAlias = true;

      final deepShadowRect = Rect.fromLTWH(
        rect.left + 4,
        rect.top + 5,
        rect.width,
        rect.height,
      );

      canvas.drawRRect(
        RRect.fromRectAndRadius(deepShadowRect, radius),
        deepShadowPaint,
      );
    }
  }

  void _drawBreathingHighlight(
    Canvas canvas,
    Rect rect,
    double breathingScale,
  ) {
    // Subtle breathing highlight that pulses
    final highlightIntensity =
        0.15 +
        0.05 * (breathingScale - 1.0) / 0.03; // Scale intensity with breathing

    final highlightPaint = Paint()
      ..color = Colors.white.withValues(alpha: highlightIntensity)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.0)
      ..isAntiAlias = true;

    // Small highlight spot that moves slightly with breathing
    final highlightRect = Rect.fromLTWH(
      rect.left + rect.width * 0.25,
      rect.top + rect.height * 0.2,
      rect.width * 0.3 * breathingScale,
      rect.height * 0.3 * breathingScale,
    );

    canvas.drawOval(highlightRect, highlightPaint);
  }

  void _drawBodyShadow(Canvas canvas, Rect rect, double fadeRatio) {
    // Body shadow with opacity based on position
    final shadowOpacity = 0.2 * fadeRatio;
    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: shadowOpacity)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.0)
      ..isAntiAlias = true;

    // Offset shadow slightly
    final shadowRect = Rect.fromLTWH(
      rect.left + 1,
      rect.top + 2,
      rect.width,
      rect.height,
    );

    final radius = Radius.circular(rect.width * 0.25);
    canvas.drawRRect(RRect.fromRectAndRadius(shadowRect, radius), shadowPaint);
  }

  void _drawFood(Canvas canvas, double cellWidth, double cellHeight) {
    // Draw the canonical "primary" food, then any extras populated by
    // MultiFood mode. In single-food modes, gameState.foods is empty.
    if (gameState.food != null) {
      _drawSingleFood(canvas, cellWidth, cellHeight, gameState.food!);
    }
    for (final extra in gameState.foods) {
      _drawSingleFood(canvas, cellWidth, cellHeight, extra);
    }
    _drawEatenFood(canvas, cellWidth, cellHeight);
  }

  /// The food eaten on this tick. The game removes it the moment the head's
  /// CELL reaches it, but the drawn head is still gliding there, so it used
  /// to vanish a cell ahead of the mouth (owner, 2026-11-21). It stays put
  /// at full size, then shrinks into the mouth as the head slides over it
  /// (the head is drawn on top, so it disappears inside).
  void _drawEatenFood(Canvas canvas, double cellWidth, double cellHeight) {
    final prev = previousGameState;
    if (prev == null || moveProgress >= 1) return;
    final head = gameState.snake.head;
    // Magnet: the food slides from where it lay to the mouth, with a faint
    // line back to where it was.
    final pull = magnetFrom;
    if (pull != null) {
      for (final f in [?prev.food, ...prev.foods]) {
        if (f.position.x != pull.dx || f.position.y != pull.dy) continue;
        final target = Offset(head.x.toDouble(), head.y.toDouble());
        final k = Curves.easeIn.transform((moveProgress / .8).clamp(0.0, 1.0));
        final move = (target - pull) * k;
        final a = Offset((pull.dx + move.dx + .5) * cellWidth,
            (pull.dy + move.dy + .5) * cellHeight);
        canvas.drawLine(
          Offset((pull.dx + .5) * cellWidth, (pull.dy + .5) * cellHeight),
          a,
          Paint()
            ..strokeWidth = cellWidth * .12
            ..strokeCap = StrokeCap.round
            ..color = PowerUpType.magnet.color
                .withValues(alpha: .45 * (1 - moveProgress)),
        );
        canvas
          ..save()
          ..translate(move.dx * cellWidth, move.dy * cellHeight);
        final scale = 1 - ((moveProgress - .7) / .3).clamp(0.0, 1.0);
        if (scale > .02) {
          _drawSingleFood(canvas, cellWidth, cellHeight, f, scale: scale);
        }
        canvas.restore();
        return;
      }
    }
    for (final f in [?prev.food, ...prev.foods]) {
      if (f.position != head) continue;
      // Full size until the head is over most of it, then into the mouth.
      final k = ((moveProgress - .6) / .4).clamp(0.0, 1.0);
      final scale = 1 - k * k;
      if (scale <= .02) return;
      _drawSingleFood(canvas, cellWidth, cellHeight, f, scale: scale);
      return;
    }
  }

  void _drawSingleFood(
    Canvas canvas,
    double cellWidth,
    double cellHeight,
    Food food, {
    double scale = 1,
  }) {
    if (scale != 1) {
      final c = Offset(food.position.x * cellWidth + cellWidth / 2,
          food.position.y * cellHeight + cellHeight / 2);
      canvas
        ..save()
        ..translate(c.dx, c.dy)
        ..scale(scale)
        ..translate(-c.dx, -c.dy);
      _drawSingleFood(canvas, cellWidth, cellHeight, food);
      canvas.restore();
      return;
    }
    // Force square food by using the smaller dimension
    final cellSize = math.min(cellWidth, cellHeight);
    final padding = _getFoodPadding(cellSize, food.type);

    // Center the square food in the cell
    final foodSize = cellSize - padding * 2;
    final centerX = food.position.x * cellWidth + cellWidth / 2;
    final centerY = food.position.y * cellHeight + cellHeight / 2;

    final rect = Rect.fromCenter(
      center: Offset(centerX, centerY),
      width: foodSize,
      height: foodSize,
    );

    // Living Board: every food sits in a soft gold glow, so a reward always
    // reads as gold on every theme.
    canvas.drawCircle(
      Offset(centerX, centerY),
      cellSize * (food.type == FoodType.normal ? .5 : .62),
      Paint()
        ..color = LB.foodGlow.withValues(alpha: food.type == FoodType.normal ? .35 : .55)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, cellSize * .3),
    );

    // Sprite path: generated art with a soft contact shadow. The sprites
    // carry their own dark outline + rim glow so they read on every theme
    // (the procedural shapes below inherited theme.foodColor, which on some
    // themes matched the snake or vanished into the background).
    // No ring around food on any theme (owner, 2026-11-19: "I still don't
    // like that round circle over food"). Food keeps only its own glow.

    // A scene can dress the food its own way (Sleighther: a bauble).
    final scene = ThemeScenes.of(theme);
    if (scene != null &&
        scene.paintFood(
          canvas,
          Rect.fromCenter(
              center: Offset(centerX, centerY),
              width: cellSize,
              height: cellSize),
          food.type.index,
          animationTimeMs / 1000.0,
        )) {
      return;
    }

    final sprite = sprites?.foodImage(food.type);
    if (sprite != null) {
      // The art has its own transparent margin (subject ≈80% of canvas plus
      // glow falloff), so the draw rect must be AT LEAST the full cell —
      // using the padded `rect` above would shrink the subject twice and
      // leave the food dwarfed by the near-full-cell snake segments. Tier
      // scale mirrors the procedural sizing (special biggest); overshoot
      // past the cell is transparent margin, not visible overlap.
      final tierScale = switch (food.type) {
        FoodType.normal => 1.10,
        FoodType.bonus => 1.22,
        FoodType.special => 1.34,
        FoodType.goldenApple => 1.34,
        FoodType.dietBerry => 1.10,
      };
      // Gentle per-tier pulse so higher-value food visibly "wants" attention.
      final pulse = switch (food.type) {
        FoodType.normal =>
          1.0 + 0.02 * math.sin(animationTimeMs / 320.0),
        FoodType.bonus =>
          1.0 + 0.05 * math.sin(animationTimeMs / 220.0),
        FoodType.special =>
          1.0 + 0.08 * math.sin(animationTimeMs / 160.0),
        // The rarest food pulses fastest: it's gone in a few seconds.
        FoodType.goldenApple =>
          1.0 + 0.10 * math.sin(animationTimeMs / 110.0),
        FoodType.dietBerry =>
          1.0 + 0.03 * math.sin(animationTimeMs / 300.0),
      };
      final spriteRect = Rect.fromCenter(
        center: Offset(centerX, centerY),
        width: cellSize * tierScale,
        height: cellSize * tierScale,
      );
      _drawGroundedSprite(canvas, sprite, spriteRect, scale: pulse);
      return;
    }

    switch (food.type) {
      case FoodType.normal:
        _drawNormalFood(canvas, rect);
        break;
      case FoodType.bonus:
        _drawBonusFood(canvas, rect);
        break;
      case FoodType.special:
        _drawSpecialFood(canvas, rect);
        break;
      case FoodType.goldenApple:
        _drawBonusFood(canvas, rect);
        break;
      case FoodType.dietBerry:
        _drawNormalFood(canvas, rect);
        break;
    }
  }

  /// Draw a pickup sprite with the shared contact-shadow blob underneath so
  /// it sits "on" the board instead of floating.
  void _drawGroundedSprite(
    Canvas canvas,
    ui.Image image,
    Rect rect, {
    double scale = 1.0,
  }) {
    final shadow = sprites?.foodShadow;
    if (shadow != null) {
      // The shadow art lives in the lower-middle of its canvas; drawing it
      // into a slightly widened cell rect lands it under the sprite's base.
      final shadowRect = Rect.fromCenter(
        center: rect.center.translate(0, rect.height * 0.06),
        width: rect.width * 1.15,
        height: rect.height * 1.15,
      );
      final shadowPaint = Paint()
        ..color = Colors.white.withValues(alpha: 0.5)
        ..filterQuality = FilterQuality.medium;
      canvas.drawImageRect(
        shadow,
        Rect.fromLTWH(
            0, 0, shadow.width.toDouble(), shadow.height.toDouble()),
        shadowRect,
        shadowPaint,
      );
    }

    final dst = Rect.fromCenter(
      center: rect.center,
      width: rect.width * scale,
      height: rect.height * scale,
    );
    canvas.drawImageRect(
      image,
      Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
      dst,
      _spritePaint,
    );
  }

  double _getFoodPadding(double cellSize, FoodType type) {
    switch (type) {
      case FoodType.normal:
        return cellSize * 0.12; // Normal size - more padding for cleaner look
      case FoodType.bonus:
        return cellSize * 0.08; // Slightly bigger
      case FoodType.special:
      case FoodType.goldenApple:
        return cellSize * 0.04; // Much bigger - almost fills cell
      case FoodType.dietBerry:
        return cellSize * 0.12;
    }
  }

  void _drawNormalFood(Canvas canvas, Rect rect) {
    // Draw apple-like shape for normal food
    _drawAppleFood(canvas, rect);
  }

  void _drawAppleFood(Canvas canvas, Rect rect) {
    final center = rect.center;
    final size = rect.width; // rect is now guaranteed to be square
    final radius = size / 2;

    // Draw neon glow for neon theme first
    if (theme == GameTheme.neon) {
      _drawNeonGlow(canvas, rect, theme.foodColor, 6.0);
    }

    // Apple body - perfect circle for clean look
    final appleRadius = radius * 0.85; // Slightly smaller than the full rect

    // Apple gradient derived from theme.foodColor (lighter → base → darker)
    final baseHsl = HSLColor.fromColor(theme.foodColor);
    final lightShade = baseHsl
        .withLightness((baseHsl.lightness + 0.18).clamp(0.0, 1.0))
        .toColor();
    final darkShade = baseHsl
        .withLightness((baseHsl.lightness - 0.25).clamp(0.0, 1.0))
        .toColor();
    final appleGradient = RadialGradient(
      center: const Alignment(-0.3, -0.4),
      radius: 0.8,
      colors: [lightShade, theme.foodColor, darkShade],
      stops: const [0.0, 0.6, 1.0],
    );

    final appleRect = Rect.fromCenter(
      center: center,
      width: appleRadius * 2,
      height: appleRadius * 2,
    );

    final applePaint = Paint()
      ..shader = appleGradient.createShader(appleRect)
      ..isAntiAlias = true;

    if (theme == GameTheme.neon) {
      applePaint.maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.0);
    }

    // Draw apple body as perfect circle
    canvas.drawCircle(center, appleRadius, applePaint);

    // Apple highlight - smaller and better positioned
    final highlightPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.5)
      ..isAntiAlias = true;

    final highlightCenter = Offset(
      center.dx - appleRadius * 0.25,
      center.dy - appleRadius * 0.35,
    );

    canvas.drawCircle(highlightCenter, appleRadius * 0.2, highlightPaint);

    // Apple stem - small rectangle at top
    final stemPaint = Paint()
      ..color =
          const Color(0xFF8B4513) // Brown
      ..isAntiAlias = true;

    final stemRect = Rect.fromCenter(
      center: Offset(center.dx, center.dy - appleRadius - radius * 0.08),
      width: radius * 0.12,
      height: radius * 0.15,
    );

    canvas.drawRect(stemRect, stemPaint);

    // Small leaf on stem
    final leafPaint = Paint()
      ..color =
          const Color(0xFF228B22) // Forest green
      ..isAntiAlias = true;

    final leafRect = Rect.fromCenter(
      center: Offset(
        center.dx + radius * 0.08,
        center.dy - appleRadius - radius * 0.05,
      ),
      width: radius * 0.15,
      height: radius * 0.08,
    );

    canvas.drawOval(leafRect, leafPaint);
  }

  MaskFilter? _getFoodMaskFilter() {
    switch (theme) {
      case GameTheme.classic:
        return null;
      case GameTheme.modern:
        return const MaskFilter.blur(BlurStyle.normal, 1.0);
      case GameTheme.neon:
      case GameTheme.miamiNights:
        return const MaskFilter.blur(BlurStyle.normal, 3.0);
      case GameTheme.retro:
        return const MaskFilter.blur(BlurStyle.normal, 0.5);
      case GameTheme.space:
        return const MaskFilter.blur(BlurStyle.normal, 2.0);
      case GameTheme.ocean:
        return const MaskFilter.blur(BlurStyle.normal, 1.5);
      case GameTheme.cyberpunk:
        return const MaskFilter.blur(BlurStyle.normal, 2.5);
      case GameTheme.forest:
      case GameTheme.sleighther:
        return const MaskFilter.blur(BlurStyle.normal, 1.0);
      case GameTheme.desert:
        return const MaskFilter.blur(BlurStyle.normal, 0.8);
      case GameTheme.crystal:
        return const MaskFilter.blur(BlurStyle.normal, 3.5);
    }
  }

  void _drawBonusFood(Canvas canvas, Rect rect) {
    // Enhanced bonus food with theme-specific effects
    final colors = theme == GameTheme.neon
        ? [theme.foodColor, theme.accentColor, const Color(0xFFFFD700)]
        : [theme.foodColor, Colors.orange, const Color(0xFFFFD700)];

    final outerGradient = LinearGradient(colors: colors).createShader(rect);
    _foodPaint.shader = outerGradient;
    _foodPaint.maskFilter = _getFoodMaskFilter();

    // Enhanced glow for bonus food
    if (theme == GameTheme.neon) {
      _drawNeonGlow(canvas, rect, theme.foodColor, 8.0);
    }

    // Use guaranteed square dimensions
    final radius = rect.width / 2; // rect is now square
    canvas.drawCircle(rect.center, radius * 0.9, _foodPaint);

    // Theme-specific inner effects
    final innerAlpha = theme == GameTheme.neon ? 0.7 : 0.5;
    final innerPaint = Paint()
      ..color = Colors.white.withValues(alpha: innerAlpha)
      ..isAntiAlias = true;

    if (theme == GameTheme.neon) {
      innerPaint.maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.0);
    }

    canvas.drawCircle(rect.center, radius * 0.4, innerPaint);

    // Enhanced sparkle effect
    final sparkleCount = theme == GameTheme.neon ? 5 : 3;
    _drawSparkles(canvas, rect, sparkleCount);
  }

  void _drawSpecialFood(Canvas canvas, Rect rect) {
    final scale = pulseAnimation.value;

    // Theme-specific special food colors
    final colors = theme == GameTheme.neon
        ? [
            const Color(0xFFFFD700), // Gold
            theme.accentColor, // Neon green
            theme.foodColor, // Deep pink
            const Color(0xFF00FFFF), // Electric cyan
          ]
        : [
            const Color(0xFFFFD700), // Gold
            theme.foodColor,
            const Color(0xFF9C27B0), // Purple
            const Color(0xFF00BCD4), // Cyan
          ];

    // Draw massive glow for neon theme
    if (theme == GameTheme.neon) {
      _drawNeonGlow(canvas, rect, const Color(0xFFFFD700), 15.0 * scale);
    }

    // Draw special food as a star shape instead of circle for distinction
    _drawSpecialFoodStar(canvas, rect, colors, scale);

    // Enhanced sparkle effect with theme-specific count
    final sparkleCount = theme == GameTheme.neon ? 12 : 8;
    _drawSparkles(canvas, rect, sparkleCount);
  }

  void _drawSpecialFoodStar(
    Canvas canvas,
    Rect rect,
    List<Color> colors,
    double scale,
  ) {
    final center = rect.center;
    final outerRadius = (rect.width / 2) * scale;
    final innerRadius = outerRadius * 0.4;

    // Multi-layer star with enhanced effects
    for (int i = colors.length - 1; i >= 0; i--) {
      final layerOuterRadius = outerRadius * (1.0 - i * 0.15);
      final layerInnerRadius = innerRadius * (1.0 - i * 0.15);

      final layerPaint = Paint()
        ..color = colors[i].withValues(alpha: 0.95)
        ..isAntiAlias = true;

      // Enhanced blur effects based on theme
      final blurIntensity = theme == GameTheme.neon
          ? 4.0 + i.toDouble() * 2.0
          : 2.0 + i.toDouble();

      layerPaint.maskFilter = MaskFilter.blur(BlurStyle.normal, blurIntensity);

      // Draw 8-pointed star
      final starPath = _createStarPath(
        center,
        layerOuterRadius,
        layerInnerRadius,
        8,
      );
      canvas.drawPath(starPath, layerPaint);
    }
  }

  Path _createStarPath(
    Offset center,
    double outerRadius,
    double innerRadius,
    int points,
  ) {
    final path = Path();
    final angleStep = (math.pi * 2) / (points * 2);

    for (int i = 0; i < points * 2; i++) {
      final angle = i * angleStep - math.pi / 2; // Start from top
      final radius = i % 2 == 0 ? outerRadius : innerRadius;
      final x = center.dx + radius * math.cos(angle);
      final y = center.dy + radius * math.sin(angle);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    path.close();
    return path;
  }

  void _drawSparkles(Canvas canvas, Rect rect, int count) {
    final sparklePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.8)
      ..strokeWidth = 1.5
      ..isAntiAlias = true;

    final sparkleSize = rect.width * 0.1;

    for (int i = 0; i < count; i++) {
      final angle = (i * 60.0 + animationTimeMs * 0.01) * (3.14159 / 180);
      final radius = rect.width * (0.3 + 0.2 * (i % 2));
      final sparkleCenter = Offset(
        rect.center.dx + radius * math.cos(angle),
        rect.center.dy + radius * math.sin(angle),
      );

      // Draw cross sparkle
      canvas.drawLine(
        Offset(sparkleCenter.dx - sparkleSize, sparkleCenter.dy),
        Offset(sparkleCenter.dx + sparkleSize, sparkleCenter.dy),
        sparklePaint,
      );
      canvas.drawLine(
        Offset(sparkleCenter.dx, sparkleCenter.dy - sparkleSize),
        Offset(sparkleCenter.dx, sparkleCenter.dy + sparkleSize),
        sparklePaint,
      );
    }
  }

  void _drawCrashIndicators(
    Canvas canvas,
    double cellWidth,
    double cellHeight,
  ) {
    final crashPosition = gameState.crashPosition!;
    final crashReason = gameState.crashReason!;

    // Comic-style impact star flashed at the crash cell for the first
    // ~half second: scales up fast, spins slightly, fades out. Drawn under
    // the shockwave ring so the ring stays the outline of the effect.
    final star = sprites?.impactStar;
    final crashT = crashElapsedSeconds;
    if (star != null && crashT != null && crashT < 0.5) {
      final p = (crashT / 0.5).clamp(0.0, 1.0);
      final eased = Curves.easeOutCubic.transform(p);
      final cellSize = math.min(cellWidth, cellHeight);
      final size = cellSize * (1.2 + 1.6 * eased);
      final center = Offset(
        crashPosition.x * cellWidth + cellWidth / 2,
        crashPosition.y * cellHeight + cellHeight / 2,
      );
      final paint = Paint()
        ..color = Colors.white.withValues(alpha: 1.0 - eased)
        ..filterQuality = FilterQuality.medium
        ..isAntiAlias = true;
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(eased * 0.5);
      canvas.drawImageRect(
        star,
        Rect.fromLTWH(0, 0, star.width.toDouble(), star.height.toDouble()),
        Rect.fromCenter(center: Offset.zero, width: size, height: size),
        paint,
      );
      canvas.restore();
    }

    // Expanding "shockwave" ring at the crash cell — pulses outward each
    // cycle so the player's eye snaps to the cell that killed them. The
    // sustained blink below holds the spotlight for the rest of the crash
    // window; this ring is the punch.
    _drawCrashShockwave(
      canvas,
      crashPosition,
      cellWidth,
      cellHeight,
      crashReason == CrashReason.wallCollision ? Colors.red : Colors.orange,
    );
    if (gameState.collisionBodyPart != null) {
      _drawCrashShockwave(
        canvas,
        gameState.collisionBodyPart!,
        cellWidth,
        cellHeight,
        Colors.yellow,
      );
    }

    // Blinking animation for better visibility (rapid on/off blinking)
    final blinkValue = pulseAnimation.value;
    final isVisible =
        (blinkValue > 0.5); // Creates strong on/off blinking effect

    if (isVisible) {
      final pulseIntensity = 1.0; // Full intensity when visible
      if (crashReason == CrashReason.wallCollision) {
        _drawWallCrashIndicator(
          canvas,
          crashPosition,
          cellWidth,
          cellHeight,
          pulseIntensity,
        );
      } else if (crashReason == CrashReason.selfCollision) {
        _drawSelfCollisionIndicator(
          canvas,
          crashPosition,
          cellWidth,
          cellHeight,
          pulseIntensity,
        );
      }
    }
  }

  // Expanding ring overlay drawn on top of the base crash indicator.
  // pulseAnimation oscillates 0..1; we read it as a continuous radius
  // multiplier so the ring grows outward and fades each cycle.
  void _drawCrashShockwave(
    Canvas canvas,
    Position cell,
    double cellWidth,
    double cellHeight,
    Color color,
  ) {
    final rect = Rect.fromLTWH(
      cell.x * cellWidth,
      cell.y * cellHeight,
      cellWidth,
      cellHeight,
    );
    final t = pulseAnimation.value.clamp(0.0, 1.0);
    final radius = (cellWidth * 0.5) + (cellWidth * 1.4 * t);
    final alpha = (1.0 - t) * 0.85;
    if (alpha <= 0.01) return;
    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = cellWidth * 0.12 * (1.0 - t * 0.6)
      ..color = color.withValues(alpha: alpha);
    canvas.drawCircle(rect.center, radius, ring);
  }

  void _drawWallCrashIndicator(
    Canvas canvas,
    Position crashPosition,
    double cellWidth,
    double cellHeight,
    double pulseIntensity,
  ) {
    // Show wall collision with red "X" and warning signs
    final rect = Rect.fromLTWH(
      crashPosition.x * cellWidth,
      crashPosition.y * cellHeight,
      cellWidth,
      cellHeight,
    );

    // Background flash
    _crashPaint.color = Colors.red.withValues(alpha: 0.6 * pulseIntensity);
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(cellWidth * 0.1)),
      _crashPaint,
    );

    // Draw "X" mark
    _collisionPaint.color = Colors.white.withValues(
      alpha: 0.9 * pulseIntensity,
    );
    _collisionPaint.strokeWidth = cellWidth * 0.15;

    final margin = cellWidth * 0.2;
    canvas.drawLine(
      Offset(rect.left + margin, rect.top + margin),
      Offset(rect.right - margin, rect.bottom - margin),
      _collisionPaint,
    );
    canvas.drawLine(
      Offset(rect.right - margin, rect.top + margin),
      Offset(rect.left + margin, rect.bottom - margin),
      _collisionPaint,
    );

    // Draw border around crash position
    _collisionPaint.color = Colors.red.withValues(alpha: 0.8 * pulseIntensity);
    _collisionPaint.strokeWidth = 4.0;
    _collisionPaint.style = PaintingStyle.stroke;
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(cellWidth * 0.15)),
      _collisionPaint,
    );
  }

  void _drawSelfCollisionIndicator(
    Canvas canvas,
    Position crashPosition,
    double cellWidth,
    double cellHeight,
    double pulseIntensity,
  ) {
    final rect = Rect.fromLTWH(
      crashPosition.x * cellWidth,
      crashPosition.y * cellHeight,
      cellWidth,
      cellHeight,
    );

    // Head crash position - orange flash
    _crashPaint.color = Colors.orange.withValues(alpha: 0.7 * pulseIntensity);
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(cellWidth * 0.1)),
      _crashPaint,
    );

    // Draw collision point marker at head
    _collisionPaint.color = Colors.white.withValues(
      alpha: 0.9 * pulseIntensity,
    );
    _collisionPaint.style = PaintingStyle.fill;
    canvas.drawCircle(rect.center, cellWidth * 0.15, _collisionPaint);

    // Highlight the body part that was hit (if available)
    if (gameState.collisionBodyPart != null) {
      final bodyPartRect = Rect.fromLTWH(
        gameState.collisionBodyPart!.x * cellWidth,
        gameState.collisionBodyPart!.y * cellHeight,
        cellWidth,
        cellHeight,
      );

      // Yellow highlight for the body part that was hit
      _crashPaint.color = Colors.yellow.withValues(alpha: 0.6 * pulseIntensity);
      canvas.drawRRect(
        RRect.fromRectAndRadius(bodyPartRect, Radius.circular(cellWidth * 0.1)),
        _crashPaint,
      );

      // Draw connection line between head and collision body part
      _collisionPaint.color = Colors.red.withValues(
        alpha: 0.7 * pulseIntensity,
      );
      _collisionPaint.style = PaintingStyle.stroke;
      _collisionPaint.strokeWidth = 3.0;

      canvas.drawLine(rect.center, bodyPartRect.center, _collisionPaint);

      // Draw border around collision body part
      _collisionPaint.color = Colors.yellow.withValues(
        alpha: 0.8 * pulseIntensity,
      );
      _collisionPaint.strokeWidth = 3.0;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          bodyPartRect,
          Radius.circular(cellWidth * 0.15),
        ),
        _collisionPaint,
      );
    }

    // Draw border around head crash position
    _collisionPaint.color = Colors.orange.withValues(
      alpha: 0.8 * pulseIntensity,
    );
    _collisionPaint.strokeWidth = 4.0;
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(cellWidth * 0.15)),
      _collisionPaint,
    );
  }

  // Get the selected skin colors
  List<Color> _getSelectedSkinColors() {
    final selectedSkinType = SnakeSkinType.values.firstWhere(
      (type) => type.id == premiumState.selectedSkinId,
      orElse: () => SnakeSkinType.classic,
    );
    return selectedSkinType.colors;
  }

  /// Resolve the active skin type once per call. Centralized so the
  /// signature painter and the existing color helpers stay in sync.
  SnakeSkinType _getSelectedSkinType() {
    return SnakeSkinType.values.firstWhere(
      (type) => type.id == premiumState.selectedSkinId,
      orElse: () => SnakeSkinType.classic,
    );
  }

  /// Per-skin signature overlay. Drawn ON TOP of the base segment so
  /// each premium skin gets a distinctive in-game look beyond just
  /// a different color palette. Classic, owned/unowned/locked checks
  /// short-circuit early so this is zero-cost for the default snake.
  void _drawSkinSignature(
    Canvas canvas,
    Rect rect, {
    required bool isHead,
    required int segmentIndex,
    required int totalLength,
  }) {
    if (premiumState.selectedSkinId == 'classic') return;
    if (!premiumState.isSkinUsable(premiumState.selectedSkinId)) return;
    final skin = _getSelectedSkinType();
    final t = pulseAnimation.value; // 0..1 breathing
    final timeSec = animationTimeMs / 1000.0;

    switch (skin) {
      case SnakeSkinType.classic:
        return;

      case SnakeSkinType.golden:
        // Animated metallic specular band sliding diagonally across
        // the segment. Mimics light catching a polished surface.
        _drawDiagonalShimmer(canvas, rect,
            phase: (timeSec * 0.6) % 1.0,
            color: const Color(0xFFFFF6C4));
        break;

      case SnakeSkinType.rainbow:
        // Small white sparkle that pops on the leading edge — the
        // body color already cycles via _getBodyColor's rotation.
        _drawCenterSparkle(canvas, rect,
            intensity: (math.sin(timeSec * 6 + segmentIndex) + 1) * 0.5,
            color: Colors.white);
        break;

      case SnakeSkinType.galaxy:
        // Tiny starfield dots scattered on the segment.
        _drawStarSpecks(canvas, rect, seed: segmentIndex * 11);
        break;

      case SnakeSkinType.dragon:
        // Curved scale ridge across the segment top — gives a hint
        // of reptilian armor without overwhelming the base color.
        _drawScaleRidge(canvas, rect,
            color: const Color(0xFFFFD700).withValues(alpha: 0.75));
        break;

      case SnakeSkinType.electric:
        // Tiny lightning zigzag on every 2nd-3rd segment, intensity
        // pulsing with breathing animation. Heads get a bright spark.
        if (isHead || segmentIndex % 3 == 0) {
          _drawSparkBolt(canvas, rect,
              flashOn: t > 0.55 || isHead,
              color: const Color(0xFF00E5FF));
        }
        break;

      case SnakeSkinType.fire:
        // Small ember dots above the segment with orange-yellow glow.
        // Position drifts upward with time to feel like rising heat.
        _drawEmberDots(canvas, rect,
            phase: timeSec + segmentIndex * 0.15,
            colorHot: const Color(0xFFFFD27A),
            colorCool: const Color(0xFFFF6A00));
        break;

      case SnakeSkinType.ice:
        // Tiny frost specks (X-shaped crystals) near top edges.
        _drawFrostSpecks(canvas, rect, seed: segmentIndex);
        break;

      case SnakeSkinType.shadow:
        // Smoky outer halo — a soft dark blur ringing the segment.
        _drawSmokyHalo(canvas, rect);
        break;

      case SnakeSkinType.neon:
        // Strong outer glow halo, color cycling between lime/pink.
        final phase = (math.sin(timeSec * 3 + segmentIndex * 0.4) + 1) * 0.5;
        final glow = Color.lerp(
            const Color(0xFF39FF14), const Color(0xFFFF1493), phase)!;
        _drawSoftHalo(canvas, rect, color: glow, radiusMul: 1.4);
        break;

      case SnakeSkinType.crystal:
        // Triangular facet highlight on top-left of the segment.
        _drawFacetHighlight(canvas, rect);
        break;

      case SnakeSkinType.cosmic:
        // Purple nebula haze halo + 1-2 tiny stars per segment.
        _drawSoftHalo(canvas, rect,
            color: const Color(0xFFB46AFF).withValues(alpha: 0.45),
            radiusMul: 1.2);
        _drawStarSpecks(canvas, rect, seed: segmentIndex * 7, count: 2);
        break;

      case SnakeSkinType.sprout:
        if (isHead) _drawLeaves(canvas, rect);
        break;
    }
  }

  /// Sprout's two leaves, growing back from the head so the face stays clear.
  void _drawLeaves(Canvas canvas, Rect rect) {
    final back = switch (_glideDirection()) {
      Direction.right => math.pi,
      Direction.left => 0.0,
      Direction.down => -math.pi / 2,
      Direction.up => math.pi / 2,
    };
    final w = rect.width;
    final leaf = Path()
      ..moveTo(0, 0)
      ..quadraticBezierTo(w * .26, -w * .24, w * .56, 0)
      ..quadraticBezierTo(w * .26, w * .16, 0, 0)
      ..close();
    final fill = Paint()..color = const Color(0xFF2E8B4F);
    final vein = Paint()
      ..color = const Color(0xFFD4F5A0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = math.max(.6, w * .045);
    for (final side in const [-1.0, 1.0]) {
      canvas.save();
      canvas.translate(rect.center.dx, rect.center.dy);
      canvas.rotate(back + side * .62);
      canvas.drawPath(leaf, fill);
      canvas.drawLine(Offset(w * .08, 0), Offset(w * .44, 0), vein);
      canvas.restore();
    }
  }

  void _drawDiagonalShimmer(Canvas canvas, Rect rect,
      {required double phase, required Color color}) {
    // Diagonal band: animate `phase` from 0..1, mapping to a thin
    // bright stripe sliding from top-left to bottom-right.
    final w = rect.width;
    final shimmerX = rect.left - w * 0.4 + (w * 1.8) * phase;
    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          color.withValues(alpha: 0.0),
          color.withValues(alpha: 0.55),
          color.withValues(alpha: 0.0),
        ],
        stops: const [0.45, 0.5, 0.55],
      ).createShader(Rect.fromLTWH(
          shimmerX - w * 0.5, rect.top, w * 1.0, rect.height));
    final r = Radius.circular(rect.width * 0.3);
    canvas.save();
    canvas.clipRRect(RRect.fromRectAndRadius(rect, r));
    canvas.drawRect(rect, paint);
    canvas.restore();
  }

  void _drawCenterSparkle(Canvas canvas, Rect rect,
      {required double intensity, required Color color}) {
    if (intensity < 0.3) return;
    final r = rect.width * 0.10 * intensity;
    canvas.drawCircle(
      rect.center,
      r,
      Paint()
        ..color = color.withValues(alpha: intensity * 0.85)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2),
    );
  }

  void _drawStarSpecks(Canvas canvas, Rect rect,
      {required int seed, int count = 3}) {
    final rng = math.Random(seed);
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.78)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 0.6);
    for (var i = 0; i < count; i++) {
      final x = rect.left + rect.width * (0.2 + rng.nextDouble() * 0.6);
      final y = rect.top + rect.height * (0.2 + rng.nextDouble() * 0.6);
      canvas.drawCircle(Offset(x, y), 0.9, paint);
    }
  }

  void _drawScaleRidge(Canvas canvas, Rect rect, {required Color color}) {
    // Two stacked thin arcs that read as a scale outline running
    // across the segment.
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..strokeCap = StrokeCap.round;
    final pad = rect.width * 0.18;
    final rect1 = Rect.fromLTWH(
        rect.left + pad, rect.top + rect.height * 0.10,
        rect.width - 2 * pad, rect.height * 0.45);
    canvas.drawArc(rect1, math.pi, math.pi, false, paint);
    paint.color = color.withValues(alpha: 0.35);
    final rect2 = Rect.fromLTWH(
        rect.left + pad * 1.6, rect.top + rect.height * 0.25,
        rect.width - 2 * pad * 1.6, rect.height * 0.40);
    canvas.drawArc(rect2, math.pi, math.pi, false, paint);
  }

  void _drawSparkBolt(Canvas canvas, Rect rect,
      {required bool flashOn, required Color color}) {
    if (!flashOn) return;
    final paint = Paint()
      ..color = color.withValues(alpha: 0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 0.8);
    final cx = rect.center.dx;
    final cy = rect.center.dy;
    final w = rect.width * 0.5;
    final h = rect.height * 0.5;
    final path = Path()
      ..moveTo(cx - w * 0.4, cy - h * 0.35)
      ..lineTo(cx - w * 0.05, cy - h * 0.05)
      ..lineTo(cx + w * 0.05, cy + h * 0.05)
      ..lineTo(cx + w * 0.4, cy + h * 0.35);
    canvas.drawPath(path, paint);
  }

  void _drawEmberDots(Canvas canvas, Rect rect,
      {required double phase,
      required Color colorHot,
      required Color colorCool}) {
    // 2 ember dots drifting upward; phase advances => dots move up
    // and fade out, then re-spawn at the bottom.
    for (var i = 0; i < 2; i++) {
      final local = (phase + i * 0.5) % 1.0;
      final cx = rect.center.dx + (i == 0 ? -rect.width * 0.18 : rect.width * 0.16);
      final cy = rect.bottom - rect.height * local * 0.55 - 2;
      if (cy < rect.top - 2) continue;
      final alpha = (1.0 - local).clamp(0.0, 1.0);
      final c = Color.lerp(colorHot, colorCool, local)!
          .withValues(alpha: alpha * 0.85);
      canvas.drawCircle(
        Offset(cx, cy),
        1.4,
        Paint()
          ..color = c
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.5),
      );
    }
  }

  void _drawFrostSpecks(Canvas canvas, Rect rect, {required int seed}) {
    final rng = math.Random(seed);
    final paint = Paint()
      ..color = const Color(0xFFE0FBFF).withValues(alpha: 0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.7
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 2; i++) {
      final cx = rect.left + rect.width * (0.18 + rng.nextDouble() * 0.6);
      final cy = rect.top + rect.height * (0.10 + rng.nextDouble() * 0.30);
      const s = 1.5;
      canvas.drawLine(Offset(cx - s, cy - s), Offset(cx + s, cy + s), paint);
      canvas.drawLine(Offset(cx - s, cy + s), Offset(cx + s, cy - s), paint);
      canvas.drawLine(Offset(cx, cy - s * 1.4), Offset(cx, cy + s * 1.4), paint);
    }
  }

  void _drawSmokyHalo(Canvas canvas, Rect rect) {
    final paint = Paint()
      ..color = Colors.black.withValues(alpha: 0.5)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
    canvas.drawCircle(rect.center, rect.width * 0.62, paint);
  }

  void _drawSoftHalo(Canvas canvas, Rect rect,
      {required Color color, required double radiusMul}) {
    final paint = Paint()
      ..color = color
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5);
    canvas.drawCircle(rect.center, rect.width * 0.5 * radiusMul, paint);
  }

  void _drawFacetHighlight(Canvas canvas, Rect rect) {
    // Triangular highlight on the top-left for a crystalline feel.
    final path = Path()
      ..moveTo(rect.left + rect.width * 0.18, rect.top + rect.height * 0.16)
      ..lineTo(rect.left + rect.width * 0.46, rect.top + rect.height * 0.16)
      ..lineTo(rect.left + rect.width * 0.18, rect.top + rect.height * 0.50)
      ..close();
    canvas.drawPath(
      path,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.40)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 0.6),
    );
  }

  @override
  bool shouldRepaint(covariant OptimizedGameBoardPainter oldDelegate) {
    // Performance: Removed debug logging that ran on every shouldRepaint check
    // (up to 60 times/sec). Keeping the comparison logic only.
    return oldDelegate.gameState != gameState ||
        oldDelegate.theme != theme ||
        oldDelegate.pulseAnimation.value != pulseAnimation.value ||
        oldDelegate.moveProgress != moveProgress ||
        oldDelegate.previousGameState != previousGameState ||
        oldDelegate.premiumState.selectedSkinId !=
            premiumState.selectedSkinId ||
        oldDelegate.premiumState.selectedTrailId !=
            premiumState.selectedTrailId ||
        !setEquals(
          oldDelegate.premiumState.ownedSkins,
          premiumState.ownedSkins,
        ) ||
        !setEquals(
          oldDelegate.premiumState.ownedTrails,
          premiumState.ownedTrails,
        );
  }
}

// Background painter for enhanced visual effects matching home screen.
// Public so the Flame renderer can reuse the exact same drawing during the
// migration (see lib/game/flame/components/legacy_board_component.dart).
class GameBoardBackgroundPainter extends CustomPainter {
  final GameTheme theme;

  /// Grid stroke width, in WORLD units.
  ///
  /// This painter draws into the fixed-resolution Flame world, where one cell
  /// is always [GameConstants.cellSize] units regardless of the board — so the
  /// grid is cell-aligned for free, but a hard-coded stroke width is not
  /// device- or board-independent. The camera scales the whole world
  /// (`boardWidth * cellSize` units wide) down to the viewport, and that scale
  /// swings with the board size: on a ~360dp phone board a fixed 1.0 rendered
  /// at ~1.2dp on a 15x15 board but only ~0.36dp on a 50x50 — a 3.3x spread —
  /// and on a tablet the small boards climbed past 2dp, which reads as
  /// heavy-handed grid lines rather than the intended hairline.
  ///
  /// The caller passes the reciprocal of the world-to-screen scale so the line
  /// lands at a consistent on-screen hairline everywhere.
  final double lineWidth;

  GameBoardBackgroundPainter(this.theme, {this.lineWidth = 1.0});

  @override
  void paint(Canvas canvas, Size size) {
    // Grid aligned to the actual play cells. The old 35px pattern didn't
    // match the 20px cell size, so the board's texture ran at a different
    // (and misaligned) scale from everything the player interacts with —
    // a big part of why the board read as a separate, "zoomed-in" surface.
    // Drawing the real cell grid (faintly, on every theme) both anchors the
    // texture to gameplay and telegraphs exact food/snake positions.
    // Neon and cyberpunk keep a more present grid — it's part of their look,
    // and they previously got one by accident: OptimizedGameBoardPainter drew
    // a second grid over this one for exactly those two themes, landing at a
    // combined ~0.14 alpha. That double-draw is gone (uneven line, redundant
    // path every frame), so the intended emphasis is expressed here instead,
    // as a single clean stroke.
    final isGridForwardTheme =
        theme == GameTheme.neon || theme == GameTheme.cyberpunk;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = lineWidth
      ..color = theme.accentColor
          .withValues(alpha: isGridForwardTheme ? 0.12 : 0.06);

    const gridSize = GameConstants.cellSize;

    for (double x = 0; x <= size.width; x += gridSize) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }

    for (double y = 0; y <= size.height; y += gridSize) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }

    // Decorative shapes matching home screen — sized relative to the board
    // (fixed radii used to blow up when the fixed-resolution world was
    // scaled to the screen).
    final shapePaint = Paint()
      ..style = PaintingStyle.fill
      ..color = theme.foodColor.withValues(alpha: 0.02);

    canvas.drawCircle(
      Offset(size.width * 0.15, size.height * 0.25),
      size.shortestSide * 0.11,
      shapePaint,
    );

    canvas.drawCircle(
      Offset(size.width * 0.85, size.height * 0.75),
      size.shortestSide * 0.15,
      shapePaint,
    );

    // Additional theme-specific enhancements
    switch (theme) {
      case GameTheme.miamiNights:
        _drawMiamiNightsEnhancements(canvas, size);
        break;
      case GameTheme.neon:
        _drawNeonEnhancements(canvas, size);
        break;
      case GameTheme.space:
        _drawSpaceEnhancements(canvas, size);
        break;
      case GameTheme.ocean:
        _drawOceanEnhancements(canvas, size);
        break;
      case GameTheme.modern:
        _drawModernEnhancements(canvas, size);
        break;
      case GameTheme.retro:
        _drawRetroEnhancements(canvas, size);
        break;
      case GameTheme.cyberpunk:
        _drawCyberpunkEnhancements(canvas, size);
        break;
      case GameTheme.forest:
        _drawForestEnhancements(canvas, size);
        break;
      case GameTheme.desert:
        _drawDesertEnhancements(canvas, size);
        break;
      case GameTheme.crystal:
        _drawCrystalEnhancements(canvas, size);
        break;
      case GameTheme.classic:
      // The scene paints Sleighther's winter night itself.
      case GameTheme.sleighther:
        // Minimal enhancements for classic theme
        break;
    }
  }

  /// Miami Nights: a striped retro sun sitting on the horizon over a
  /// receding floor grid. Generic synthwave imagery only.
  void _drawMiamiNightsEnhancements(Canvas canvas, Size size) {
    final horizon = size.height * 0.72;
    final center = Offset(size.width / 2, horizon);
    final r = size.width * 0.28;
    final sunRect = Rect.fromCircle(center: center, radius: r);

    final sun = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          theme.accentColor.withValues(alpha: 0.12),
          theme.foodColor.withValues(alpha: 0.08),
        ],
      ).createShader(sunRect);

    // Upper half of the sun, cut into bands that thin toward the horizon.
    canvas.save();
    canvas.clipPath(Path()..addOval(sunRect));
    final band = r * 0.16;
    var y = center.dy - r;
    for (var i = 0; y < horizon; i++) {
      final gap = i < 3 ? 0.0 : (i - 2) * r * 0.035;
      final bottom = math.min(y + band - gap, horizon);
      if (bottom > y) {
        canvas.drawRect(
          Rect.fromLTRB(center.dx - r, y, center.dx + r, bottom),
          sun,
        );
      }
      y += band;
    }
    canvas.restore();

    final grid = Paint()
      ..color = theme.accentColor.withValues(alpha: 0.10)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;
    canvas.drawLine(Offset(0, horizon), Offset(size.width, horizon), grid);

    grid.color = theme.foodColor.withValues(alpha: 0.06);
    final depth = size.height - horizon;
    for (var k = 1; k <= 6; k++) {
      final t = k / 6;
      final gy = horizon + depth * t * t;
      canvas.drawLine(Offset(0, gy), Offset(size.width, gy), grid);
    }
    for (var k = -6; k <= 6; k++) {
      canvas.drawLine(
        center,
        Offset(size.width / 2 + k * size.width / 6, size.height),
        grid,
      );
    }
  }

  void _drawNeonEnhancements(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = theme.accentColor.withValues(alpha: 0.04)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.0);

    // Subtle glowing circuit lines
    for (int i = 0; i < 6; i++) {
      final y = (i + 1) * size.height / 7;
      final path = Path()
        ..moveTo(0, y)
        ..lineTo(size.width * 0.4, y)
        ..lineTo(size.width * 0.45, y - 3)
        ..lineTo(size.width * 0.55, y - 3)
        ..lineTo(size.width * 0.6, y)
        ..lineTo(size.width, y);
      canvas.drawPath(path, paint);
    }
  }

  void _drawSpaceEnhancements(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = theme.accentColor.withValues(alpha: 0.06)
      ..style = PaintingStyle.fill;

    // Subtle floating stars
    for (int i = 0; i < 12; i++) {
      final x = (i * 53) % size.width;
      final y = (i * 79) % size.height;
      _drawTinystar(canvas, Offset(x, y), 1.5, paint);
    }
  }

  void _drawOceanEnhancements(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = theme.accentColor.withValues(alpha: 0.03)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    // Subtle wave ripples
    for (int i = 0; i < 4; i++) {
      final y = (i + 1) * size.height / 5;
      final path = Path()..moveTo(0, y);

      for (double x = 0; x <= size.width; x += 15) {
        final waveY = y + math.sin((x + i * 20) * 0.03) * 6;
        path.lineTo(x, waveY);
      }
      canvas.drawPath(path, paint);
    }
  }

  void _drawModernEnhancements(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = theme.accentColor.withValues(alpha: 0.03)
      ..style = PaintingStyle.fill;

    // Subtle geometric dots
    for (int i = 0; i < 8; i++) {
      final x = (i * 71) % size.width;
      final y = (i * 97) % size.height;
      final rect = Rect.fromCenter(center: Offset(x, y), width: 3, height: 3);
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(1.5)),
        paint,
      );
    }
  }

  void _drawRetroEnhancements(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = theme.accentColor.withValues(alpha: 0.04)
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;

    // Subtle retro diagonal accents
    for (int i = 0; i < 15; i++) {
      final offset = i * 40.0;
      canvas.drawLine(
        Offset(offset, 0),
        Offset(offset - size.height * 0.3, size.height * 0.3),
        paint,
      );
    }
  }

  void _drawCyberpunkEnhancements(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = theme.accentColor.withValues(alpha: 0.06)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.0);

    // Digital matrix-like grid pattern
    for (int i = 0; i < 8; i++) {
      final x = (i + 1) * size.width / 9;
      final path = Path()
        ..moveTo(x, 0)
        ..lineTo(x, size.height * 0.3)
        ..moveTo(x, size.height * 0.7)
        ..lineTo(x, size.height);
      canvas.drawPath(path, paint);
    }

    // Glowing data streams
    paint.color = theme.foodColor.withValues(alpha: 0.04);
    for (int i = 0; i < 3; i++) {
      final y = (i + 1) * size.height / 4;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  void _drawForestEnhancements(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = theme.accentColor.withValues(alpha: 0.05)
      ..style = PaintingStyle.fill;

    // Organic leaf-like patterns
    for (int i = 0; i < 6; i++) {
      final x = (i * 73) % size.width;
      final y = (i * 101) % size.height;
      _drawLeafShape(canvas, Offset(x, y), 3.0, paint);
    }

    // Subtle branch patterns
    final branchPaint = Paint()
      ..color = theme.foodColor.withValues(alpha: 0.03)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < 4; i++) {
      final startX = i * size.width / 4;
      final path = Path()
        ..moveTo(startX, size.height)
        ..quadraticBezierTo(
          startX + size.width / 8,
          size.height * 0.7,
          startX + size.width / 6,
          size.height * 0.3,
        );
      canvas.drawPath(path, branchPaint);
    }
  }

  void _drawDesertEnhancements(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = theme.accentColor.withValues(alpha: 0.04)
      ..style = PaintingStyle.fill;

    // Sand dune patterns
    for (int i = 0; i < 5; i++) {
      final x = (i * 89) % size.width;
      final y = (i * 67) % size.height;
      _drawSandDune(canvas, Offset(x, y), 4.0, paint);
    }

    // Subtle wind lines
    final windPaint = Paint()
      ..color = theme.foodColor.withValues(alpha: 0.02)
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < 8; i++) {
      final y = i * size.height / 8;
      final path = Path()..moveTo(0, y);

      for (double x = 0; x <= size.width; x += 20) {
        final waveY = y + math.sin((x + i * 30) * 0.02) * 3;
        path.lineTo(x, waveY);
      }
      canvas.drawPath(path, windPaint);
    }
  }

  void _drawCrystalEnhancements(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = theme.accentColor.withValues(alpha: 0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    // Crystalline patterns
    for (int i = 0; i < 10; i++) {
      final x = (i * 59) % size.width;
      final y = (i * 83) % size.height;
      _drawCrystalShape(canvas, Offset(x, y), 2.0, paint);
    }

    // Prismatic light rays
    final rayPaint = Paint()
      ..color = theme.foodColor.withValues(alpha: 0.06)
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < 6; i++) {
      final angle = i * math.pi / 3;
      final startX = size.width / 2;
      final startY = size.height / 2;
      final endX = startX + math.cos(angle) * size.width * 0.4;
      final endY = startY + math.sin(angle) * size.height * 0.4;

      canvas.drawLine(Offset(startX, startY), Offset(endX, endY), rayPaint);
    }
  }

  void _drawLeafShape(Canvas canvas, Offset center, double size, Paint paint) {
    final path = Path()
      ..moveTo(center.dx, center.dy - size)
      ..quadraticBezierTo(
        center.dx + size * 0.7,
        center.dy - size * 0.3,
        center.dx,
        center.dy + size,
      )
      ..quadraticBezierTo(
        center.dx - size * 0.7,
        center.dy - size * 0.3,
        center.dx,
        center.dy - size,
      );
    canvas.drawPath(path, paint);
  }

  void _drawSandDune(Canvas canvas, Offset center, double size, Paint paint) {
    final path = Path()
      ..moveTo(center.dx - size * 2, center.dy)
      ..quadraticBezierTo(
        center.dx - size,
        center.dy - size,
        center.dx,
        center.dy,
      )
      ..quadraticBezierTo(
        center.dx + size,
        center.dy + size * 0.5,
        center.dx + size * 2,
        center.dy,
      );
    canvas.drawPath(path, paint);
  }

  void _drawCrystalShape(
    Canvas canvas,
    Offset center,
    double size,
    Paint paint,
  ) {
    final path = Path()
      ..moveTo(center.dx, center.dy - size)
      ..lineTo(center.dx + size * 0.7, center.dy - size * 0.3)
      ..lineTo(center.dx + size * 0.3, center.dy + size)
      ..lineTo(center.dx - size * 0.3, center.dy + size)
      ..lineTo(center.dx - size * 0.7, center.dy - size * 0.3)
      ..close();
    canvas.drawPath(path, paint);
  }

  void _drawTinystar(Canvas canvas, Offset center, double size, Paint paint) {
    final path = Path();
    for (int i = 0; i < 4; i++) {
      final angle = i * math.pi / 2;
      final x = center.dx + size * math.cos(angle);
      final y = center.dy + size * math.sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Three colours for the head's three-stop gradient, from a skin palette of
/// any length. One colour fans out into tint / near-tint / base; two colours
/// get their midpoint as the middle stop; three or more use the first three.
/// The first stop is always lifted by [tint] so the head out-values the body.
///
/// Public and pure so the length contract can be tested for every skin.
List<Color> headGradientFromSkin(
  List<Color> skinColors, {
  required Color Function(Color) tint,
}) {
  if (skinColors.isEmpty) {
    throw ArgumentError.value(skinColors, 'skinColors', 'must not be empty');
  }
  if (skinColors.length == 1) {
    final tinted = tint(skinColors[0]);
    return [tinted, tinted.withValues(alpha: 0.92), skinColors[0]];
  }
  if (skinColors.length == 2) {
    final a = skinColors[0];
    final b = skinColors[1];
    return [tint(a), Color.lerp(a, b, 0.5) ?? a, b];
  }
  final base = skinColors.take(3).toList();
  base[0] = tint(base[0]);
  return base;
}
