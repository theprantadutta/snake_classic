import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/lb_tokens.dart';
import 'package:snake_classic/utils/direction.dart';

/// The steering cross under the board (Dec 2026): ONE plus-shaped piece with
/// rounded ends, arrows cut into its arms, and the arm in use lit. It
/// replaced five separate square blocks sitting inside an outlined panel,
/// which the owner found boxy: squares in a rounded box, two corner radii
/// fighting. Drawn for both the d-pad ([DPadControls]) and the swipe
/// compass ([LBSwipeCompass]), so the two read as the same control.
class LBCrossPadPainter extends CustomPainter {
  LBCrossPadPainter({
    required this.palette,
    this.lit,
    this.litColor,
    this.litAmount = 0,
    this.centre,
    this.dim = 1,
  });

  final LBPalette palette;

  /// The arm to light, how much (0–1) and in what colour (lime by default;
  /// the compass flashes a refused swipe red).
  final Direction? lit;
  final Color? litColor;
  final double litAmount;

  /// Fill of the round centre. Null: a quiet ring.
  final Color? centre;

  /// Strength of the resting pad, 0–1 (the d-pad's opacity setting).
  final double dim;

  /// Arm thickness as a share of the pad's size.
  static const double armShare = .36;

  @override
  void paint(Canvas canvas, Size size) {
    final s = math.min(size.width, size.height);
    final o = Offset((size.width - s) / 2, (size.height - s) / 2);
    canvas.save();
    canvas.translate(o.dx, o.dy);

    final w = s * armShare;
    final a = (s - w) / 2;
    final endR = Radius.circular(w * .34);
    final cross = Path.combine(
      PathOperation.union,
      Path()..addRRect(RRect.fromRectAndRadius(Rect.fromLTWH(0, a, s, w), endR)),
      Path()..addRRect(RRect.fromRectAndRadius(Rect.fromLTWH(a, 0, w, s), endR)),
    );

    // Body: one piece, a touch lighter at the top so it has some depth.
    final base = Color.lerp(palette.board, palette.lime, .10 + .06 * dim)!;
    canvas.drawPath(
      cross.shift(Offset(0, s * .02)),
      Paint()..color = Colors.black.withValues(alpha: .22),
    );
    canvas.drawPath(
      cross,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color.lerp(base, palette.lime, .06)!, base],
        ).createShader(Offset.zero & Size.square(s)),
    );

    // The arm in use, clipped to its quarter of the cross.
    if (lit != null && litAmount > 0) {
      final c = s / 2;
      final quarter = switch (lit!) {
        Direction.up => [Offset(0, 0), Offset(s, 0)],
        Direction.right => [Offset(s, 0), Offset(s, s)],
        Direction.down => [Offset(s, s), Offset(0, s)],
        Direction.left => [Offset(0, s), Offset(0, 0)],
      };
      final wedge = Path()
        ..moveTo(c, c)
        ..lineTo(quarter[0].dx, quarter[0].dy)
        ..lineTo(quarter[1].dx, quarter[1].dy)
        ..close();
      final accent = litColor ?? palette.lime;
      canvas.save();
      canvas.clipPath(cross);
      canvas.drawPath(
        wedge,
        Paint()..color = accent.withValues(alpha: litAmount),
      );
      canvas.restore();
    }

    // Rim.
    canvas.drawPath(
      cross,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(1, s * .008)
        ..strokeJoin = StrokeJoin.round
        ..color = palette.lime.withValues(alpha: .22 + .18 * dim),
    );

    // Centre: round, so nothing square is left on the pad.
    final hub = Offset(s / 2, s / 2);
    if (centre != null) {
      canvas.drawCircle(hub, w * .22, Paint()..color = centre!);
    } else {
      canvas.drawCircle(
        hub,
        w * .2,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = math.max(1, s * .01)
          ..color = palette.lime.withValues(alpha: .22),
      );
    }

    // Chevrons, two-thirds of the way out along each arm.
    for (final dir in Direction.values) {
      final (ax, ay) = switch (dir) {
        Direction.up => (0.0, -1.0),
        Direction.down => (0.0, 1.0),
        Direction.left => (-1.0, 0.0),
        Direction.right => (1.0, 0.0),
      };
      final on = dir == lit ? litAmount : 0.0;
      final ink = Color.lerp(
        palette.lime.withValues(alpha: .55 + .35 * dim),
        Color.lerp(palette.board, Colors.black, .35)!,
        on,
      )!;
      final centreOfArm = hub + Offset(ax, ay) * (s / 2 - a * .5);
      final r = w * .2;
      final tip = centreOfArm + Offset(ax, ay) * r * .55;
      final back = centreOfArm - Offset(ax, ay) * r * .45;
      final side = Offset(-ay, ax) * r;
      canvas.drawPath(
        Path()
          ..moveTo((back + side).dx, (back + side).dy)
          ..lineTo(tip.dx, tip.dy)
          ..lineTo((back - side).dx, (back - side).dy),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..strokeWidth = math.max(2, w * .1)
          ..color = ink,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(LBCrossPadPainter old) =>
      old.lit != lit ||
      old.litAmount != litAmount ||
      old.litColor != litColor ||
      old.centre != centre ||
      old.dim != dim ||
      old.palette != palette;
}
