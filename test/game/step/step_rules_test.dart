import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/game/step/step_rules.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/models/snake.dart';
import 'package:snake_classic/utils/direction.dart';

void main() {
  Snake snake(List<Position> body) =>
      Snake.fromPositions(body, Direction.right);

  test('a step never goes back into the neck, a wall or the body', () {
    final start = StepRules.startSnake();
    expect(StepRules.canStep(start, Direction.left), isFalse);
    expect(StepRules.canStep(start, Direction.right), isTrue);
    expect(StepRules.canStep(start, Direction.up), isTrue);

    final atWall = snake(const [Position(9, 0), Position(8, 0)]);
    expect(StepRules.canStep(atWall, Direction.right), isFalse);
    expect(StepRules.canStep(atWall, Direction.up), isFalse);
    expect(StepRules.canStep(atWall, Direction.left), isFalse);
    expect(StepRules.canStep(atWall, Direction.down), isTrue);
  });

  test('the tail cell is free, because the tail moves on', () {
    final ring = snake(const [
      Position(4, 4),
      Position(5, 4),
      Position(5, 5),
      Position(4, 5),
    ]);
    expect(StepRules.canStep(ring, Direction.down), isTrue);
    final longer = snake(const [
      Position(4, 4),
      Position(5, 4),
      Position(5, 5),
      Position(4, 5),
      Position(3, 5),
    ]);
    expect(StepRules.canStep(longer, Direction.down), isFalse);
  });

  test('the moves given are the shortest way plus some to spare', () {
    final start = StepRules.startSnake(); // head on (4, 5), heading right
    expect(StepRules.shortestPath(start, const Position(7, 5)), 3);
    // Behind the snake: around its own body, never through the neck.
    expect(
      StepRules.shortestPath(start, const Position(1, 5)),
      greaterThan(3),
    );
    expect(
      StepRules.movesFor(start, const Position(7, 5), eaten: 0),
      3 + StepRules.startSpare,
    );
    expect(StepRules.spareFor(1000), StepRules.minSpare);
  });
}
