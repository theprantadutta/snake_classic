import 'package:snake_classic/game/session/pause_shift.dart';
import 'package:snake_classic/models/game_state.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/models/snake.dart';
import 'package:snake_classic/utils/direction.dart';

/// Where "TRY THAT AGAIN" starts, and how far the crash was from there.
class PracticeClip {
  const PracticeClip({required this.start, required this.untilCrashMs});

  /// The board as it was then.
  final GameState start;

  /// Play time from [start] to the crash.
  final int untilCrashMs;

  /// The board ready to be played now, as plain practice: no Rewind, one
  /// life, and none of the turns the player had already asked for.
  GameState fresh(DateTime now) {
    final since = start.lastMoveTime;
    final shifted = since == null
        ? start
        : shiftAfterPause(start, now.difference(since));
    final body = List<Position>.of(start.snake.body);
    return shifted.copyWith(
      snake: Snake.fromPositions(body, headingOf(body)),
      status: GameStatus.playing,
      rewindReady: false,
      initialLives: 1,
      livesRemaining: 1,
      lastMoveTime: now,
    );
  }

  /// The way the snake was moving, read from its first two cells.
  static Direction headingOf(List<Position> body) {
    if (body.length < 2) return Direction.right;
    final dx = body[0].x - body[1].x;
    final dy = body[0].y - body[1].y;
    // More than one cell apart: it went through the edge (Zen).
    if (dx != 0) {
      final right = dx.abs() > 1 ? dx < 0 : dx > 0;
      return right ? Direction.right : Direction.left;
    }
    return (dy.abs() > 1 ? dy < 0 : dy > 0) ? Direction.down : Direction.up;
  }
}

/// Keeps the last seconds of a run in memory, so its end can be tried again.
/// Never saved: it is gone with the next run.
class PracticeRecorder {
  /// How far back a try starts.
  static const int lengthMs = 5000;

  /// Less than this before the crash is too short to do anything about.
  static const int leastMs = 1500;

  final List<({GameState state, int ms})> _moves = [];
  int _totalMs = 0;

  void clear() {
    _moves.clear();
    _totalMs = 0;
  }

  /// One move: [before] became [after], [ms] after the move before it.
  /// A snake that isn't where the last move left it was put there (a revive,
  /// a Rewind, a new life), and nothing before that can lead here.
  void add(GameState before, GameState after, int ms) {
    if (_moves.isNotEmpty &&
        _moves.last.state.snake.head != before.snake.head) {
      clear();
    }
    _moves.add((state: after.copyWith(lastMoveTime: DateTime.now()), ms: ms));
    _totalMs += ms;
    while (_moves.length > 1 && _totalMs - _moves.first.ms >= lengthMs) {
      _totalMs -= _moves.removeAt(0).ms;
    }
  }

  /// Null when there is too little to go back to.
  PracticeClip? get clip {
    if (_moves.isEmpty) return null;
    final untilCrash = _totalMs - _moves.first.ms;
    if (untilCrash < leastMs) return null;
    return PracticeClip(start: _moves.first.state, untilCrashMs: untilCrash);
  }
}
