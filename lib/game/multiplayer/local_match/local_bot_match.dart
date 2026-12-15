import 'dart:async';
import 'dart:collection';

import 'package:flutter/foundation.dart' show visibleForTesting;

import 'package:snake_classic/game/multiplayer/local_match/local_match_room.dart';
import 'package:snake_classic/models/match_snapshot.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/utils/direction.dart';

/// Plays one Versus match against the house bot on the phone, on the
/// server's schedule, and records what the server needs to replay it.
///
/// Everything downstream (cubit, predictor, board) sees the same
/// [MatchSnapshot] stream a server match produces; only the clock moved.
/// Design: docs/VERSUS_BOT_MATCHES_2026-12.md.
///
/// Timing mirrors MatchEngine: the first tick falls InitialTickMs after the
/// start, each next one TickMs after the previous was DUE. When ticks fall
/// due while the app is away (backgrounded, a stalled frame), they all run on
/// return with no input, which is what a server match does to a player who
/// vanished: the snake keeps going straight.
class LocalBotMatch {
  LocalBotMatch({
    required this.room,
    required this.humanUserId,
    required this.onSnapshot,
    required this.onEnded,
    @visibleForTesting this.clockMs,
  });

  /// Milliseconds since the match started; tests drive it, the app uses a
  /// Stopwatch.
  final int Function()? clockMs;
  int get _nowMs => clockMs?.call() ?? _clock.elapsedMilliseconds;

  final LocalMatchRoom room;
  final String humanUserId;
  final void Function(MatchSnapshot snapshot) onSnapshot;
  final void Function(LocalBotMatch match) onEnded;

  /// Same depth as the server's per-player input buffer.
  static const int _inputBufferDepth = 2;

  final Queue<String> _inputs = Queue<String>();
  final List<List<Object>> _moves = [];
  final Stopwatch _clock = Stopwatch();
  Timer? _timer;
  int _nextDueMs = LocalMatchRoom.initialTickMs;
  bool _stopped = false;

  bool get isRunning => _clock.isRunning && !room.finished && !_stopped;
  bool get isFinished => room.finished;

  /// Wall time since [start]; the server checks a match was not played
  /// faster than its own clock.
  Duration get elapsed => _clock.elapsed;

  void start() {
    if (_clock.isRunning || _stopped) return;
    _clock.start();
    onSnapshot(snapshot());
    _schedule();
  }

  /// Stop without finishing (left the match, service torn down).
  void stop() {
    _stopped = true;
    _timer?.cancel();
    _timer = null;
    _clock.stop();
  }

  /// The player's turn, buffered like the server's QueueInput: the newest
  /// wins when the buffer is full. Reversals are filtered at tick time
  /// against the committed direction, as on the server.
  bool queueInput(Direction direction) {
    final me = room.playerById(humanUserId);
    if (me == null || !me.alive || room.finished || _stopped) return false;
    if (_inputs.length >= _inputBufferDepth) _inputs.removeFirst();
    _inputs.addLast(direction.name);
    return true;
  }

  /// The human leaves: their snake dies at once and the match ends.
  void forfeit() {
    if (room.finished || _stopped) return;
    room.forfeit(humanUserId);
    _finish();
  }

  void _schedule() {
    if (_stopped || room.finished) return;
    final wait = _nextDueMs - _nowMs;
    _timer = Timer(Duration(milliseconds: wait < 0 ? 0 : wait), _onTimer);
  }

  void _onTimer() {
    _timer = null;
    if (_stopped || room.finished) return;
    var ran = false;
    while (!room.finished && _nowMs >= _nextDueMs) {
      _commitInput();
      room.advanceTick();
      _nextDueMs += room.tickMs;
      ran = true;
    }
    if (ran) onSnapshot(snapshot());
    if (room.finished) {
      _finish();
    } else {
      _schedule();
    }
  }

  /// One tick now, ignoring the clock (tests).
  @visibleForTesting
  void stepForTest() {
    if (room.finished) return;
    _commitInput();
    room.advanceTick();
  }

  /// The server's input drain, recording a committed turn for the replay.
  void _commitInput() {
    final me = room.playerById(humanUserId);
    if (me == null || !me.alive) {
      _inputs.clear();
      return;
    }
    final before = me.direction;
    while (_inputs.isNotEmpty) {
      final input = _inputs.removeFirst();
      if (!LocalMatchRoom.isReversal(LocalMatchRoom.heading(me), input) &&
          input != me.direction) {
        me.direction = input;
        break;
      }
      if (input == me.direction) break;
    }
    if (me.direction != before) {
      _moves.add([room.tick + 1, me.direction[0]]);
    }
  }

  void _finish() {
    _timer?.cancel();
    _timer = null;
    _clock.stop();
    onEnded(this);
  }

  /// The SubmitLocalMatch payload (snake_case). Its version is the
  /// protocol the match was played with: 2 with the late-turn grace, 1
  /// without (what an older server started).
  Map<String, Object?> submission() => {
        'version': room.lateTurnGrace ? 2 : 1,
        'moves': _moves,
        'claimed': {
          'ticks': room.tick,
          'winner_user_id': room.winnerUserId,
          'scores': [for (final p in room.players) p.score],
        },
      };

  MatchSnapshot snapshot() => MatchSnapshot(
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
              body: [for (final c in p.body) Position(c.$1, c.$2)],
            ),
        ],
      );
}
