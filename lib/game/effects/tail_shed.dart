import 'package:snake_classic/models/position.dart';

/// The tail pieces a diet berry took off, kept on screen for about a second
/// so the player SEES the snake get shorter: they turn blue, follow the tail
/// and shrink away one by one, the last one first.
///
/// Draw-only. The simulation removes the segments at once (collisions and
/// score never wait for this); this only remembers where those segments
/// would be if they were still attached.
class TailShed {
  /// When each piece starts to shrink, counted from the end of the tail.
  static const double stagger = .32;

  /// How long one piece takes to shrink away.
  static const double shrinkSeconds = .42;

  /// Time to turn blue before the first piece starts shrinking.
  static const double tintSeconds = .25;

  List<Position> _now = const [];
  List<Position> _from = const [];
  double _start = 0;

  bool get isEmpty => _now.isEmpty;
  int get length => _now.length;

  void clear() {
    _now = const [];
    _from = const [];
  }

  /// One tick: the body went from [previous] to [current] and the bite took
  /// [shed] segments off the end. [now] is the effect clock in seconds.
  void onTick(
    List<Position> previous,
    List<Position> current, {
    int shed = 0,
    required double now,
  }) {
    _dropFinished(now);
    if (shed <= 0 && _now.isEmpty) return;
    if (previous.isEmpty || current.isEmpty) return clear();
    // The snake as if nothing had been cut: the old body plus the pieces
    // still hanging on, moved one cell along its own path.
    final before = [...previous, ..._now];
    final after = [current.first, ...before];
    final count = _now.length + (shed > 0 ? shed : 0);
    final first = current.length;
    if (first + count > after.length) return clear();
    _now = after.sublist(first, first + count);
    _from = [
      for (var i = first; i < first + count; i++)
        i < before.length ? before[i] : after[i],
    ];
    if (shed > 0) _start = now;
  }

  /// Size of piece [k] (0 = next to the tail) at [now]: 1 whole, 0 gone.
  double scaleOf(int k, double now) {
    final order = _now.length - 1 - k;
    final t =
        (now - _start - tintSeconds - order * stagger) / shrinkSeconds;
    if (t <= 0) return 1;
    if (t >= 1) return 0;
    return 1 - t * t * (3 - 2 * t);
  }

  /// How blue the pieces are, 0..1.
  double tint(double now) => ((now - _start) / tintSeconds).clamp(0.0, 1.0);

  /// Centre of piece [k] in cells, [progress] of the way through the tick.
  (double, double) centerOf(int k, double progress) {
    final a = _from[k], b = _now[k];
    // A jump (the snake wrapped round the board): no slide across it.
    final jump = (a.x - b.x).abs() > 1 || (a.y - b.y).abs() > 1;
    final p = jump ? 1.0 : progress.clamp(0.0, 1.0);
    return (a.x + (b.x - a.x) * p + .5, a.y + (b.y - a.y) * p + .5);
  }

  void _dropFinished(double now) {
    if (_now.isEmpty) return;
    if (now - _start >=
        tintSeconds + (_now.length - 1) * stagger + shrinkSeconds) {
      clear();
    }
  }
}
