import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/lb_tokens.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/utils/direction.dart';

/// One steering input as the player made it: which way, and whether the game
/// took it (a reversal into your own neck is refused).
@immutable
class LBSwipeCue {
  const LBSwipeCue(this.direction, {required this.rejected});

  final Direction direction;
  final bool rejected;
}

/// Which compass arm a tap at [offset] (from the compass centre) means: the
/// plane split on its diagonals, like the d-pad. Null inside [deadZone]
/// (the centre cell), where no direction was plausibly intended.
Direction? compassTapDirection(Offset offset, {required double deadZone}) {
  if (offset.dx.abs() < deadZone && offset.dy.abs() < deadZone) return null;
  if (offset.dx.abs() >= offset.dy.abs()) {
    return offset.dx > 0 ? Direction.right : Direction.left;
  }
  return offset.dy > 0 ? Direction.down : Direction.up;
}

/// "Did my swipe land, and which way?" — a plus of cells under the board for
/// swipe players. The arm you swiped lights lime and fades; a refused swipe
/// flashes its arm red. It shows the last swipe only, then goes dark, so it
/// never points somewhere stale after a turn or a restart.
///
/// It is also tappable (since 8.4.1): it looks like a d-pad, so players tap
/// it, and the swipe zone around it turns a tap into a press on the nearest
/// arm ([compassTapDirection]), which then lights like a swipe. Each arm
/// carries an arrow so it reads as a button.
class LBSwipeCompass extends StatefulWidget {
  const LBSwipeCompass({
    super.key,
    required this.cue,
    required this.size,
    this.pressed,
  });

  /// A new value (even an equal one) is a new swipe.
  final ValueListenable<LBSwipeCue?> cue;
  final double size;

  /// The arm under a held finger: lit for as long as it is held.
  final ValueListenable<Direction?>? pressed;

  @override
  State<LBSwipeCompass> createState() => _LBSwipeCompassState();
}

class _LBSwipeCompassState extends State<LBSwipeCompass>
    with SingleTickerProviderStateMixin {
  late final AnimationController _fade = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
    value: 1,
  );

  @override
  void initState() {
    super.initState();
    widget.cue.addListener(_onCue);
  }

  @override
  void didUpdateWidget(LBSwipeCompass old) {
    super.didUpdateWidget(old);
    if (old.cue != widget.cue) {
      old.cue.removeListener(_onCue);
      widget.cue.addListener(_onCue);
    }
  }

  @override
  void dispose() {
    widget.cue.removeListener(_onCue);
    _fade.dispose();
    super.dispose();
  }

  void _onCue() {
    if (widget.cue.value != null) _fade.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.lb;
    return Semantics(
      label: AppLocalizations.of(context)!.compassSemantics,
      child: ExcludeSemantics(
        child: RepaintBoundary(
          child: AnimatedBuilder(
            animation: widget.pressed == null
                ? _fade
                : Listenable.merge([_fade, widget.pressed]),
            builder: (context, _) => CustomPaint(
              size: Size.square(widget.size),
              painter: _CompassPainter(
                cue: widget.cue.value,
                pressed: widget.pressed?.value,
                t: _fade.value,
                off: p.cellOff,
                lit: p.lime,
                head: p.head,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CompassPainter extends CustomPainter {
  _CompassPainter({
    required this.cue,
    this.pressed,
    required this.t,
    required this.off,
    required this.lit,
    required this.head,
  });

  final LBSwipeCue? cue;
  final Direction? pressed;

  /// 0 at the swipe, 1 when the cue has faded out.
  final double t;
  final Color off;
  final Color lit;
  final Color head;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.width / 3;
    const inset = 3.0;
    final r = Radius.circular(c * .18);
    void cell(int col, int row, Color color) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(
            col * c + inset,
            row * c + inset,
            c - inset * 2,
            c - inset * 2,
          ),
          r,
        ),
        Paint()..color = color,
      );
    }

    // Centre: the snake's head, always there, so the shape reads as "you".
    cell(1, 1, head.withValues(alpha: .55));

    final arms = <Direction, (int, int)>{
      Direction.up: (1, 0),
      Direction.right: (2, 1),
      Direction.down: (1, 2),
      Direction.left: (0, 1),
    };
    // Held fully lit for the first 30%, then fades: a tap's flash must be
    // long enough to see.
    final fade = t < .3 ? 1.0 : Curves.easeOut.transform((1 - t) / .7);
    for (final MapEntry(key: dir, value: (col, row)) in arms.entries) {
      var color = off;
      var arrow = lit.withValues(alpha: .75);
      if (pressed == dir) {
        color = lit;
        arrow = const Color(0xFF0B1A10);
      } else if (cue != null && cue!.direction == dir && fade > 0) {
        final accent = cue!.rejected ? LB.bonk : lit;
        color = Color.lerp(off, accent, fade)!;
        arrow = Color.lerp(arrow, const Color(0xFF0B1A10), fade)!;
      }
      cell(col, row, color);
      _arrow(
        canvas,
        Offset((col + .5) * c, (row + .5) * c),
        c * .2,
        dir,
        arrow,
      );
    }
  }

  /// A solid triangle pointing [dir], centred on [centre].
  static void _arrow(
    Canvas canvas,
    Offset centre,
    double r,
    Direction dir,
    Color color,
  ) {
    final (ax, ay) = switch (dir) {
      Direction.up => (0.0, -1.0),
      Direction.down => (0.0, 1.0),
      Direction.left => (-1.0, 0.0),
      Direction.right => (1.0, 0.0),
    };
    final tip = centre + Offset(ax, ay) * r;
    final back = centre - Offset(ax, ay) * r * .7;
    final side = Offset(-ay, ax) * r;
    canvas.drawPath(
      Path()
        ..moveTo(tip.dx, tip.dy)
        ..lineTo((back + side).dx, (back + side).dy)
        ..lineTo((back - side).dx, (back - side).dy)
        ..close(),
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(_CompassPainter old) =>
      old.t != t ||
      old.cue != cue ||
      old.pressed != pressed ||
      old.off != off ||
      old.lit != lit ||
      old.head != head;
}
