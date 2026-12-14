import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/lb_tokens.dart';
import 'package:snake_classic/utils/constants.dart';

/// The wall around the play area (Living Board, DESIGN_SPEC §5): a single
/// hairline in the palette's wall colour, gold in tournaments.
///
/// It sits on the grid (Dec 2026, owner): every cell is drawn inset by 6%
/// of a cell ([lbCellRect]), so neighbouring cells are 12% apart. The wall
/// is pushed out by that same 6%, which puts it exactly one cell-gap from
/// the outer cells on all four sides, and its corners are rounded like the
/// cells. Before, it sat on the board's edge, half a gap from the cells,
/// and read as a box drawn around the grid instead of the grid's edge.
class BoardFrame extends StatelessWidget {
  const BoardFrame({
    super.key,
    required this.theme,
    required this.child,
    this.tournament = false,
    this.columns,
  });

  final GameTheme theme;
  final Widget child;

  /// Tournament runs get a gold wall so ranked play is unmistakable.
  final bool tournament;

  /// Cells across the board, to find the cell gap. Null: the wall sits on
  /// the board's edge.
  final int? columns;

  /// Share of a cell that each cell is inset by (see [lbCellRect]).
  static const double cellInset = .06;

  /// [width] shrunk to the nearest whole number of device pixels per cell,
  /// so every cell, every gap between cells and the gap to the wall come
  /// out the same size on any screen (a fractional cell lets antialiasing
  /// make some gaps a pixel wider than others).
  static double snapWidth(BuildContext context, double width, int columns) {
    if (columns <= 0 || width <= 0) return width;
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final cellPx = (width * dpr / columns).floorToDouble();
    return cellPx <= 0 ? width : cellPx * columns / dpr;
  }

  /// How far outside the board the wall is drawn, for a board [width] wide
  /// with [columns] cells: callers leave this much room around it.
  static double outset(double width, int columns) =>
      columns <= 0 ? 0 : width / columns * cellInset;

  @override
  Widget build(BuildContext context) {
    final palette = LBPalette.of(theme);
    return CustomPaint(
      foregroundPainter: _WallPainter(
        color: tournament ? LB.goldStroke : palette.wall,
        columns: columns,
      ),
      child: ClipRect(child: child),
    );
  }
}

class _WallPainter extends CustomPainter {
  _WallPainter({required this.color, this.columns});

  final Color color;
  final int? columns;

  @override
  void paint(Canvas canvas, Size size) {
    final n = columns;
    final cell = n == null || n <= 0 ? 0.0 : size.width / n;
    final out = cell * BoardFrame.cellInset;
    // The stroke's inner edge sits [out] outside the board: one full cell
    // gap from the outer cells' drawn edge.
    final rect = (Offset.zero & size).inflate(out + .5);
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(cell * .28)),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(_WallPainter old) =>
      old.color != color || old.columns != columns;
}
