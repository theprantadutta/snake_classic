import 'dart:ui' show Offset, Size;

import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/utils/direction.dart';

/// Which way a tap on the board steers a stick player's snake, or null when
/// the tap asks for nothing.
///
/// New players tap the board where they want to go (Dec 2026: the stick lost
/// 5.5% of its touches there). The tap is read like a d-pad centred on the
/// snake's head: the longer axis wins. A tap mostly ahead asks for what the
/// snake already does. One mostly behind can't be a reversal, so it turns to
/// the side the tap is on. Within half a cell of the head's own line there
/// is no side to pick.
Direction? tapSteer({
  required Offset tap,
  required Size board,
  required int columns,
  required int rows,
  required Position head,
  required Direction heading,
}) {
  if (board.isEmpty || columns <= 0 || rows <= 0) return null;
  // In cells, from the middle of the head.
  final dx = tap.dx / board.width * columns - (head.x + .5);
  final dy = tap.dy / board.height * rows - (head.y + .5);

  final horizontal = heading == Direction.left || heading == Direction.right;
  final along = switch (heading) {
    Direction.right => dx,
    Direction.left => -dx,
    Direction.down => dy,
    Direction.up => -dy,
  };
  final side = horizontal ? dy : dx;
  if (side.abs() <= .5) return null;
  if (along > 0 && along >= side.abs()) return null;
  if (horizontal) return side > 0 ? Direction.down : Direction.up;
  return side > 0 ? Direction.right : Direction.left;
}

/// Step mode: a tap on the board is one move toward it, whichever way is
/// further. Null on the head itself.
Direction? tapStep({
  required Offset tap,
  required Size board,
  required int columns,
  required int rows,
  required Position head,
}) {
  if (board.isEmpty || columns <= 0 || rows <= 0) return null;
  final dx = tap.dx / board.width * columns - (head.x + .5);
  final dy = tap.dy / board.height * rows - (head.y + .5);
  if (dx.abs() <= .5 && dy.abs() <= .5) return null;
  if (dx.abs() >= dy.abs()) return dx > 0 ? Direction.right : Direction.left;
  return dy > 0 ? Direction.down : Direction.up;
}
