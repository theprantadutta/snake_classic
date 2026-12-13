import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/scenes/sleighther_props.dart';

/// Sleighther dressing for Home's PLAY block: snow piled on its top edge, a
/// Santa hat on its top-right corner, and a snowman standing beside it when
/// there is room. Pure decoration: never takes a pointer, painted once
/// (static), and only built while the Sleighther theme is worn.
///
/// Returns positioned children for Home's Stack, laid out from the PLAY
/// block's [play] rect and [rightLimit], the x where free space right of
/// PLAY ends: the screen width in portrait, the tile column's left edge in
/// landscape (the snowman stood on the STORE / POWER-UP tiles there,
/// tablet review 2026-12-13).
List<Widget> sleightherHomeDecor({
  required Rect play,
  required double rightLimit,
  required double cell,
}) {
  final hatW = math.min(play.width * .3, 120.0);
  final hatH = hatW * .9;
  final hatRect = Rect.fromLTWH(
    play.right - hatW * .7,
    play.top - hatH * .78,
    hatW,
    hatH,
  );
  final cap = Rect.fromLTRB(
    play.left,
    play.top - cell,
    play.right,
    play.top + cell * 1.5,
  );

  // Snowman: right of the snake's loop round the block.
  final gapLeft = play.right + cell * 1.4;
  final gap = rightLimit - gapLeft - 4;
  final manW = math.min(gap, play.height * .7);
  final manH = math.min(manW / .62, play.height * 1.2);

  return [
    Positioned.fromRect(
      rect: cap,
      child: IgnorePointer(child: CustomPaint(painter: _CapPainter(cell))),
    ),
    if (gap >= 34)
      Positioned(
        left: gapLeft + (gap - manW) / 2,
        top: play.bottom - manH,
        width: manW,
        height: manH,
        child: const IgnorePointer(
          child: RepaintBoundary(
            child: CustomPaint(painter: _SnowmanPainter()),
          ),
        ),
      ),
    Positioned.fromRect(
      rect: hatRect,
      child: const IgnorePointer(
        child: RepaintBoundary(child: CustomPaint(painter: _HatPainter())),
      ),
    ),
  ];
}

class _CapPainter extends CustomPainter {
  const _CapPainter(this.cell);

  final double cell;

  @override
  void paint(Canvas canvas, Size size) => SleightherProps.paintSnowCap(
    canvas,
    Rect.fromLTWH(0, cell, size.width, cell * 4),
    radius: 8,
  );

  @override
  bool shouldRepaint(_CapPainter old) => old.cell != cell;
}

class _SnowmanPainter extends CustomPainter {
  const _SnowmanPainter();

  @override
  void paint(Canvas canvas, Size size) =>
      SleightherProps.paintSnowman(canvas, Offset.zero & size);

  @override
  bool shouldRepaint(_SnowmanPainter old) => false;
}

class _HatPainter extends CustomPainter {
  const _HatPainter();

  @override
  void paint(Canvas canvas, Size size) =>
      SleightherProps.paintSantaHat(canvas, Offset.zero & size, tilt: .32);

  @override
  bool shouldRepaint(_HatPainter old) => false;
}
