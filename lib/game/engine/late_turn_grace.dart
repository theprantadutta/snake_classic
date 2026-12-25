/// Late-turn grace for solo games: a move that would crash is held once
/// instead, for about one tick, so a turn that lands a beat late still saves
/// the snake.
///
/// Why: the board draws the head gliding into its cell over the whole tick,
/// so the player SEES it reach the last cell before a wall just as the next,
/// fatal tick fires. A turn timed to what they see was always late, and
/// corners felt touchy (owner and a friend, Dec 2026). Versus has the same
/// rule on the server (MatchRoom.LateTurnGrace) and in LocalMatchRoom.
///
/// Never twice in a row, so a doomed snake is only delayed, never stalled.
/// The cubit owns the timing; this owns the decision.
class LateTurnGrace {
  bool _held = false;

  /// True while the snake is being held at a fatal move.
  bool get held => _held;

  /// The tick's move would crash. True: hold this time (the caller skips
  /// the crash and re-arms the tick after [holdMs]). False: the hold was
  /// already spent, crash now.
  bool onFatalMove() {
    if (_held) {
      _held = false;
      return false;
    }
    _held = true;
    return true;
  }

  /// The tick moved the snake: the next fatal move may be held again.
  void onMoved() => _held = false;

  /// A fresh start (new run, resume, revive).
  void reset() => _held = false;

  /// How long a fatal move is held: about the tick the glide hides, bounded
  /// so a slow game doesn't visibly stall and a fast one still leaves time
  /// to react.
  static int holdMs(int tickMs) => tickMs.clamp(80, 160);

  /// The hold for a move into a WALL in a player's first games:
  /// [beginnerMs] when it is longer than the normal hold. 82% of crashes in
  /// a player's first three games are walls (Dec 2026).
  static int wallHoldMs(int tickMs, int beginnerMs) =>
      beginnerMs > holdMs(tickMs) ? beginnerMs : holdMs(tickMs);
}
