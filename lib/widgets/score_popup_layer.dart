import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/models/food.dart';
import 'package:snake_classic/widgets/score_popup.dart';

/// Score badges, drawn ON the board.
///
/// It sits in a Stack directly over FlameGameBoard (same size), so a badge is
/// placed from the eaten cell and the board's own size: no measuring the
/// board's position on screen. The old layer did that once, in screen
/// coordinates, and drew in a different coordinate space, so badges landed
/// in the wrong place (often over the controls) and stayed wrong after any
/// layout change. Clipped to the board and pointer-transparent, so it can
/// neither leave the board nor eat a swipe.
///
/// One badge at a time: a new bite replaces the previous badge instead of
/// stacking a tower of them.
class ScorePopupLayer extends StatefulWidget {
  const ScorePopupLayer({super.key});

  @override
  State<ScorePopupLayer> createState() => ScorePopupLayerState();
}

class _PopupData {
  const _PopupData({
    required this.id,
    required this.points,
    required this.multiplier,
    required this.label,
    required this.big,
    required this.cellX,
    required this.cellY,
    required this.boardWidth,
    required this.boardHeight,
    required this.color,
  });

  final int id;
  final int points;
  final double multiplier;
  final String? label;
  final bool big;
  final int cellX;
  final int cellY;
  final int boardWidth;
  final int boardHeight;
  final Color color;
}

class ScorePopupLayerState extends State<ScorePopupLayer> {
  _PopupData? _current;
  int _nextId = 0;

  /// Whether a badge is on screen (for tests).
  @visibleForTesting
  bool get hasPopup => _current != null;

  void addPopup({
    required Food food,
    required int points,
    required int boardWidth,
    required int boardHeight,
    double comboMultiplier = 1.0,
    bool doubled = false,
    String? label,
  }) {
    if (!mounted || boardWidth <= 0 || boardHeight <= 0) return;

    final color = doubled && label == null
        ? const Color(0xFFD99A1E)
        : switch (food.type) {
      FoodType.normal => const Color(0xFFD84343),
      FoodType.bonus => const Color(0xFFD99A1E),
      FoodType.special => const Color(0xFF8E4FD1),
      FoodType.goldenApple => const Color(0xFFD99A1E),
      FoodType.dietBerry => const Color(0xFF5B4FD1),
    };

    setState(() {
      _current = _PopupData(
        id: _nextId++,
        points: points,
        multiplier: comboMultiplier * (doubled ? 2 : 1),
        label: label,
        big: food.type == FoodType.goldenApple,
        cellX: food.position.x,
        cellY: food.position.y,
        boardWidth: boardWidth,
        boardHeight: boardHeight,
        color: color,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final popup = _current;
    if (popup == null) return const SizedBox.shrink();

    return IgnorePointer(
      child: ClipRect(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final size = constraints.biggest;
            if (!size.isFinite || size.isEmpty) return const SizedBox.shrink();
            final placement = ScorePopupPlacement.forCell(
              cellX: popup.cellX,
              cellY: popup.cellY,
              boardWidth: popup.boardWidth,
              boardHeight: popup.boardHeight,
              boardSize: size,
              // Words are wider than "+20 x2".
              edgeMargin: popup.label == null
                  ? ScorePopupPlacement.edgeMargin
                  : 12 + popup.label!.length * 3.6,
            );
            return Stack(
              clipBehavior: Clip.hardEdge,
              children: [
                ScorePopup(
                  key: ValueKey(popup.id),
                  points: popup.points,
                  multiplier: popup.multiplier,
                  label: popup.label,
                  big: popup.big,
                  placement: placement,
                  color: popup.color,
                  onComplete: () {
                    if (mounted && _current?.id == popup.id) {
                      setState(() => _current = null);
                    }
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
