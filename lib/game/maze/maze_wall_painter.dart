import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/lb_tokens.dart';
import 'package:snake_classic/game/maze/maze_levels.dart';
import 'package:snake_classic/models/position.dart';

/// Draws a maze's walls: solid stone, joined where squares touch, rounded
/// where they end. A greyed mix of the theme's board and ink, so on every
/// theme it reads as neither snake nor food. Used by the board and by the
/// small maps on the maze screen.
class MazeWallPainter {
  MazeLevel? _maze;
  Size? _size;
  Path _fill = Path();
  Path _top = Path();

  final Paint _paint = Paint();

  void paint(Canvas canvas, Size size, LBPalette palette, MazeLevel maze) {
    if (!identical(maze, _maze) || size != _size) _build(maze, size);
    final stone = Color.lerp(palette.board, palette.ink, .36)!;
    _paint.color = stone;
    canvas.drawPath(_fill, _paint);
    _paint.color = Color.lerp(stone, palette.ink, .30)!;
    canvas.drawPath(_top, _paint);
  }

  void _build(MazeLevel maze, Size size) {
    _maze = maze;
    _size = size;
    _fill = Path();
    _top = Path();
    final w = size.width / maze.size, h = size.height / maze.size;
    final round = Radius.circular(w * .28);
    bool wall(int x, int y) => maze.walls.contains(Position(x, y));
    for (final c in maze.walls) {
      final up = wall(c.x, c.y - 1), down = wall(c.x, c.y + 1);
      final left = wall(c.x - 1, c.y), right = wall(c.x + 1, c.y);
      Radius corner(bool a, bool b) => a || b ? Radius.zero : round;
      // Squares that touch overlap a hair, so no seam shows between them.
      const seam = .5;
      final rect = Rect.fromLTRB(
        c.x * w,
        c.y * h,
        (c.x + 1) * w + (right ? seam : 0),
        (c.y + 1) * h + (down ? seam : 0),
      );
      _fill.addRRect(
        RRect.fromRectAndCorners(
          rect,
          topLeft: corner(up, left),
          topRight: corner(up, right),
          bottomLeft: corner(down, left),
          bottomRight: corner(down, right),
        ),
      );
      if (!up) {
        _top.addRRect(
          RRect.fromRectAndCorners(
            Rect.fromLTWH(rect.left, rect.top, rect.width, h * .16),
            topLeft: corner(up, left),
            topRight: corner(up, right),
          ),
        );
      }
    }
  }
}
