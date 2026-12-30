import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/game/engine/tap_steer.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/utils/direction.dart';

/// A 20x20 board drawn at 400x400: one cell is 20 px, the head's middle is
/// at (210, 210).
Direction? tapAt(double x, double y, Direction heading) => tapSteer(
      tap: Offset(x, y),
      board: const Size(400, 400),
      columns: 20,
      rows: 20,
      head: const Position(10, 10),
      heading: heading,
    );

void main() {
  test('a tap to the side turns that way, from every heading', () {
    expect(tapAt(210, 60, Direction.right), Direction.up);
    expect(tapAt(210, 360, Direction.right), Direction.down);
    expect(tapAt(210, 60, Direction.left), Direction.up);
    expect(tapAt(60, 210, Direction.up), Direction.left);
    expect(tapAt(360, 210, Direction.down), Direction.right);
  });

  test('a tap mostly ahead changes nothing', () {
    expect(tapAt(360, 250, Direction.right), isNull);
    expect(tapAt(60, 170, Direction.left), isNull);
    expect(tapAt(250, 60, Direction.up), isNull);
    expect(tapAt(170, 360, Direction.down), isNull);
  });

  test('a tap behind turns to its side, never a reversal', () {
    expect(tapAt(60, 170, Direction.right), Direction.up);
    expect(tapAt(60, 250, Direction.right), Direction.down);
    expect(tapAt(170, 360, Direction.up), Direction.left);
  });

  test('a tap in line with the snake has no side', () {
    expect(tapAt(60, 212, Direction.right), isNull);
    expect(tapAt(210, 210, Direction.up), isNull);
  });

  test('a board that is not square uses its own cells', () {
    // 10x20 board at 200x400, head in the middle of cell (5, 10).
    expect(
      tapSteer(
        tap: const Offset(190, 170),
        board: const Size(200, 400),
        columns: 10,
        rows: 20,
        head: const Position(5, 10),
        heading: Direction.up,
      ),
      Direction.right,
    );
  });

  test('step mode: one move toward the tap, whichever way is further', () {
    Direction? tap(double x, double y) => tapStep(
      tap: Offset(x, y),
      board: const Size(100, 100),
      columns: 10,
      rows: 10,
      head: Position(5, 5),
    );
    expect(tap(95, 60), Direction.right);
    expect(tap(5, 40), Direction.left);
    expect(tap(60, 5), Direction.up);
    expect(tap(45, 95), Direction.down);
    expect(tap(55, 55), isNull, reason: 'on the head itself');
  });
}
