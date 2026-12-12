import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/game/multiplayer/local_match/local_match_room.dart';
import 'package:snake_classic/game/multiplayer/local_match/match_random.dart';

/// The phone's copy of the Versus rules must match the server's tick for
/// tick: the server replays every local bot match and its replay decides the
/// result. The vectors and the golden fixture are shared with the backend's
/// LocalMatchReplayTests (regenerated there, copied here).
void main() {
  group('MatchRandom (mulberry32)', () {
    test('matches the pinned vectors', () {
      final rng = MatchRandom(12345);
      expect(
        List.generate(5, (_) => rng.nextUint()),
        [4207900869, 1317490944, 2079646450, 3513001552, 2187978186],
      );
      expect(MatchRandom(-1).nextUint(), 3850105811);
      final ints = MatchRandom(7);
      expect(List.generate(5, (_) => ints.next(25)), [0, 1, 24, 17, 13]);
    });

    test('stays in range', () {
      final rng = MatchRandom(99);
      for (var i = 0; i < 10000; i++) {
        expect(rng.next(25), inInclusiveRange(0, 24));
        final d = rng.nextDouble();
        expect(d >= 0 && d < 1, isTrue);
      }
    });
  });

  group('golden replay', () {
    final fixture = jsonDecode(
      File('test/game/multiplayer/local_match/fixtures/local_match_golden.json')
          .readAsStringSync(),
    ) as List<dynamic>;

    for (final raw in fixture.cast<Map<String, dynamic>>()) {
      test('${raw['name']} plays exactly as the server replays it', () {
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
        final humanFirst = raw['human_first'] as bool;
        final room = LocalMatchRoom(
          seed: raw['seed'] as int,
          boardSize: 25,
          seats: humanFirst ? [human, bot] : [bot, human],
          botProfile: LocalBotProfile.fromJson(raw['profile'] as Map<String, dynamic>),
        );
        final me = room.playerById(human.userId)!;
        final moves = <int, String>{
          for (final m in (raw['moves'] as List).cast<List<dynamic>>())
            m[0] as int: switch (m[1] as String) {
              'u' => 'up',
              'd' => 'down',
              'l' => 'left',
              _ => 'right',
            },
        };

        String line() {
          final players = room.players
              .map((p) =>
                  '${p.body[0].$1},${p.body[0].$2},${p.body.length},${p.score},'
                  '${p.alive ? 1 : 0},${p.deathReason ?? '-'}')
              .join('|');
          return '${room.tick}|${room.tickMs}|${room.food.$1},${room.food.$2}|$players';
        }

        final lines = [line()];
        while (!room.finished) {
          final turn = moves[room.tick + 1];
          if (turn != null) me.direction = turn;
          room.advanceTick();
          lines.add(line());
        }

        final expected = (raw['ticks'] as List).cast<String>();
        // Report the first tick that differs, not a wall of text.
        for (var i = 0; i < expected.length && i < lines.length; i++) {
          expect(lines[i], expected[i], reason: 'first difference at line $i');
        }
        expect(lines.length, expected.length);
      });
    }
  });
}
