import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/lb_tokens.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/utils/direction.dart';
import 'package:snake_classic/widgets/lb/lb_cross_pad.dart';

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
            builder: (context, _) {
              final pressed = widget.pressed?.value;
              final cue = widget.cue.value;
              // Held: fully lit. A swipe: lit for the first 30%, then fades,
              // so a tap's flash is long enough to see.
              final t = _fade.value;
              final fade = t < .3 ? 1.0 : Curves.easeOut.transform((1 - t) / .7);
              final Direction? lit;
              final double amount;
              Color? color;
              if (pressed != null) {
                lit = pressed;
                amount = 1;
              } else if (cue != null && fade > 0) {
                lit = cue.direction;
                amount = fade;
                if (cue.rejected) color = LB.bonk;
              } else {
                lit = null;
                amount = 0;
              }
              return CustomPaint(
                size: Size.square(widget.size),
                painter: LBCrossPadPainter(
                  palette: p,
                  lit: lit,
                  litAmount: amount,
                  litColor: color,
                  // The snake's head in the middle, so the shape reads as
                  // "you".
                  centre: p.head.withValues(alpha: .7),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
