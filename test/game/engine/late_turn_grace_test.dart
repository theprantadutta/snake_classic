import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/game/engine/late_turn_grace.dart';
import 'package:snake_classic/game/engine/snake_simulation.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/utils/direction.dart';

import 'sim_test_utils.dart';

/// Solo late-turn grace: a fatal move is held once so a late turn can save
/// the run. The decision is [LateTurnGrace]; the hold works because a
/// crashing step leaves the board untouched, and a turn queued during the
/// hold is what the next step plays.
void main() {
  group('LateTurnGrace', () {
    test('the first fatal move is held, the next one is not', () {
      final grace = LateTurnGrace();
      expect(grace.onFatalMove(), isTrue);
      expect(grace.held, isTrue);
      expect(grace.onFatalMove(), isFalse, reason: 'never held twice in a row');
      expect(grace.held, isFalse);
    });

    test('a move in between makes the next fatal move holdable again', () {
      final grace = LateTurnGrace()..onFatalMove();
      grace.onMoved();
      expect(grace.held, isFalse);
      expect(grace.onFatalMove(), isTrue);
    });

    test('reset clears a hold', () {
      final grace = LateTurnGrace()..onFatalMove();
      grace.reset();
      expect(grace.held, isFalse);
      expect(grace.onFatalMove(), isTrue);
    });

    test('hold is about a tick, bounded', () {
      expect(LateTurnGrace.holdMs(150), 150);
      expect(LateTurnGrace.holdMs(50), 80);
      expect(LateTurnGrace.holdMs(400), 160);
    });
  });

  group('the hold on the real simulation', () {
    test('a crashing step leaves the board as it was', () {
      // Head on the last column, heading into the right wall.
      final snake = makeSnake(head: const Position(19, 5));
      final state = makeState(snake: snake);
      final before = List.of(snake.body);

      final result = SnakeSimulation().step(state);

      expect(result.crashed, isTrue);
      expect(state.snake.body, before, reason: 'held: nothing moved');
    });

    test('a turn during the hold is what the next step plays', () {
      final snake = makeSnake(head: const Position(19, 5));
      final state = makeState(snake: snake);
      final sim = SnakeSimulation();
      final grace = LateTurnGrace();

      expect(sim.step(state).crashed, isTrue);
      expect(grace.onFatalMove(), isTrue, reason: 'held instead of crashing');

      // The late turn arrives during the hold.
      expect(state.snake.changeDirection(Direction.down), isTrue);
      final saved = sim.step(state);

      expect(saved.crashed, isFalse);
      expect(saved.nextState!.snake.head, const Position(19, 6));
    });

    test('no turn during the hold: the next step crashes for real', () {
      final snake = makeSnake(head: const Position(19, 5));
      final state = makeState(snake: snake);
      final sim = SnakeSimulation();
      final grace = LateTurnGrace();

      expect(sim.step(state).crashed, isTrue);
      expect(grace.onFatalMove(), isTrue);
      expect(sim.step(state).crashed, isTrue);
      expect(grace.onFatalMove(), isFalse, reason: 'the hold is spent');
    });
  });

  group('a press during the hold replaces the held move', () {
    test('a queued fatal turn is replaced, not queued behind', () {
      // Heading right on the top row, a turn UP already queued: that turn
      // is the fatal move. A DOWN press during the hold must play next.
      final snake = makeSnake(head: const Position(10, 0));
      final state = makeState(snake: snake);
      final sim = SnakeSimulation();
      expect(snake.changeDirection(Direction.up), isTrue);
      expect(sim.step(state).crashed, isTrue, reason: 'held');

      expect(snake.replaceHeldMove(Direction.down), isTrue);
      final saved = sim.step(state);
      expect(saved.crashed, isFalse);
      expect(saved.nextState!.snake.head, const Position(10, 1));
    });

    test('without it, the same press would queue behind the fatal turn', () {
      final snake = makeSnake(head: const Position(10, 0));
      expect(snake.changeDirection(Direction.up), isTrue);
      expect(snake.changeDirection(Direction.down), isFalse,
          reason: 'down reverses the queued up: the old path refuses it');
    });

    test('a reversal of the way it last moved is refused and changes nothing', () {
      final snake = makeSnake(head: const Position(10, 0));
      expect(snake.changeDirection(Direction.up), isTrue);
      expect(snake.replaceHeldMove(Direction.left), isFalse);
      expect(snake.currentDirection, Direction.up);
      expect(snake.bufferedTurns, 1);
    });

    test('a second buffered turn is dropped with the fatal one', () {
      final snake = makeSnake(head: const Position(10, 0));
      snake
        ..changeDirection(Direction.up)
        ..changeDirection(Direction.left);
      expect(snake.bufferedTurns, 2);
      expect(snake.replaceHeldMove(Direction.down), isTrue);
      expect(snake.currentDirection, Direction.down);
      expect(snake.plannedDirection, Direction.down);
      expect(snake.bufferedTurns, 1);
    });
  });
}
