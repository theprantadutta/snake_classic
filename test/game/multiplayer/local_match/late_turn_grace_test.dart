import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/game/multiplayer/local_match/local_bot_match.dart';
import 'package:snake_classic/game/multiplayer/local_match/local_match_room.dart';
import 'package:snake_classic/utils/direction.dart';

/// Late-turn grace in the phone's Versus rules. The same cases as the
/// backend's LateTurnGraceTests: both sides must agree tick for tick.
void main() {
  const human = LocalSeat(
    userId: '11111111-1111-1111-1111-111111111111',
    username: 'you',
    isBot: false,
  );
  const bot = LocalSeat(
    userId: '22222222-2222-2222-2222-222222222222',
    username: 'rival',
    isBot: true,
  );
  const size = 25;

  (LocalMatchRoom, LocalPlayer) atTheWall({bool grace = true}) {
    final room = LocalMatchRoom(
      seed: 424242,
      boardSize: size,
      seats: const [human, bot],
      botProfile: LocalBotProfile.fromJson(const {}),
      lateTurnGrace: grace,
    );
    final me = room.players[0];
    const last = size - 1;
    me.body
      ..clear()
      ..addAll([(last, 2), (last - 1, 2), (last - 2, 2)]);
    me.direction = 'right';
    room.players[1].body
      ..clear()
      ..addAll([(2, last - 2), (3, last - 2), (4, last - 2)]);
    room.players[1].direction = 'left';
    return (room, me);
  }

  test('a fatal move is held for one tick', () {
    final (room, me) = atTheWall();
    final head = me.body[0];
    room.advanceTick();
    expect(me.alive, isTrue);
    expect(me.held, isTrue);
    expect(me.body[0], head);
  });

  test('no turn during the hold dies on the next tick', () {
    final (room, me) = atTheWall();
    room
      ..advanceTick()
      ..advanceTick();
    expect(me.alive, isFalse);
    expect(me.deathReason, 'wall');
  });

  test('a turn during the hold saves the snake', () {
    final (room, me) = atTheWall();
    room.advanceTick();
    me.direction = 'down';
    room.advanceTick();
    expect(me.alive, isTrue);
    expect(me.held, isFalse);
    expect(me.body[0], (size - 1, 3));
  });

  test('protocol 1 plays without it', () {
    final (room, me) = atTheWall(grace: false);
    room.advanceTick();
    expect(me.alive, isFalse);
    expect(me.deathReason, 'wall');
  });

  test('running into its own body is held too', () {
    final (room, me) = atTheWall();
    me.body
      ..clear()
      ..addAll([(10, 10), (11, 10), (11, 11), (10, 11), (9, 11), (9, 10)]);
    me.direction = 'down';
    room.advanceTick();
    expect(me.alive, isTrue);
    expect(me.held, isTrue);
  });

  test('a cell the tail leaves this tick is safe', () {
    final (room, me) = atTheWall();
    me.body
      ..clear()
      ..addAll([(10, 10), (11, 10), (11, 11), (10, 11)]);
    me.direction = 'down';
    room.advanceTick();
    expect(me.alive, isTrue);
    expect(me.held, isFalse);
    expect(me.body[0], (10, 11));
  });

  /// Heading right along the top row; the turn UP is the fatal move.
  LocalBotMatch turnedIntoTheTopWall() {
    final (room, me) = atTheWall();
    me.body
      ..clear()
      ..addAll([(10, 0), (9, 0), (8, 0)]);
    me.direction = 'right';
    final match = LocalBotMatch(
      room: room,
      humanUserId: human.userId,
      onSnapshot: (_) {},
      onEnded: (_) {},
    );
    match.queueInput(Direction.up);
    match.stepForTest();
    return match;
  }

  test('after a hold, the opposite of the fatal turn saves the snake', () {
    final match = turnedIntoTheTopWall();
    final me = match.room.players[0];
    expect(me.held, isTrue);
    expect(me.direction, 'up');
    expect(LocalMatchRoom.heading(me), 'right');

    match.queueInput(Direction.down);
    match.stepForTest();

    expect(me.alive, isTrue);
    expect(me.body[0], (10, 1));
    // Recorded for the server's replay at the tick it played.
    final moves = (match.submission()['moves'] as List).cast<List<Object>>();
    expect(moves.last, [2, 'd']);
    expect(match.submission()['version'], 2);
  });

  test('after a hold, a real reversal is still refused', () {
    final match = turnedIntoTheTopWall();
    final me = match.room.players[0];
    match.queueInput(Direction.left);
    match.stepForTest();
    expect(me.alive, isFalse);
    expect(me.deathReason, 'wall');
  });

  test('a protocol-1 match submits version 1', () {
    final (room, _) = atTheWall(grace: false);
    final match = LocalBotMatch(
      room: room,
      humanUserId: human.userId,
      onSnapshot: (_) {},
      onEnded: (_) {},
    );
    expect(match.submission()['version'], 1);
  });

  test("a snake entering a held snake's tail cell is held too", () {
    // Two humans: B is held at the wall, so its tail stays; A was moving
    // onto that tail cell. Mirrors the server test of the same name.
    const a = LocalSeat(userId: 'a', username: 'a', isBot: false);
    const b = LocalSeat(userId: 'b', username: 'b', isBot: false);
    final room = LocalMatchRoom(
      seed: 1,
      boardSize: size,
      seats: const [a, b],
      botProfile: LocalBotProfile.fromJson(const {}),
    );
    const last = size - 1;
    final pa = room.players[0];
    final pb = room.players[1];
    pb.body
      ..clear()
      ..addAll([(last, 5), (last - 1, 5), (last - 2, 5)]);
    pb.direction = 'right';
    pa.body
      ..clear()
      ..addAll([(last - 2, 4), (last - 2, 3), (last - 2, 2)]);
    pa.direction = 'down';

    room.advanceTick();

    expect(pb.alive, isTrue);
    expect(pb.held, isTrue);
    expect(pa.alive, isTrue);
    expect(pa.held, isTrue);
  });
}
