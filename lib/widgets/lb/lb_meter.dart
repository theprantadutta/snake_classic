import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/lb_tokens.dart';
import 'package:snake_classic/utils/responsive.dart';

/// The snake meter above a game board (Dec 2026 redesign).
///
/// The level's progress is a little snake crawling along the board's top
/// wall: it grows with every bite, and the next level waits at the far end
/// as an apple with the level's number on it. Reaching it is the level-up:
/// the snake eats the apple. It replaced a row of one cell per column whose
/// level-up lit each cell in turn, which the owner found heavy and read as
/// a whiplash. Versus uses the same lane as a tug-of-war: your snake from
/// the left, the rival's from the right, their heads meeting where the
/// scores split ([LBSnakeMeterPainter.split]).
///
/// No line under the lane: the board has its own full border (BoardFrame),
/// and a second line above it read as a stray dash (owner, Dec 2026).
class LBMeter {
  const LBMeter._();

  /// Lane height on a phone. Grows with [ContextResponsive.uiScale].
  static const double laneDp = 16;

  /// Gap between the lane and the wall line under it.
  static const double gapDp = 3;

  static double laneHeight(BuildContext context) => laneDp * context.uiScale;

  /// Total height: lane, plus a gap above the board. Bursts and glows
  /// paint a little past it (a CustomPaint does not clip).
  static double heightOf(BuildContext context) =>
      laneHeight(context) + gapDp + 1;
}

/// One frame of the level-up: everything [LBSnakeMeterPainter] needs to
/// draw a moment of it. All zero is the meter at rest.
class LBMeterBeat {
  const LBMeterBeat({
    this.chomp = 0,
    this.burst = 0,
    this.glow = 0,
    this.oldFade = 0,
    this.newIn = 1,
    this.appleDrop = 1,
  });

  /// 0–1: the mouth opens and the apple shrinks into it.
  final double chomp;

  /// 0–1: crumbs fly out where the apple was (0 = none, 1 = gone).
  final double burst;

  /// 0–1: the fed snake glows gold.
  final double glow;

  /// 0–1: the old (full) snake fading away.
  final double oldFade;

  /// 0–1: the new level's snake fading in.
  final double newIn;

  /// 0–1: the next apple dropping into place (1 = landed).
  final double appleDrop;

  static const rest = LBMeterBeat();
}

/// Paints the snake meter (see [LBMeter]).
class LBSnakeMeterPainter extends CustomPainter {
  /// Solo: the level meter.
  LBSnakeMeterPainter.level({
    required this.palette,
    required this.level,
    required double progress,
    this.wave = 0,
    this.beat = LBMeterBeat.rest,
    this.oldProgress = 1,
    this.levelUp = false,
  }) : split = false,
       value = progress.clamp(0.0, 1.0),
       leftFlash = 0,
       rightFlash = 0;

  /// Versus: your snake from the left with [share] of the lane, the
  /// rival's from the right with the rest.
  LBSnakeMeterPainter.split({
    required this.palette,
    required double share,
    this.wave = 0,
    this.leftFlash = 0,
    this.rightFlash = 0,
  }) : split = true,
       value = share.clamp(0.0, 1.0),
       level = 0,
       beat = LBMeterBeat.rest,
       oldProgress = 1,
       levelUp = false;

  final LBPalette palette;
  final bool split;
  final double value;
  final int level;

  /// Phase of the idle slither, in radians. Advance it to animate.
  final double wave;

  /// Solo: the level-up in progress ([levelUp]) and how far along.
  final LBMeterBeat beat;
  final bool levelUp;

  /// Solo, during a level-up: the old snake's length (it runs on to 1).
  final double oldProgress;

  /// Versus: a side just scored.
  final double leftFlash;
  final double rightFlash;

  static const Color _apple = LB.apple;

  @override
  void paint(Canvas canvas, Size size) {
    final h = size.height - LBMeter.gapDp - 1;
    if (h <= 0 || size.width <= h * 4) return;

    if (split) {
      _paintSplit(canvas, size, h);
    } else {
      _paintLevel(canvas, size, h);
    }
  }

  // ── Geometry ────────────────────────────────────────────────────────────

  double _seg(double h) => h * .78;
  double _step(double h) => h * .92;

  /// The dotted path the snake crawls along, between [from] and [to].
  void _paintLane(Canvas canvas, double from, double to, double h) {
    final dot = Paint()..color = palette.lime.withValues(alpha: .16);
    final step = _step(h);
    for (var x = from + step / 2; x < to; x += step) {
      canvas.drawCircle(Offset(x, h / 2), h * .07, dot);
    }
  }

  /// A snake whose head's front edge is at [front], crawling toward
  /// [facingRight], whose tail tip is at [back].
  ///
  /// Drawn as one smooth, tapered body on a gentle wave, with a glossy
  /// sheen: deliberately unlike the block snake on the board, so the meter
  /// reads as a gauge and not as part of the playfield.
  void _paintSnake(
    Canvas canvas, {
    required double back,
    required double front,
    required double h,
    required bool facingRight,
    required Color body,
    required Color head,
    required Color ink,
    double opacity = 1,
    double glow = 0,
    double mouth = 0,
  }) {
    if (opacity <= 0) return;
    final dir = facingRight ? 1.0 : -1.0;
    final headR = h * .42;
    final length = (front - back).abs();
    if (length < headR * 1.2) return;

    final headColor = Color.lerp(head, LB.gold, glow)!;
    final bodyColor = Color.lerp(body, LB.gold, glow * .8)!;
    final headX = front - dir * headR;

    // Spine: a travelling wave whose swing grows toward the tail and
    // fades to nothing at the head, so the head glides level.
    final amp = h * .16;
    final wl = h * 3.4;
    double yAt(double x) {
      final fromHead = (headX - x).abs();
      final swing = (fromHead / (h * 2)).clamp(0.0, 1.0);
      return h / 2 + math.sin(fromHead / wl * 2 * math.pi - wave) * amp * swing;
    }

    // Half-width: a thin tail swelling to the neck.
    double halfAt(double x) {
      final t = ((x - back) / (headX - back)).clamp(0.0, 1.0);
      return h * (.07 + .27 * math.sqrt(t));
    }

    final steps = math.max(8, (length / 3).round());
    final top = <Offset>[];
    final bottom = <Offset>[];
    for (var i = 0; i <= steps; i++) {
      final x = back + (headX - back) * i / steps;
      final y = yAt(x);
      final dy = yAt(x + dir) - y;
      final n = Offset(-dy, dir).scale(1 / math.sqrt(dy * dy + 1), 1 / math.sqrt(dy * dy + 1));
      final w = halfAt(x);
      top.add(Offset(x, y) - n * w);
      bottom.add(Offset(x, y) + n * w);
    }
    final outline = Path()..moveTo(top.first.dx, top.first.dy);
    for (final p in top.skip(1)) {
      outline.lineTo(p.dx, p.dy);
    }
    for (final p in bottom.reversed) {
      outline.lineTo(p.dx, p.dy);
    }
    outline.close();

    final span = Rect.fromLTRB(math.min(back, front), 0, math.max(back, front), h);
    if (glow > 0) {
      canvas.drawPath(
        outline,
        Paint()
          ..color = LB.gold.withValues(alpha: .55 * glow * opacity)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, h * .5),
      );
    }
    // Soft shadow on the wall line, then the body: dim at the tail,
    // bright at the neck.
    canvas.drawPath(
      outline.shift(Offset(0, h * .08)),
      Paint()..color = Colors.black.withValues(alpha: .25 * opacity),
    );
    canvas.drawPath(
      outline,
      Paint()
        ..shader = LinearGradient(
          begin: facingRight ? Alignment.centerLeft : Alignment.centerRight,
          end: facingRight ? Alignment.centerRight : Alignment.centerLeft,
          colors: [
            Color.lerp(bodyColor, palette.board, .55)!.withValues(alpha: opacity),
            bodyColor.withValues(alpha: opacity),
          ],
        ).createShader(span),
    );
    // Sheen along the back.
    final sheen = Path()..moveTo(top.first.dx, top.first.dy);
    for (var i = 1; i < top.length; i++) {
      final m = Offset.lerp(top[i], bottom[i], .3)!;
      sheen.lineTo(m.dx, m.dy);
    }
    canvas.drawPath(
      sheen,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = h * .07
        ..shader = LinearGradient(
          begin: facingRight ? Alignment.centerLeft : Alignment.centerRight,
          end: facingRight ? Alignment.centerRight : Alignment.centerLeft,
          colors: [
            Colors.white.withValues(alpha: 0),
            Colors.white.withValues(alpha: .45 * opacity),
          ],
        ).createShader(span),
    );

    // Head: a rounded wedge, a touch wider than the neck.
    final hc = Offset(headX, h / 2);
    final headRect = Rect.fromCenter(center: hc, width: headR * 2.2, height: headR * 1.9);
    canvas.drawOval(
      headRect.inflate(h * .12),
      Paint()
        ..color = headColor.withValues(alpha: .35 * opacity)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, h * .25),
    );
    canvas.drawOval(
      headRect,
      Paint()
        ..shader = RadialGradient(
          center: Alignment(-.2 * dir, -.5),
          radius: .9,
          colors: [
            Color.lerp(headColor, Colors.white, .35)!.withValues(alpha: opacity),
            headColor.withValues(alpha: opacity),
          ],
        ).createShader(headRect),
    );
    if (mouth > 0) {
      final tip = Offset(hc.dx + dir * headR * .1, hc.dy);
      final edge = hc.dx + dir * (headR * 1.2);
      final open = headR * .8 * mouth;
      canvas.drawPath(
        Path()
          ..moveTo(tip.dx, tip.dy)
          ..lineTo(edge, hc.dy - open)
          ..lineTo(edge, hc.dy + open)
          ..close(),
        Paint()..color = palette.board.withValues(alpha: opacity),
      );
    }
    // Eyes: a white with a dark pupil looking ahead.
    final eyeR = headR * .26;
    for (final side in mouth > 0 ? const [-1.0] : const [-1.0, 1.0]) {
      final e = Offset(hc.dx + dir * headR * .25, hc.dy + side * headR * .45);
      canvas.drawCircle(e, eyeR, Paint()..color = Colors.white.withValues(alpha: opacity));
      canvas.drawCircle(
        e + Offset(dir * eyeR * .35, 0),
        eyeR * .55,
        Paint()..color = ink.withValues(alpha: opacity),
      );
    }
  }

  // ── Solo ────────────────────────────────────────────────────────────────

  void _paintLevel(Canvas canvas, Size size, double h) {
    final badgeW = h * 1.15;
    final appleD = h * 1.15;
    final laneFrom = badgeW + h * .35;
    final laneTo = size.width - appleD - h * .35;
    _paintLane(canvas, laneFrom, laneTo, h);

    // Where the snake's head stops at full: touching the apple.
    final seg = _seg(h);
    final minFront = laneFrom + seg * 1.05;
    double frontAt(double v) => minFront + (laneTo - minFront) * v;

    // Current level, left.
    // During a level-up [level] is the level just finished: the badge moves
    // on to the next one as the fed snake fades.
    final shown = levelUp && beat.oldFade > .5 ? level + 1 : level;
    _paintLevelBadge(canvas, Rect.fromLTWH(0, 0, badgeW, h), shown);

    // The apple with the next level on it, right.
    final appleCentre = Offset(size.width - appleD / 2, h / 2);
    if (levelUp) {
      // The eaten apple shrinks into the mouth; crumbs fly.
      final eaten = 1 - beat.chomp;
      if (eaten > 0) _paintApple(canvas, appleCentre, appleD * eaten, level + 1);
      if (beat.burst > 0 && beat.burst < 1) _paintCrumbs(canvas, appleCentre, h, beat.burst);
      // The next apple drops in.
      if (beat.appleDrop > 0) {
        final drop = (1 - beat.appleDrop) * h * 2.2;
        _paintApple(
          canvas,
          appleCentre.translate(0, -drop),
          appleD,
          level + 2,
          opacity: beat.appleDrop.clamp(0.0, 1.0),
        );
      }
      // The old snake runs on to the apple, eats it, glows, fades.
      _paintSnake(
        canvas,
        back: laneFrom,
        front: frontAt(oldProgress),
        h: h,
        facingRight: true,
        body: palette.lime,
        head: palette.head,
        ink: palette.onLime,
        opacity: 1 - beat.oldFade,
        glow: beat.glow,
        mouth: beat.chomp > 0 && beat.chomp < 1 ? math.sin(math.pi * beat.chomp) : 0,
      );
      // The new level's snake fades in at its own length.
      if (beat.newIn > 0) {
        _paintSnake(
          canvas,
          back: laneFrom,
          front: frontAt(value),
          h: h,
          facingRight: true,
          body: palette.lime,
          head: palette.head,
          ink: palette.onLime,
          opacity: beat.newIn,
        );
      }
      return;
    }

    _paintApple(canvas, appleCentre, appleD, level + 1);
    _paintSnake(
      canvas,
      back: laneFrom,
      front: frontAt(value),
      h: h,
      facingRight: true,
      body: palette.lime,
      head: palette.head,
      ink: palette.onLime,
    );
  }

  void _paintLevelBadge(Canvas canvas, Rect rect, int lvl) {
    final rr = RRect.fromRectAndRadius(rect, Radius.circular(rect.height / 2));
    canvas.drawRRect(rr, Paint()..color = palette.lime.withValues(alpha: .14));
    canvas.drawRRect(
      rr.deflate(.5),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = palette.lime.withValues(alpha: .55),
    );
    _paintLabel(canvas, '$lvl', rect.center, rect.height * (lvl >= 10 ? .55 : .66), palette.lime);
  }

  void _paintApple(
    Canvas canvas,
    Offset c,
    double d,
    int lvl, {
    double opacity = 1,
  }) {
    if (d <= 1 || opacity <= 0) return;
    final r = d / 2;
    canvas.drawCircle(
      c,
      r * 1.15,
      Paint()
        ..color = _apple.withValues(alpha: .35 * opacity)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * .6),
    );
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-.35, -.4),
          colors: [
            LB.appleHighlight.withValues(alpha: opacity),
            _apple.withValues(alpha: opacity),
            Color.lerp(_apple, Colors.black, .3)!.withValues(alpha: opacity),
          ],
          stops: const [0, .5, 1],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );
    // Leaf.
    final leaf = Path()
      ..moveTo(c.dx, c.dy - r * .85)
      ..quadraticBezierTo(c.dx + r * .55, c.dy - r * 1.35, c.dx + r * .7, c.dy - r * .95)
      ..quadraticBezierTo(c.dx + r * .3, c.dy - r * .8, c.dx, c.dy - r * .85);
    canvas.drawPath(leaf, Paint()..color = palette.lime.withValues(alpha: opacity));
    _paintLabel(
      canvas,
      '$lvl',
      c.translate(0, r * .06),
      d * (lvl >= 10 ? .5 : .6),
      Colors.white.withValues(alpha: opacity),
    );
  }

  void _paintCrumbs(Canvas canvas, Offset c, double h, double t) {
    final paint = Paint();
    for (var i = 0; i < 10; i++) {
      final a = -math.pi / 2 + (i - 4.5) * .55 + (i.isEven ? .1 : -.1);
      final dist = h * (.6 + 1.9 * Curves.easeOut.transform(t)) * (i % 3 == 0 ? 1.15 : 1);
      final fall = h * 1.2 * t * t;
      final p = c + Offset(math.cos(a) * dist, math.sin(a) * dist + fall);
      paint.color = (i % 3 == 0 ? LB.gold : i.isEven ? _apple : palette.head)
          .withValues(alpha: 1 - t);
      final s = h * .22 * (1 - t * .5);
      canvas.drawRect(Rect.fromCenter(center: p, width: s, height: s), paint);
    }
  }

  void _paintLabel(Canvas canvas, String text, Offset centre, double size, Color color) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontFamily: LB.font,
          fontFamilyFallback: LB.fontFallback,
          color: color,
          fontSize: size,
          fontWeight: FontWeight.w800,
          height: 1,
        ),
      ),
      textDirection: TextDirection.ltr,
      maxLines: 1,
    )..layout();
    tp.paint(canvas, centre - Offset(tp.width / 2, tp.height / 2));
  }

  // ── Versus ──────────────────────────────────────────────────────────────

  void _paintSplit(Canvas canvas, Size size, double h) {
    _paintLane(canvas, 0, size.width, h);
    final meet = size.width * value;
    const gap = 3.0;
    _paintSnake(
      canvas,
      back: 0,
      front: math.max(_seg(h) * 1.1, meet - gap),
      h: h,
      facingRight: true,
      body: palette.lime,
      head: Color.lerp(palette.head, Colors.white, leftFlash * .5)!,
      ink: palette.onLime,
      glow: leftFlash * .6,
    );
    _paintSnake(
      canvas,
      back: size.width,
      front: math.min(size.width - _seg(h) * 1.1, meet + gap),
      h: h,
      facingRight: false,
      body: LB.rival,
      head: Color.lerp(LB.rivalHead, Colors.white, rightFlash * .5)!,
      ink: const Color(0xFF2A0D0A),
      glow: 0,
    );
    if (rightFlash > 0) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTRB(meet, 0, size.width, h).inflate(h * .2),
          Radius.circular(h),
        ),
        Paint()
          ..color = LB.rival.withValues(alpha: .35 * rightFlash)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, h * .6),
      );
    }
  }

  @override
  bool shouldRepaint(LBSnakeMeterPainter old) => true;
}
