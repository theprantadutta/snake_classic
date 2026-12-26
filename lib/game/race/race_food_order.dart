import 'package:snake_classic/game/multiplayer/local_match/match_random.dart';
import 'package:snake_classic/models/food.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/models/snake.dart';

/// The food of a Race Your Best course: food number N is the same in every
/// run with the same [seed], whichever way the snake went before it.
///
/// Each food draws from its own generator, so a skipped cell (the snake was
/// lying on it) or an expired star never shifts the ones after it. The rates
/// are the free player's, on purpose: Pro's better star rate would change the
/// order between two runs of the same player.
class RaceFoodOrder {
  RaceFoodOrder(this.seed);

  final int seed;
  int _next = 0;

  /// Foods handed out so far.
  int get dealt => _next;

  Food next(int boardWidth, int boardHeight, Snake snake) {
    final rng = MatchRandom(seed + (_next + 1) * 0x9E3779B1);
    _next++;
    final roll = rng.nextDouble();
    final type = roll < .08
        ? FoodType.special
        : roll < .18
            ? FoodType.bonus
            : FoodType.normal;
    for (var i = 0; i < 64; i++) {
      final cell = Position(rng.next(boardWidth), rng.next(boardHeight));
      if (!snake.occupiesPosition(cell)) return Food(position: cell, type: type);
    }
    // A nearly full board: the first free cell.
    return Food(
      position: Food.generateRandomPosition(boardWidth, boardHeight, snake),
      type: type,
    );
  }
}
