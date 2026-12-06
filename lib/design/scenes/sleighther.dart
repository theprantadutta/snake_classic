import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/scenes/theme_scene.dart';
import 'package:snake_classic/utils/constants.dart';

/// Sleighther: a limited winter-night theme (Dec 2026). A deep blue night
/// sky with stars, snowy hills along the bottom, snow-laden pines at the
/// edges and warm string lights in red, green and gold. On the board, snow
/// falls gently ([paintMotion]).
///
/// Original, generic winter imagery only: no characters, no film or brand
/// references. Soft light is radial gradients baked into the cached image
/// (never blur). The phone Home score band (~14-29% of the height) and the
/// coin counter stay clear: the art lives along the bottom and the edges.
class SleightherThemeScene extends ThemeScene {
  const SleightherThemeScene();

  static const Color _skyTop = Color(0xFF040A1A);
  static const Color _skyMid = Color(0xFF0B1833);
  static const Color _skyLow = Color(0xFF1C3460);
  static const Color _snowLit = Color(0xFFE9F1FB);
  static const Color _snowShade = Color(0xFFA9BCDA);
  static const Color _hillFar = Color(0xFF2B4472);
  static const Color _pine = Color(0xFF0E2B33);
  static const Color _pineFar = Color(0xFF1A3A4E);
  static const Color _wire = Color(0xFF05080F);

  /// String-light bulb colours: red, green, gold.
  static const List<Color> _bulbs = [
    Color(0xFFFF4D4D),
    Color(0xFF52E68A),
    Color(0xFFFFC94D),
  ];

  static const Color _baubleRed = GameConstants.sleightherFood;
  static const Color _baubleLight = Color(0xFFFF7A82);
  static const Color _baubleRim = Color(0xFF4A0711);
  static const Color _gold = Color(0xFFF2C14E);

  @override
  void paintBackdrop(Canvas canvas, Size size, {required bool menu}) {
    if (size.isEmpty) return;
    final w = size.width;
    final h = size.height;
    final s = math.min(w, h);
    final rnd = math.Random(1225);
    final full = Offset.zero & size;
    final tallMenu = menu && h > w * 1.3;
    final wideMenu = menu && w > h * 1.1;
    final light = menu ? .7 : 1.0;

    // Where the snow line sits. Tall phone menus give the hills more
    // height so the art reads at the bottom, below PLAY.
    // Wide (tablet landscape) menus keep it low: text runs to the bottom.
    final snowY = wideMenu
        ? h - s * .17
        : menu
            ? h - math.max(s * .3, h * (tallMenu ? .16 : .24))
            : h - s * .2;

    // 1. Sky.
    canvas.drawRect(
      full,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: const [_skyTop, _skyMid, _skyLow],
          stops: [0, .45, (snowY / h).clamp(.5, .98)],
        ).createShader(full),
    );

    // 2. A low glow over the snow line (town lights far away).
    final glow = Rect.fromCenter(
        center: Offset(w / 2, snowY), width: w * 1.6, height: s * .7);
    canvas.drawOval(
      glow,
      Paint()
        ..shader = RadialGradient(colors: [
          const Color(0xFF6E8FD0).withValues(alpha: .22 * light),
          const Color(0xFF6E8FD0).withValues(alpha: 0),
        ]).createShader(glow),
    );

    // 3. Stars, thinning toward the hills.
    final star = Paint();
    for (var i = 0; i < 110; i++) {
      final y = math.pow(rnd.nextDouble(), 1.4) * snowY * .8;
      star.color = Colors.white
          .withValues(alpha: (.18 + rnd.nextDouble() * .55) * light);
      canvas.drawCircle(Offset(rnd.nextDouble() * w, y.toDouble()),
          s * (.0009 + rnd.nextDouble() * .002), star);
    }
    // A few brighter four-point stars.
    for (var i = 0; i < 6; i++) {
      final c = Offset(rnd.nextDouble() * w, rnd.nextDouble() * snowY * .55);
      _sparkle(canvas, c, s * (.008 + rnd.nextDouble() * .006), .7 * light);
    }

    // 4. Far hills, then the near snow drifts.
    _hill(canvas, size, snowY - s * .06, s * .07, 2.2, .3,
        Paint()..color = Color.lerp(_hillFar, _skyLow, .2)!);
    // Far pines along the far ridge, at the edges only.
    final farPine = Paint()..color = _pineFar;
    for (var i = 0; i < 14; i++) {
      final side = i.isEven ? 0.0 : 1.0;
      final x = side == 0
          ? rnd.nextDouble() * w * .3
          : w - rnd.nextDouble() * w * .3;
      final ph = s * (.07 + rnd.nextDouble() * .06);
      _pineTree(canvas, Offset(x, snowY - s * .03), ph, ph * .42, farPine,
          null, rnd);
    }
    final drift = Rect.fromLTRB(0, snowY - s * .05, w, h);
    final driftPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color.lerp(_snowShade, _skyLow, menu ? .5 : .3)!,
          Color.lerp(_snowLit, _skyLow, menu ? .45 : .18)!,
          Color.lerp(_snowShade, _skyTop, menu ? .62 : .4)!,
        ],
        stops: const [0, .35, 1],
      ).createShader(drift);
    _hill(canvas, size, snowY, s * .05, 1.4, 1.1, driftPaint);
    _hill(canvas, size, snowY + s * .07, s * .04, 2.6, 2.3, driftPaint);
    // Blue shadows across the drifts.
    final shadow = Paint()
      ..color = const Color(0xFF3A5A92).withValues(alpha: .18);
    _hill(canvas, size, snowY + s * .13, s * .03, 3.1, .7, shadow);

    // 5. Snow-laden pines at both edges, big in front.
    final pine = Paint()..color = _pine;
    final snowCap = Paint()
      ..color = Color.lerp(_snowLit, _skyLow, menu ? .3 : .12)!;
    final pines = <(double, double)>[
      // (x as a fraction of the width, height as a fraction of s)
      (-.02, .44), (.1, .32), (.2, .22),
      (1.02, .46), (.9, .3), (.81, .21),
    ];
    final pineScale = menu ? (tallMenu ? 1.0 : (wideMenu ? .55 : .9)) : .62;
    final tips = <Offset>[];
    for (final (fx, fh) in pines) {
      final ph = s * fh * pineScale;
      final base = Offset(w * fx, snowY + s * .05);
      _pineTree(canvas, base, ph, ph * .5, pine, snowCap, rnd);
      tips.add(Offset(base.dx, base.dy - ph));
    }

    // 6. String lights draped between the two tallest pines' shoulders,
    // low over the snow on menus (the score band stays clear), across the
    // top edge on the board.
    if (menu) {
      final y0 = snowY - s * (tallMenu ? .2 : .16) * pineScale;
      _lightString(canvas, Offset(w * .02, y0), Offset(w * .98, y0),
          s * .07, 15, s * .011, light, rnd);
      // A short second strand on the left pine.
      _lightString(canvas, Offset(w * .0, y0 + s * .09),
          Offset(w * .22, y0 + s * .12), s * .02, 4, s * .009, light, rnd);
      _lightString(canvas, Offset(w * .78, y0 + s * .12),
          Offset(w * 1.0, y0 + s * .09), s * .02, 4, s * .009, light, rnd);
    } else {
      _lightString(canvas, Offset(-s * .02, s * .02), Offset(w * .5, s * .03),
          s * .05, 8, s * .012, light, rnd);
      _lightString(canvas, Offset(w * .5, s * .03), Offset(w + s * .02, s * .02),
          s * .05, 8, s * .012, light, rnd);
    }

    // 7. Snow resting in the air (menus have no motion layer), kept off
    // the board centre.
    final flake = Paint();
    final flakes = menu ? 70 : 24;
    for (var i = 0; i < flakes; i++) {
      final p = Offset(rnd.nextDouble() * w, rnd.nextDouble() * snowY);
      if (!menu && (p - Offset(w / 2, h / 2)).distance < s * .32) continue;
      flake.color = Colors.white
          .withValues(alpha: (.25 + rnd.nextDouble() * .45) * light);
      canvas.drawCircle(p, s * (.002 + rnd.nextDouble() * .004), flake);
    }

    // 8. Vignette, a calm board centre, then the menu veil.
    canvas.drawRect(
      full,
      Paint()
        ..shader = RadialGradient(
          radius: .95,
          colors: [
            Colors.black.withValues(alpha: 0),
            Colors.black.withValues(alpha: .45),
          ],
          stops: const [.55, 1],
        ).createShader(full),
    );
    if (!menu) {
      final c = Rect.fromCenter(
          center: Offset(w / 2, h * .48), width: w * .95, height: h * .8);
      canvas.drawOval(
        c,
        Paint()
          ..shader = RadialGradient(colors: [
            _skyTop.withValues(alpha: .5),
            _skyTop.withValues(alpha: 0),
          ]).createShader(c),
      );
    }
    canvas.drawRect(
      full,
      Paint()..color = Colors.black.withValues(alpha: menu ? .26 : .1),
    );
  }

  /// A rolling ridge across the full width at [baseY], [amp] high, filled
  /// down to the bottom.
  static void _hill(Canvas canvas, Size size, double baseY, double amp,
      double waves, double phase, Paint paint) {
    final w = size.width;
    final path = Path()..moveTo(0, size.height);
    const steps = 40;
    for (var i = 0; i <= steps; i++) {
      final x = w * i / steps;
      final y = baseY -
          amp * (.6 * math.sin(i / steps * math.pi * waves + phase) +
              .4 * math.sin(i / steps * math.pi * waves * 2.3 + phase * 1.7));
      path.lineTo(x, y);
    }
    path
      ..lineTo(w, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  /// A pine of stacked drooping tiers on a short trunk; [snow] (if any)
  /// caps the top of every tier.
  static void _pineTree(Canvas canvas, Offset base, double height,
      double width, Paint paint, Paint? snow, math.Random rnd) {
    final tiers = 5;
    final trunkH = height * .08;
    final crownH = height - trunkH;
    final top = base.dy - height;
    canvas.drawRect(
      Rect.fromLTRB(base.dx - width * .05, base.dy - trunkH * 1.6,
          base.dx + width * .05, base.dy),
      paint,
    );
    for (var i = 0; i < tiers; i++) {
      // Each tier overlaps the one above it.
      final t0 = i / tiers;
      final t1 = (i + 1) / tiers;
      final yTop = top + crownH * (t0 * .85);
      final yBot = top + crownH * t1;
      final half = width / 2 * (.35 + .65 * t1) * (.92 + rnd.nextDouble() * .16);
      final droop = (yBot - yTop) * .18;
      final tier = Path()
        ..moveTo(base.dx, yTop)
        ..quadraticBezierTo(
            base.dx - half * .45, yTop + (yBot - yTop) * .55, base.dx - half, yBot)
        ..quadraticBezierTo(base.dx - half * .5, yBot - droop, base.dx, yBot - droop * .4)
        ..quadraticBezierTo(base.dx + half * .5, yBot - droop, base.dx + half, yBot)
        ..quadraticBezierTo(
            base.dx + half * .45, yTop + (yBot - yTop) * .55, base.dx, yTop)
        ..close();
      canvas.drawPath(tier, paint);
      if (snow == null) continue;
      // Snow: a cap on the upper part of the tier, hanging in soft lobes.
      final cy = yTop + (yBot - yTop) * .5;
      final ch = half * .62;
      final cap = Path()
        ..moveTo(base.dx, yTop - height * .004)
        ..quadraticBezierTo(base.dx - ch * .35, yTop + (cy - yTop) * .5,
            base.dx - ch, cy)
        ..quadraticBezierTo(
            base.dx - ch * .6, cy - (cy - yTop) * .05, base.dx - ch * .35, cy + height * .006)
        ..quadraticBezierTo(base.dx, cy - (cy - yTop) * .15, base.dx + ch * .35, cy + height * .006)
        ..quadraticBezierTo(
            base.dx + ch * .6, cy - (cy - yTop) * .05, base.dx + ch, cy)
        ..quadraticBezierTo(base.dx + ch * .35, yTop + (cy - yTop) * .5,
            base.dx, yTop - height * .004)
        ..close();
      canvas.drawPath(cap, snow);
    }
  }

  /// A dark wire sagging from [a] to [b] by [sag], with [count] glowing
  /// bulbs of radius [r] cycling red, green, gold.
  static void _lightString(Canvas canvas, Offset a, Offset b, double sag,
      int count, double r, double light, math.Random rnd) {
    Offset at(double t) {
      final p = Offset.lerp(a, b, t)!;
      return p + Offset(0, sag * 4 * t * (1 - t));
    }

    final wire = Path()..moveTo(a.dx, a.dy);
    final mid = at(.5);
    // Quadratic through the midpoint: control = 2*mid - (a+b)/2.
    final ctrl = mid * 2 - (a + b) / 2;
    wire.quadraticBezierTo(ctrl.dx, ctrl.dy, b.dx, b.dy);
    canvas.drawPath(
      wire,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(1.0, r * .22)
        ..color = _wire.withValues(alpha: .85),
    );
    for (var i = 0; i < count; i++) {
      final t = (i + .5) / count;
      final p = at(t) + Offset(0, r * .9);
      final c = _bulbs[i % _bulbs.length];
      final a = (.8 + rnd.nextDouble() * .2) * (light * .6 + .4);
      final halo = Rect.fromCircle(center: p, radius: r * 4.2);
      canvas.drawCircle(
        p,
        r * 4.2,
        Paint()
          ..shader = RadialGradient(colors: [
            c.withValues(alpha: .42 * a),
            c.withValues(alpha: .1 * a),
            c.withValues(alpha: 0),
          ], stops: const [0, .35, 1])
              .createShader(halo),
      );
      // Socket, bulb, hot core.
      canvas.drawRect(
          Rect.fromCenter(
              center: p - Offset(0, r * .95), width: r * .7, height: r * .5),
          Paint()..color = const Color(0xFF1B2433));
      canvas.drawOval(
          Rect.fromCenter(center: p, width: r * 1.5, height: r * 2),
          Paint()..color = c.withValues(alpha: a));
      canvas.drawCircle(p - Offset(r * .2, r * .3), r * .32,
          Paint()..color = Colors.white.withValues(alpha: .75 * a));
    }
  }

  static void _sparkle(Canvas canvas, Offset c, double r, double a) {
    final halo = Rect.fromCircle(center: c, radius: r * 2.5);
    canvas.drawCircle(
      c,
      r * 2.5,
      Paint()
        ..shader = RadialGradient(colors: [
          Colors.white.withValues(alpha: .35 * a),
          Colors.white.withValues(alpha: 0),
        ]).createShader(halo),
    );
    final p = Paint()
      ..color = Colors.white.withValues(alpha: a)
      ..strokeWidth = math.max(1.0, r * .18)
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(c - Offset(r, 0), c + Offset(r, 0), p);
    canvas.drawLine(c - Offset(0, r), c + Offset(0, r), p);
  }

  // ---- Motion: gently falling snow on the board ----
  // 36 flakes, two sizes, one shared Paint per size, colours fixed: no
  // allocation beyond the Offsets, no blur, no saveLayer.
  static const int _flakeCount = 36;
  static final Paint _flakeBig = Paint()..color = const Color(0xB3FFFFFF);
  static final Paint _flakeSmall = Paint()..color = const Color(0x80FFFFFF);

  @override
  bool get hasMotion => true;

  @override
  void paintMotion(Canvas canvas, Size size, double seconds) {
    if (size.isEmpty) return;
    final w = size.width;
    final h = size.height;
    final s = math.min(w, h);
    for (var i = 0; i < _flakeCount; i++) {
      final fx = (i * .618034) % 1.0;
      final fy = (i * .754877) % 1.0;
      final big = i % 3 == 0;
      // Big flakes are nearer, so they fall faster: 9-14 s top to bottom.
      final speed = big ? .11 : .07 + (i % 5) * .004;
      final y = ((fy + seconds * speed) % 1.0) * (h + s * .04) - s * .02;
      final x = w * fx + math.sin(seconds * (.5 + (i % 7) * .06) + i * 1.9) *
          s * .025;
      canvas.drawCircle(
          Offset(x, y), s * (big ? .0055 : .0034), big ? _flakeBig : _flakeSmall);
    }
  }

  // ---- Food: a red bauble with a gold cap (normal food only) ----
  static final Paint _fRim = Paint()..color = _baubleRim;
  static final Paint _fBody = Paint()..color = _baubleRed;
  static final Paint _fLight = Paint()..color = _baubleLight;
  static final Paint _fShine = Paint()..color = const Color(0xD9FFFFFF);
  static final Paint _fGold = Paint()..color = _gold;
  static final Paint _fBand = Paint()..color = const Color(0xCCF7E3B0);
  static final Paint _fLoop = Paint()
    ..style = PaintingStyle.stroke
    ..color = _gold;

  @override
  bool paintFood(Canvas canvas, Rect cell, int tier, double seconds) {
    // Bonus and special keep the shared gold / star sprites, so a food's
    // value reads the same on every theme.
    if (tier != 0) return false;
    final pulse = 1 + .025 * math.sin(seconds * 3.1);
    final r = cell.width * .34 * pulse;
    final c = cell.center + Offset(0, cell.height * .06);
    // Loop and cap above the ball.
    _fLoop.strokeWidth = math.max(1.0, r * .14);
    canvas.drawCircle(c - Offset(0, r * 1.32), r * .2, _fLoop);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
            center: c - Offset(0, r * 1.0), width: r * .62, height: r * .36),
        Radius.circular(r * .08),
      ),
      _fGold,
    );
    // Ball: dark rim (reads on light snake and dark board alike), body,
    // a lighter upper-left half-tone, a band, then the shine.
    canvas.drawCircle(c, r * 1.1, _fRim);
    canvas.drawCircle(c, r, _fBody);
    canvas.drawCircle(c - Offset(r * .2, r * .22), r * .66, _fLight);
    canvas.drawCircle(c - Offset(r * .28, r * .3), r * .42, _fBody);
    canvas.drawRect(
      Rect.fromCenter(center: c + Offset(0, r * .18), width: r * 1.9, height: r * .2),
      _fBand,
    );
    canvas.drawCircle(c - Offset(r * .38, r * .42), r * .16, _fShine);
    return true;
  }

  @override
  Color get cardBase => const Color(0xC8060D1F);

  @override
  Color get headerBand => const Color(0xFF070F22);

  @override
  Gradient get primaryGradient => const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFB2F7D4), GameConstants.sleightherSnake, Color(0xFF34B27C)],
        stops: [0, .55, 1],
      );

  /// Candy-cane body: red and cream bands, two segments each, pre-blended
  /// to opaque by the painter. A red head with the palette's dark eyes.
  @override
  SnakeStyle get snakeStyle => const SnakeStyle(
        bodyGradient: [Color(0xFFE5303F), Color(0xFFB81E2E)],
        stripes: [Color(0xFFE5303F), Color(0xFFF6EEE2)],
        stripeLength: 2,
        head: Color(0xFFFF5562),
        shine: .16,
        tailFade: .3,
      );
}
