import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Props for the Sleighther winter theme, shared by the scene backdrop and
/// the Home decorations: a snowman, a Santa hat, a snow cap for a block's
/// top edge and strings of Christmas lights. Generic winter imagery only (no
/// characters or brands). All static, all cheap enough for a cached picture;
/// none of them is meant to run per frame except [paintSnowfall].
abstract final class SleightherProps {
  static const Color snowLit = Color(0xFFF4F8FF);
  static const Color snowShade = Color(0xFFB9CAE6);
  static const Color snowDeep = Color(0xFF8EA4CC);
  static const Color coal = Color(0xFF1A1D24);
  static const Color carrot = Color(0xFFFF8A2A);
  static const Color carrotDark = Color(0xFFD9611A);
  static const Color scarf = Color(0xFFE23A3A);
  static const Color scarfDark = Color(0xFFA81E26);
  static const Color stick = Color(0xFF5B3A24);
  static const Color hatRed = Color(0xFFE0262F);
  static const Color hatRedDark = Color(0xFF9E1220);
  static const Color fur = Color(0xFFFDFBF6);
  static const Color furShade = Color(0xFFD9DCE6);

  /// Bulb colours, cycled along a string: red, gold, green, blue, pink.
  static const List<Color> bulbs = [
    Color(0xFFFF3B3B),
    Color(0xFFFFC738),
    Color(0xFF3CE07A),
    Color(0xFF4FA8FF),
    Color(0xFFFF6FD0),
  ];

  // ---------------------------------------------------------------- snowman

  /// A snowman standing on the bottom edge of [box], filling its height:
  /// three snowballs, coal eyes and buttons, a carrot nose, a red scarf,
  /// stick arms and a black top hat with a red band. [light] dims it for
  /// menus (1 = full).
  static void paintSnowman(Canvas canvas, Rect box, {double light = 1}) {
    final h = box.height;
    final cx = box.center.dx;
    final ground = box.bottom;
    // Proportions in units of the box height.
    final rB = h * .2; // bottom ball
    final rM = h * .145; // middle ball
    final rH = h * .105; // head
    final cB = Offset(cx, ground - rB * .96);
    final cM = Offset(cx, cB.dy - rB * .82 - rM * .78);
    final cH = Offset(cx, cM.dy - rM * .8 - rH * .82);

    // Ground shadow + a little drift around the base.
    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx, ground - h * .01), width: rB * 3.1, height: h * .06),
      Paint()..color = const Color(0xFF2B3E66).withValues(alpha: .35 * light),
    );

    // Stick arms (behind the body).
    final arm = Paint()
      ..color = Color.lerp(const Color(0xFF000000), stick, .35 + .65 * light)!
      ..strokeWidth = math.max(1.5, h * .018)
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    void stickArm(double dir) {
      final a = cM + Offset(dir * rM * .7, -rM * .15);
      final b = a + Offset(dir * h * .2, -h * .11);
      canvas.drawLine(a, b, arm);
      // Two twigs.
      final m = Offset.lerp(a, b, .62)!;
      canvas.drawLine(m, m + Offset(dir * h * .03, -h * .055), arm..strokeWidth = math.max(1.0, h * .012));
      canvas.drawLine(b, b + Offset(dir * h * .04, h * .01), arm);
      arm.strokeWidth = math.max(1.5, h * .018);
    }

    stickArm(-1);
    stickArm(1);

    // Snowballs, shaded: lit upper-left, blue shade lower-right.
    void ball(Offset c, double r) {
      final rect = Rect.fromCircle(center: c, radius: r);
      canvas.drawCircle(
        c,
        r,
        Paint()
          ..shader = RadialGradient(
            center: const Alignment(-.35, -.45),
            radius: 1.05,
            colors: [
              _dim(snowLit, light),
              _dim(snowShade, light),
              _dim(snowDeep, light),
            ],
            stops: const [.25, .78, 1],
          ).createShader(rect),
      );
    }

    ball(cB, rB);
    ball(cM, rM);
    ball(cH, rH);

    // Coal buttons down the middle ball.
    final coalP = Paint()..color = coal;
    for (var i = 0; i < 3; i++) {
      canvas.drawCircle(cM + Offset(0, -rM * .25 + i * rM * .42), rM * .1, coalP);
    }

    // Scarf: a band round the neck and a tail hanging to one side.
    final scarfP = Paint()..color = _dim(scarf, light);
    final scarfD = Paint()..color = _dim(scarfDark, light);
    final neckY = cH.dy + rH * .82;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(cx, neckY), width: rM * 1.65, height: rH * .5),
        Radius.circular(rH * .25),
      ),
      scarfP,
    );
    final tail = Path()
      ..moveTo(cx + rM * .3, neckY)
      ..lineTo(cx + rM * .78, neckY + rM * .95)
      ..lineTo(cx + rM * .38, neckY + rM * 1.0)
      ..lineTo(cx + rM * .05, neckY + rH * .1)
      ..close();
    canvas.drawPath(tail, scarfD);
    // Stripes on the tail.
    final stripe = Paint()
      ..color = _dim(fur, light).withValues(alpha: .85)
      ..strokeWidth = math.max(1.0, rH * .1);
    for (final t in [.45, .75]) {
      final y = neckY + rM * t;
      canvas.drawLine(Offset(cx + rM * (.2 + t * .5), y), Offset(cx + rM * (.48 + t * .42), y), stripe);
    }

    // Face: coal eyes, carrot nose, a smile of coal dots.
    canvas.drawCircle(cH + Offset(-rH * .36, -rH * .22), rH * .12, coalP);
    canvas.drawCircle(cH + Offset(rH * .3, -rH * .22), rH * .12, coalP);
    canvas.drawCircle(cH + Offset(-rH * .4, -rH * .27), rH * .04, Paint()..color = const Color(0x99FFFFFF));
    final nose = Path()
      ..moveTo(cH.dx - rH * .02, cH.dy - rH * .1)
      ..lineTo(cH.dx + rH * .95, cH.dy + rH * .06)
      ..lineTo(cH.dx - rH * .02, cH.dy + rH * .14)
      ..close();
    canvas.drawPath(nose, Paint()..color = _dim(carrot, light));
    canvas.drawLine(
      Offset(cH.dx + rH * .2, cH.dy - rH * .03),
      Offset(cH.dx + rH * .24, cH.dy + rH * .1),
      Paint()
        ..color = _dim(carrotDark, light)
        ..strokeWidth = math.max(1.0, rH * .05),
    );
    for (var i = 0; i < 5; i++) {
      final a = math.pi * (.25 + .5 * i / 4);
      canvas.drawCircle(cH + Offset(math.cos(a) * rH * .52 - rH * .05, math.sin(a) * rH * .38 + rH * .2),
          rH * .055, coalP);
    }

    // Top hat with a red band and a sprig of holly.
    final brimY = cH.dy - rH * .72;
    final hatP = Paint()..color = coal;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(cx, brimY), width: rH * 2.3, height: rH * .26),
        Radius.circular(rH * .1),
      ),
      hatP,
    );
    final crown = Rect.fromLTRB(cx - rH * .72, brimY - rH * 1.25, cx + rH * .72, brimY);
    canvas.drawRRect(RRect.fromRectAndRadius(crown, Radius.circular(rH * .1)), hatP);
    canvas.drawRect(
      Rect.fromLTRB(crown.left, brimY - rH * .42, crown.right, brimY - rH * .16),
      Paint()..color = _dim(scarf, light),
    );
    // Sheen on the crown.
    canvas.drawRect(
      Rect.fromLTRB(crown.left + rH * .14, crown.top + rH * .12, crown.left + rH * .28, brimY - rH * .5),
      Paint()..color = const Color(0x22FFFFFF),
    );
    // Holly: two leaves and berries on the band.
    final leaf = Paint()..color = _dim(const Color(0xFF2FA44F), light);
    final hb = Offset(crown.right - rH * .3, brimY - rH * .3);
    canvas.drawOval(Rect.fromCenter(center: hb + Offset(-rH * .16, -rH * .08), width: rH * .34, height: rH * .16), leaf);
    canvas.drawOval(Rect.fromCenter(center: hb + Offset(rH * .14, -rH * .1), width: rH * .34, height: rH * .16), leaf);
    final berry = Paint()..color = _dim(const Color(0xFFFF2D3A), light);
    canvas.drawCircle(hb + Offset(-rH * .02, -rH * .02), rH * .08, berry);
    canvas.drawCircle(hb + Offset(rH * .08, rH * .04), rH * .07, berry);
  }

  // --------------------------------------------------------------- santa hat

  /// A Santa hat sitting on the bottom edge of [box]: a red cone that flops
  /// to the right, a white fur band and a pompom. [tilt] in radians.
  static void paintSantaHat(Canvas canvas, Rect box, {double tilt = -.18}) {
    final w = box.width;
    final h = box.height;
    canvas.save();
    canvas.translate(box.center.dx, box.bottom);
    canvas.rotate(tilt);
    // Local space: band centred on (0, -bandH/2), hat rises up to -h.
    final bandH = h * .26;
    final bandW = w * .92;
    final baseY = -bandH * .55;

    // Cone: from the band up and over to the right, drooping tip.
    final tip = Offset(w * .4, -h * .48);
    final cone = Path()
      ..moveTo(-bandW * .44, baseY)
      ..cubicTo(-bandW * .36, -h * .7, w * .05, -h * 1.02, w * .3, -h * .86)
      ..quadraticBezierTo(w * .42, -h * .76, tip.dx, tip.dy)
      ..quadraticBezierTo(w * .3, -h * .66, w * .16, -h * .7)
      ..quadraticBezierTo(bandW * .34, -h * .42, bandW * .44, baseY)
      ..close();
    final coneRect = Rect.fromLTRB(-bandW / 2, -h, w / 2, 0);
    canvas.drawPath(
      cone,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: const [Color(0xFFFF4A4F), hatRed, hatRedDark],
          stops: const [0, .5, 1],
        ).createShader(coneRect),
    );
    // A fold shadow down the cone.
    final fold = Path()
      ..moveTo(w * .02, baseY)
      ..quadraticBezierTo(w * .08, -h * .55, w * .26, -h * .8)
      ..quadraticBezierTo(w * .16, -h * .5, bandW * .3, baseY)
      ..close();
    canvas.drawPath(fold, Paint()..color = const Color(0x33000000));

    // Fur band: a fat rounded bar with soft bumps on top.
    final band = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(0, -bandH / 2), width: bandW, height: bandH),
      Radius.circular(bandH / 2),
    );
    canvas.drawRRect(band.shift(Offset(0, bandH * .08)), Paint()..color = const Color(0x40000000));
    canvas.drawRRect(
      band,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [fur, furShade],
        ).createShader(band.outerRect),
    );
    final bump = Paint()..color = fur;
    for (var i = 0; i < 5; i++) {
      final x = -bandW * .36 + bandW * .72 * i / 4;
      canvas.drawCircle(Offset(x, -bandH * .78), bandH * .26, bump);
    }

    // Pompom on the tip.
    final pr = h * .13;
    final pc = tip + Offset(pr * .3, pr * .2);
    canvas.drawCircle(pc + Offset(pr * .1, pr * .15), pr, Paint()..color = const Color(0x40000000));
    canvas.drawCircle(
      pc,
      pr,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-.3, -.4),
          colors: const [fur, furShade],
        ).createShader(Rect.fromCircle(center: pc, radius: pr)),
    );
    canvas.restore();
  }

  // ---------------------------------------------------------------- snow cap

  /// Snow piled along the top edge of [rect] (a block), with soft lumps and
  /// a few icicle-like drips over the front. [radius] matches the block's
  /// corner radius so the snow hugs the corners.
  static void paintSnowCap(Canvas canvas, Rect rect, {double radius = 6}) {
    final w = rect.width;
    final t = math.max(6.0, rect.height * .09);
    final rnd = math.Random(17);
    final path = Path()..moveTo(rect.left + radius * .2, rect.top + t * .55);
    // Lumpy top line.
    const lumps = 9;
    for (var i = 0; i <= lumps; i++) {
      final x = rect.left + w * i / lumps;
      final y = rect.top - t * (.55 + .45 * rnd.nextDouble());
      path.quadraticBezierTo(x - w / lumps / 2, y - t * .25, x, y);
    }
    // Down the right corner and back along the front edge with drips.
    path.lineTo(rect.right - radius * .1, rect.top + t * .5);
    const drips = 7;
    for (var i = drips; i >= 0; i--) {
      final x = rect.left + w * i / drips;
      final long = i.isOdd ? t * (.9 + rnd.nextDouble() * .8) : t * .45;
      path.quadraticBezierTo(x + w / drips * .5, rect.top + long, x, rect.top + t * .45);
    }
    path.close();
    canvas.drawPath(path.shift(Offset(0, t * .18)), Paint()..color = const Color(0x332B3E66));
    canvas.drawPath(
      path,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: const [snowLit, snowShade],
        ).createShader(Rect.fromLTRB(rect.left, rect.top - t, rect.right, rect.top + t * 2)),
    );
    // Glints.
    final glint = Paint()..color = const Color(0xCCFFFFFF);
    for (var i = 0; i < 6; i++) {
      canvas.drawCircle(
        Offset(rect.left + w * (.08 + rnd.nextDouble() * .84), rect.top - t * (.2 + rnd.nextDouble() * .3)),
        t * .09,
        glint,
      );
    }
  }

  // ------------------------------------------------------------------ lights

  /// A string of Christmas lights sagging from [a] to [b] by [sag]: a dark
  /// wire, [count] bulbs of radius [r] cycling [bulbs], each with a socket,
  /// a glass body, a hot core and a wide glow. [light] dims the glow.
  static void paintLightString(Canvas canvas, Offset a, Offset b,
      {required double sag, required int count, required double r, double light = 1, int colorOffset = 0, double vivid = 1}) {
    Offset at(double t) => Offset.lerp(a, b, t)! + Offset(0, sag * 4 * t * (1 - t));
    final mid = at(.5);
    final ctrl = mid * 2 - (a + b) / 2;
    canvas.drawPath(
      Path()
        ..moveTo(a.dx, a.dy)
        ..quadraticBezierTo(ctrl.dx, ctrl.dy, b.dx, b.dy),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(1.2, r * .2)
        ..color = const Color(0xFF0A120C),
    );
    for (var i = 0; i < count; i++) {
      final t = (i + .5) / count;
      final p0 = at(t);
      // Bulbs hang alternately a little left/right of straight down.
      final swing = (i.isEven ? 1 : -1) * .22;
      final dir = Offset(math.sin(swing), math.cos(swing));
      final p = p0 + dir * r * 1.15;
      // [vivid] < 1 sinks the bulb toward the night sky: background
      // lights on the board must never read like food (owner, 2026-12-17).
      final c = Color.lerp(const Color(0xFF0B1530), bulbs[(i + colorOffset) % bulbs.length], vivid)!;
      final glowR = r * 5;
      canvas.drawCircle(
        p,
        glowR,
        Paint()
          ..shader = RadialGradient(colors: [
            c.withValues(alpha: .55 * light),
            c.withValues(alpha: .16 * light),
            c.withValues(alpha: 0),
          ], stops: const [0, .3, 1])
              .createShader(Rect.fromCircle(center: p, radius: glowR)),
      );
      canvas.save();
      canvas.translate(p.dx, p.dy);
      canvas.rotate(-swing);
      // Socket.
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(0, -r * 1.05), width: r * .8, height: r * .6),
          Radius.circular(r * .12),
        ),
        Paint()..color = const Color(0xFF22301F),
      );
      // Glass: a teardrop, bright.
      final glass = Path()
        ..moveTo(0, -r * .8)
        ..cubicTo(r * .95, -r * .55, r * .85, r * .9, 0, r * 1.15)
        ..cubicTo(-r * .85, r * .9, -r * .95, -r * .55, 0, -r * .8)
        ..close();
      canvas.drawPath(glass, Paint()..color = c);
      canvas.drawCircle(Offset(0, r * .25), r * .45, Paint()..color = Color.lerp(c, const Color(0xFFFFFFFF), .55)!);
      canvas.drawCircle(Offset(-r * .28, -r * .2), r * .18, Paint()..color = const Color(0xD9FFFFFF));
      canvas.restore();
    }
  }

  // ---------------------------------------------------------------- snowfall

  static final Paint _flakeA = Paint()..color = const Color(0xF2FFFFFF);
  static final Paint _flakeB = Paint()..color = const Color(0xB3FFFFFF);
  static final Paint _flakeC = Paint()..color = const Color(0x73FFFFFF);

  /// Falling snow over [size] at [seconds]: [count] flakes in three depths
  /// (near ones bigger, brighter and faster), drifting side to side. A
  /// handful of circles, no allocation beyond Offsets, no blur.
  static void paintSnowfall(Canvas canvas, Size size, double seconds, {int count = 80, double scale = 1}) {
    if (size.isEmpty) return;
    final w = size.width;
    final h = size.height;
    final s = math.min(w, h) * scale;
    for (var i = 0; i < count; i++) {
      final fx = (i * .618034) % 1.0;
      final fy = (i * .754877) % 1.0;
      final depth = i % 3; // 0 near, 1 mid, 2 far
      final speed = switch (depth) { 0 => .085, 1 => .06, _ => .04 } * (h > w ? w / h * 1.6 : 1) +
          (i % 5) * .003;
      final y = ((fy + seconds * speed) % 1.0) * (h + s * .06) - s * .03;
      final sway = math.sin(seconds * (.45 + (i % 7) * .07) + i * 1.9) * s * (depth == 0 ? .03 : .018);
      final x = (w * fx + sway + seconds * s * .004) % (w + s * .04) - s * .02;
      final r = s * switch (depth) { 0 => .0085, 1 => .0058, _ => .0036 };
      canvas.drawCircle(Offset(x, y), r, switch (depth) { 0 => _flakeA, 1 => _flakeB, _ => _flakeC });
    }
  }

  static Color _dim(Color c, double light) =>
      light >= 1 ? c : Color.lerp(const Color(0xFF1A2236), c, .45 + .55 * light)!;
}
