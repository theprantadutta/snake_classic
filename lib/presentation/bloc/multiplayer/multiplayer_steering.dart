import 'package:snake_classic/models/input_result.dart';
import 'package:snake_classic/models/match_snapshot.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/presentation/bloc/multiplayer/multiplayer_state.dart';
import 'package:snake_classic/utils/direction.dart';

/// Whether a multiplayer player may steer, and what becomes of one input.
///
/// This is the rule on its own, away from the streams and services: it is the
/// same answer the cubit gives `changeDirection` and the answer the D-pad
/// needs in order to decide whether to look usable at all. Those two used to
/// disagree — the cubit refused input from a dead or reconnecting player
/// while the control still lit up under their thumb and the screen played a
/// success cue — which is exactly the kind of divergence a shared predicate
/// prevents.
///
/// Everything here is a pure function of state the caller already holds, so
/// each branch can be tested without a hub connection.
class MultiplayerSteering {
  const MultiplayerSteering._();

  /// Can this player steer right now?
  ///
  /// Requires a live match, a snapshot to steer within, no error condition, a
  /// known local player, and that player still alive. A reconnecting client
  /// fails on the snapshot or the error; a dead one on [MatchPlayerState.alive].
  static bool canSteer({
    required MultiplayerStatus status,
    required MatchSnapshot? snapshot,
    required MultiplayerError? errorCode,
    required String? currentUserId,
  }) {
    if (status != MultiplayerStatus.playing) return false;
    if (snapshot == null) return false;
    if (errorCode != null) return false;
    if (currentUserId == null) return false;

    final me = snapshot.playerByUserId(currentUserId);
    return me != null && me.alive;
  }

  /// What happens to [requested].
  ///
  /// [intent] is the newest direction sent and not yet seen applied (the
  /// predictor's last pending input); [committed] is what the server last had
  /// this snake doing. Repeats and reversals are refused on their merits — the
  /// player did something and the game said no — while an input from someone
  /// who could not steer at all is [InputResult.ignored], because there is
  /// nothing to tell them about an input the match was never in a position to
  /// receive.
  ///
  /// [moved] is the direction the snake last moved in, read from its body
  /// ([movedDirection]); null falls back to [committed].
  ///
  /// Both checks measure against the heading the snake will have once every
  /// pending input has applied, because that is exactly what the server will
  /// validate this input against when it drains its queue. The result is that
  /// every input sent is a real turn relative to the one before it, which is
  /// what lets the client infer from snapshots alone which inputs the server
  /// has applied (see LocalSnakePredictor).
  static InputResult resolve({
    required bool canSteerNow,
    required Direction requested,
    required Direction? intent,
    required Direction committed,
    Direction? moved,
  }) {
    if (!canSteerNow) return InputResult.ignored;

    final heading = intent ?? committed;

    // A repeat of where the snake is already going. Not merely a wasted hub
    // message: the server stops draining its queue at a repeat, so one sent
    // ahead of a real turn would hold that turn back a whole tick.
    if (requested == heading) return InputResult.rejected;

    // The server drops reversals anyway. With nothing in flight it judges
    // them against the way the snake last MOVED ([moved], from its body):
    // while the late-turn grace holds the snake, [committed] is the fatal
    // move it never made, and the turn that saves it may be its opposite.
    final reference = intent ?? moved ?? committed;
    if (requested == reference.opposite) return InputResult.rejected;

    return InputResult.accepted;
  }

  /// The direction a snake last moved in, from its first two body cells;
  /// null when that can't be told (a one-cell body). The server's
  /// MatchRoom.Heading.
  static Direction? movedDirection(List<Position> body) {
    if (body.length < 2) return null;
    final h = body[0];
    final n = body[1];
    if (h.x > n.x) return Direction.right;
    if (h.x < n.x) return Direction.left;
    if (h.y > n.y) return Direction.down;
    if (h.y < n.y) return Direction.up;
    return null;
  }
}
