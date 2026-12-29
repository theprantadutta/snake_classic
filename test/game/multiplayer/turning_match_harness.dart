import 'dart:math' as math;
import 'dart:ui' show Offset;

import 'package:snake_classic/game/flame/multiplayer_flame_game.dart';
import 'package:snake_classic/game/multiplayer/local_match/local_match_room.dart';
import 'package:snake_classic/game/multiplayer/local_snake_predictor.dart';
import 'package:snake_classic/models/input_result.dart';
import 'package:snake_classic/models/match_snapshot.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/presentation/bloc/multiplayer/multiplayer_steering.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/utils/direction.dart';

/// Two HUMANS turning all the time over a real-shaped link, unlike
/// `jitter_harness.dart`, whose snakes only ever run straight. The server is
/// the Dart port of its own rules ([LocalMatchRoom]) plus its input queue;
/// player one's phone is the real predictor and board at 60 fps.
class Link {
  const Link(
    this.name, {
    required this.rttMs,
    this.jitterMs = 0,
    this.spikeEvery = 0,
    this.spikeMs = 0,
  });

  final String name;
  final double rttMs;

  /// Extra one-way delay, 0..jitterMs, on every message each way.
  final double jitterMs;

  /// Every this-many ticks one snapshot is held back by [spikeMs].
  final int spikeEvery;
  final double spikeMs;
}

const links = [
  Link('perfect 80ms', rttMs: 80),
  Link('wifi 120ms', rttMs: 120, jitterMs: 30),
  Link('dhaka 240ms', rttMs: 240, jitterMs: 40),
  Link('far 320ms', rttMs: 320, jitterMs: 60),
  Link('rough 240ms', rttMs: 240, jitterMs: 110, spikeEvery: 23, spikeMs: 450),
];

/// A second of silence, then everything at once: one lost packet on a long
/// route. Seen in real matches between two phones on 2026-12-29.
const stalled = Link(
  'stalls 240ms',
  rttMs: 240,
  jitterMs: 60,
  spikeEvery: 29,
  spikeMs: 1100,
);

/// What one snake looked like over a match.
class Look {
  int frames = 0;

  /// Frames where the head moved back against the way it had been going.
  int backwards = 0;

  /// Frames with the head off the grid lanes: a snake on a grid always has
  /// one coordinate on a cell centre.
  int offLane = 0;
  double worstOffLane = 0;

  /// Frames with two neighbouring segments pulled apart (the "giraffe").
  int stretched = 0;
  double worstStretch = 0;

  /// Frames where the head moved over twice its nominal speed, or not at
  /// all, while alive.
  int jumps = 0;
  double worstJump = 0;
  int frozen = 0;
  double longestFreezeMs = 0;

  double _freeze = 0;
  Offset? _last;
  Offset? _way;

  void add(List<Offset> cells, double nominal) {
    if (cells.isEmpty) return;
    frames++;
    final head = cells.first;

    double off(double v) => ((v - .5) - (v - .5).roundToDouble()).abs();
    final lane = math.min(off(head.dx), off(head.dy));
    if (lane > .04) offLane++;
    worstOffLane = math.max(worstOffLane, lane);

    for (var i = 1; i < cells.length; i++) {
      final gap = (cells[i] - cells[i - 1]).distance;
      worstStretch = math.max(worstStretch, gap);
      if (gap > 1.08) {
        stretched++;
        break;
      }
    }

    final last = _last;
    _last = head;
    if (last == null) return;
    final step = head - last;
    final d = step.distance;
    worstJump = math.max(worstJump, d / nominal);
    if (d > 2 * nominal) jumps++;
    if (d < .15 * nominal) {
      frozen++;
      _freeze += 1000 / 60;
      longestFreezeMs = math.max(longestFreezeMs, _freeze);
      return;
    }
    _freeze = 0;
    final unit = step / d;
    final way = _way;
    if (way != null && unit.dx * way.dx + unit.dy * way.dy < -.5) backwards++;
    _way = unit;
  }

  void merge(Look o) {
    frames += o.frames;
    backwards += o.backwards;
    offLane += o.offLane;
    worstOffLane = math.max(worstOffLane, o.worstOffLane);
    stretched += o.stretched;
    worstStretch = math.max(worstStretch, o.worstStretch);
    jumps += o.jumps;
    worstJump = math.max(worstJump, o.worstJump);
    frozen += o.frozen;
    longestFreezeMs = math.max(longestFreezeMs, o.longestFreezeMs);
  }

  double per(int n) => frames == 0 ? 0 : n * 3600 / frames; // per minute

  @override
  String toString() =>
      'back ${per(backwards).toStringAsFixed(1)}/min  '
      'offLane ${per(offLane).toStringAsFixed(1)}/min (${worstOffLane.toStringAsFixed(2)})  '
      'stretch ${per(stretched).toStringAsFixed(1)}/min (${worstStretch.toStringAsFixed(2)})  '
      'jump ${per(jumps).toStringAsFixed(1)}/min (${worstJump.toStringAsFixed(1)}x)  '
      'frozen ${per(frozen).toStringAsFixed(1)}/min (max ${longestFreezeMs.round()}ms)';
}

class MatchReport {
  final mine = Look();
  final rival = Look();
  int checked = 0;
  int wrong = 0;
  int turns = 0;

  void merge(MatchReport o) {
    mine.merge(o.mine);
    rival.merge(o.rival);
    checked += o.checked;
    wrong += o.wrong;
    turns += o.turns;
  }

  String get text =>
      '  wrong guesses $wrong/$checked, turns $turns\n'
      '  mine : $mine\n'
      '  rival: $rival';
}

/// One player as the server queues their turns.
class ServerSeat {
  ServerSeat(this.id);
  final String id;
  final queue = <String>[];

  /// Scheduled turns, the server's MatchRoom.QueueTurn: (seq, tick, turn).
  final turns = <(int, int, String)>[];
  int turnSeq = 0;

  void drainTurns(LocalPlayer p, int tick) {
    while (turns.isNotEmpty && turns.first.$2 <= tick) {
      final (seq, _, d) = turns.removeAt(0);
      turnSeq = seq;
      if (LocalMatchRoom.isReversal(LocalMatchRoom.heading(p), d) ||
          d == p.direction) {
        continue;
      }
      p.direction = d;
      return;
    }
  }

  void enqueue(String d) {
    if (queue.length >= 2) queue.removeAt(0);
    queue.add(d);
  }

  void drain(LocalPlayer p) {
    while (queue.isNotEmpty) {
      final input = queue.removeAt(0);
      if (!LocalMatchRoom.isReversal(LocalMatchRoom.heading(p), input) &&
          input != p.direction) {
        p.direction = input;
        return;
      }
      if (input == p.direction) return;
    }
  }
}

MatchSnapshot snapshotOf(LocalMatchRoom room, [Map<String, ServerSeat>? seats]) => MatchSnapshot(
  tick: room.tick,
  tickMs: room.tickMs,
  elapsedGameMs: room.elapsedGameMs,
  food: Position(room.food.$1, room.food.$2),
  players: [
    for (final p in room.players)
      MatchPlayerState(
        playerIndex: p.playerIndex,
        userId: p.userId,
        username: p.username,
        alive: p.alive,
        connected: true,
        direction: Direction.values.byName(p.direction),
        score: p.score,
        deathReason: p.deathReason,
        turnSeq: seats?[p.userId]?.turnSeq,
        held: p.held,
        body: [for (final c in p.body) Position(c.$1, c.$2)],
      ),
  ],
);

/// A turn a restless human would make: roughly every [every] cells, always
/// one that leaves room ahead.
Direction? _restlessTurn(
  MatchSnapshot s,
  String id,
  Direction heading,
  math.Random rng,
) {
  final me = s.playerByUserId(id);
  if (me == null || !me.alive) return null;
  final blocked = {for (final p in s.players) ...p.body};
  int room(Direction d) {
    var c = me.body.first.move(heading);
    for (var i = 0; i < 6; i++) {
      c = c.move(d);
      if (!c.isWithinBounds(25, 25) || blocked.contains(c)) return i;
    }
    return 6;
  }

  final sides = [
    for (final d in Direction.values)
      if (d != heading && d != heading.opposite) d,
  ]..shuffle(rng);
  sides.sort((a, b) => room(b).compareTo(room(a)));
  return room(sides.first) >= 2 ? sides.first : null;
}

/// Plays one match of up to [seconds] and scores what player one sees.
///
/// [scheduled]: the server takes turns by tick number (SendTurn). False is
/// a server that does not know it yet.
MatchReport playTurningMatch(
  Link link, {
  required int seed,
  double seconds = 45,
  bool scheduled = true,
}) {
  final rng = math.Random(seed);
  final room = LocalMatchRoom(
    seed: seed,
    boardSize: 25,
    botProfile: LocalBotProfile.fromJson(const {}),
    seats: const [
      LocalSeat(userId: 'me', username: 'me', isBot: false),
      LocalSeat(userId: 'rival', username: 'rival', isBot: false),
    ],
  );
  final seats = {'me': ServerSeat('me'), 'rival': ServerSeat('rival')};
  final report = MatchReport();

  double oneWay() => (link.rttMs / 2 + rng.nextDouble() * link.jitterMs) / 1000;

  final down = <(double, MatchSnapshot)>[];
  final up = <(double, String, PendingInput)>[];
  final acks = <(double, double)>[];
  var lastDown = 0.0;
  var lastUp = 0.0;

  void broadcast(double now, {bool spike = false}) {
    var at = now + oneWay() + (spike ? link.spikeMs / 1000 : 0);
    at = math.max(at, lastDown); // ordered transport
    lastDown = at;
    down.add((at, snapshotOf(room, scheduled ? seats : null)));
  }

  final predictor = LocalSnakePredictor();
  // The countdown measures the link before the first move.
  for (var i = 0; i < 6; i++) {
    predictor.recordRoundTrip(
      Duration(microseconds: ((oneWay() + oneWay()) * 1e6).round()),
    );
  }
  MultiplayerFlameGame? game;
  var t = 0.0;
  Duration clock() => Duration(microseconds: (t * 1e6).round());

  broadcast(0);
  var nextTick = .3;
  var nextTurn = 1.0;
  var nextRivalTurn = 1.1;
  var pendingSecond = false;

  void sync(MatchSnapshot s) {
    final g = game;
    if (g == null) {
      game = MultiplayerFlameGame(
        snapshot: s,
        currentUserId: 'me',
        boardSize: 25,
        theme: GameTheme.values.first,
        prediction: predictor.prediction,
      );
      predictor.drawnTick = () => game!.localRenderTick;
    } else {
      g.syncState(snapshot: s, theme: g.theme, prediction: predictor.prediction);
    }
  }

  while (t < seconds && !room.finished) {
    t += 1 / 60;
    while (up.isNotEmpty && up.first.$1 <= t) {
      final (_, id, input) = up.removeAt(0);
      if (scheduled) {
        seats[id]!.turns.add((input.seq, input.etaTick, input.direction.name));
      } else {
        seats[id]!.enqueue(input.direction.name);
      }
    }
    if (t >= nextTick) {
      for (final p in room.players) {
        if (!p.alive) continue;
        seats[p.userId]!
          ..drain(p)
          ..drainTurns(p, room.tick + 1);
      }
      room.advanceTick();
      nextTick += room.tickMs / 1000;
      broadcast(
        t,
        spike: link.spikeEvery > 0 && room.tick % link.spikeEvery == 0,
      );
    }
    while (acks.isNotEmpty && acks.first.$1 <= t) {
      final (at, sent) = acks.removeAt(0);
      predictor.recordRoundTrip(
        Duration(microseconds: ((at - sent) * 1e6).round()),
      );
    }
    while (down.isNotEmpty && down.first.$1 <= t) {
      final s = down.removeAt(0).$2;
      final fit = predictor.onSnapshot(
        s,
        userId: 'me',
        boardSize: 25,
        receivedAt: clock(),
      );
      if (fit != SnapshotFit.stale) sync(s);
    }

    final g = game;
    if (g == null) continue;
    final shown = g.snapshot.playerByUserId('me')!;
    if (t >= nextTurn && shown.alive) {
      final heading = predictor.lastPendingDirection ?? shown.direction;
      final want = _restlessTurn(g.snapshot, 'me', heading, rng);
      if (want != null &&
          MultiplayerSteering.resolve(
            canSteerNow: true,
            requested: want,
            intent: predictor.lastPendingDirection,
            committed: shown.direction,
            moved: MultiplayerSteering.movedDirection(shown.body),
          ).isAccepted) {
        final input = predictor.recordInput(want, sentAt: clock())!;
        lastUp = math.max(lastUp, t + oneWay());
        up.add((lastUp, 'me', input));
        acks.add((lastUp + oneWay(), t));
        report.turns++;
        sync(g.snapshot);
        // Every fourth turn is a quick corner: two turns a beat apart.
        pendingSecond = !pendingSecond && rng.nextInt(4) == 0;
        nextTurn = t + (pendingSecond ? .12 : .45 + rng.nextDouble() * .8);
      } else {
        nextTurn = t + .1;
      }
    }
    if (t >= nextRivalTurn) {
      final r = room.playerById('rival')!;
      final want = _restlessTurn(
        snapshotOf(room),
        'rival',
        Direction.values.byName(r.direction),
        rng,
      );
      if (want != null) seats['rival']!.enqueue(want.name);
      nextRivalTurn = t + .5 + rng.nextDouble();
    }

    g.update(1 / 60);
    if (t < 1.5) continue; // kickoff
    final nominal = 1000 / 60 / g.snapshot.tickMs;
    final mine = g.localCells;
    if (mine != null && shown.alive) {
      report.mine.add(List.of(mine), nominal);
    }
    final theirs = g.remotePoses[1];
    if (theirs != null && theirs.alive) report.rival.add(theirs.cells, nominal);
  }
  report.checked = predictor.predictionsChecked;
  report.wrong = predictor.mispredictions;
  return report;
}

MatchReport playMany(Link link, {int matches = 12, bool scheduled = true}) {
  final all = MatchReport();
  for (var seed = 1; seed <= matches; seed++) {
    all.merge(playTurningMatch(link, seed: seed, scheduled: scheduled));
  }
  return all;
}
