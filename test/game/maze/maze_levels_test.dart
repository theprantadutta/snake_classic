import 'dart:collection';

import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/game/engine/snake_simulation.dart';
import 'package:snake_classic/game/maze/maze_levels.dart';
import 'package:snake_classic/models/food.dart';
import 'package:snake_classic/models/game_state.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/models/snake.dart';
import 'package:snake_classic/utils/direction.dart';

const _ways = [Direction.up, Direction.down, Direction.left, Direction.right];

GameState mazeBoard(MazeLevel maze) => GameState.initial().copyWith(
  status: GameStatus.playing,
  maze: maze,
  boardWidth: maze.size,
  boardHeight: maze.size,
  snake: Snake.fromPositions(maze.startBody, Direction.right),
  startingSpeedMs: maze.speedMs,
  rampScale: MazeLevels.rampScale,
  initialLives: MazeLevels.lives,
  livesRemaining: MazeLevels.lives,
);

void main() {
  bool free(MazeLevel m, Position p) =>
      p.x >= 0 &&
      p.y >= 0 &&
      p.x < m.size &&
      p.y < m.size &&
      !m.walls.contains(p);

  Set<Position> reach(MazeLevel m, Position from, [Set<Position>? shut]) {
    final seen = {from};
    final queue = Queue.of([from]);
    while (queue.isNotEmpty) {
      final at = queue.removeFirst();
      for (final d in _ways) {
        final to = at.move(d);
        if (free(m, to) && !(shut?.contains(to) ?? false) && seen.add(to)) {
          queue.add(to);
        }
      }
    }
    return seen;
  }

  group('every maze', () {
    for (final m in MazeLevels.all) {
      test('${m.number} is fair', () {
        expect(m.number, MazeLevels.all.indexOf(m) + 1);
        expect(m.rows, hasLength(15));
        expect(m.rows.every((r) => r.length == 15), isTrue);
        expect(m.startBody.every((p) => free(m, p)), isTrue);
        for (var i = 1; i <= 5; i++) {
          expect(
            free(m, Position(m.start.x + i, m.start.y)),
            isTrue,
            reason: 'a clear run at the start',
          );
        }
        final open = [
          for (var y = 0; y < m.size; y++)
            for (var x = 0; x < m.size; x++)
              if (free(m, Position(x, y))) Position(x, y),
        ];
        expect(reach(m, m.start), hasLength(open.length), reason: 'one area');
        for (final p in open) {
          expect(
            _ways.where((d) => free(m, p.move(d))).length,
            greaterThanOrEqualTo(2),
            reason: 'dead end at $p',
          );
          final other = open.first == p ? open.last : open.first;
          expect(
            reach(m, other, {p}),
            hasLength(open.length - 1),
            reason: 'the only way through is $p',
          );
        }
      });

      test('${m.number} can be cleared, and food never sits in a wall', () {
        final sim = SnakeSimulation()..blockedCells = m.walls;
        var cleared = 0;
        for (var go = 0; go < 10; go++) {
          var gs = mazeBoard(m);
          gs = gs.copyWith(
            food: sim
                .generateInitialFoods(m.size, m.size, gs.snake, gs.gameMode)
                .primary,
          );
          for (var i = 0; i < 6000 && !gs.mazeCleared; i++) {
            final food = gs.food!.position;
            expect(m.walls, isNot(contains(food)));
            final d = _steer(m, gs, food, free);
            if (d != gs.snake.currentDirection) gs.snake.changeDirection(d);
            final step = sim.step(gs);
            if (step.crashed) break;
            gs = step.nextState!;
            expect(gs.level, 1);
            expect(gs.gameSpeed, m.speedMs, reason: 'the pace never changes');
          }
          if (gs.mazeCleared) {
            cleared++;
            expect(gs.mazeEaten, m.target);
            expect(gs.mazeStars, 3);
            expect(gs.levelProgress, 1);
          }
        }
        // A trap that kills a careful player most of the time is not a maze:
        // 19 once had corridors two squares high and shut at one end.
        expect(cleared, greaterThanOrEqualTo(4));
      });
    }
  });

  test('a wall ends the move like the edge does', () {
    final m = MazeLevels.all.first;
    final wall = m.walls.first;
    final gs = mazeBoard(m).copyWith(
      snake: Snake.fromPositions([
        for (var i = 1; i <= 3; i++) Position(wall.x - i, wall.y),
      ], Direction.right),
      food: Food(position: const Position(0, 0), type: FoodType.normal),
    );
    final step = (SnakeSimulation()..blockedCells = m.walls).step(gs);
    expect(step.crashEvent!.reason, CrashReason.wallCollision);
  });

  test('clearing one opens the next, and the gaps come first', () {
    expect(MazeLevels.count, 20);
    expect(MazeLevels.isOpen(1, {}), isTrue);
    expect(MazeLevels.isOpen(2, {}), isFalse);
    expect(MazeLevels.isOpen(2, {'1': 1}), isTrue);
    expect(MazeLevels.next({}), 1);
    expect(MazeLevels.next({'1': 1}), 2);
    final all = {for (var n = 1; n <= 20; n++) '$n': 3};
    expect(MazeLevels.next(all), isNull);
    expect(MazeLevels.next({...all, '4': 2}), 4);
    expect(MazeLevels.total(all), 60);
    expect(MazeLevels.byNumber(0), isNull);
    expect(MazeLevels.byNumber(21), isNull);
  });
}

/// A plain player: the shortest way to the food, else the roomiest square.
Direction _steer(
  MazeLevel m,
  GameState gs,
  Position food,
  bool Function(MazeLevel, Position) free,
) {
  final body = gs.snake.body.toSet()..remove(gs.snake.body.last);
  bool ok(Position p) => free(m, p) && !body.contains(p);
  int room(Position from) {
    final seen = {from};
    final queue = Queue.of([from]);
    while (queue.isNotEmpty) {
      final at = queue.removeFirst();
      for (final d in _ways) {
        final to = at.move(d);
        if (ok(to) && seen.add(to)) queue.add(to);
      }
    }
    return seen.length;
  }

  final head = gs.snake.head;
  final first = <Position, Direction>{};
  final queue = Queue<Position>();
  for (final d in _ways) {
    final to = head.move(d);
    if (ok(to) && !first.containsKey(to)) {
      first[to] = d;
      queue.add(to);
    }
  }
  while (queue.isNotEmpty) {
    final at = queue.removeFirst();
    if (at == food) {
      final d = first[at]!;
      if (room(head.move(d)) > gs.snake.length) return d;
      break;
    }
    for (final d in _ways) {
      final to = at.move(d);
      if (ok(to) && !first.containsKey(to)) {
        first[to] = first[at]!;
        queue.add(to);
      }
    }
  }
  var best = gs.snake.currentDirection;
  var most = -1;
  for (final d in _ways) {
    final to = head.move(d);
    if (!ok(to)) continue;
    final r = room(to);
    if (r > most) {
      most = r;
      best = d;
    }
  }
  return best;
}
