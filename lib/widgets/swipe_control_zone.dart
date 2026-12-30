import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/utils/direction.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/widgets/swipe_detector.dart';

/// A swipe player's control zone under the board, shared by solo and
/// Versus so the two can never drift apart again: a second swipe surface
/// with the compass in the middle.
///
/// The compass looks like a d-pad, so players TAP it. A tap steers toward
/// the arm nearest the finger (the zone split on its diagonals around the
/// compass centre); a tap on the centre cell does nothing. Until 8.4.1 the
/// zone ignored every tap and read as a broken d-pad to new players, who
/// start on swipe (owner, 2026-12-06).
class SwipeControlZone extends StatefulWidget {
  const SwipeControlZone({
    super.key,
    required this.height,
    required this.onDirection,
    required this.cue,
    this.steps = false,
  });

  /// Step mode (see [SwipeDetector.steps]).
  final bool steps;

  final double height;
  final ValueChanged<Direction> onDirection;
  final ValueListenable<LBSwipeCue?> cue;

  @override
  State<SwipeControlZone> createState() => _SwipeControlZoneState();
}

class _SwipeControlZoneState extends State<SwipeControlZone> {
  /// The arm under the held finger, lit while held.
  final _pressed = ValueNotifier<Direction?>(null);

  /// This press landed on the compass and already steered on touch-down,
  /// so its release must not steer again.
  bool _firedOnDown = false;

  @override
  void dispose() {
    _pressed.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scale = context.uiScale;
    final size = math.min((widget.height - 20 * scale) * .8, 150 * scale);
    return LayoutBuilder(
      builder: (context, box) {
        Direction? dirAt(Offset pos) => compassTapDirection(
          pos - Offset(box.maxWidth / 2, box.maxHeight / 2),
          deadZone: size / 6,
        );
        return SwipeDetector(
          steps: widget.steps,
          onSwipe: (d) {
            // A swipe takes over from the press highlight.
            _pressed.value = null;
            widget.onDirection(d);
          },
          onPress: (pos) {
            if (pos == null) {
              _pressed.value = null;
              return;
            }
            final d = dirAt(pos);
            _pressed.value = d;
            // On the compass itself it behaves like the d-pad it looks
            // like: the turn fires on touch-down, not on release. Elsewhere
            // in the zone a press may still become a swipe, so it waits.
            final c = Offset(box.maxWidth / 2, box.maxHeight / 2);
            final onCompass = (pos.dx - c.dx).abs() <= size / 2 &&
                (pos.dy - c.dy).abs() <= size / 2;
            _firedOnDown = onCompass && d != null;
            if (_firedOnDown) widget.onDirection(d!);
          },
          onTapAt: (pos) {
            if (_firedOnDown) return;
            final d = dirAt(pos);
            if (d != null) widget.onDirection(d);
          },
          // No panel around the zone (Dec 2026): the whole strip is still a
          // swipe surface, but an outlined box around a cross read as boxes
          // in a box. The cross alone marks it.
          child: ColoredBox(
            color: Colors.transparent,
            child: Center(
              child: size < 54
                  ? const SizedBox.shrink()
                  : IgnorePointer(
                      child: LBSwipeCompass(
                        cue: widget.cue,
                        size: size,
                        pressed: _pressed,
                      ),
                    ),
            ),
          ),
        );
      },
    );
  }
}
