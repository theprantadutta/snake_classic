import 'package:snake_classic/game/multiplayer/local_match/match_random.dart';

/// One Versus match against the house bot, played on the phone.
///
/// A line-for-line port of the server's `MatchRoom` + `BotPolicy`
/// (snake-classic-backend/src/SnakeClassic.Api/Services/Multiplayer/). The
/// server replays every local match from the same seed and the human's
/// recorded turns, and its replay decides the result, so these rules must
/// match it tick for tick: same order of random draws, same tie-breaks, same
/// collision rules. The golden fixture test (shared with the backend's
/// LocalMatchReplayTests) fails on any drift. Change both sides together.
///
/// Directions are the server's strings ('up' / 'down' / 'left' / 'right')
/// and cells are `(int, int)` records, mirroring the C# tuples.
typedef Cell = (int, int);

const List<String> _allDirections = ['up', 'down', 'left', 'right'];

/// The dials the bot plays by, sent by the server in `GameStarted.local`.
class LocalBotProfile {
  const LocalBotProfile({
    required this.blunderChance,
    required this.hesitationChance,
    required this.avoidsDeadEnds,
    required this.deadEndTolerance,
    required this.replanEveryTicks,
    required this.distractionChance,
    this.yieldsHeadOn = false,
    this.fatalBlunderChance = 0,
  });

  final double blunderChance;
  final double hesitationChance;
  final bool avoidsDeadEnds;
  final double deadEndTolerance;
  final int replanEveryTicks;
  final double distractionChance;
  final bool yieldsHeadOn;
  final double fatalBlunderChance;

  factory LocalBotProfile.fromJson(Map<String, dynamic> json) {
    double d(String k) => (json[k] as num?)?.toDouble() ?? 0;
    return LocalBotProfile(
      blunderChance: d('blunder_chance'),
      hesitationChance: d('hesitation_chance'),
      avoidsDeadEnds: json['avoids_dead_ends'] as bool? ?? true,
      deadEndTolerance: d('dead_end_tolerance'),
      replanEveryTicks: (json['replan_every_ticks'] as num?)?.toInt() ?? 1,
      distractionChance: d('distraction_chance'),
      yieldsHeadOn: json['yields_head_on'] as bool? ?? false,
      fatalBlunderChance: d('fatal_blunder_chance'),
    );
  }
}

class LocalSeat {
  const LocalSeat({
    required this.userId,
    required this.username,
    required this.isBot,
  });

  final String userId;
  final String username;
  final bool isBot;
}

class LocalPlayer {
  LocalPlayer({
    required this.userId,
    required this.playerIndex,
    required this.username,
    required this.isBot,
    required this.direction,
  });

  final String userId;
  final int playerIndex;
  final String username;
  final bool isBot;

  /// Head first.
  final List<Cell> body = [];
  String direction;
  bool alive = true;
  int score = 0;
  int foodsEaten = 0;
  int? diedAtTick;
  String? deathReason;

  /// Held at a fatal move last tick (late-turn grace); can't be held again
  /// on the very next one. The server's PlayerState.Held.
  bool held = false;
}

enum LocalEndReason { lastAlive, mutualCrash, timeout }

class LocalMatchRoom {
  // ---- Rules: the server's MatchRoom constants -------------------------
  static const int pointsPerFood = 10;
  static const int initialTickMs = 300;
  static const int minTickMs = 200;
  static const int speedRampStepMs = 10;
  static const int speedRampIntervalMs = 20000;
  static const int maxDurationMs = 180000;

  LocalMatchRoom({
    required this.seed,
    required this.boardSize,
    required List<LocalSeat> seats,
    required this.botProfile,
    this.lateTurnGrace = true,
  }) : _rng = MatchRandom(seed) {
    if (seats.length != 2) {
      throw ArgumentError('LocalMatchRoom is 1v1 only');
    }
    players = [
      LocalPlayer(
        userId: seats[0].userId,
        playerIndex: 0,
        username: seats[0].username,
        isBot: seats[0].isBot,
        direction: 'right',
      ),
      LocalPlayer(
        userId: seats[1].userId,
        playerIndex: 1,
        username: seats[1].username,
        isBot: seats[1].isBot,
        direction: 'left',
      ),
    ];
    final topRow = boardSize ~/ 4;
    final bottomRow = boardSize - 1 - topRow;
    players[0].body.addAll([(4, topRow), (3, topRow), (2, topRow)]);
    players[1].body.addAll([
      (boardSize - 5, bottomRow),
      (boardSize - 4, bottomRow),
      (boardSize - 3, bottomRow),
    ]);
    food = _spawnFood();
  }

  final int seed;
  final int boardSize;
  final LocalBotProfile botProfile;
  final MatchRandom _rng;

  /// Late-turn grace, the server's MatchRoom.LateTurnGrace: a human snake
  /// whose next move would hit a wall, its own body or the other snake's
  /// body is held in place for ONE tick instead of dying, so a turn that
  /// lands a beat late still saves it. The head is drawn gliding into its
  /// cell over the whole tick, so it is SEEN reaching the wall just as the
  /// fatal tick fires. Protocol 2 and later; a protocol-1 match (an older
  /// server) plays without it, exactly as that server replays it.
  final bool lateTurnGrace;

  late final List<LocalPlayer> players;
  late Cell food;
  int tick = 0;
  int tickMs = initialTickMs;
  int elapsedGameMs = 0;
  bool finished = false;
  LocalEndReason? endReason;

  /// Null on a draw (or before the end).
  String? winnerUserId;

  LocalPlayer? playerById(String userId) {
    for (final p in players) {
      if (p.userId == userId) return p;
    }
    return null;
  }

  /// Advance one tick. The human's direction for this tick must already be
  /// set on its player (the driver commits buffered input first, exactly as
  /// the server drains its input queue). Returns true when this tick ended
  /// the match.
  bool advanceTick() {
    if (finished) return false;

    tick++;
    elapsedGameMs += tickMs;

    final steps = elapsedGameMs ~/ speedRampIntervalMs;
    final ramped = initialTickMs - steps * speedRampStepMs;
    tickMs = ramped < minTickMs ? minTickMs : ramped;

    final alive = players.where((p) => p.alive).toList();

    final newHeads = List<Cell>.filled(players.length, (0, 0));
    for (final p in alive) {
      if (p.isBot) {
        p.direction = _botDirection(p);
      }
      newHeads[p.playerIndex] = _step(p.body[0], p.direction);
    }

    // Late-turn grace, decided from the positions before anyone moves and
    // repeated until nothing changes (a held snake's tail stays put).
    final held = List<bool>.filled(players.length, false);
    if (lateTurnGrace) {
      bool changed;
      do {
        changed = false;
        for (final p in alive) {
          if (held[p.playerIndex] || p.isBot || p.held) continue;
          if (!_wouldHitSomething(newHeads[p.playerIndex], alive, newHeads, held)) continue;
          held[p.playerIndex] = true;
          newHeads[p.playerIndex] = p.body[0];
          changed = true;
        }
      } while (changed);
    }
    for (final p in alive) {
      p.held = held[p.playerIndex];
    }
    final moving = alive.where((p) => !held[p.playerIndex]).toList();

    final eaten = List<bool>.filled(players.length, false);
    for (final p in moving) {
      eaten[p.playerIndex] = newHeads[p.playerIndex] == food;
    }

    for (final p in moving) {
      p.body.insert(0, newHeads[p.playerIndex]);
      if (!eaten[p.playerIndex]) {
        p.body.removeLast();
      }
    }

    Cell prevHead(LocalPlayer pl) => pl.body.length > 1 ? pl.body[1] : pl.body[0];

    for (final p in moving) {
      final head = p.body[0];
      if (head.$1 < 0 || head.$1 >= boardSize || head.$2 < 0 || head.$2 >= boardSize) {
        _kill(p, 'wall');
        continue;
      }
      if (_bodyContains(p.body, head, skip: 1)) {
        _kill(p, 'self');
        continue;
      }
      for (final other in alive) {
        if (identical(other, p)) continue;
        final headOn = other.body[0] == head ||
            (!held[other.playerIndex] &&
                newHeads[p.playerIndex] == prevHead(other) &&
                newHeads[other.playerIndex] == prevHead(p));
        if (headOn || _bodyContains(other.body, head, skip: 1)) {
          _kill(p, headOn && !held[other.playerIndex] ? 'head_on' : 'opponent');
          break;
        }
      }
    }

    for (final p in players) {
      if (p.alive && eaten[p.playerIndex]) {
        p.foodsEaten++;
        p.score += pointsPerFood;
        food = _spawnFood();
      }
    }

    return _resolveEnd();
  }

  /// Whether a head moving to [next] would hit a wall or a body, judged
  /// before anyone moves: a tail that moves away this tick is free, one that
  /// stays (its snake eats) is not. The server's WouldHitSomething.
  bool _wouldHitSomething(
    Cell next,
    List<LocalPlayer> alive,
    List<Cell> newHeads,
    List<bool> held,
  ) {
    if (next.$1 < 0 || next.$1 >= boardSize || next.$2 < 0 || next.$2 >= boardSize) {
      return true;
    }
    for (final s in alive) {
      // A held snake doesn't move, so its tail stays too.
      final tailStays = held[s.playerIndex] || newHeads[s.playerIndex] == food;
      final cells = tailStays ? s.body.length : s.body.length - 1;
      for (var i = 0; i < cells; i++) {
        if (s.body[i] == next) return true;
      }
    }
    return false;
  }

  /// The human leaves: their snake dies now and the match resolves.
  void forfeit(String userId) {
    if (finished) return;
    final p = playerById(userId);
    if (p == null || !p.alive) return;
    _kill(p, 'forfeit');
    _resolveEnd();
  }

  bool _resolveEnd() {
    final alive = players.where((p) => p.alive).toList();
    if (alive.length == 1) {
      finished = true;
      endReason = LocalEndReason.lastAlive;
      winnerUserId = alive[0].userId;
      return true;
    }
    if (alive.isEmpty) {
      finished = true;
      endReason = LocalEndReason.mutualCrash;
      winnerUserId = _higherScore();
      return true;
    }
    if (elapsedGameMs >= maxDurationMs) {
      finished = true;
      endReason = LocalEndReason.timeout;
      winnerUserId = _higherScore();
      return true;
    }
    return false;
  }

  /// The higher scorer, null on a tie (OrderByDescending is stable, so on
  /// the server the tie also reads as a draw).
  String? _higherScore() {
    final a = players[0];
    final b = players[1];
    if (a.score == b.score) return null;
    return a.score > b.score ? a.userId : b.userId;
  }

  void _kill(LocalPlayer p, String reason) {
    p.alive = false;
    p.diedAtTick = tick;
    p.deathReason = reason;
  }

  Cell _spawnFood() {
    for (var attempt = 0; attempt < 64; attempt++) {
      final cell = (_rng.next(boardSize), _rng.next(boardSize));
      if (!_occupied(cell)) return cell;
    }
    for (var y = 0; y < boardSize; y++) {
      for (var x = 0; x < boardSize; x++) {
        if (!_occupied((x, y))) return (x, y);
      }
    }
    return (0, 0);
  }

  bool _occupied(Cell cell) => players.any((p) => p.body.contains(cell));

  // ---- Bot policy: the server's BotPolicy.NextDirection -----------------

  String _botDirection(LocalPlayer bot) {
    final profile = botProfile;
    final head = bot.body[0];
    final current = bot.direction;
    final opposite = _opposite(current);

    final occupied = <Cell>{};
    for (final p in players) {
      if (!p.alive) continue;
      occupied.addAll(p.body);
    }

    bool free(Cell c) =>
        c.$1 >= 0 && c.$1 < boardSize && c.$2 >= 0 && c.$2 < boardSize && !occupied.contains(c);

    var safe = _allDirections.where((d) => d != opposite && free(_step(head, d))).toList();

    if (profile.yieldsHeadOn && safe.isNotEmpty) {
      final threatened = <Cell>{};
      for (final p in players) {
        if (identical(p, bot) || !p.alive) continue;
        final otherBack = _opposite(p.direction);
        for (final d in _allDirections) {
          if (d != otherBack) threatened.add(_step(p.body[0], d));
        }
      }
      final yielding = safe.where((d) => !threatened.contains(_step(head, d))).toList();
      if (yielding.isNotEmpty) safe = yielding;
    }

    if (safe.isEmpty) return current;

    if (profile.fatalBlunderChance > 0 && _rng.nextDouble() < profile.fatalBlunderChance) {
      final fatal = _fatalMove(bot, head, opposite, occupied);
      if (fatal != null) return fatal;
    }

    if (_rng.nextDouble() < profile.blunderChance) {
      return safe[_rng.next(safe.length)];
    }

    int floodArea(Cell start) {
      if (!free(start)) return 0;
      final seen = <Cell>{start};
      final queue = <Cell>[start];
      var i = 0;
      while (i < queue.length) {
        final cell = queue[i++];
        for (final d in _allDirections) {
          final next = _step(cell, d);
          if (free(next) && seen.add(next)) queue.add(next);
        }
      }
      return seen.length;
    }

    bool roomEnough(String direction) {
      if (!profile.avoidsDeadEnds) return true;
      final required = (bot.body.length * profile.deadEndTolerance).toInt() + 2;
      return floodArea(_step(head, direction)) >= required;
    }

    final distracted = _rng.nextDouble() < profile.distractionChance;

    final replanning = profile.replanEveryTicks <= 1 || tick % profile.replanEveryTicks == 0;

    if (!replanning && safe.contains(current) && roomEnough(current)) {
      return current;
    }

    if (!distracted) {
      final towardFood = _bfsFirstStep(head, food, free);
      if (towardFood != null &&
          towardFood != opposite &&
          safe.contains(towardFood) &&
          roomEnough(towardFood)) {
        if (towardFood != current &&
            safe.contains(current) &&
            _rng.nextDouble() < profile.hesitationChance) {
          return current;
        }
        return towardFood;
      }
    }

    // Most open space; the first of equals wins, as LINQ's stable sort does.
    var best = safe[0];
    var bestArea = floodArea(_step(head, best));
    for (var i = 1; i < safe.length; i++) {
      final area = floodArea(_step(head, safe[i]));
      if (area > bestArea) {
        best = safe[i];
        bestArea = area;
      }
    }
    return best;
  }

  String? _fatalMove(LocalPlayer bot, Cell head, String opposite, Set<Cell> occupied) {
    String? intoOwn;
    String? intoWall;
    for (final d in _allDirections) {
      if (d == opposite) continue;
      final cell = _step(head, d);
      if (cell.$1 < 0 || cell.$1 >= boardSize || cell.$2 < 0 || cell.$2 >= boardSize) {
        intoWall ??= d;
        continue;
      }
      if (!occupied.contains(cell)) continue;
      if (bot.body.contains(cell)) {
        intoOwn ??= d;
      } else {
        return d;
      }
    }
    return intoOwn ?? intoWall;
  }

  static String? _bfsFirstStep(Cell head, Cell target, bool Function(Cell) free) {
    if (head == target) return null;
    final cameBy = <Cell, String>{};
    final queue = <Cell>[head];
    var i = 0;
    while (i < queue.length) {
      final cell = queue[i++];
      for (final d in _allDirections) {
        final next = _step(cell, d);
        if (next == target) {
          var firstStep = d;
          var walk = cell;
          while (walk != head) {
            firstStep = cameBy[walk]!;
            walk = _step(walk, _opposite(firstStep));
          }
          return firstStep;
        }
        if (!free(next) || cameBy.containsKey(next)) continue;
        cameBy[next] = d;
        queue.add(next);
      }
    }
    return null;
  }

  static bool _bodyContains(List<Cell> body, Cell cell, {int skip = 0}) {
    for (var i = skip; i < body.length; i++) {
      if (body[i] == cell) return true;
    }
    return false;
  }

  static Cell _step(Cell from, String direction) => switch (direction) {
        'up' => (from.$1, from.$2 - 1),
        'down' => (from.$1, from.$2 + 1),
        'left' => (from.$1 - 1, from.$2),
        _ => (from.$1 + 1, from.$2),
      };

  static String _opposite(String direction) => switch (direction) {
        'up' => 'down',
        'down' => 'up',
        'left' => 'right',
        _ => 'left',
      };

  static bool isReversal(String from, String to) => _opposite(from) == to;

  /// The direction [p] last moved in, read from its body: the server's
  /// MatchRoom.Heading. Equal to its direction except while the late-turn
  /// grace holds it (then direction is the move it was held at), so input
  /// reversals are judged against this.
  static String heading(LocalPlayer p) {
    if (p.body.length < 2) return p.direction;
    final h = p.body[0];
    final n = p.body[1];
    if (h.$1 > n.$1) return 'right';
    if (h.$1 < n.$1) return 'left';
    if (h.$2 > n.$2) return 'down';
    if (h.$2 < n.$2) return 'up';
    return p.direction;
  }
}
