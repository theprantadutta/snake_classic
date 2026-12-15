import 'dart:math';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/models/snake.dart';
import 'package:material_ui/material_ui.dart';

enum PowerUpType {
  speedBoost,
  invincibility,
  scoreMultiplier,
  slowMotion,
  // Dec 2026. Append-only: stats and replays key power-ups by [name].
  magnet,
  rewind;

  /// The four power-ups from before Dec 2026. Variety Pack counts these
  /// only, and they are all a run gets when the new ones are off.
  static const classicTypes = {
    PowerUpType.speedBoost,
    PowerUpType.invincibility,
    PowerUpType.scoreMultiplier,
    PowerUpType.slowMotion,
  };

  String get name {
    switch (this) {
      case PowerUpType.speedBoost:
        return 'Speed Boost';
      case PowerUpType.invincibility:
        return 'Invincibility';
      case PowerUpType.scoreMultiplier:
        return 'Score Multiplier';
      case PowerUpType.slowMotion:
        return 'Slow Motion';
      case PowerUpType.magnet:
        return 'Magnet';
      case PowerUpType.rewind:
        return 'Rewind';
    }
  }

  String get description {
    switch (this) {
      case PowerUpType.speedBoost:
        return 'Increases snake speed for 7 seconds';
      case PowerUpType.invincibility:
        return 'Pass through walls and yourself for 6 seconds';
      case PowerUpType.scoreMultiplier:
        return 'Double points for 10 seconds';
      case PowerUpType.slowMotion:
        return 'Slows down game for precise control (8 seconds)';
      case PowerUpType.magnet:
        return 'Pulls nearby food into your mouth';
      case PowerUpType.rewind:
        return 'Crash once and go back 2 seconds';
    }
  }

  String get icon {
    switch (this) {
      case PowerUpType.speedBoost:
        return '⚡';
      case PowerUpType.invincibility:
        return '🛡️';
      case PowerUpType.scoreMultiplier:
        return '💰';
      case PowerUpType.slowMotion:
        return '🐌';
      case PowerUpType.magnet:
        return '🧲';
      case PowerUpType.rewind:
        return '⏪';
    }
  }

  /// Generated token sprite for this power-up — the same art the board
  /// draws, reused in chrome (HUD ring, pause guide) via [PickupIcon] so
  /// pickups look identical everywhere.
  String get spriteAsset {
    switch (this) {
      case PowerUpType.speedBoost:
        return 'assets/images/powerups/powerup_speed.png';
      case PowerUpType.invincibility:
        return 'assets/images/powerups/powerup_shield.png';
      case PowerUpType.scoreMultiplier:
        return 'assets/images/powerups/powerup_coin.png';
      case PowerUpType.slowMotion:
        return 'assets/images/powerups/powerup_slow.png';
      case PowerUpType.magnet:
        return 'assets/images/powerups/powerup_magnet.png';
      case PowerUpType.rewind:
        return 'assets/images/powerups/powerup_rewind.png';
    }
  }

  Color get color {
    switch (this) {
      case PowerUpType.speedBoost:
        return Colors.yellow;
      case PowerUpType.invincibility:
        return Colors.blue;
      case PowerUpType.scoreMultiplier:
        return Colors.green;
      case PowerUpType.slowMotion:
        return Colors.purple;
      case PowerUpType.magnet:
        return Colors.redAccent;
      case PowerUpType.rewind:
        return Colors.lightBlueAccent;
    }
  }

  /// How long the effect lasts once collected.
  ///
  /// Raised roughly a third from 7/6/10/8. At the normal 300ms tick the old
  /// invincibility was twenty ticks — long enough to notice it had started
  /// and not much more. These are still short by design: they are the free
  /// power-ups, and the premium ones in [PremiumPowerUpType] run 10-30s.
  Duration get duration {
    switch (this) {
      case PowerUpType.speedBoost:
        return const Duration(seconds: 9);
      case PowerUpType.invincibility:
        return const Duration(seconds: 8);
      case PowerUpType.scoreMultiplier:
        return const Duration(seconds: 13);
      case PowerUpType.slowMotion:
        return const Duration(seconds: 10);
      case PowerUpType.magnet:
        return const Duration(seconds: 10);
      // Not timed: held until a crash (GameState.rewindReady).
      case PowerUpType.rewind:
        return Duration.zero;
    }
  }

  int get rarity {
    switch (this) {
      case PowerUpType.speedBoost:
        return 3; // Common
      case PowerUpType.invincibility:
        return 1; // Rare
      case PowerUpType.scoreMultiplier:
        return 2; // Uncommon
      case PowerUpType.slowMotion:
        return 2; // Uncommon
      case PowerUpType.magnet:
        return 2; // Uncommon
      case PowerUpType.rewind:
        return 1; // Rare, and at most one per run
    }
  }
}

class PowerUp {
  final Position position;
  final PowerUpType type;
  final DateTime createdAt;
  /// Pause-time snapshot — see [ActivePowerUp.pausedAt]. When set, every
  /// time-related getter treats this as the effective "now" so the
  /// on-board power-up's 20s expiration countdown freezes while the game
  /// is paused.
  final DateTime? pausedAt;

  PowerUp({
    required this.position,
    required this.type,
    DateTime? createdAt,
    this.pausedAt,
  }) : createdAt = createdAt ?? DateTime.now();

  DateTime get _effectiveNow => pausedAt ?? DateTime.now();

  static Position generateRandomPosition(
    int boardWidth,
    int boardHeight,
    Snake snake, {
    Position? foodPosition,
    Iterable<Position> foodPositions = const [],
  }) {
    final random = Random();
    final blocked = <Position>{
      ?foodPosition,
      ...foodPositions,
    };
    Position newPosition;

    // Bounded retries — on a fully-occupied board, fall through and accept
    // whatever was generated so the caller doesn't deadlock.
    for (var attempt = 0; attempt < 64; attempt++) {
      newPosition = Position(
        random.nextInt(boardWidth),
        random.nextInt(boardHeight),
      );
      if (!snake.occupiesPosition(newPosition) &&
          !blocked.contains(newPosition)) {
        return newPosition;
      }
    }
    return Position(random.nextInt(boardWidth), random.nextInt(boardHeight));
  }

  static PowerUp? generateRandom(
    int boardWidth,
    int boardHeight,
    Snake snake, {
    Position? foodPosition,
    Iterable<Position> foodPositions = const [],
    Set<PowerUpType> types = PowerUpType.classicTypes,
    Random? random,
  }) {
    random ??= Random();

    final position = generateRandomPosition(
      boardWidth,
      boardHeight,
      snake,
      foodPosition: foodPosition,
      foodPositions: foodPositions,
    );

    // Select power-up type based on rarity
    // Enum order, filtered, so the classic four roll exactly as before.
    final pool = PowerUpType.values.where(types.contains).toList();
    if (pool.isEmpty) return null;
    final totalRarity = pool.fold(0, (sum, type) => sum + type.rarity);
    final randomValue = random.nextInt(totalRarity);

    int currentValue = 0;
    for (final type in pool) {
      currentValue += type.rarity;
      if (randomValue < currentValue) {
        return PowerUp(position: position, type: type);
      }
    }

    return PowerUp(position: position, type: PowerUpType.speedBoost);
  }

  /// How long an uncollected power-up sits on the board before it vanishes.
  ///
  /// Was 20, and was written as a bare literal in two places that had to
  /// agree — [isExpired] and [secondsRemaining] — which is one edit away from
  /// a countdown that reaches zero while the pickup is still collectable.
  static const Duration boardLifetime = Duration(seconds: 26);

  bool get isExpired {
    return _effectiveNow.difference(createdAt) > boardLifetime;
  }

  // Time remaining before expiration
  int get secondsRemaining {
    final elapsed = _effectiveNow.difference(createdAt).inSeconds;
    return (boardLifetime.inSeconds - elapsed)
        .clamp(0, boardLifetime.inSeconds);
  }

  // Returns true if power-up is about to expire (last 5 seconds)
  bool get isExpiringSoon {
    return secondsRemaining <= 5 && secondsRemaining > 0;
  }

  // Warning intensity from 0.0 (5 seconds left) to 1.0 (0 seconds left)
  double get warningIntensity {
    if (!isExpiringSoon) return 0.0;
    return 1.0 - (secondsRemaining / 5.0);
  }

  double get pulsePhase {
    // Create a pulsing animation effect
    final secondsSinceCreated =
        _effectiveNow.difference(createdAt).inMilliseconds / 1000.0;
    return (sin(secondsSinceCreated * 3.0) + 1.0) / 2.0; // 0.0 to 1.0
  }
}

class ActivePowerUp {
  final PowerUpType type;
  final DateTime activatedAt;
  final Duration duration;
  /// When non-null, getters treat this as the effective "now" so the
  /// displayed remaining time freezes while the game is paused. The cubit
  /// populates it in pauseGame and clears it (after shifting activatedAt
  /// forward by the pause duration) in resumeGame. Without this, animation
  /// controllers in the HUD would tick the displayed seconds down even
  /// while gameplay is frozen, since remainingTime is a computed getter
  /// against wall-clock time.
  final DateTime? pausedAt;

  ActivePowerUp({
    required this.type,
    DateTime? activatedAt,
    Duration? duration,
    this.pausedAt,
  }) : activatedAt = activatedAt ?? DateTime.now(),
       duration = duration ?? type.duration;

  DateTime get _effectiveNow => pausedAt ?? DateTime.now();

  bool get isExpired {
    return _effectiveNow.difference(activatedAt) >= duration;
  }

  Duration get remainingTime {
    final elapsed = _effectiveNow.difference(activatedAt);
    final remaining = duration - elapsed;
    return remaining.isNegative ? Duration.zero : remaining;
  }

  double get progress {
    final elapsed = _effectiveNow.difference(activatedAt).inMilliseconds;
    final total = duration.inMilliseconds;
    return (elapsed / total).clamp(0.0, 1.0);
  }
}
