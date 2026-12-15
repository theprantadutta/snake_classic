import 'dart:math';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/game/multiplayer/local_match/local_bot_match.dart';
import 'package:snake_classic/game/multiplayer/local_match/local_match_room.dart';
import 'package:snake_classic/models/match_snapshot.dart';
import 'package:snake_classic/utils/direction.dart';

const _me = 'me';
const _bot = 'bot';

const _profile = LocalBotProfile(
  blunderChance: 0.2,
  hesitationChance: 0.35,
  avoidsDeadEnds: false,
  deadEndTolerance: 0,
  replanEveryTicks: 3,
  distractionChance: 0.3,
  yieldsHeadOn: true,
  fatalBlunderChance: 0.012,
);

LocalMatchRoom _room(int seed) => LocalMatchRoom(
      seed: seed,
      boardSize: 25,
      seats: const [
        LocalSeat(userId: _me, username: 'me', isBot: false),
        LocalSeat(userId: _bot, username: 'bot', isBot: true),
      ],
      botProfile: _profile,
    );

/// What the server does with a submission: a fresh room from the seed, each
/// recorded turn set on its tick.
LocalMatchRoom _replay(int seed, List<List<Object>> moves) {
  final room = _room(seed);
  final me = room.playerById(_me)!;
  final byTick = {
    for (final m in moves)
      m[0] as int: switch (m[1] as String) {
        'u' => 'up',
        'd' => 'down',
        'l' => 'left',
        _ => 'right',
      },
  };
  while (!room.finished) {
    final turn = byTick[room.tick + 1];
    if (turn != null) {
      // The server's replay check: no reversal of the way it last MOVED
      // (after a late-turn hold, direction is the fatal move it never made).
      expect(LocalMatchRoom.isReversal(LocalMatchRoom.heading(me), turn), isFalse);
      expect(turn, isNot(me.direction));
      me.direction = turn;
    }
    room.advanceTick();
  }
  return room;
}

void main() {
  test('buffered taps (reversals, repeats, bursts) replay to the same match', () {
    for (var seed = 1; seed <= 40; seed++) {
      final match = LocalBotMatch(
        room: _room(seed),
        humanUserId: _me,
        onSnapshot: (_) {},
        onEnded: (_) {},
      );
      final taps = Random(seed);
      while (!match.isFinished) {
        // 0-3 taps between ticks, any direction, as a mashing thumb sends.
        for (var i = taps.nextInt(4); i > 0; i--) {
          match.queueInput(Direction.values[taps.nextInt(4)]);
        }
        match.stepForTest();
      }

      final submitted = match.submission();
      final moves = (submitted['moves'] as List).cast<List<Object>>();
      final replay = _replay(seed, moves);

      expect(replay.tick, match.room.tick, reason: 'seed $seed');
      expect(replay.winnerUserId, match.room.winnerUserId, reason: 'seed $seed');
      expect(
        [for (final p in replay.players) p.score],
        [for (final p in match.room.players) p.score],
        reason: 'seed $seed',
      );
      final claimed = submitted['claimed'] as Map<String, Object?>;
      expect(claimed['ticks'], match.room.tick);
    }
  });

  test('ticks run on the server schedule and catch up after a stall', () {
    fakeAsync((async) {
      final snapshots = <MatchSnapshot>[];
      var ended = false;
      final match = LocalBotMatch(
        room: _room(7),
        humanUserId: _me,
        onSnapshot: snapshots.add,
        onEnded: (_) => ended = true,
        clockMs: () => async.elapsed.inMilliseconds,
      )..start();

      expect(snapshots.single.tick, 0);
      async.elapse(const Duration(milliseconds: 299));
      expect(snapshots.length, 1);
      async.elapse(const Duration(milliseconds: 1));
      expect(snapshots.last.tick, 1);
      async.elapse(const Duration(milliseconds: 300));
      expect(snapshots.last.tick, 2);

      // A long stall (app in the background): every tick that fell due runs,
      // with no input, and the match goes on, or ends, from there.
      async.elapse(const Duration(seconds: 200));
      expect(match.isFinished, isTrue);
      expect(ended, isTrue);
      async.flushTimers();
    }, initialTime: DateTime(2026, 12, 12));
  });
}
