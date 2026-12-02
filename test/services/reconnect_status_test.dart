import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/models/multiplayer_game.dart';
import 'package:snake_classic/services/multiplayer_service.dart';

/// After a reconnect the lobby said "Playing" under a player who had not
/// pressed READY (A24, 2026-12-02). In a lobby a seat is waiting or ready.
void main() {
  PlayerStatus s({
    MultiplayerGameStatus game = MultiplayerGameStatus.waiting,
    bool alive = true,
    bool ready = false,
    bool disconnected = false,
  }) =>
      playerStatusAfterReconnect(
        gameStatus: game,
        isAlive: alive,
        isReady: ready,
        isDisconnected: disconnected,
      );

  test('a lobby seat that has not pressed READY is waiting, not playing', () {
    expect(s(), PlayerStatus.waiting);
  });

  test('a ready lobby seat is ready', () {
    expect(s(ready: true), PlayerStatus.ready);
  });

  test('a seat held for a dropped connection reads as disconnected', () {
    expect(s(disconnected: true), PlayerStatus.disconnected);
    expect(s(ready: true, disconnected: true), PlayerStatus.disconnected);
  });

  test('during a match a live seat is playing, a dead one crashed', () {
    expect(s(game: MultiplayerGameStatus.playing), PlayerStatus.playing);
    expect(s(game: MultiplayerGameStatus.playing, alive: false),
        PlayerStatus.crashed);
  });
}
