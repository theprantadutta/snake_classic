import 'dart:math' as math;

import 'package:snake_classic/models/match_snapshot.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/utils/direction.dart';

/// One steering input that has been sent and not yet seen applied.
class PendingInput {
  const PendingInput(this.direction, this.etaTick, {this.seq = 0, int? asked})
    : askedTick = asked ?? etaTick;

  /// Its number, for a scheduled turn: the server says which it has used up.
  final int seq;

  /// The tick a scheduled turn was first sent for. [etaTick] moves on from
  /// it if the turn turns out to be late.
  final int askedTick;

  final Direction direction;

  /// The first server tick this input is expected to arrive in time for.
  ///
  /// The server applies an input at the first tick that runs after it lands,
  /// so an input sent late in a tick misses the next one and is applied a tick
  /// later. Predicting it a tick early is the single most visible way to get
  /// prediction wrong: the snake turns, the next snapshot says it went
  /// straight, and it is yanked back a cell.
  final int etaTick;

  @override
  String toString() => 'PendingInput(${direction.name} @$etaTick)';
}

/// What a snapshot did to the prediction.
enum SnapshotFit {
  /// The first snapshot this predictor has seen (or the first after a reset).
  first,

  /// The tick right after the base — the normal case. Pending inputs were
  /// reconciled against the direction the server committed.
  advanced,

  /// The same tick again (a MatchResumed reply racing the broadcast). Nothing
  /// moved.
  duplicate,

  /// An older tick than the base. Ignored entirely: drawing it would run the
  /// snake backwards, and folding it in would undo inputs already confirmed.
  stale,

  /// A jump of more than one tick (reconnect). Too much happened in between
  /// to say which inputs the server applied, so the pending ones are dropped
  /// and the server's word is taken as it stands.
  resynced,

  /// The tick went backwards by more than any reordering could explain — a
  /// new match whose clock restarted. Treated like [first].
  reset,
}

/// The local snake as the board should draw it: the latest authoritative
/// body, then where the server will put it over the next tick or two.
class LocalPrediction {
  const LocalPrediction({
    required this.baseTick,
    required this.from,
    required this.to,
    required this.heading,
    required this.facing,
    required this.stalled,
    this.steps = const [],
    this.decisionLag = 0,
    this.scheduled = false,
    this.biteTick,
  });

  /// The server takes turns by tick number, so the steps here are not a
  /// guess at when a turn will land: they are what was asked for.
  /// [decisionLag] is then exact, and negative when the snake is drawn
  /// AHEAD of the newest snapshot.
  final bool scheduled;

  /// The predicted tick on which the head reaches the food, if any step does.
  final int? biteTick;

  /// How far, in ticks, the board must draw the local snake behind the
  /// newest snapshot so that a glide only ever heads into a cell an input
  /// can no longer change.
  ///
  /// An input sent less than a round trip before tick N+1 is due reaches the
  /// server too late for it; one sent earlier still can. So the step into
  /// N+1 is only settled `tick_ms − round trip` after snapshot N lands, and
  /// a glide that starts before then can be re-aimed mid-way: the head
  /// slides into a cell, then back out of it to make the turn (the
  /// "overshoot" players reported, Dec 2026). Drawing `1 − rtt/tick_ms`
  /// ticks behind starts every glide at that moment. A bot match on the
  /// phone has no round trip, so a whole tick: the same timing as solo,
  /// which also only glides into cells the game has already decided.
  final double decisionLag;

  /// Tick of the authoritative snapshot [from] was taken from.
  final int baseTick;

  /// The local body exactly as the server last confirmed it, head first.
  final List<Position> from;

  /// The body predicted for `baseTick + 1`, head first. Equal to [from] when
  /// [stalled].
  final List<Position> to;

  /// Direction of the predicted step.
  final Direction heading;

  /// Where the head should look: the newest accepted input, even when the
  /// server will not act on it until the tick after next. This is what
  /// answers a swipe on the very frame it lands.
  final Direction facing;

  /// The predicted step would have killed the snake (wall, own body, the
  /// rival's body). Death is never predicted — the server decides it — so the
  /// snake holds at [from] until the snapshot says what happened.
  final bool stalled;

  /// The predicted bodies for `baseTick + 1`, `baseTick + 2`, … head first
  /// — at most [LocalSnakePredictor.lookahead] of them. The first is [to];
  /// empty when [stalled]. The list stops before any step that would be
  /// fatal, so a path ending early is the "never predict death" rule.
  ///
  /// Only the board's render clock reads past the first step, and only
  /// while a snapshot is running late: drawing the snake on into the step
  /// after is what keeps it moving instead of stopping to wait for the
  /// packet (see `MultiplayerFlameGame`).
  final List<List<Position>> steps;
}

/// Client-side prediction for the LOCAL player's snake in an online match.
///
/// Matches are server-authoritative and the server is ~190ms away, so a turn
/// drawn only from snapshots appears a tick or two after the swipe. This
/// class predicts the local snake ahead of the latest snapshot — the next
/// tick, plus the one after for the board to fall back on while a snapshot
/// is late ([lookahead]) — by replaying the inputs the server has not yet
/// applied through the server's own rules (see `MatchRoom.AdvanceTick` /
/// `QueueInput` in the backend):
///
/// * one buffered input is committed per tick; a reversal of the committed
///   direction is skipped and draining continues; a repeat of it stops the
///   drain; the buffer holds [serverBufferDepth] and drops the oldest;
/// * the head steps one cell; the tail is dropped unless the new head is on
///   the food.
///
/// It is purely visual. Nothing here touches scores, food or outcomes, the
/// rival is never predicted, and death is never predicted: a step into a
/// wall, the snake's own body or the rival's body holds the snake still
/// instead ([LocalPrediction.stalled]).
///
/// The protocol has no input acknowledgement, so which inputs the server has
/// applied is inferred from the direction each snapshot commits. That is
/// exact as long as every pending input is a real turn relative to the one
/// before it — which the client enforces by refusing repeats and reversals
/// against [lastPendingDirection] — because the server then commits the
/// first pending input on the first tick it has arrived for. Anything the
/// inference cannot explain drops the pending inputs and trusts the server.
///
/// Time is passed in, never read, so every behaviour is a deterministic
/// function of the inputs and snapshots a test feeds it.
class LocalSnakePredictor {
  LocalSnakePredictor({
    this.defaultRoundTrip = const Duration(milliseconds: 180),
  });

  /// Mirrors `MatchRoom.InputBufferDepth`.
  static const int serverBufferDepth = 2;

  /// How many steps past the latest snapshot [LocalPrediction.steps]
  /// covers. The second is only ever drawn while a snapshot is late; it is
  /// never compared with a snapshot and never scored.
  static const int lookahead = 2;

  /// Bound on how many unconfirmed inputs are remembered. Beyond the server's
  /// buffer only to tolerate a tick confirming an input while newer ones are
  /// already queued behind it.
  static const int maxPending = 4;

  /// An input still unconfirmed this many ticks after its expected tick is
  /// assumed lost (refused server-side, or never delivered) and forgotten, so
  /// it cannot hold the reversal reference hostage.
  static const int lateTicksBeforeExpiry = 3;

  /// A tick this far below the base is a new match, not a reordered packet.
  static const int resetTickGap = 20;

  /// Used for the arrival estimate until the first input has been timed.
  final Duration defaultRoundTrip;

  /// Weight of each new round-trip sample.
  static const double _rttSmoothing = 0.25;

  MatchSnapshot? _base;
  Duration _baseReceivedAt = Duration.zero;
  int _boardSize = 20;
  String _userId = '';
  final List<PendingInput> _pending = [];
  double? _rttMs;
  double _rttDevMs = 0;
  int _lastSeq = 0;

  /// Where the board is drawing the local snake on the server's tick axis,
  /// set by the board while it is up. A scheduled turn is for the first
  /// step the board has not started drawing yet, so it bends the snake
  /// exactly where the player sees its head.
  double Function()? drawnTick;

  /// Steps predicted with scheduled turns: the snake is drawn up to a round
  /// trip and a bit ahead, more than [lookahead] on a slow link.
  static const int scheduledLookahead = 6;

  /// Slack on the round trip, so a turn that travels slower than usual still
  /// arrives before its tick. It costs no steering delay (the turn is where
  /// the player sees the head either way), only a slightly older rival.
  static const double _minMarginMs = 40;
  static const double _maxMarginMs = 220;

  /// A turn still unused this many ticks after it was asked for is lost.
  static const int scheduledExpiryTicks = 6;

  /// Whether turns are sent for a named tick: the server says so by sending
  /// `turn_seq`. A bot match on the phone has no delay to hide.
  bool get scheduled =>
      !localClock && _base?.playerByUserId(_userId)?.turnSeq != null;
  LocalPrediction? _prediction;

  int _checked = 0;
  int _mispredicted = 0;

  /// The latest authoritative snapshot the prediction is built on.
  MatchSnapshot? get base => _base;

  /// The local snake as it should be drawn, or null when there is nothing to
  /// predict (no snapshot yet, local player absent or dead).
  LocalPrediction? get prediction => _prediction;

  /// Inputs sent and not yet seen applied, oldest first.
  List<PendingInput> get pending => List.unmodifiable(_pending);

  /// The direction the snake will be heading once every pending input has
  /// applied — the reference a new input's repeat/reversal check must use,
  /// because it is what the server will validate it against.
  Direction? get lastPendingDirection =>
      _pending.isEmpty ? null : _pending.last.direction;

  /// The match runs on this phone (a local bot match): an input reaches the
  /// next tick with no round trip at all. Set when each match starts.
  bool localClock = false;

  /// Smoothed send-to-acknowledge time for a hub call.
  Duration get roundTrip => localClock
      ? Duration.zero
      : _rttMs == null
          ? defaultRoundTrip
          : Duration(microseconds: (_rttMs! * 1000).round());

  /// How many predictions have been compared with the snapshot they
  /// predicted, and how many of those were wrong. For the match-end log.
  int get predictionsChecked => _checked;
  int get mispredictions => _mispredicted;

  /// Forget everything. Called whenever a match starts or ends.
  void reset() {
    _base = null;
    _baseReceivedAt = Duration.zero;
    _pending.clear();
    _prediction = null;
    _checked = 0;
    _mispredicted = 0;
    _lastSeq = 0;
    // The round trip is a property of the connection, not of the match, so
    // it survives — the next match's first input benefits from it.
  }

  /// Fold in one measured round trip (send → server acknowledges).
  void recordRoundTrip(Duration sample) {
    final ms = sample.inMicroseconds / 1000.0;
    if (ms <= 0 || ms > 5000) return;
    final before = _rttMs;
    if (before == null) {
      _rttMs = ms;
      _rttDevMs = 15;
      return;
    }
    _rttDevMs += ((ms - before).abs() - _rttDevMs) * _rttSmoothing;
    _rttMs = before + (ms - before) * _rttSmoothing;
  }

  /// The first tick an input sent at [sentAt] can arrive in time for.
  ///
  /// The server ticks once per `tick_ms`, and snapshot N reaches us one
  /// downlink after tick N ran. An input sent `e` after that arrival lands an
  /// uplink later, so — with `R` the round trip — it is in time for tick N+j
  /// for the smallest j with `e + R < j·tick_ms`.
  int etaFor(Duration sentAt) {
    final base = _base;
    if (base == null) return 0;
    final tickMs = base.tickMs > 0 ? base.tickMs : 300;
    final sinceBaseMs = (sentAt - _baseReceivedAt).inMicroseconds / 1000.0;
    final elapsed = sinceBaseMs < 0 ? 0.0 : sinceBaseMs;
    final rttMs = roundTrip.inMicroseconds / 1000.0;
    return base.tick + ((elapsed + rttMs) / tickMs).floor() + 1;
  }

  /// Record an input the client accepted and sends at [sentAt]. Returns it,
  /// so a scheduled turn can be sent with its tick and number.
  PendingInput? recordInput(Direction direction, {required Duration sentAt}) {
    if (_base == null) return null;
    final PendingInput input;
    if (scheduled) {
      input = PendingInput(direction, _turnTick(sentAt), seq: ++_lastSeq);
    } else {
      if (_pending.length >= maxPending) _pending.removeAt(0);
      input = PendingInput(direction, etaFor(sentAt));
    }
    _pending.add(input);
    _repredict();
    return input;
  }

  /// A scheduled turn could not be sent at all.
  void forget(PendingInput input) {
    final before = _pending.length;
    _pending.removeWhere((p) => p.seq == input.seq);
    if (_pending.length != before) _repredict();
  }

  /// The tick a turn made now is for: the step after the one the board is
  /// gliding through, or that very step while it has hardly begun; never
  /// one the turn cannot reach, and one turn per tick.
  int _turnTick(Duration sentAt) {
    var tick = etaFor(sentAt);
    final drawn = drawnTick?.call();
    if (drawn != null) {
      final cell = (drawn + 1e-6).floor();
      final started = drawn - cell > .03;
      tick = math.max(tick, cell + (started ? 2 : 1));
    }
    if (_pending.isNotEmpty) {
      tick = math.max(tick, _pending.last.etaTick + 1);
    }
    return tick;
  }

  /// Drop the scheduled turns the server has used up, and move on any it
  /// should have used by now but has not received.
  void _settleTurns(MatchSnapshot after) {
    final me = after.playerByUserId(_userId);
    if (me == null || !me.alive) {
      _pending.clear();
      return;
    }
    final used = me.turnSeq ?? 0;
    _lastSeq = math.max(_lastSeq, used);
    _pending.removeWhere(
      (p) =>
          p.seq <= used || p.askedTick + scheduledExpiryTicks < after.tick,
    );
    var free = after.tick + 1;
    for (var i = 0; i < _pending.length; i++) {
      final p = _pending[i];
      if (p.etaTick < free) {
        _pending[i] = PendingInput(
          p.direction,
          free,
          seq: p.seq,
          asked: p.askedTick,
        );
      }
      free = _pending[i].etaTick + 1;
    }
  }

  /// Fold in an authoritative snapshot received at [receivedAt].
  SnapshotFit onSnapshot(
    MatchSnapshot snapshot, {
    required String userId,
    required int boardSize,
    required Duration receivedAt,
  }) {
    _userId = userId;
    _boardSize = boardSize > 0 ? boardSize : _boardSize;

    final base = _base;
    final SnapshotFit fit;
    if (base == null) {
      fit = SnapshotFit.first;
      _pending.clear();
    } else if (snapshot.tick == base.tick) {
      fit = SnapshotFit.duplicate;
    } else if (snapshot.tick < base.tick - resetTickGap) {
      fit = SnapshotFit.reset;
      reset();
    } else if (snapshot.tick < base.tick) {
      return SnapshotFit.stale;
    } else if (snapshot.tick == base.tick + 1) {
      fit = SnapshotFit.advanced;
      _scorePrediction(snapshot);
      if (snapshot.playerByUserId(_userId)?.turnSeq != null && !localClock) {
        _settleTurns(snapshot);
      } else {
        _reconcile(base, snapshot);
      }
    } else {
      fit = SnapshotFit.resynced;
      _pending.clear();
    }

    if (fit != SnapshotFit.duplicate) _baseReceivedAt = receivedAt;
    _base = snapshot;
    // A phone that lost its place (restart, reconnect) numbers on from there.
    _lastSeq = math.max(
      _lastSeq,
      snapshot.playerByUserId(_userId)?.turnSeq ?? 0,
    );
    _repredict();
    return fit;
  }

  /// Did the previous prediction say what this snapshot says?
  void _scorePrediction(MatchSnapshot snapshot) {
    final predicted = _prediction;
    if (predicted == null || predicted.stalled) return;
    if (predicted.baseTick != snapshot.tick - 1) return;
    final me = snapshot.playerByUserId(_userId);
    if (me == null || !me.alive) return;
    _checked++;
    if (!_sameBody(predicted.to, me.body)) _mispredicted++;
  }

  /// Work out which pending inputs the server applied between [before] and
  /// [after], one tick apart.
  void _reconcile(MatchSnapshot before, MatchSnapshot after) {
    final was = before.playerByUserId(_userId);
    final now = after.playerByUserId(_userId);
    if (was == null || now == null || !now.alive) {
      _pending.clear();
      return;
    }

    if (now.direction != was.direction) {
      // The server committed a turn. It can only be one we sent; everything
      // up to and including it has left the server's queue (anything before
      // it was dropped by the buffer or skipped as a reversal there).
      final applied = _pending.indexWhere((p) => p.direction == now.direction);
      if (applied < 0) {
        _pending.clear();
      } else {
        _pending.removeRange(0, applied + 1);
      }
    }
    // Same direction as before: with every pending input a real turn, the
    // first one would have committed had it arrived, so nothing arrived yet
    // and nothing is consumed.

    final expired = _pending.lastIndexWhere(
      (p) => p.etaTick + lateTicksBeforeExpiry < after.tick,
    );
    if (expired >= 0) _pending.removeRange(0, expired + 1);
  }

  void _repredict() {
    final base = _base;
    final me = base?.playerByUserId(_userId);
    if (base == null || me == null || !me.alive || me.body.isEmpty) {
      _prediction = null;
      return;
    }

    if (scheduled) {
      _repredictScheduled(base, me);
      return;
    }

    final directions = planDirections(
      me.direction,
      _pending,
      firstTick: base.tick + 1,
      ticks: lookahead,
      moved: _movedDirection(me.body),
    );
    final rivals = [
      for (final p in base.players)
        if (p.userId != _userId && p.alive) p.body,
    ];
    final steps = <List<Position>>[];
    var body = me.body;
    var food = base.food;
    for (final direction in directions) {
      final next = stepBody(
        body: body,
        direction: direction,
        food: food,
        boardSize: _boardSize,
        rivals: rivals,
      );
      if (next == null) break;
      // Eaten: where the server respawns it is unknowable, so no later step
      // grows.
      if (next.first == food) food = _noFood;
      steps.add(next);
      body = next;
    }

    final heading = directions.first;
    final tickMs = base.tickMs > 0 ? base.tickMs : 300;
    final rttTicks = roundTrip.inMicroseconds / 1000.0 / tickMs;
    _prediction = LocalPrediction(
      decisionLag: (1 - rttTicks).clamp(0.0, 1.0),
      baseTick: base.tick,
      from: me.body,
      to: steps.isEmpty ? me.body : steps.first,
      heading: heading,
      facing: lastPendingDirection ?? heading,
      stalled: steps.isEmpty,
      steps: List.unmodifiable(steps),
    );
  }

  /// The server's own next few ticks for this snake: `MatchRoom.AdvanceTick`
  /// with the turns it has been sent, each on the tick it names. Includes
  /// the late-turn hold (one tick against anything fatal), so the snake is
  /// drawn waiting at the wall exactly as long as the server lets it.
  void _repredictScheduled(MatchSnapshot base, MatchPlayerState me) {
    final turns = List.of(_pending);
    final steps = <List<Position>>[];
    var body = me.body;
    var direction = me.direction;
    var held = me.held;
    var food = base.food;
    int? biteTick;
    var heading = direction;

    for (var i = 1; i <= scheduledLookahead; i++) {
      final tick = base.tick + i;
      while (turns.isNotEmpty && turns.first.etaTick <= tick) {
        final turn = turns.removeAt(0).direction;
        final back = (_movedDirection(body) ?? direction).opposite;
        if (turn == back || turn == direction) continue;
        direction = turn;
        break;
      }
      if (i == 1) heading = direction;
      final next = stepBody(
        body: body,
        direction: direction,
        food: food,
        boardSize: _boardSize,
        // The rival's tail moves on a cell a tick.
        rivals: [
          for (final p in base.players)
            if (p.userId != _userId && p.alive && p.body.length >= i)
              p.body.sublist(0, p.body.length - i + 1),
        ],
      );
      if (next == null) {
        if (held) break;
        held = true;
        steps.add(body);
        continue;
      }
      held = false;
      if (next.first == food) {
        biteTick ??= tick;
        food = _noFood;
      }
      steps.add(next);
      body = next;
    }

    final tickMs = base.tickMs > 0 ? base.tickMs : 300;
    final margin = (30 + 3 * _rttDevMs).clamp(_minMarginMs, _maxMarginMs);
    final rttMs = roundTrip.inMicroseconds / 1000.0;
    _prediction = LocalPrediction(
      decisionLag: (1 - (rttMs + margin) / tickMs).clamp(-3.0, 1.0),
      baseTick: base.tick,
      from: me.body,
      to: steps.isEmpty ? me.body : steps.first,
      heading: heading,
      facing: lastPendingDirection ?? heading,
      stalled: steps.isEmpty,
      steps: List.unmodifiable(steps),
      scheduled: true,
      biteTick: biteTick,
    );
  }

  /// A cell no head can reach — food that has been eaten and not yet
  /// respawned as far as the prediction knows.
  static const Position _noFood = Position(-1000, -1000);

  /// The direction the server commits on each of [ticks] consecutive ticks
  /// starting at [firstTick], given its committed [current] direction and
  /// the [pending] inputs, oldest first.
  ///
  /// The server's queue is simulated tick by tick: every input whose
  /// expected tick has come is enqueued in send order (the transport keeps
  /// it, so a later input never overtakes an earlier one), the oldest is
  /// dropped beyond [serverBufferDepth], and one drain of
  /// `MatchRoom.AdvanceTick` runs. What a drain leaves queued waits for the
  /// next tick, exactly as on the server. The first entry always equals
  /// [commitDirection] over the inputs that have arrived by [firstTick].
  static List<Direction> planDirections(
    Direction current,
    List<PendingInput> pending, {
    required int firstTick,
    required int ticks,
    Direction? moved,
  }) {
    final queue = <Direction>[];
    final out = <Direction>[];
    var next = 0;
    // Reversals are judged against the way the snake last MOVED (the
    // server's MatchRoom.Heading): after a late-turn hold, [current] is the
    // fatal move it never made. Each later tick is assumed to move.
    var back = (moved ?? current).opposite;
    for (var tick = firstTick; tick < firstTick + ticks; tick++) {
      while (next < pending.length && pending[next].etaTick <= tick) {
        if (queue.length >= serverBufferDepth) queue.removeAt(0);
        queue.add(pending[next].direction);
        next++;
      }
      while (queue.isNotEmpty) {
        final input = queue.removeAt(0);
        if (input != back && input != current) {
          current = input;
          break;
        }
        if (input == current) break; // harmless no-op, stop draining
        // A reversal: skipped, keep draining.
      }
      out.add(current);
      back = current.opposite;
    }
    return out;
  }

  /// The direction the server commits at a tick, given its committed
  /// [current] direction and the inputs queued for that tick, oldest first.
  ///
  /// A straight transcription of `MatchRoom.QueueInput` (drop the oldest
  /// beyond the buffer depth) and the drain loop in `AdvanceTick`.
  static Direction commitDirection(Direction current, List<Direction> queued) {
    final buffer = queued.length > serverBufferDepth
        ? queued.sublist(queued.length - serverBufferDepth)
        : queued;
    for (final input in buffer) {
      if (input != current.opposite && input != current) return input;
      if (input == current) return current; // harmless no-op, stop draining
      // A reversal: skipped, keep draining.
    }
    return current;
  }

  /// The body after one step in [direction], or null when the step would be
  /// fatal by the server's rules — which this never predicts.
  ///
  /// Growth and self-collision follow `MatchRoom.AdvanceTick`: the tail is
  /// dropped before the self check, so stepping into the cell the tail is
  /// leaving is safe. A rival's body blocks except its tail, which is about
  /// to move; the rival's own next move is not guessed at.
  static List<Position>? stepBody({
    required List<Position> body,
    required Direction direction,
    required Position food,
    required int boardSize,
    List<List<Position>> rivals = const [],
  }) {
    if (body.isEmpty) return null;
    final head = body.first.move(direction);
    if (!head.isWithinBounds(boardSize, boardSize)) return null;

    final grows = head == food;
    final next = [head, ...(grows ? body : body.sublist(0, body.length - 1))];
    if (next.skip(1).contains(head)) return null;

    for (final rival in rivals) {
      if (rival.isEmpty) continue;
      final blocking = rival.sublist(0, rival.length - 1);
      if (blocking.contains(head)) return null;
    }
    return next;
  }

  static Direction? _movedDirection(List<Position> body) {
    if (body.length < 2) return null;
    final h = body[0];
    final n = body[1];
    if (h.x > n.x) return Direction.right;
    if (h.x < n.x) return Direction.left;
    if (h.y > n.y) return Direction.down;
    if (h.y < n.y) return Direction.up;
    return null;
  }

  static bool _sameBody(List<Position> a, List<Position> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}
