import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/game/flame/multiplayer_flame_game.dart';
import 'package:snake_classic/game/multiplayer/local_snake_predictor.dart';
import 'package:snake_classic/models/match_snapshot.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/utils/direction.dart';

/// The board's side of prediction: what the local snake looks like on the
/// frames after a swipe and after a snapshot, driven through the game's own
/// update clock.
void main() {
  const me = 'me';
  const frame = 1 / 60;

  MatchSnapshot snap(
    int tick,
    List<Position> body, {
    Direction dir = Direction.right,
  }) => MatchSnapshot(
    tick: tick,
    tickMs: 300,
    elapsedGameMs: tick * 300,
    food: const Position(15, 15),
    players: [
      MatchPlayerState(
        playerIndex: 0,
        userId: me,
        username: me,
        alive: true,
        connected: true,
        direction: dir,
        score: 0,
        deathReason: null,
        body: body,
      ),
      const MatchPlayerState(
        playerIndex: 1,
        userId: 'rival',
        username: 'rival',
        alive: true,
        connected: true,
        direction: Direction.left,
        score: 0,
        deathReason: null,
        body: [Position(15, 2), Position(16, 2), Position(17, 2)],
      ),
    ],
  );

  const start = [Position(5, 5), Position(4, 5), Position(3, 5)];

  ({LocalSnakePredictor predictor, MultiplayerFlameGame game}) setUpMatch() {
    final predictor = LocalSnakePredictor();
    final first = snap(10, start);
    predictor.onSnapshot(
      first,
      userId: me,
      boardSize: 20,
      receivedAt: Duration.zero,
    );
    final game = MultiplayerFlameGame(
      snapshot: first,
      currentUserId: me,
      boardSize: 20,
      theme: GameTheme.values.first,
      prediction: predictor.prediction,
    );
    return (predictor: predictor, game: game);
  }

  void run(MultiplayerFlameGame game, double seconds) {
    for (var t = 0.0; t < seconds; t += frame) {
      game.update(frame);
    }
  }

  test(
    'the local snake glides from the snapshot toward the predicted step',
    () {
      final (:predictor, :game) = setUpMatch();
      run(game, .15);

      final head = game.localCells!.first;
      expect(head.dy, closeTo(5.5, 1e-9));
      expect(head.dx, greaterThan(5.5));
      expect(head.dx, lessThan(6.5));
      expect(game.localFacing, Direction.right);
      expect(predictor.prediction!.to.first, const Position(6, 5));
    },
  );

  test('a swipe in time for the next tick turns the very next glide', () {
    final (:predictor, :game) = setUpMatch();
    run(game, .05);

    predictor.recordInput(
      Direction.up,
      sentAt: const Duration(milliseconds: 50),
    );
    game.syncState(
      snapshot: game.snapshot,
      theme: game.theme,
      prediction: predictor.prediction,
    );

    // It never heads right first: the glide into tick 11 goes up.
    for (var t = 0.0; t < .3; t += frame) {
      game.update(frame);
      expect(game.localCells!.first.dx, closeTo(5.5, 1e-6));
    }
    expect(game.localCells!.first.dy, lessThan(5.5));
    expect(game.localFacing, Direction.up);
  });

  test('a swipe too late for the next tick lets the glide in progress finish', () {
    final (:predictor, :game) = setUpMatch();
    run(game, .2);
    final before = game.localCells!.first;
    expect(before.dx, greaterThan(5.5), reason: 'gliding into (6, 5)');

    predictor.recordInput(
      Direction.up,
      sentAt: const Duration(milliseconds: 200),
    );
    game.syncState(
      snapshot: game.snapshot,
      theme: game.theme,
      prediction: predictor.prediction,
    );
    game.update(frame);

    // The server moves it to (6, 5) on tick 11 whatever this frame shows,
    // so the body keeps going there and the eyes with it.
    expect(game.localFacing, Direction.right);
    expect(game.localCells!.first.dy, closeTo(5.5, 1e-9));
    expect(game.localCells!.first.dx, greaterThan(before.dx));
  });

  // The Dec 2026 report: in Versus the snake "goes one square too far and
  // comes back" on a turn. A glide that started before its cell was settled
  // got re-aimed mid-way, so the head backed out of the cell it was
  // entering. For a swipe at any moment of a tick, on a bot match (no round
  // trip) and online, with the server applying it exactly when predicted,
  // the head must never move left or down.
  for (final local in [true, false]) {
    for (var sentMs = 0; sentMs < 300; sentMs += 10) {
      test(
        'no overshoot: ${local ? 'bot match' : 'online'}, swipe at '
        '${sentMs}ms into the tick',
        () {
          final predictor = LocalSnakePredictor()..localClock = local;
          final arrival = local ? 0.0 : .09; // one-way delay online
          final first = snap(10, start);
          predictor.onSnapshot(
            first,
            userId: me,
            boardSize: 20,
            receivedAt: Duration(microseconds: (arrival * 1e6).round()),
          );
          final game = MultiplayerFlameGame(
            snapshot: first,
            currentUserId: me,
            boardSize: 20,
            theme: GameTheme.values.first,
            prediction: predictor.prediction,
          );

          var time = arrival;
          var turnTick = -1;
          var nextTick = 11;
          var body = start;
          var lastX = double.negativeInfinity;
          var lastY = double.infinity;
          final swipeAt = arrival + sentMs / 1000;
          var swiped = false;

          while (time < arrival + 2.0) {
            if (!swiped && time >= swipeAt) {
              swiped = true;
              final sentAt = Duration(microseconds: (time * 1e6).round());
              turnTick = predictor.etaFor(sentAt);
              predictor.recordInput(Direction.up, sentAt: sentAt);
              game.syncState(
                snapshot: game.snapshot,
                theme: game.theme,
                prediction: predictor.prediction,
              );
            }
            // The server's tick N lands at arrival + (N − 10) · 300 ms.
            final due = arrival + (nextTick - 10) * .3;
            if (time >= due) {
              final dir = swiped && nextTick >= turnTick
                  ? Direction.up
                  : Direction.right;
              final head = body.first.move(dir);
              body = [head, ...body.sublist(0, body.length - 1)];
              final s = snap(nextTick, body, dir: dir);
              predictor.onSnapshot(
                s,
                userId: me,
                boardSize: 20,
                receivedAt: Duration(microseconds: (time * 1e6).round()),
              );
              game.syncState(
                snapshot: s,
                theme: game.theme,
                prediction: predictor.prediction,
              );
              nextTick++;
            }
            game.update(frame);
            time += frame;
            final head = game.localCells!.first;
            expect(head.dx, greaterThanOrEqualTo(lastX - 1e-6));
            expect(head.dy, lessThanOrEqualTo(lastY + 1e-6));
            lastX = head.dx;
            lastY = head.dy;
          }
          expect(predictor.mispredictions, 0);
          expect(lastY, lessThan(4.5), reason: 'it did turn up');
        },
      );
    }
  }

  test(
    'a correct prediction hands over to the next snapshot without a jump',
    () {
      final (:predictor, :game) = setUpMatch();
      run(game, .35);
      final before = game.localCells!.first;

      final next = snap(11, const [
        Position(6, 5),
        Position(5, 5),
        Position(4, 5),
      ]);
      predictor.onSnapshot(
        next,
        userId: me,
        boardSize: 20,
        receivedAt: const Duration(milliseconds: 300),
      );
      game.syncState(
        snapshot: next,
        theme: game.theme,
        prediction: predictor.prediction,
      );
      game.update(frame);

      expect((game.localCells!.first - before).distance, lessThan(.1));
    },
  );

  test('a misprediction is eased out, not snapped', () {
    final (:predictor, :game) = setUpMatch();
    predictor.recordInput(
      Direction.up,
      sentAt: const Duration(milliseconds: 50),
    );
    game.syncState(
      snapshot: game.snapshot,
      theme: game.theme,
      prediction: predictor.prediction,
    );
    run(game, .35);
    final before = game.localCells!.first; // on (5, 4)'s centre

    // The input missed tick 11: the server went straight.
    final next = snap(11, const [
      Position(6, 5),
      Position(5, 5),
      Position(4, 5),
    ]);
    predictor.onSnapshot(
      next,
      userId: me,
      boardSize: 20,
      receivedAt: const Duration(milliseconds: 300),
    );
    game.syncState(
      snapshot: next,
      theme: game.theme,
      prediction: predictor.prediction,
    );
    game.update(frame);

    final firstFrame = game.localCells!.first;
    expect((firstFrame - before).distance, lessThan(.15));

    // Once the correction has settled the snake is on the server's path:
    // straight to (6, 5), then up column 6 with the input it still has
    // pending.
    run(game, .5);
    expect(predictor.mispredictions, 1);
    expect(game.localCells!.first.dx, closeTo(6.5, 1e-6));
    expect(game.localCells!.first.dy, lessThan(5.5));
  });

  // The Dec 2026 report: "we miss the head of the snake" when a Versus
  // match ends. The server moves a crashing head into the wall (off the
  // board) and drops the tail before it checks the move.
  for (final mine in [true, false]) {
    test(
      '${mine ? 'your' : "the rival's"} snake crashing into the wall keeps '
      'its head on the board and never jumps',
      () {
        List<Position> bodyAt(int headX) =>
            [Position(headX, 5), Position(headX - 1, 5), Position(headX - 2, 5)];
        MatchSnapshot at(int tick, int headX, {bool alive = true}) {
          final s = snap(tick, bodyAt(headX));
          final players = [
            for (final p in s.players)
              (p.userId == me) == mine
                  ? MatchPlayerState(
                      playerIndex: p.playerIndex,
                      userId: p.userId,
                      username: p.username,
                      alive: alive,
                      connected: true,
                      direction: Direction.right,
                      score: 0,
                      deathReason: alive ? null : 'wall',
                      body: bodyAt(headX),
                    )
                  : MatchPlayerState(
                      playerIndex: p.playerIndex,
                      userId: p.userId,
                      username: p.username,
                      alive: true,
                      connected: true,
                      direction: Direction.left,
                      score: 0,
                      deathReason: null,
                      // Parked out of the way, below the crash row.
                      body: const [Position(5, 15), Position(6, 15)],
                    ),
          ];
          return MatchSnapshot(
            tick: tick,
            tickMs: 300,
            elapsedGameMs: tick * 300,
            food: const Position(2, 2),
            players: players,
          );
        }

        final predictor = LocalSnakePredictor()..localClock = true;
        final first = at(10, 16);
        predictor.onSnapshot(
          first,
          userId: me,
          boardSize: 20,
          receivedAt: Duration.zero,
        );
        final game = MultiplayerFlameGame(
          snapshot: first,
          currentUserId: me,
          boardSize: 20,
          theme: GameTheme.values.first,
          prediction: predictor.prediction,
        );
        // Heads 17, 18, 19, then 20: off the board, dead.
        final plan = [at(11, 17), at(12, 18), at(13, 19), at(14, 20, alive: false)];
        var time = 0.0;
        var next = 0;
        double? lastHead;
        int? lastLength;
        while (time < 3) {
          if (next < plan.length && time >= (next + 1) * .3) {
            final s = plan[next++];
            predictor.onSnapshot(
              s,
              userId: me,
              boardSize: 20,
              receivedAt: Duration(microseconds: (time * 1e6).round()),
            );
            game.syncState(
              snapshot: s,
              theme: game.theme,
              prediction: predictor.prediction,
            );
          }
          game.update(frame);
          time += frame;
          final pose = game.poses[mine ? 0 : 1];
          if (pose == null) continue;
          final head = pose.cells.first.dx;
          expect(head, lessThanOrEqualTo(19.5 + 1e-6), reason: 'on the board');
          if (lastHead != null) {
            expect(head, greaterThanOrEqualTo(lastHead - 1e-6));
            expect(head - lastHead, lessThan(.2), reason: 'no jump');
          }
          if (lastLength != null) expect(pose.cells.length, lastLength);
          lastHead = head;
          lastLength = pose.cells.length;
        }
        // At rest against the wall, whole, and shown dead.
        final pose = game.poses[mine ? 0 : 1]!;
        expect(pose.cells.first.dx, closeTo(19.5, 1e-6));
        expect(pose.cells.length, 3);
        expect(pose.alive, isFalse);
      },
    );
  }

  test('without a prediction the painter draws the snapshot', () {
    final (:predictor, :game) = setUpMatch();
    game.syncState(snapshot: game.snapshot, theme: game.theme);
    game.update(frame);
    expect(game.localCells, isNull);
    expect(game.localFacing, isNull);
    expect(predictor.prediction, isNotNull);
  });
}
