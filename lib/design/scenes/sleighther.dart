import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/scenes/sleighther_props.dart';
import 'package:snake_classic/design/scenes/theme_scene.dart';
import 'package:snake_classic/utils/constants.dart';

/// Sleighther: a limited winter-night theme (Dec 2026). A deep blue night
/// sky with stars, snowy hills along the bottom, snow-laden pines at the
/// edges and warm string lights in red, green and gold. On the board, snow
/// falls on the board and behind every menu ([paintMotion],
/// [paintMenuMotion]); a snowman stands in the snow and strings of lights
/// hang across the top and round the pines ([SleightherProps]).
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
      center: Offset(w / 2, snowY),
      width: w * 1.6,
      height: s * .7,
    );
    canvas.drawOval(
      glow,
      Paint()
        ..shader = RadialGradient(
          colors: [
            const Color(0xFF6E8FD0).withValues(alpha: .22 * light),
            const Color(0xFF6E8FD0).withValues(alpha: 0),
          ],
        ).createShader(glow),
    );

    // 3. Stars, thinning toward the hills.
    final star = Paint();
    for (var i = 0; i < 110; i++) {
      final y = math.pow(rnd.nextDouble(), 1.4) * snowY * .8;
      star.color = Colors.white.withValues(
        alpha: (.18 + rnd.nextDouble() * .55) * light,
      );
      canvas.drawCircle(
        Offset(rnd.nextDouble() * w, y.toDouble()),
        s * (.0009 + rnd.nextDouble() * .002),
        star,
      );
    }
    // A few brighter four-point stars.
    for (var i = 0; i < 6; i++) {
      final c = Offset(rnd.nextDouble() * w, rnd.nextDouble() * snowY * .55);
      _sparkle(canvas, c, s * (.008 + rnd.nextDouble() * .006), .7 * light);
    }

    // 4. Far hills, then the near snow drifts.
    _hill(
      canvas,
      size,
      snowY - s * .06,
      s * .07,
      2.2,
      .3,
      Paint()..color = Color.lerp(_hillFar, _skyLow, .2)!,
    );
    // Far pines along the far ridge, at the edges only.
    final farPine = Paint()..color = _pineFar;
    for (var i = 0; i < 14; i++) {
      final side = i.isEven ? 0.0 : 1.0;
      final x = side == 0
          ? rnd.nextDouble() * w * .3
          : w - rnd.nextDouble() * w * .3;
      final ph = s * (.07 + rnd.nextDouble() * .06);
      _pineTree(
        canvas,
        Offset(x, snowY - s * .03),
        ph,
        ph * .42,
        farPine,
        null,
        rnd,
      );
    }
    final drift = Rect.fromLTRB(0, snowY - s * .05, w, h);
    final driftPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color.lerp(_snowShade, _skyLow, menu ? .5 : .5)!,
          Color.lerp(_snowLit, _skyLow, menu ? .45 : .42)!,
          Color.lerp(_snowShade, _skyTop, menu ? .62 : .6)!,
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

    // Lights wound round the big front pines: small bulbs along three
    // diagonal turns of each tree.
    for (var k = 0; k < pines.length; k++) {
      final (fx, fh) = pines[k];
      if (fh < .3) continue;
      final ph = s * fh * pineScale;
      final base = Offset(w * fx, snowY + s * .05);
      for (var turn = 0; turn < 3; turn++) {
        final y0 = base.dy - ph * (.78 - turn * .22);
        final half = ph * .5 * (.32 + turn * .2) * .9;
        SleightherProps.paintLightString(
          canvas,
          Offset(base.dx - half, y0 - ph * .04),
          Offset(base.dx + half, y0 + ph * .05),
          sag: ph * .03,
          count: 3 + turn,
          r: s * (menu ? .0085 : .006),
          light: menu ? light : .25,
          vivid: menu ? 1 : .45,
          colorOffset: k + turn,
        );
      }
    }

    // 6. Strings of lights. Menus: one across the very top, hugging the
    // edge with a shallow sag so its bulbs stay above the header text.
    // There used to be a second one draped across the whole width over the
    // snow; it ran behind game over's WATCH REPLAY · HOME row and landscape
    // prep's progress cells (tablet review 2026-12-13), so menus keep only
    // the lights wound round the edge pines. Board: two strands swagged
    // along the top edge.
    if (menu) {
      // Three shallow swags pinned to the top edge: a bulb hangs ~2.5 r
      // below its wire, so a deep swag put bulbs over game over's headline
      // and Home's title.
      for (var k = 0; k < 3; k++) {
        SleightherProps.paintLightString(
          canvas,
          Offset(k == 0 ? -s * .02 : w * k / 3, 0),
          Offset(k == 2 ? w + s * .02 : w * (k + 1) / 3, 0),
          sag: s * .012,
          count: 5,
          r: s * .01,
          light: light,
          colorOffset: k * 2,
        );
      }
    }
    // Board: no strands across the playfield any more. Their bright red,
    // green and gold bulbs hung over the top rows where food spawns, and
    // the owner couldn't tell food from lights (2026-12-17). The board
    // keeps only the dim lights on the edge pines.

    // A snowman on the snow: bottom left of the board. None on menus: Home
    // draws its own beside PLAY, and the one this used to paint at the
    // right edge of wide menus stood behind landscape Home's tile column
    // (tablet review 2026-12-13).
    if (!menu) {
      final sh = s * .3;
      SleightherProps.paintSnowman(
        canvas,
        Rect.fromLTWH(w * .2, snowY + s * .08 - sh, sh * .9, sh),
        light: .85,
      );
    }

    // 7. Snow resting in the air (reduce-motion and screenshots; the live
    // flakes come from the motion layers). Board: thin, kept off the
    // playfield centre so the snake and food stay clear.
    final flake = Paint();
    final flakes = menu ? 150 : 22;
    for (var i = 0; i < flakes; i++) {
      final p = Offset(rnd.nextDouble() * w, rnd.nextDouble() * h);
      if (!menu && (p - Offset(w / 2, h / 2)).distance < s * .38) continue;
      flake.color = Colors.white.withValues(
        alpha: (.3 + rnd.nextDouble() * .5) * light,
      );
      canvas.drawCircle(p, s * (.0025 + rnd.nextDouble() * .006), flake);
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
        center: Offset(w / 2, h * .48),
        width: w * .95,
        height: h * .8,
      );
      canvas.drawOval(
        c,
        Paint()
          ..shader = RadialGradient(
            colors: [
              _skyTop.withValues(alpha: .66),
              _skyTop.withValues(alpha: 0),
            ],
          ).createShader(c),
      );
    }
    canvas.drawRect(
      full,
      Paint()..color = Colors.black.withValues(alpha: menu ? .26 : .1),
    );
  }

  /// A rolling ridge across the full width at [baseY], [amp] high, filled
  /// down to the bottom.
  static void _hill(
    Canvas canvas,
    Size size,
    double baseY,
    double amp,
    double waves,
    double phase,
    Paint paint,
  ) {
    final w = size.width;
    final path = Path()..moveTo(0, size.height);
    const steps = 40;
    for (var i = 0; i <= steps; i++) {
      final x = w * i / steps;
      final y =
          baseY -
          amp *
              (.6 * math.sin(i / steps * math.pi * waves + phase) +
                  .4 *
                      math.sin(
                        i / steps * math.pi * waves * 2.3 + phase * 1.7,
                      ));
      path.lineTo(x, y);
    }
    path
      ..lineTo(w, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  /// A pine of stacked drooping tiers on a short trunk; [snow] (if any)
  /// caps the top of every tier.
  static void _pineTree(
    Canvas canvas,
    Offset base,
    double height,
    double width,
    Paint paint,
    Paint? snow,
    math.Random rnd,
  ) {
    final tiers = 5;
    final trunkH = height * .08;
    final crownH = height - trunkH;
    final top = base.dy - height;
    canvas.drawRect(
      Rect.fromLTRB(
        base.dx - width * .05,
        base.dy - trunkH * 1.6,
        base.dx + width * .05,
        base.dy,
      ),
      paint,
    );
    for (var i = 0; i < tiers; i++) {
      // Each tier overlaps the one above it.
      final t0 = i / tiers;
      final t1 = (i + 1) / tiers;
      final yTop = top + crownH * (t0 * .85);
      final yBot = top + crownH * t1;
      final half =
          width / 2 * (.35 + .65 * t1) * (.92 + rnd.nextDouble() * .16);
      final droop = (yBot - yTop) * .18;
      final tier = Path()
        ..moveTo(base.dx, yTop)
        ..quadraticBezierTo(
          base.dx - half * .45,
          yTop + (yBot - yTop) * .55,
          base.dx - half,
          yBot,
        )
        ..quadraticBezierTo(
          base.dx - half * .5,
          yBot - droop,
          base.dx,
          yBot - droop * .4,
        )
        ..quadraticBezierTo(
          base.dx + half * .5,
          yBot - droop,
          base.dx + half,
          yBot,
        )
        ..quadraticBezierTo(
          base.dx + half * .45,
          yTop + (yBot - yTop) * .55,
          base.dx,
          yTop,
        )
        ..close();
      canvas.drawPath(tier, paint);
      if (snow == null) continue;
      // Snow: a cap on the upper part of the tier, hanging in soft lobes.
      final cy = yTop + (yBot - yTop) * .5;
      final ch = half * .62;
      final cap = Path()
        ..moveTo(base.dx, yTop - height * .004)
        ..quadraticBezierTo(
          base.dx - ch * .35,
          yTop + (cy - yTop) * .5,
          base.dx - ch,
          cy,
        )
        ..quadraticBezierTo(
          base.dx - ch * .6,
          cy - (cy - yTop) * .05,
          base.dx - ch * .35,
          cy + height * .006,
        )
        ..quadraticBezierTo(
          base.dx,
          cy - (cy - yTop) * .15,
          base.dx + ch * .35,
          cy + height * .006,
        )
        ..quadraticBezierTo(
          base.dx + ch * .6,
          cy - (cy - yTop) * .05,
          base.dx + ch,
          cy,
        )
        ..quadraticBezierTo(
          base.dx + ch * .35,
          yTop + (cy - yTop) * .5,
          base.dx,
          yTop - height * .004,
        )
        ..close();
      canvas.drawPath(cap, snow);
    }
  }

  static void _sparkle(Canvas canvas, Offset c, double r, double a) {
    final halo = Rect.fromCircle(center: c, radius: r * 2.5);
    canvas.drawCircle(
      c,
      r * 2.5,
      Paint()
        ..shader = RadialGradient(
          colors: [
            Colors.white.withValues(alpha: .35 * a),
            Colors.white.withValues(alpha: 0),
          ],
        ).createShader(halo),
    );
    final p = Paint()
      ..color = Colors.white.withValues(alpha: a)
      ..strokeWidth = math.max(1.0, r * .18)
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(c - Offset(r, 0), c + Offset(r, 0), p);
    canvas.drawLine(c - Offset(0, r), c + Offset(0, r), p);
  }

  // ---- Motion: falling snow (board every frame; menus via SceneSnowfall) ----
  // Three depths of flakes from SleightherProps.paintSnowfall: circles from
  // shared Paints, no allocation beyond Offsets, no blur, no saveLayer.
  @override
  bool get hasMotion => true;

  @override
  bool get hasMenuMotion => true;

  @override
  void paintMotion(Canvas canvas, Size size, double seconds) =>
      SleightherProps.paintSnowfall(
        canvas,
        size,
        seconds,
        count: 60,
        scale: .7,
      );

  @override
  void paintMenuMotion(Canvas canvas, Size size, double seconds) =>
      SleightherProps.paintSnowfall(canvas, size, seconds, count: 70);

  // ---- Food: a green present with a gold ribbon (normal food only) ----
  // Green, not red: a red bauble vanished against the red candy-cane snake.
  static final Paint _fRim = Paint()..color = const Color(0xFF06140C);
  static final Paint _fBox = Paint()..color = const Color(0xFF22C266);
  static final Paint _fBoxDark = Paint()..color = const Color(0xFF138A45);
  static final Paint _fLid = Paint()..color = const Color(0xFF3DDB7E);
  static final Paint _fRibbon = Paint()..color = const Color(0xFFFFD23F);
  static final Paint _fRibbonDark = Paint()..color = const Color(0xFFD9A514);
  static final Paint _fShine = Paint()..color = const Color(0x66FFFFFF);

  @override
  bool paintFood(Canvas canvas, Rect cell, int tier, double seconds) {
    // Bonus and special keep the shared gold / star sprites, so a food's
    // value reads the same on every theme.
    if (tier != 0) return false;
    final bob = math.sin(seconds * 3.1) * cell.height * .025;
    final u = cell.width * .4; // half the box width
    final c = cell.center + Offset(0, cell.height * .08 + bob);
    final box = Rect.fromCenter(center: c, width: u * 1.9, height: u * 1.55);
    final lid = Rect.fromCenter(
      center: Offset(c.dx, box.top + u * .12),
      width: u * 2.12,
      height: u * .5,
    );
    // Dark rim around the whole present: reads on snow, night and snake.
    final rim = u * .16;
    canvas.drawRRect(
      RRect.fromRectAndRadius(box.inflate(rim), Radius.circular(u * .22)),
      _fRim,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(lid.inflate(rim), Radius.circular(u * .2)),
      _fRim,
    );
    // Box with a shaded right side, then the lid.
    canvas.drawRRect(
      RRect.fromRectAndRadius(box, Radius.circular(u * .14)),
      _fBox,
    );
    canvas.drawRect(
      Rect.fromLTRB(box.center.dx + u * .5, box.top, box.right, box.bottom),
      _fBoxDark,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(lid, Radius.circular(u * .12)),
      _fLid,
    );
    // Ribbon: vertical band, band across the lid, then a bow.
    canvas.drawRect(
      Rect.fromCenter(center: c, width: u * .42, height: box.height),
      _fRibbon,
    );
    canvas.drawRect(
      Rect.fromCenter(center: lid.center, width: lid.width, height: u * .2),
      _fRibbonDark,
    );
    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(c.dx, lid.center.dy),
        width: u * .42,
        height: lid.height,
      ),
      _fRibbon,
    );
    final knot = Offset(c.dx, lid.top - u * .08);
    for (final dir in const [-1.0, 1.0]) {
      final loop = Path()
        ..moveTo(knot.dx, knot.dy)
        ..quadraticBezierTo(
          knot.dx + dir * u * .95,
          knot.dy - u * .85,
          knot.dx + dir * u * .7,
          knot.dy + u * .05,
        )
        ..close();
      canvas.drawPath(loop, _fRibbon);
    }
    canvas.drawCircle(knot, u * .2, _fRibbonDark);
    canvas.drawRect(
      Rect.fromLTWH(box.left + u * .12, box.top + u * .4, u * .22, u * .7),
      _fShine,
    );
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
    colors: [
      Color(0xFFB2F7D4),
      GameConstants.sleightherSnake,
      Color(0xFF34B27C),
    ],
    stops: [0, .55, 1],
  );

  /// Candy-cane body: red and rose bands, three segments each from the
  /// neck. Not one each: the bands glide with the snake, so every spot it
  /// passes swapped red/near-white on every move, a full-contrast strobe
  /// 4-6 times a second on a long fast snake (owner, 2026-12-17: "it
  /// flashes a lot"). Three-segment bands change a spot a third as often,
  /// and rose instead of near-white halves the jump. A fresh snake (two
  /// body segments) is all red; the first rose band shows from length 5.
  /// No outline (removed on every theme, 2026-12-17). Little tail fade so
  /// the snake stays crisp on the night board. A bright red head.
  @override
  SnakeStyle get snakeStyle => const SnakeStyle(
    bodyGradient: [Color(0xFFF0283C), Color(0xFFC81B2E)],
    stripes: [Color(0xFFF0283C), Color(0xFFF7B4BE)],
    stripeLength: 3,
    head: Color(0xFFFF3D4F),
    shine: .18,
    tailFade: .12,
  );
}
