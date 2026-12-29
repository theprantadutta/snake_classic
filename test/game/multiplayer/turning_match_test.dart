import 'package:flutter_test/flutter_test.dart';

import 'turning_match_harness.dart';

/// Two humans who never stop turning, over links from good to rough. The
/// straight-line tests in smooth_motion_test.dart passed for months while real
/// matches dragged the player's own snake sideways a cell at a time: only
/// turns over a delay show it.
void main() {
  for (final link in links) {
    final rough = link.spikeEvery > 0;

    test('${link.name}: your snake goes exactly where you turned it', () {
      final r = playMany(link);
      expect(r.turns, greaterThan(400), reason: r.text);
      expect(r.wrong, 0, reason: r.text);
      expect(r.mine.worstOffLane, lessThan(.1), reason: r.text);
      expect(r.mine.stretched, 0, reason: r.text);
      expect(r.mine.jumps, 0, reason: r.text);
      expect(r.mine.per(r.mine.backwards), lessThan(.5), reason: r.text);
    });

    test('${link.name}: the rival never slides, jumps or backs up', () {
      final r = playMany(link);
      expect(r.rival.offLane, 0, reason: r.text);
      expect(r.rival.stretched, 0, reason: r.text);
      expect(r.rival.jumps, 0, reason: r.text);
      expect(r.rival.backwards, 0, reason: r.text);
      if (!rough) {
        // The late-turn hold is one tick (300 ms) of standing still.
        expect(r.rival.longestFreezeMs, lessThan(350), reason: r.text);
      }
    });
  }

  test('after a second of silence both snakes run through what was missed', () {
    final r = playMany(stalled);
    // A turn made while the snake waits for the network can come too late
    // for the server; nothing on the phone can know that.
    expect(r.wrong / r.checked, lessThan(.008), reason: r.text);
    expect(r.mine.per(r.mine.offLane), lessThan(12), reason: r.text);
    for (final look in [r.mine, r.rival]) {
      // Fast, but every cell is passed: a teleport is 30x and up.
      expect(look.worstJump, lessThan(7), reason: r.text);
      expect(look.stretched, 0, reason: r.text);
    }
    expect(r.rival.offLane, 0, reason: r.text);
    expect(r.rival.backwards, 0, reason: r.text);
  });

  test('a server without scheduled turns still plays', () {
    final r = playMany(links[2], scheduled: false);
    expect(r.checked, greaterThan(500));
    expect(r.wrong / r.checked, lessThan(.06), reason: r.text);
  });
}
