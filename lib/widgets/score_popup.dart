import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/lb_motion.dart';

/// Where a score badge goes on the board, in the board's own coordinates.
///
/// Pure so it can be tested: the badge is centred on the eaten cell, kept
/// [edgeMargin] away from the left/right edges so a wide label never sticks
/// out, and floats DOWN instead of up when the food is near the top so it
/// never leaves the board. Everything is clipped to the board anyway; this
/// keeps the label readable rather than cut off.
class ScorePopupPlacement {
  const ScorePopupPlacement({required this.center, required this.risesUp});

  final Offset center;
  final bool risesUp;

  /// Half the widest label we expect ("+150 x3" at 11 px), plus a little.
  static const double edgeMargin = 30;

  /// How far the badge drifts while it fades.
  static const double drift = 22;

  static ScorePopupPlacement forCell({
    required int cellX,
    required int cellY,
    required int boardWidth,
    required int boardHeight,
    required Size boardSize,
    double edgeMargin = ScorePopupPlacement.edgeMargin,
  }) {
    final cellW = boardSize.width / boardWidth;
    final cellH = boardSize.height / boardHeight;
    final rawX = (cellX + 0.5) * cellW;
    final rawY = (cellY + 0.5) * cellH;

    final minX = math.min(edgeMargin, boardSize.width / 2);
    final maxX = math.max(boardSize.width - edgeMargin, boardSize.width / 2);
    final x = rawX.clamp(minX, maxX);

    // Room above for the drift plus half a badge; otherwise go down.
    final risesUp = rawY - drift - 12 >= 0;
    final minY = math.min(12.0, boardSize.height / 2);
    final maxY = math.max(boardSize.height - 12.0, boardSize.height / 2);
    final y = rawY.clamp(minY, maxY);

    return ScorePopupPlacement(center: Offset(x, y), risesUp: risesUp);
  }
}

/// A small "+10" badge over the eaten food, on the board.
///
/// Deliberately quiet: the score in the HUD is the real feedback, this is a
/// glance. One size for every combo (a combo shows as "x2" in a brighter
/// tint, not as a bigger badge), a gentle pop, a short drift, then a fade.
class ScorePopup extends StatefulWidget {
  const ScorePopup({
    super.key,
    required this.points,
    this.multiplier = 1,
    this.label,
    this.big = false,
    required this.placement,
    required this.color,
    required this.onComplete,
  });

  final int points;
  final double multiplier;

  /// Shown instead of the points ("3 SHORTER" after a diet berry).
  final String? label;

  /// A golden apple: a little larger, it is the rarest bite.
  final bool big;
  final ScorePopupPlacement placement;
  final Color color;
  final VoidCallback onComplete;

  @override
  State<ScorePopup> createState() => _ScorePopupState();
}

class _ScorePopupState extends State<ScorePopup>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;
  late final Animation<double> _opacity;
  late final Animation<double> _drift;

  /// Largest the badge ever gets, briefly, at the top of its pop.
  static const double peakScale = 1.12;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: LBMotion.lingering);

    _scale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.7, end: peakScale)
            .chain(CurveTween(curve: Curves.easeOutCubic)),
        weight: 20,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: peakScale, end: 1.0)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 15,
      ),
      TweenSequenceItem(tween: ConstantTween<double>(1.0), weight: 65),
    ]).animate(_controller);

    _opacity = TweenSequence<double>([
      TweenSequenceItem(tween: ConstantTween<double>(1.0), weight: 65),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 0.0)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 35,
      ),
    ]).animate(_controller);

    _drift = Tween<double>(begin: 0, end: ScorePopupPlacement.drift)
        .chain(CurveTween(curve: LBMotion.easeOutSoft))
        .animate(_controller);

    _controller.forward().then((_) {
      if (mounted) widget.onComplete();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduced = LBMotion.reduced(context);
    final badge = _buildBadge();
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final drift = reduced ? 0.0 : _drift.value;
        final dy = widget.placement.risesUp ? -drift : drift;
        final c = widget.placement.center;
        return Positioned(
          left: c.dx,
          top: c.dy + dy,
          child: FractionalTranslation(
            translation: const Offset(-0.5, -0.5),
            child: Opacity(
              opacity: _opacity.value,
              child: Transform.scale(
                scale: reduced ? 1.0 : _scale.value,
                child: child,
              ),
            ),
          ),
        );
      },
      child: badge,
    );
  }

  Widget _buildBadge() {
    final combo = widget.multiplier > 1;
    final m = widget.multiplier;
    final factor = m == m.roundToDouble() ? '${m.round()}' : '$m';
    final text = widget.label ??
        (combo ? '+${widget.points} x$factor' : '+${widget.points}');
    // A combo reads as a brighter tint, never as a bigger badge.
    final fill = combo
        ? Color.lerp(widget.color, Colors.white, 0.15)!
        : widget.color;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: fill.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.white.withValues(alpha: combo ? 0.45 : 0.25),
          width: 1,
        ),
      ),
      child: Text(
        text,
        maxLines: 1,
        softWrap: false,
        // Arabic and Persian drew "+20 x2" as "x2 20+".
        textDirection: TextDirection.ltr,
        textScaler: TextScaler.noScaling,
        style: TextStyle(
          color: Colors.white,
          fontSize: widget.big ? 15 : 11,
          fontWeight: FontWeight.bold,
          height: 1.1,
          shadows: const [
            Shadow(color: Color(0x66000000), offset: Offset(0.5, 0.5)),
          ],
        ),
      ),
    );
  }
}
