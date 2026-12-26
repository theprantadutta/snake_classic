import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/game/engine/snake_simulation.dart';
import 'package:snake_classic/game/race/race_food_order.dart';
import 'package:snake_classic/game/race/race_run.dart';
import 'package:snake_classic/game/race/race_trace.dart';
import 'package:snake_classic/models/food.dart';
import 'package:snake_classic/models/game_state.dart' as model;
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/utils/direction.dart';

/// Plays a real Classic run on a course, steering to the food and never into
/// a crash it can see, and records it the way GameCubit does.
({RaceTrace trace, List<List<Position>> bodies, List<Food> foods}) _play(
  int seed, {
  int ticks = 400,
  int steerSeed = 1,
}) {
  final sim = SnakeSimulation()..raceFood = RaceFoodOrder(seed);
  var gs = model.GameState.initial().copyWith(
    status: model.GameStatus.playing,
  );
  sim.reset(snakeBody: gs.snake.body, isPro: steerSeed.isOdd);
  final first = sim.generateInitialFoods(
      gs.boardWidth, gs.boardHeight, gs.snake, gs.gameMode);
  gs = gs.copyWith(food: first.primary, foods: const []);
  final foods = [first.primary];
  final recorder = RaceRecorder(
    seed: seed,
    boardWidth: gs.boardWidth,
    boardHeight: gs.boardHeight,
    startBody: gs.snake.body,
  );
  final bodies = [List.of(gs.snake.body)];
  final random = Random(steerSeed);
  var ms = 0;
  for (var i = 0; i < ticks; i++) {
    final head = gs.snake.head;
    final target = gs.food!.position;
    bool safe(Direction d) {
      final n = head.move(d);
      return n.isWithinBounds(gs.boardWidth, gs.boardHeight) &&
          !gs.snake.occupiesPosition(n);
    }

    final options = Direction.values.where(safe).toList()..shuffle(random);
    if (options.isEmpty) break;
    int far(Direction d) {
      final n = head.move(d);
      return (n.x - target.x).abs() + (n.y - target.y).abs();
    }

    options.sort((a, b) => far(a).compareTo(far(b)));
    if (options.first != gs.snake.currentDirection) {
      gs.snake.changeDirection(options.first);
    }
    final result = sim.step(gs);
    if (result.crashed) break;
    final next = result.nextState!;
    if (!identical(next.food, gs.food)) foods.add(next.food!);
    gs = next;
    ms += 200 + random.nextInt(60);
    recorder.add(
      ms: ms,
      head: gs.snake.head,
      length: gs.snake.length,
      score: gs.score,
    );
    bodies.add(List.of(gs.snake.body));
  }
  return (trace: recorder.finish()!, bodies: bodies, foods: foods);
}

void main() {
  test('two different runs of one course meet the same food in order', () {
    final a = _play(12345, steerSeed: 1);
    final b = _play(12345, steerSeed: 2);
    final n = min(a.foods.length, b.foods.length);
    expect(n, greaterThan(8));
    var samePlace = 0;
    for (var i = 0; i < n; i++) {
      expect(a.foods[i].type, b.foods[i].type);
      if (a.foods[i].position == b.foods[i].position) samePlace++;
    }
    // Only a snake lying on the cell can move one, and only that one.
    expect(samePlace, greaterThanOrEqualTo(n - 2));
  });

  test('another course has other food', () {
    final a = _play(1).foods.take(6).map((f) => f.position).toList();
    final b = _play(2).foods.take(6).map((f) => f.position).toList();
    expect(a, isNot(b));
  });

  test('food never lands on the snake and shows every kind', () {
    final order = RaceFoodOrder(99);
    final snake = model.GameState.initial().snake;
    final types = <FoodType, int>{};
    for (var i = 0; i < 2000; i++) {
      final f = order.next(20, 20, snake);
      expect(snake.occupiesPosition(f.position), isFalse);
      expect(f.position.isWithinBounds(20, 20), isTrue);
      types.update(f.type, (v) => v + 1, ifAbsent: () => 1);
    }
    expect(types[FoodType.special]! / 2000, closeTo(.08, .02));
    expect(types[FoodType.bonus]! / 2000, closeTo(.10, .02));
  });

  test('the rival is exactly the snake that was played, also once saved', () {
    final run = _play(777);
    for (final trace in [run.trace, RaceTrace.tryDecode(run.trace.encode())!]) {
      expect(trace.times.length, run.bodies.length);
      for (var step = 0; step < run.bodies.length; step++) {
        final head = trace.headIndex(step);
        final body = [
          for (var i = 0; i < trace.lengths[step]; i++) trace.cells[head - i],
        ];
        expect(body, run.bodies[step], reason: 'step $step');
      }
      expect(trace.finalScore, run.trace.finalScore);
      expect(trace.finalScore, greaterThan(0));
      expect(trace.durationMs, run.trace.durationMs);
    }
  });

  test('stepAt finds the last tick that had happened', () {
    final t = _play(5, ticks: 50).trace;
    expect(t.stepAt(0), 0);
    expect(t.stepAt(t.times[1] - 1), 0);
    expect(t.stepAt(t.times[1]), 1);
    expect(t.stepAt(t.times[20]), 20);
    expect(t.stepAt(t.durationMs + 100000), t.times.length - 1);
  });

  test('a broken save means no rival', () {
    expect(RaceTrace.tryDecode(null), isNull);
    expect(RaceTrace.tryDecode('{'), isNull);
    expect(RaceTrace.tryDecode('{"v":2}'), isNull);
  });

  test('the store keeps one best per board size', () async {
    SharedPreferences.setMockInitialValues({});
    await RaceStore.warmUp();
    expect(RaceStore.best(20, 20), isNull);
    final trace = _play(3).trace;
    await RaceStore.save(trace, course: 0, isBest: true);
    expect(
        RaceStore.best(trace.boardWidth, trace.boardHeight)!.finalScore,
        trace.finalScore);
    expect(RaceStore.best(99, 99), isNull);

    // The last run is kept apart from the best, and only on its own course.
    final w = trace.boardWidth;
    final h = trace.boardHeight;
    final worse = _play(3, ticks: 40).trace;
    await RaceStore.save(worse, course: 0, isBest: false);
    expect(RaceStore.best(w, h)!.finalScore, trace.finalScore);
    expect(RaceStore.last(w, h)!.finalScore, worse.finalScore);
    expect(RaceStore.best(w, h, course: 1), isNull);
    await RaceStore.setCourse(1);
    expect(RaceStore.best(w, h), isNull);
    await RaceStore.setCourse(0);

    await RaceStore.clear(w, h, 0);
    expect(RaceStore.best(w, h), isNull);
    expect(RaceStore.last(w, h), isNull);
  });

  test('moments: lead, outliving the old run and a new best, once each', () {
    final rival = _play(3).trace;
    RaceRun race({int? best}) => RaceRun(
          seed: 3,
          boardWidth: 20,
          boardHeight: 20,
          startBody: model.GameState.initial().snake.body,
          rival: rival,
          bestScore: best,
        );
    final late = rival.durationMs ~/ 2;
    final there = rival.scoreAt(late);

    final a = race();
    expect(a.moment(there - 10, atMs: late), isNull);
    expect(a.moment(there + 10, atMs: late), RaceMoment.tookLead);
    expect(a.moment(there - 10, atMs: late), isNull);
    expect(a.moment(there + 10, atMs: late + 1), isNull,
        reason: 'not again within ten seconds');
    expect(a.moment(rival.finalScore + 1, atMs: late + 2), RaceMoment.newBest);
    expect(a.moment(rival.finalScore + 9, atMs: late + 3), isNull);

    final b = race();
    final over = rival.durationMs + 1;
    expect(b.moment(0, atMs: over), RaceMoment.rivalDone);
    expect(b.moment(0, atMs: over + 1), isNull);

    // Racing the last run: beating it is a win but not yet a new best.
    final c = race(best: rival.finalScore + 100);
    expect(c.won(rival.finalScore + 1), isTrue);
    expect(c.beats(rival.finalScore + 1), isFalse);
    expect(c.margin(rival.finalScore - 5), -5);
  });

  test('the gap compares with the rival at the same moment', () {
    final rival = _play(3).trace;
    final race = RaceRun(
      seed: 3,
      boardWidth: 20,
      boardHeight: 20,
      startBody: model.GameState.initial().snake.body,
      rival: rival,
    );
    expect(race.gap(0), 0);
    expect(race.gap(30), 30);
    expect(race.beats(rival.finalScore), isFalse);
    expect(race.beats(rival.finalScore + 1), isTrue);
  });
}
