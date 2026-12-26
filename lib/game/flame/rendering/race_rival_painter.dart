import 'dart:ui';

import 'package:snake_classic/game/race/race_run.dart';

/// Draws the Race Your Best rival: one soft, see-through ribbon with a
/// rounded head and two eyes, under the food and the player's snake.
///
/// It must never read as food, a wall or the player: a single translucent
/// shape without segments, the same pale colour on every theme.
class RaceRivalPainter {
  final Path _path = Path();
  final Paint _body = Paint()
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;
  final Paint _head = Paint();
  final Paint _eye = Paint();

  static const _colour = Color(0xFFEAF6FF);
  static const double _bodyAlpha = .24;
  static const double _headAlpha = .5;

  /// Once its run ended the rival fades out where it crashed.
  static const int _fadeMs = 900;

  void paint(
    Canvas canvas,
    RaceRun race, {
    required double cellWidth,
    required double cellHeight,
    bool snapMovement = false,
  }) {
    final rival = race.rival;
    if (rival == null) return;
    final ms = race.ms;
    final overMs = ms - rival.durationMs;
    final fade = overMs <= 0 ? 1.0 : 1 - overMs / _fadeMs;
    if (fade <= 0) return;

    final step = rival.stepAt(ms);
    final last = step == rival.times.length - 1;
    // Same picture as the player's snake: after a tick lands, the body
    // glides from the cells before it into the new ones.
    var t = 1.0;
    if (step > 0 && !last && !snapMovement) {
      final span = rival.times[step + 1] - rival.times[step];
      if (span > 0) {
        t = ((ms - rival.times[step]) / span).clamp(0.0, 1.0);
      }
    }

    Offset centre(int i) => Offset(
          (rival.cells[i].x + .5) * cellWidth,
          (rival.cells[i].y + .5) * cellHeight,
        );
    final headIndex = rival.headIndex(step);
    final tailIndex = headIndex - rival.lengths[step] + 1;
    final from = headIndex > 0 ? centre(headIndex - 1) : centre(headIndex);
    final to = centre(headIndex);
    final head = Offset.lerp(from, to, t)!;

    _path
      ..reset()
      ..moveTo(head.dx, head.dy);
    for (var i = headIndex - 1; i >= tailIndex && i >= 0; i--) {
      final c = centre(i);
      _path.lineTo(c.dx, c.dy);
    }
    // The tail leaves its old cell, unless this step grew the snake.
    if (step > 0 &&
        tailIndex > 0 &&
        rival.lengths[step] == rival.lengths[step - 1]) {
      final end = Offset.lerp(centre(tailIndex - 1), centre(tailIndex), t)!;
      _path.lineTo(end.dx, end.dy);
    }
    canvas.drawPath(
      _path,
      _body
        ..strokeWidth = cellWidth * .62
        ..color = _colour.withValues(alpha: _bodyAlpha * fade),
    );

    canvas.drawCircle(
      head,
      cellWidth * .42,
      _head..color = _colour.withValues(alpha: _headAlpha * fade),
    );
    final d = to - from;
    final along = d.distance == 0 ? const Offset(1, 0) : d / d.distance;
    final side = Offset(-along.dy, along.dx);
    _eye.color = const Color(0xFF101820).withValues(alpha: .7 * fade);
    for (final s in const [-1.0, 1.0]) {
      canvas.drawCircle(
        head + along * (cellWidth * .14) + side * (cellWidth * .17 * s),
        cellWidth * .075,
        _eye,
      );
    }
  }
}
