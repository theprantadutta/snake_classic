import 'dart:collection';
import 'dart:math' as math;

import 'package:snake_classic/models/game_state.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/models/snake.dart';
import 'package:snake_classic/utils/direction.dart';

/// Step mode: the snake moves one cell per swipe and never on its own, with
/// a limited number of moves for each apple.
class StepRules {
  StepRules._();

  static const int boardSize = 10;

  /// How long one step glides, in ms.
  static const int glideMs = 130;

  /// Moves on top of the shortest way to the apple. Fewer as the run goes
  /// on, never under [minSpare].
  static const int startSpare = 8;
  static const int minSpare = 3;

  static int spareFor(int eaten) =>
      math.max(minSpare, startSpare - eaten ~/ 4);

  static Snake startSnake() => Snake.fromPositions(const [
        Position(4, 5),
        Position(3, 5),
        Position(2, 5),
      ], Direction.right);

  /// Whether [snake] can take one step toward [direction]: not back into
  /// its neck, not off the board, not onto its body. The tail moves away on
  /// the same step, so its cell is free.
  static bool canStep(
    Snake snake,
    Direction direction, {
    int width = boardSize,
    int height = boardSize,
  }) {
    final next = snake.head.move(direction);
    if (!next.isWithinBounds(width, height)) return false;
    final body = snake.body;
    for (var i = 1; i < body.length - 1; i++) {
      if (body[i] == next) return false;
    }
    // A two-cell snake has its neck for a tail.
    return body.length < 2 || body[1] != next;
  }

  static bool anyStep(Snake snake, {int width = boardSize, int height = boardSize}) =>
      Direction.values.any((d) => canStep(snake, d, width: width, height: height));

  /// The moves given for [food] with [eaten] apples behind the player.
  static int movesFor(
    Snake snake,
    Position food, {
    required int eaten,
    int width = boardSize,
    int height = boardSize,
  }) {
    final path = shortestPath(snake, food, width: width, height: height) ??
        // Walled off by the body right now: it opens as the tail moves on.
        (snake.head.x - food.x).abs() +
            (snake.head.y - food.y).abs() +
            snake.length;
    return path + spareFor(eaten);
  }

  /// Steps from the head to [target] around the body, which moves on as the
  /// snake does: cell i of the body is free after `length - i` steps. Null
  /// when there is no way.
  static int? shortestPath(
    Snake snake,
    Position target, {
    int width = boardSize,
    int height = boardSize,
  }) {
    final freeAfter = <Position, int>{};
    for (var i = 0; i < snake.body.length; i++) {
      freeAfter[snake.body[i]] = snake.body.length - i;
    }
    final seen = <Position>{snake.head};
    final queue = Queue<(Position, int)>()..add((snake.head, 0));
    while (queue.isNotEmpty) {
      final (cell, steps) = queue.removeFirst();
      if (cell == target) return steps;
      for (final d in Direction.values) {
        final next = cell.move(d);
        if (!next.isWithinBounds(width, height) || seen.contains(next)) {
          continue;
        }
        if ((freeAfter[next] ?? 0) > steps + 1) continue;
        seen.add(next);
        queue.add((next, steps + 1));
      }
    }
    return null;
  }

  /// Why the run is over, or null while it goes on.
  static StepEnd? endOf(GameState state) {
    final moves = state.movesLeft;
    if (moves == null) return null;
    if (moves <= 0) return StepEnd.outOfMoves;
    return anyStep(state.snake, width: state.boardWidth, height: state.boardHeight)
        ? null
        : StepEnd.boxedIn;
  }
}

enum StepEnd { outOfMoves, boxedIn }
