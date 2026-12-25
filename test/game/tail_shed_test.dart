import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/game/effects/tail_shed.dart';
import 'package:snake_classic/models/position.dart';

void main() {
  List<Position> row(int head, int n) =>
      [for (var i = 0; i < n; i++) Position(head - i, 5)];

  test('the lost pieces follow the tail and slide one cell a tick', () {
    final shed = TailShed();
    // Length 8 at x=10 moves to x=11 and loses 3.
    shed.onTick(row(10, 8), row(11, 5), shed: 3, now: 0);
    expect(shed.length, 3);
    // New body covers 11..7, so the pieces are on 6, 5, 4.
    expect([for (var k = 0; k < 3; k++) shed.centerOf(k, 1).$1], [6.5, 5.5, 4.5]);
    // They came from one cell behind.
    expect([for (var k = 0; k < 3; k++) shed.centerOf(k, 0).$1], [5.5, 4.5, 3.5]);

    shed.onTick(row(11, 5), row(12, 5), now: .3);
    expect([for (var k = 0; k < 3; k++) shed.centerOf(k, 1).$1], [7.5, 6.5, 5.5]);
  });

  test('growing meanwhile keeps the pieces attached', () {
    final shed = TailShed()
      ..onTick(row(10, 8), row(11, 5), shed: 3, now: 0)
      ..onTick(row(11, 5), row(12, 6), now: .3);
    expect([for (var k = 0; k < 3; k++) shed.centerOf(k, 1).$1], [6.5, 5.5, 4.5]);
  });

  test('they go one by one, the end of the tail first, then all are gone', () {
    final shed = TailShed()..onTick(row(10, 8), row(11, 5), shed: 3, now: 0);
    expect(shed.scaleOf(2, .2), 1);
    expect(shed.scaleOf(2, .7), 0);
    expect(shed.scaleOf(0, .7), 1);
    expect(shed.scaleOf(0, 1.4), 0);
    shed.onTick(row(11, 5), row(12, 5), now: 1.4);
    expect(shed.isEmpty, isTrue);
  });

  test('a wrap round the board does not slide across it', () {
    final shed = TailShed()
      ..onTick(
        const [Position(2, 5), Position(1, 5), Position(0, 5), Position(19, 5)],
        const [Position(3, 5), Position(2, 5), Position(1, 5)],
        shed: 1,
        now: 0,
      );
    expect(shed.centerOf(0, .1).$1, .5);
  });
}
