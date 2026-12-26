import 'dart:convert';

import 'package:snake_classic/models/position.dart';

/// One finished race run, kept as the rival for the next one: where the head
/// was after every tick, when (play time, pauses excluded), and how long and
/// how many points the snake was at that moment.
class RaceTrace {
  RaceTrace._({
    required this.seed,
    required this.boardWidth,
    required this.boardHeight,
    required this.startLength,
    required this.cells,
    required this.times,
    required this.lengths,
    required this.scores,
  });

  final int seed;
  final int boardWidth;
  final int boardHeight;
  final int startLength;

  /// Tail-to-head start body, then the head after each tick. The body at any
  /// step is the last `lengths[step]` of these, because a snake only ever
  /// lies where its head has been.
  final List<Position> cells;

  /// Per step (0 = the start): play time in ms, length, score.
  final List<int> times;
  final List<int> lengths;
  final List<int> scores;

  int get finalScore => scores.last;
  int get durationMs => times.last;

  /// Index in [cells] of the head at [step].
  int headIndex(int step) => startLength - 1 + step;

  /// The last step that had happened at [ms].
  int stepAt(int ms) {
    var lo = 0;
    var hi = times.length - 1;
    while (lo < hi) {
      final mid = (lo + hi + 1) >> 1;
      if (times[mid] <= ms) {
        lo = mid;
      } else {
        hi = mid - 1;
      }
    }
    return lo;
  }

  int scoreAt(int ms) => scores[stepAt(ms)];

  /// Compact JSON (~10 KB for a five-minute run).
  String encode() {
    final events = <int>[];
    for (var i = 1; i < times.length; i++) {
      if (lengths[i] != lengths[i - 1] || scores[i] != scores[i - 1]) {
        events.addAll([i, lengths[i], scores[i]]);
      }
    }
    return jsonEncode({
      'v': 1,
      'seed': seed,
      'w': boardWidth,
      'h': boardHeight,
      'n': startLength,
      // One number per cell.
      'c': [for (final c in cells) c.y * boardWidth + c.x],
      't': [for (var i = 1; i < times.length; i++) times[i] - times[i - 1]],
      'e': events,
    });
  }

  /// Null for anything unreadable: a broken rival means no rival, never a
  /// broken game.
  static RaceTrace? tryDecode(String? raw) {
    if (raw == null) return null;
    try {
      final j = jsonDecode(raw) as Map<String, dynamic>;
      if (j['v'] != 1) return null;
      final w = j['w'] as int;
      final n = j['n'] as int;
      final cells = [
        for (final c in (j['c'] as List).cast<int>()) Position(c % w, c ~/ w),
      ];
      final deltas = (j['t'] as List).cast<int>();
      final events = (j['e'] as List).cast<int>();
      if (deltas.isEmpty || cells.length != n + deltas.length) return null;
      final times = [0];
      final lengths = [n];
      final scores = [0];
      var e = 0;
      for (var i = 1; i <= deltas.length; i++) {
        times.add(times.last + deltas[i - 1]);
        if (e + 2 < events.length && events[e] == i) {
          lengths.add(events[e + 1]);
          scores.add(events[e + 2]);
          e += 3;
        } else {
          lengths.add(lengths.last);
          scores.add(scores.last);
        }
      }
      return RaceTrace._(
        seed: j['seed'] as int,
        boardWidth: w,
        boardHeight: j['h'] as int,
        startLength: n,
        cells: cells,
        times: times,
        lengths: lengths,
        scores: scores,
      );
    } catch (_) {
      return null;
    }
  }
}

/// Writes down a race run while it is played.
class RaceRecorder {
  RaceRecorder({
    required this.seed,
    required this.boardWidth,
    required this.boardHeight,
    required List<Position> startBody,
  })  : _startLength = startBody.length,
        _cells = startBody.reversed.toList(),
        _lengths = [startBody.length];

  final int seed;
  final int boardWidth;
  final int boardHeight;
  final int _startLength;
  final List<Position> _cells;
  final List<int> _times = [0];
  final List<int> _lengths;
  final List<int> _scores = [0];

  void add({
    required int ms,
    required Position head,
    required int length,
    required int score,
  }) {
    _cells.add(head);
    _times.add(ms < _times.last ? _times.last : ms);
    _lengths.add(length);
    _scores.add(score);
  }

  /// The run so far, or null before the first tick.
  RaceTrace? finish() => _times.length < 2
      ? null
      : RaceTrace._(
          seed: seed,
          boardWidth: boardWidth,
          boardHeight: boardHeight,
          startLength: _startLength,
          cells: List.unmodifiable(_cells),
          times: List.unmodifiable(_times),
          lengths: List.unmodifiable(_lengths),
          scores: List.unmodifiable(_scores),
        );
}
