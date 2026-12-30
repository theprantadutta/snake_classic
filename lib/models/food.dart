import 'dart:math';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/models/snake.dart';

/// Append-only: stats, replays and analytics key food by [name], but keep
/// new types at the end anyway so nothing that ever used the index moves.
enum FoodType {
  normal,
  bonus,
  special,

  /// Rare (about 1 spawn in 40), worth 100, gone after
  /// [Food.goldenAppleLifetimeMs]. Dec 2026.
  goldenApple,

  /// Shrinks the snake by [Food.dietBerryShrink] segments (never below
  /// [Food.minSnakeLength]) instead of growing it. Small points. Dec 2026.
  dietBerry;

  /// The three original foods. The "Gourmet" achievement means these.
  static const classicTypes = {normal, bonus, special};

  int get points {
    switch (this) {
      case FoodType.normal:
        return 10;
      case FoodType.bonus:
        return 25;
      case FoodType.special:
        return 50;
      case FoodType.goldenApple:
        return 100;
      case FoodType.dietBerry:
        return 5;
    }
  }

  /// Generated sprite for this food tier — the same art the board draws,
  /// reused in chrome (HUD chip, pause guide) via [PickupIcon] so pickups
  /// look identical everywhere.
  String get spriteAsset {
    switch (this) {
      case FoodType.normal:
        return 'assets/images/food/food_apple.png';
      case FoodType.bonus:
        return 'assets/images/food/food_golden.png';
      case FoodType.special:
        return 'assets/images/food/food_star.png';
      case FoodType.goldenApple:
        return 'assets/images/food/food_golden_apple.png';
      case FoodType.dietBerry:
        return 'assets/images/food/food_diet_berry.png';
    }
  }

  /// Legacy emoji, kept as the [PickupIcon] fallback when the sprite asset
  /// can't load.
  String get emoji {
    switch (this) {
      case FoodType.normal:
        return '🍎';
      case FoodType.bonus:
        return '✨';
      case FoodType.special:
        return '⭐';
      case FoodType.goldenApple:
        return '🍏';
      case FoodType.dietBerry:
        return '🫐';
    }
  }
}

class Food {
  final Position position;
  final FoodType type;
  final DateTime createdAt;

  Food({
    required this.position,
    this.type = FoodType.normal,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  static Position generateRandomPosition(
    int boardWidth,
    int boardHeight,
    Snake snake, {
    Set<Position> blocked = const {},
  }) {
    final random = Random();
    // Bounded retry mirrors PowerUp.generateRandom — on a near-full late-game
    // board the random walk could theoretically spin forever; cap attempts
    // then deterministically scan for the first free cell.
    for (var attempt = 0; attempt < 64; attempt++) {
      final candidate = Position(
        random.nextInt(boardWidth),
        random.nextInt(boardHeight),
      );
      if (!snake.occupiesPosition(candidate) && !blocked.contains(candidate)) {
        return candidate;
      }
    }
    for (var x = 0; x < boardWidth; x++) {
      for (var y = 0; y < boardHeight; y++) {
        final fallback = Position(x, y);
        if (!snake.occupiesPosition(fallback) && !blocked.contains(fallback)) {
          return fallback;
        }
      }
    }
    return Position(0, 0);
  }

  /// How long a golden apple stays on the board.
  static const int goldenAppleLifetimeMs = 6000;

  /// How long a diet berry stays on the board.
  static const int dietBerryLifetimeMs = 12000;

  /// Segments a diet berry removes.
  static const int dietBerryShrink = 3;

  /// A diet berry never takes the snake below this length.
  static const int minSnakeLength = 3;

  /// A diet berry only spawns when the snake is at least this long, so
  /// eating one always shrinks it.
  static const int dietBerryMinLength = minSnakeLength + dietBerryShrink;

  static Food generateRandom(
    int boardWidth,
    int boardHeight,
    Snake snake, {
    bool isPremium = false,
    double goldenAppleChance = 0,
    double dietBerryChance = 0,
    Set<Position> blocked = const {},
    Random? random,
  }) {
    final position = generateRandomPosition(
      boardWidth,
      boardHeight,
      snake,
      blocked: blocked,
    );
    random ??= Random();

    // The Dec 2026 foods roll first, on their own die, so the original
    // special / bonus / normal split below is unchanged when they're off.
    final roll = random.nextDouble();
    if (roll < goldenAppleChance) {
      return Food(position: position, type: FoodType.goldenApple);
    }
    if (snake.length >= dietBerryMinLength &&
        roll < goldenAppleChance + dietBerryChance) {
      return Food(position: position, type: FoodType.dietBerry);
    }

    FoodType type = FoodType.normal;
    final chance = random.nextDouble();

    // Base rate: 8% special (50pt star), 10% bonus (25pt), 82% normal (10pt).
    // Pro subscribers get a 50% boost to the special-food rate (8% -> 12%),
    // surfacing the rare 50pt target more often. Bonus rate is unchanged so
    // the bump is felt specifically on the "wow" tier.
    final specialThreshold = isPremium ? 0.12 : 0.08;
    final bonusThreshold = specialThreshold + 0.10;
    if (chance < specialThreshold) {
      type = FoodType.special;
    } else if (chance < bonusThreshold) {
      type = FoodType.bonus;
    }

    return Food(position: position, type: type);
  }

  bool get isExpired {
    if (type == FoodType.normal) return false;

    final expiration = switch (type) {
      FoodType.special => 10000,
      FoodType.goldenApple => goldenAppleLifetimeMs,
      FoodType.dietBerry => dietBerryLifetimeMs,
      _ => 15000,
    }; // milliseconds
    return DateTime.now().difference(createdAt).inMilliseconds > expiration;
  }
}
