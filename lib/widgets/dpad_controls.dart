import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/utils/direction.dart';
import 'package:snake_classic/widgets/lb/lb.dart';

/// On-screen D-Pad controller for touch-based directional input.
/// Provides an alternative to swipe controls for users who prefer buttons.
///
/// Hit testing is deliberately NOT per-button. The drawn arms are pure
/// visuals; a single pointer layer spans the whole square and resolves the
/// touch point to a quadrant. Four discrete button hit boxes only covered
/// ~45% of the control's footprint - every diagonal gap between them was
/// inert - and they only accepted taps, so sliding a thumb from up to right
/// never registered the second turn. Both read to players as the game
/// ignoring their input.
///
/// The pointer layer is a raw [Listener], not a GestureDetector. This is the
/// part that matters for feel. A GestureDetector with tap AND pan handlers
/// puts two recognisers into the gesture arena for every press, and Flutter
/// withholds the tap's down callback until the arena settles: for a finger
/// that lands and holds, that is the 100ms press timeout; for a quick tap, it
/// is the release. The pan side only spoke up after the touch slop, so a
/// slide-through lost its FIRST direction altogether. Every d-pad press was
/// therefore reaching the game late, on top of the tick it then had to wait
/// for — and "the d-pad feels laggy" was the most common review complaint.
/// A Listener has no arena. The direction fires on the down event itself.
class DPadControls extends StatefulWidget {
  final Function(Direction) onDirection;
  final GameTheme theme;
  final double opacity;
  final double size;

  const DPadControls({
    super.key,
    required this.onDirection,
    required this.theme,
    this.opacity = 0.6,
    this.size = 140.0,
  });

  @override
  State<DPadControls> createState() => _DPadControlsState();
}

class _DPadControlsState extends State<DPadControls> {
  /// Quadrant currently under the finger — drives the pressed visual.
  Direction? _activeDirection;

  /// Last direction actually dispatched during this gesture. Only a CHANGE
  /// fires, so holding or jittering inside one quadrant doesn't spam the
  /// cubit every frame; cleared on release so re-tapping the same button
  /// still counts as a fresh input.
  Direction? _lastFiredDirection;

  /// The pointer that is steering right now. Latest press wins: a second
  /// finger landing while the first is still held takes over, exactly as a
  /// physical pad reads the newest press, and the first finger's release
  /// or movement is then ignored rather than ending the live gesture.
  int? _activePointer;

  /// Resolve a local touch point to a direction, splitting the square on its
  /// diagonals so 100% of the footprint is live. Returns null only inside a
  /// small centre dead zone, where no direction was plausibly intended.
  Direction? _directionFor(Offset localPosition) {
    final centre = widget.size / 2;
    final dx = localPosition.dx - centre;
    final dy = localPosition.dy - centre;

    // Dead zone sized to the decorative hub, so a dead-centre press is
    // treated as "no direction" rather than an arbitrary quadrant.
    final deadZone = widget.size * 0.10;
    if (dx * dx + dy * dy < deadZone * deadZone) return null;

    if (dx.abs() >= dy.abs()) {
      return dx > 0 ? Direction.right : Direction.left;
    }
    return dy > 0 ? Direction.down : Direction.up;
  }

  void _handlePointer(Offset localPosition) {
    final direction = _directionFor(localPosition);

    if (direction != _activeDirection) {
      setState(() => _activeDirection = direction);
    }
    if (direction == null || direction == _lastFiredDirection) return;

    _lastFiredDirection = direction;
    // No haptic here — GameCubit.changeDirection owns input haptics
    // (selectionClick on accept, double-buzz on reject). Firing one here
    // too double-buzzed every press.
    widget.onDirection(direction);
  }

  void _releasePointer() {
    if (_activeDirection != null) {
      setState(() => _activeDirection = null);
    }
    _lastFiredDirection = null;
  }

  void _onPointerDown(PointerDownEvent event) {
    _activePointer = event.pointer;
    _handlePointer(event.localPosition);
  }

  // `mounted`: a drag keeps delivering to a State unmounted mid-drag, and
  // setState then throws on every move (see FloatingJoystick._move).
  void _onPointerMove(PointerMoveEvent event) {
    if (!mounted || event.pointer != _activePointer) return;
    // The Listener keeps delivering moves after the finger leaves its box,
    // so a thumb that drifts past the edge still resolves to the nearest
    // arm instead of dropping the press mid-corner.
    _handlePointer(event.localPosition);
  }

  void _onPointerEnd(PointerEvent event) {
    if (!mounted || event.pointer != _activePointer) return;
    _activePointer = null;
    _releasePointer();
  }

  @override
  Widget build(BuildContext context) {
    // Where each arm's accessible button sits. The live hit area for
    // touch is the full square (the Listener below), not these.
    final buttonSize = widget.size * 0.30;
    final spacing = widget.size * 0.04;
    final p = context.lb;

    return Listener(
      // Opaque so presses anywhere in the square are captured, including
      // the gaps that used to fall through to the bar behind.
      behavior: HitTestBehavior.opaque,
      onPointerDown: _onPointerDown,
      onPointerMove: _onPointerMove,
      onPointerUp: _onPointerEnd,
      onPointerCancel: _onPointerEnd,
      // Quadrant resolution is meaningless to a screen reader — where you
      // touched inside the square is the whole input. A Listener adds no
      // semantics of its own; the accessible control is the four labelled
      // buttons underneath, each of which carries its own tap action.
      // One plus-shaped piece, no frame around it (Dec 2026): it used to be
      // five square blocks in an outlined box.
      child: CustomPaint(
        size: Size.square(widget.size),
        painter: LBCrossPadPainter(
          palette: p,
          lit: _activeDirection,
          litAmount: _activeDirection == null ? 0 : 1,
          dim: widget.opacity,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            SizedBox.square(dimension: widget.size),
            Positioned(
              top: spacing,
              child: _buildDirectionButton(direction: Direction.up, buttonSize: buttonSize),
            ),
            Positioned(
              bottom: spacing,
              child: _buildDirectionButton(direction: Direction.down, buttonSize: buttonSize),
            ),
            Positioned(
              left: spacing,
              child: _buildDirectionButton(direction: Direction.left, buttonSize: buttonSize),
            ),
            Positioned(
              right: spacing,
              child: _buildDirectionButton(direction: Direction.right, buttonSize: buttonSize),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDirectionButton({
    required Direction direction,
    required double buttonSize,
  }) {
    // The accessible half of the control. Sighted players drive the single
    // pointer layer above; assistive tech gets four ordinary labelled
    // buttons with real tap actions, which is the only way to steer without
    // being able to aim at a quadrant.
    return Semantics(
      button: true,
      label: _labelFor(context, direction),
      onTap: () => widget.onDirection(direction),
      child: _DPadButton(size: buttonSize),
    );
  }

  static String _labelFor(BuildContext context, Direction direction) {
    final l10n = AppLocalizations.of(context)!;
    switch (direction) {
      case Direction.up:
        return l10n.gameSteerUp;
      case Direction.down:
        return l10n.gameSteerDown;
      case Direction.left:
        return l10n.gameSteerLeft;
      case Direction.right:
        return l10n.gameSteerRight;
    }
  }
}

/// One arm's accessible stand-in: an empty box where the arm is drawn, so a
/// screen reader can find and tap it. The pad itself is painted in one
/// piece by [LBCrossPadPainter]; pointer handling lives in the parent's
/// single pointer layer.
class _DPadButton extends StatelessWidget {
  final double size;

  const _DPadButton({required this.size});

  @override
  Widget build(BuildContext context) => SizedBox.square(dimension: size);
}
