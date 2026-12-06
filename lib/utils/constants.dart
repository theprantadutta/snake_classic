import 'package:material_ui/material_ui.dart';

/// D-Pad position presets for user preference
/// Which on-screen control is drawn when `dPadEnabled` is on.
///
/// Device-local (Drift `device_preferences`), unlike `dPadEnabled` itself,
/// which is synced: a thumb layout describes the hand and the phone, not
/// the account. Index-stored — never reorder.
enum ControlLayout {
  /// Four arrows: up, down, left, right. The absolute pad.
  dPad,

  /// Two big buttons, one per bottom corner: turn left, turn right,
  /// relative to where the snake is heading. Works blind, both thumbs
  /// resting where they already are on a tall phone, and a relative turn
  /// can never be a reversal — so the single most frustrating rejection
  /// the d-pad produces cannot happen here at all.
  turnButtons,

  /// A floating stick: the thumb lands anywhere in the bar and that point
  /// becomes the centre; a push resolves to the nearest of the four
  /// directions and re-centres, so cornering never needs a lift. Nothing
  /// to aim at. See JoystickTracker for the mapping.
  joystick;

  static ControlLayout fromIndex(int index) =>
      values[index.clamp(0, values.length - 1)];
}

/// How big the on-screen d-pad and turn buttons are drawn. Device-local
/// (a hand and a phone, like [ControlLayout]). Index-stored: never reorder.
///
/// Added in 8.3 after review feedback ("I wish the D-pad could be resized,
/// my fingers are too big"). The factor scales the control's size cap; a
/// bigger control also raises the floor of the control zone, so on a short
/// phone the board gives up a little height to make room.
enum ControlSize {
  small(0.8),
  normal(1.0),
  large(1.25),
  extraLarge(1.5);

  const ControlSize(this.factor);

  final double factor;

  static ControlSize fromIndex(int index) =>
      values[index.clamp(0, values.length - 1)];
}

/// How far a finger travels before a swipe counts as a turn. Device-local.
/// Index-stored: never reorder. [distance] is in logical pixels on a phone
/// (scaled by `uiScale` on tablets).
enum SwipeSensitivity {
  low(24),
  normal(14),
  high(8);

  const SwipeSensitivity(this.distance);

  final double distance;

  static SwipeSensitivity fromIndex(int index) =>
      values[index.clamp(0, values.length - 1)];
}

enum DPadPosition {
  bottomLeft,
  bottomCenter,
  bottomRight;

  String get displayName {
    switch (this) {
      case DPadPosition.bottomLeft:
        return 'Left';
      case DPadPosition.bottomCenter:
        return 'Center';
      case DPadPosition.bottomRight:
        return 'Right';
    }
  }

  String get icon {
    switch (this) {
      case DPadPosition.bottomLeft:
        return '⬅️';
      case DPadPosition.bottomCenter:
        return '⬇️';
      case DPadPosition.bottomRight:
        return '➡️';
    }
  }
}

class BoardSize {
  final int width;
  final int height;
  final String name;
  final String description;
  final bool isPremium;
  final String icon;

  const BoardSize(
    this.width,
    this.height,
    this.name,
    this.description, {
    this.isPremium = false,
    this.icon = '📐',
  });

  /// Stable identifier written to storage: width and height packed as
  /// `w * 1000 + h`. Width alone used to be the key, which was unambiguous
  /// only while every board was square — 20x20 and 20x36 share a width.
  /// See StorageService.saveBoardSize for the full format history.
  int get storageKey => width * 1000 + height;

  /// True when the board is taller than it is wide. These fill a phone's
  /// screen the way a square never can, at the cost of scores that are not
  /// comparable with square-board runs.
  bool get isTall => height > width;

  // Static getters for common board sizes
  static const BoardSize small = BoardSize(
    15,
    15,
    'Small',
    'Quick games, tight spaces',
    icon: '🎯',
  );
  static const BoardSize classic = BoardSize(
    20,
    20,
    'Classic',
    'The original Snake experience',
    icon: '🐍',
  );
  static const BoardSize large = BoardSize(
    25,
    25,
    'Large',
    'More room to grow',
    icon: '📏',
  );
  static const BoardSize huge = BoardSize(
    30,
    30,
    'Huge',
    'Maximum challenge and space',
    icon: '🏟️',
  );

  // All board sizes list
  static const List<BoardSize> all = [small, classic, large, huge];

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BoardSize &&
          runtimeType == other.runtimeType &&
          width == other.width &&
          height == other.height;

  @override
  int get hashCode => width.hashCode ^ height.hashCode;

  @override
  String toString() => '$name (${width}x$height)';

  String get id => '${width}x$height';
}

class GameConstants {
  // Board dimensions
  static const int defaultBoardWidth = 20;
  static const int defaultBoardHeight = 20;

  // Available board sizes
  static const List<BoardSize> availableBoardSizes = [
    BoardSize(15, 15, 'Small', 'Quick games, tight spaces', icon: '🎯'),
    BoardSize(20, 20, 'Classic', 'The original Snake experience', icon: '🐍'),
    BoardSize(25, 25, 'Large', 'More room to grow', icon: '📏'),
    BoardSize(30, 30, 'Huge', 'Maximum challenge and space', icon: '🏟️'),
    // All board sizes are FREE — anyone can pick any size. (The `isPremium`
    // flag is kept on the model for compatibility but is false everywhere.)
    BoardSize(
      35,
      35,
      'Epic',
      'A big board for advanced players',
      icon: '⭐',
    ),
    BoardSize(
      40,
      40,
      'Massive',
      'Enormous board for epic games',
      icon: '🏆',
    ),
    // ---- Tall boards ----
    //
    // Every board above is square, so on a phone the playfield is capped by
    // WIDTH and leaves most of the screen height unused — the board simply
    // cannot grow into it. These match a phone's aspect instead, so the arena
    // fills the screen.
    //
    // Added ALONGSIDE the square sizes rather than replacing them, and never
    // as the default. A taller arena changes how much room you have to
    // manoeuvre, which changes achievable scores — making square and tall runs
    // not meaningfully comparable. Existing high scores and leaderboard
    // entries stay exactly as earned, and a player opts in knowingly.
    BoardSize(
      18,
      32,
      'Tall',
      'Fills a phone screen — more room to run',
      icon: '📱',
    ),
    BoardSize(
      24,
      42,
      'Tall Plus',
      'A bigger phone-shaped arena',
      icon: '🌆',
    ),
    BoardSize(
      50,
      50,
      'Ultimate',
      'The largest possible board',
      icon: '👑',
    ),
  ];

  // Every board size is free now; these partitions are kept for any callers
  // but `premiumBoardSizes` is always empty.
  static List<BoardSize> get freeBoardSizes =>
      availableBoardSizes.where((size) => !size.isPremium).toList();
  static List<BoardSize> get premiumBoardSizes =>
      availableBoardSizes.where((size) => size.isPremium).toList();

  // Game timing
  static const int initialGameSpeed = 300; // milliseconds
  static const int minGameSpeed = 100;
  static const int maxGameSpeed = 500;

  // === UI Layout Constants ===
  static const double containerMargin = 8.0;
  static const double smallScreenThreshold = 700.0;
  static const double defaultHorizontalPadding = 12.0;
  static const double smallScreenPadding = 8.0;
  static const double largeScreenPadding = 16.0;
  static const double gameBoardBorderWidth = 3.0;
  static const double gestureIndicatorSize = 70.0;

  // === Combo Constants ===
  // Game-time (ticks x tick duration) the snake can go without eating
  // before the combo streak breaks back to 0. Zen mode is exempt.
  // ~6s is roughly 1.5 board crossings early game — generous enough
  // that deliberate routing to the next food keeps the streak alive,
  // tight enough that the 3x multiplier stays earned, not permanent.
  static const int comboDecayMs = 6000;

  // === Swipe Detection Constants ===
  static const double swipeMinDelta = 2.0;
  static const double swipeMinVelocity = 300.0;
  static const int swipeSpamPreventionMs = 50;
  static const int swipeSameDirectionThresholdMs = 150;

  // === Animation Constants ===
  static const double gridBackgroundSize = 30.0;
  static const int colorCycleIntervalMs = 500;
  static const int sparkleAnimationSpeedMs = 200;

  // === Safe Zone Warning Constants ===
  static const int wallWarningThreshold = 2; // cells from wall to start warning
  static const double wallWarningMaxIntensity = 0.8;

  // === Power-Up Constants ===
  static const int powerUpExpirationWarningSeconds = 5;
  static const int powerUpSpawnIntervalSeconds = 25;
  static const int powerUpExpirationSeconds = 20;

  // === Crash Feedback Special Modes ===
  static const int crashFeedbackUntilTap = -1; // marker for "until I tap" mode
  static const int crashFeedbackSkip = 0; // marker for "skip entirely" mode

  // Crash feedback duration options (includes special modes)
  // crashFeedbackSkip (0s) = skip entirely, crashFeedbackUntilTap (-1s) = wait for tap
  static const List<Duration> availableCrashFeedbackDurations = [
    Duration(seconds: 0), // Skip entirely
    Duration(seconds: 1),
    Duration(seconds: 2),
    Duration(seconds: 3),
    Duration(seconds: 5),
    Duration(seconds: -1), // Until I tap (negative duration as marker)
  ];
  static const Duration defaultCrashFeedbackDuration = Duration(seconds: 3);

  /// Gets a user-friendly label for crash feedback duration
  static String getCrashFeedbackLabel(Duration duration) {
    if (duration.inSeconds == crashFeedbackSkip) return 'Skip';
    if (duration.inSeconds == crashFeedbackUntilTap) return 'Until Tap';
    return '${duration.inSeconds}s';
  }

  // Scoring
  static const int baseScore = 10;
  static const int bonusScore = 25;
  static const int specialScore = 50;

  // Colors - Classic Theme
  //
  // Pulled toward the logo rather than the Game Boy DMG palette it started
  // as. Sampling the logo gives lime #B0E000 and gold #F0C000; the old
  // values sat at two-thirds that brightness (#8BAC0F is V=0.67 against the
  // logo lime's 0.88), which is why the artwork read as vivid and every
  // control around it read as washed out.
  //
  // The background stays put: it is the flutter_native_splash colour, so
  // moving it would put a visible seam between the splash and the first
  // frame of the app.
  static const Color classicBackground = Color(0xFF0F380F);
  static const Color classicSnake = Color(0xFFAEDC10);
  // Was identical to classicSnake. Food itself is drawn from a sprite, so
  // this is not the apple's colour — it is the glow, particle and trail
  // colour around it, plus the procedural shape used if a sprite fails to
  // load. Lime made all of that read as more snake; the logo's gold is
  // warmer, closer to the apple art, and unmistakably not the body.
  static const Color classicFood = Color(0xFFF5C518);
  static const Color classicBorder = Color(0xFFBFEA3A);

  // Colors - Modern Theme: deep navy under an aurora mesh (ThemeScene),
  // cyan snake, coral food, violet accent (2026-11).
  static const Color modernBackground = Color(0xFF0E1633);
  static const Color modernSnake = Color(0xFF4FC8F7); // Bright cyan-blue
  static const Color modernFood = Color(0xFFFF6B6B); // Coral
  static const Color modernAccent = Color(0xFF8C7CFF); // Aurora violet

  // Colors - Neon Theme (Enhanced)
  static const Color neonBackground = Color(0xFF0a0a0a);
  static const Color neonSnake = Color(0xFF00ffff); // Electric cyan
  static const Color neonFood = Color(0xFFff1493); // Deep pink
  static const Color neonGlow = Color(0xFF00ff00); // Pure lime green

  // Colors - Retro Theme (80s arcade — bright neon-orange on near-black,
  // intentionally distinct from Desert's earthy palette).
  static const Color retroBackground = Color(0xFF170914); // Plum-black CRT night
  static const Color retroSnake = Color(0xFFFF6A00); // Bright neon orange
  static const Color retroFood = Color(0xFFFFE81A); // Arcade yellow
  static const Color retroAccent = Color(0xFFFF1F4F); // Hot pink — arcade marquee glow

  // Colors - Space Theme
  static const Color spaceBackground = Color(0xFF0B0C2A); // Deep space blue
  static const Color spaceSnake = Color(0xFFC07BFF); // Luminous orchid (was 0xFF9932CC: too dark on the nebula)
  static const Color spaceFood = Color(0xFF3CF0E0); // Bright turquoise
  static const Color spaceAccent = Color(0xFF5B8CFF); // Bright royal blue

  // Colors - Ocean Theme
  static const Color oceanBackground = Color(0xFF001B3D); // Deep ocean blue
  static const Color oceanSnake = Color(0xFF20B2AA); // Light sea green
  static const Color oceanFood = Color(0xFFFF7F50); // Coral
  static const Color oceanAccent = Color(0xFF4682B4); // Steel blue

  // Colors - Cyberpunk Theme
  static const Color cyberpunkBackground = Color(0xFF0D0221); // Deep midnight purple
  static const Color cyberpunkSnake = Color(0xFFFF003C); // Neon red/magenta
  static const Color cyberpunkFood = Color(0xFFFCEE0A); // Electric yellow
  static const Color cyberpunkAccent = Color(0xFFB537F2); // Vivid purple

  // Colors - Forest Theme (rich emerald jungle — vivid green snake on
  // deep forest, distinct from Classic's pale Game Boy yellow-green).
  // Night-forest blue-green (was 0xFF0D2818): matches the moonlit scene
  // backdrop, and the cooler tone lets the emerald snake stand out.
  static const Color forestBackground = Color(0xFF0B1F22); // Moonlit forest night
  static const Color forestSnake = Color(0xFF2ECC71); // Vivid emerald
  static const Color forestFood = Color(0xFFDC143C); // Crimson berry
  static const Color forestAccent = Color(0xFFF1C40F); // Sunlit-canopy gold

  // Colors - Desert Theme (Southwestern — terracotta canyon with cactus
  // teal food, intentionally separated from Retro's arcade orange).
  // Dusk plum (was terracotta 0xFF3D1F0E): matches the dune-dusk scene
  // backdrop around the board, and golden sand pops harder on it.
  static const Color desertBackground = Color(0xFF2C1828); // Desert dusk
  // Brightened from Peru brown (0xFFCD853F): brown-on-terracotta was the
  // muddiest snake/background pairing in the catalog — golden sand keeps
  // the identity and pops at speed.
  static const Color desertSnake = Color(0xFFEDAA4E); // Golden sand rattlesnake
  static const Color desertFood = Color(0xFF5FCBC9); // Cactus turquoise (prickly pear bloom)
  static const Color desertAccent = Color(0xFFE8B894); // Sun-bleached sandy peach

  // Colors - Crystal Theme (icy prismatic — pale crystalline snake on
  // deep amethyst with a rose-quartz food, distinct from Space's cosmic
  // purple-on-navy palette).
  static const Color crystalBackground = Color(0xFF1A0033); // Deep amethyst
  static const Color crystalSnake = Color(0xFFB0E0E6); // Powder-blue ice crystal
  // Saturated from rose-quartz pastel (0xFFFFB6C1): snake and food were
  // both pale pastels of similar luminance — indistinguishable at speed.
  static const Color crystalFood = Color(0xFFFF4D9E); // Magenta quartz
  static const Color crystalAccent = Color(0xFFE6E6FA); // Lavender shimmer

  // Colors - Miami Nights (limited event theme, Nov 2026). Generic retro
  // sunset: hot-pink snake fading to orange, neon aqua, dusk violet.
  // Name and look are deliberately generic; never tie it to any other
  // game's name, logo, lettering or art.
  // The board and menus also get MiamiNightsScene (sunset, sun, palms).
  static const Color miamiNightsBackground = Color(0xFF2E0B50); // Dusk violet
  static const Color miamiNightsSnake = Color(0xFFFF4FA3); // Hot flamingo pink
  static const Color miamiNightsFood = Color(0xFF2DE2E6); // Neon aqua
  static const Color miamiNightsAccent = Color(0xFFFF9E44); // Sunset orange

  // Colors - Sleighther (limited free winter theme, Dec 15 2026 - Jan 1
  // 2027). Winter-night navy, holly-mint accents, bauble-red food, string-
  // light gold. The snake itself wears a red-and-cream stripe
  // (SleightherThemeScene.snakeStyle); this "snake" colour is the UI accent.
  static const Color sleightherBackground = Color(0xFF0C1A33); // Winter night
  static const Color sleightherSnake = Color(0xFF74E3AE); // Holly mint
  static const Color sleightherFood = Color(0xFFE8323F); // Bauble red
  static const Color sleightherAccent = Color(0xFFFFC94D); // String-light gold

  // Animation durations
  static const Duration shortAnimation = Duration(milliseconds: 150);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);

  // UI dimensions
  static const double cellSize = 20.0;
  static const double borderWidth = 2.0;
  static const double borderRadius = 4.0;

  // Crash feedback timing
  static const Duration crashFeedbackDuration = Duration(seconds: 5);

  // Storage keys
  static const String highScoreKey = 'high_score';
  static const String selectedThemeKey = 'selected_theme';
  static const String soundEnabledKey = 'sound_enabled';
  static const String musicEnabledKey = 'music_enabled';
  static const String achievementsKey = 'achievements';
  static const String boardSizeKey = 'board_size';
  static const String crashFeedbackDurationKey = 'crash_feedback_duration';
  // statisticsKey ('game_statistics') retired — stats are Drift-first via
  // `gameDao.getStatisticsAsJson()` / `updateStatisticsFromJson()`. No
  // SharedPreferences blob is read or written for stats anymore.
  static const String trailSystemEnabledKey = 'trail_system_enabled';
}

enum GameTheme {
  classic,
  modern,
  neon,
  retro,
  space,
  ocean,
  cyberpunk,
  forest,
  desert,
  crystal,

  /// Limited event theme. The selected theme is stored and synced by index
  /// (older builds clamp an unknown index), so never reorder: new themes are
  /// appended AFTER this one.
  miamiNights,

  /// Limited free winter theme (Dec 15 2026 - Jan 1 2027, local, server-
  /// tunable; see SleightherWindow). Hidden outside its window. Appended
  /// last for the index rule above.
  sleighther;

  String get name {
    switch (this) {
      case GameTheme.classic:
        return 'Classic';
      case GameTheme.modern:
        return 'Modern';
      case GameTheme.neon:
        return 'Neon';
      case GameTheme.retro:
        return 'Retro';
      case GameTheme.space:
        return 'Space';
      case GameTheme.ocean:
        return 'Ocean';
      case GameTheme.cyberpunk:
        return 'Cyberpunk';
      case GameTheme.forest:
        return 'Forest';
      case GameTheme.desert:
        return 'Desert';
      case GameTheme.crystal:
        return 'Crystal';
      case GameTheme.miamiNights:
        return 'Miami Nights';
      case GameTheme.sleighther:
        return 'Sleighther';
    }
  }

  Color get backgroundColor {
    switch (this) {
      case GameTheme.classic:
        return GameConstants.classicBackground;
      case GameTheme.modern:
        return GameConstants.modernBackground;
      case GameTheme.neon:
        return GameConstants.neonBackground;
      case GameTheme.retro:
        return GameConstants.retroBackground;
      case GameTheme.space:
        return GameConstants.spaceBackground;
      case GameTheme.ocean:
        return GameConstants.oceanBackground;
      case GameTheme.cyberpunk:
        return GameConstants.cyberpunkBackground;
      case GameTheme.forest:
        return GameConstants.forestBackground;
      case GameTheme.desert:
        return GameConstants.desertBackground;
      case GameTheme.crystal:
        return GameConstants.crystalBackground;
      case GameTheme.miamiNights:
        return GameConstants.miamiNightsBackground;
      case GameTheme.sleighther:
        return GameConstants.sleightherBackground;
    }
  }

  Color get snakeColor {
    switch (this) {
      case GameTheme.classic:
        return GameConstants.classicSnake;
      case GameTheme.modern:
        return GameConstants.modernSnake;
      case GameTheme.neon:
        return GameConstants.neonSnake;
      case GameTheme.retro:
        return GameConstants.retroSnake;
      case GameTheme.space:
        return GameConstants.spaceSnake;
      case GameTheme.ocean:
        return GameConstants.oceanSnake;
      case GameTheme.cyberpunk:
        return GameConstants.cyberpunkSnake;
      case GameTheme.forest:
        return GameConstants.forestSnake;
      case GameTheme.desert:
        return GameConstants.desertSnake;
      case GameTheme.crystal:
        return GameConstants.crystalSnake;
      case GameTheme.miamiNights:
        return GameConstants.miamiNightsSnake;
      case GameTheme.sleighther:
        return GameConstants.sleightherSnake;
    }
  }

  Color get foodColor {
    switch (this) {
      case GameTheme.classic:
        return GameConstants.classicFood;
      case GameTheme.modern:
        return GameConstants.modernFood;
      case GameTheme.neon:
        return GameConstants.neonFood;
      case GameTheme.retro:
        return GameConstants.retroFood;
      case GameTheme.space:
        return GameConstants.spaceFood;
      case GameTheme.ocean:
        return GameConstants.oceanFood;
      case GameTheme.cyberpunk:
        return GameConstants.cyberpunkFood;
      case GameTheme.forest:
        return GameConstants.forestFood;
      case GameTheme.desert:
        return GameConstants.desertFood;
      case GameTheme.crystal:
        return GameConstants.crystalFood;
      case GameTheme.miamiNights:
        return GameConstants.miamiNightsFood;
      case GameTheme.sleighther:
        return GameConstants.sleightherFood;
    }
  }

  Color get accentColor {
    switch (this) {
      case GameTheme.classic:
        return GameConstants.classicBorder;
      case GameTheme.modern:
        return GameConstants.modernAccent;
      case GameTheme.neon:
        return GameConstants.neonGlow;
      case GameTheme.retro:
        return GameConstants.retroAccent;
      case GameTheme.space:
        return GameConstants.spaceAccent;
      case GameTheme.ocean:
        return GameConstants.oceanAccent;
      case GameTheme.cyberpunk:
        return GameConstants.cyberpunkAccent;
      case GameTheme.forest:
        return GameConstants.forestAccent;
      case GameTheme.desert:
        return GameConstants.desertAccent;
      case GameTheme.crystal:
        return GameConstants.crystalAccent;
      case GameTheme.miamiNights:
        return GameConstants.miamiNightsAccent;
      case GameTheme.sleighther:
        return GameConstants.sleightherAccent;
    }
  }

  Color get primaryColor {
    switch (this) {
      case GameTheme.classic:
        return GameConstants.classicSnake;
      case GameTheme.modern:
        return GameConstants.modernSnake;
      case GameTheme.neon:
        return GameConstants.neonSnake;
      case GameTheme.retro:
        return GameConstants.retroSnake;
      case GameTheme.space:
        return GameConstants.spaceSnake;
      case GameTheme.ocean:
        return GameConstants.oceanSnake;
      case GameTheme.cyberpunk:
        return GameConstants.cyberpunkSnake;
      case GameTheme.forest:
        return GameConstants.forestSnake;
      case GameTheme.desert:
        return GameConstants.desertSnake;
      case GameTheme.crystal:
        return GameConstants.crystalSnake;
      case GameTheme.miamiNights:
        return GameConstants.miamiNightsSnake;
      case GameTheme.sleighther:
        return GameConstants.sleightherSnake;
    }
  }

  Color get textColor {
    switch (this) {
      case GameTheme.classic:
      case GameTheme.modern:
      case GameTheme.retro:
        return Colors.black87;
      case GameTheme.neon:
      case GameTheme.space:
      case GameTheme.cyberpunk:
      case GameTheme.crystal:
      case GameTheme.miamiNights:
      case GameTheme.sleighther:
        return Colors.white;
      case GameTheme.ocean:
      case GameTheme.forest:
        return Colors.white70;
      case GameTheme.desert:
        return Colors.black54;
    }
  }

  Color get cardColor {
    switch (this) {
      case GameTheme.classic:
        return Colors.white;
      case GameTheme.modern:
        return Colors.grey.shade100;
      case GameTheme.neon:
        return Colors.black12;
      case GameTheme.retro:
        return Colors.brown.shade100;
      case GameTheme.space:
        return Colors.indigo.shade900;
      case GameTheme.ocean:
        return Colors.blue.shade900;
      case GameTheme.cyberpunk:
        return Colors.purple.shade900;
      case GameTheme.forest:
        return Colors.green.shade900;
      case GameTheme.desert:
        return Colors.orange.shade100;
      case GameTheme.crystal:
        return Colors.purple.shade100;
      case GameTheme.miamiNights:
        return Colors.deepPurple.shade900;
      case GameTheme.sleighther:
        return Colors.indigo.shade900;
    }
  }

  /// Whether this theme is a Pro / IAP-gated premium theme. The premium set
  /// matches the ProductCatalog.Themes entries on the backend (six themes
  /// included with the Pro subscription). Used by `AppBackground` to render
  /// distinctive theme-specific decoration layers so paying users see a
  /// meaningful visual upgrade over the free themes.
  bool get isPremium {
    switch (this) {
      case GameTheme.space:
      case GameTheme.ocean:
      case GameTheme.cyberpunk:
      case GameTheme.forest:
      case GameTheme.desert:
      case GameTheme.crystal:
      case GameTheme.miamiNights:
        return true;
      case GameTheme.classic:
      case GameTheme.modern:
      case GameTheme.neon:
      case GameTheme.retro:
      // Free for everyone inside its window, hidden outside it.
      case GameTheme.sleighther:
        return false;
    }
  }
}

/// Starting-speed preset, chosen by the player and independent of [GameMode].
///
/// Only the STARTING tick is affected — the per-level ramp stays owned by
/// [GameMode.speedIncreaseRate], so Speed Challenge still accelerates harder
/// than Classic at every difficulty. Easy is a gentler on-ramp rather than a
/// permanently slower game: at the default ramp it converges on Normal's
/// starting pace by around level 9.
///
/// [normal] deliberately keeps the historical 300ms base so existing players
/// feel no change and old high scores stay comparable.
enum Difficulty {
  easy,
  normal,
  hard;

  /// Tick duration in milliseconds at level 1, before any power-up modifiers.
  int get baseSpeed {
    switch (this) {
      case Difficulty.easy:
        return 380;
      case Difficulty.normal:
        return 300;
      case Difficulty.hard:
        return 220;
    }
  }

  String get label {
    switch (this) {
      case Difficulty.easy:
        return 'Easy';
      case Difficulty.normal:
        return 'Normal';
      case Difficulty.hard:
        return 'Hard';
    }
  }

  String get description {
    switch (this) {
      case Difficulty.easy:
        return 'A slower snake to start. Scores stay off the leaderboards.';
      case Difficulty.normal:
        return 'The original Snake Classic pace.';
      case Difficulty.hard:
        return 'Starts fast and only gets faster.';
    }
  }

  String get icon {
    switch (this) {
      case Difficulty.easy:
        return '🌱';
      case Difficulty.normal:
        return '🐍';
      case Difficulty.hard:
        return '🔥';
    }
  }

  /// Whether runs at this difficulty may be submitted to the global and
  /// friends leaderboards. Easy is practice: it still earns coins, XP,
  /// achievements and a local high score, but a 380ms start would otherwise
  /// sit above every score the boards were built from.
  bool get postsToLeaderboard => this != Difficulty.easy;

  static Difficulty fromIndex(int index) =>
      index >= 0 && index < Difficulty.values.length
      ? Difficulty.values[index]
      : Difficulty.normal;
}

enum GameMode {
  classic,
  zen,
  speedChallenge,
  multiFood,
  survival,
  timeAttack,
  powerUpMadness,
  perfectGame;

  String get name {
    switch (this) {
      case GameMode.classic:
        return 'Classic';
      case GameMode.zen:
        return 'Zen Mode';
      case GameMode.speedChallenge:
        return 'Speed Challenge';
      case GameMode.multiFood:
        return 'Multi-Food';
      case GameMode.survival:
        return 'Survival';
      case GameMode.timeAttack:
        return 'Time Attack';
      case GameMode.powerUpMadness:
        return 'Power-Up Madness';
      case GameMode.perfectGame:
        return 'Perfect Game';
    }
  }

  /// The value the BACKEND expects for this mode — its `GameMode` enum
  /// member name (SnakeClassic.Domain.Enums.GameMode).
  ///
  /// This exists because [name] above is overridden to return a DISPLAY
  /// label: 'Zen Mode', 'Multi-Food', 'Power-Up Madness'. Those are not
  /// parseable by the server, and the failure is silent — the score
  /// handlers do `Enum.TryParse(value, true, out var mode)` with a
  /// `gameMode = GameMode.Classic` fallback, so every non-classic run
  /// would have been recorded as Classic with no error anywhere.
  ///
  /// Overriding `name` also shadows Dart's built-in enum `.name`, so
  /// there is no way to get the constant's identifier back at a call
  /// site. Hence an explicit map rather than a derived one.
  String get wireName {
    switch (this) {
      case GameMode.classic:
        return 'Classic';
      case GameMode.zen:
        return 'Zen';
      case GameMode.speedChallenge:
        return 'SpeedChallenge';
      case GameMode.multiFood:
        return 'MultiFood';
      case GameMode.survival:
        return 'Survival';
      case GameMode.timeAttack:
        return 'TimeAttack';
      case GameMode.powerUpMadness:
        return 'PowerUpMadness';
      case GameMode.perfectGame:
        return 'PerfectGame';
    }
  }

  String get description {
    switch (this) {
      case GameMode.classic:
        return 'The classic Snake game with walls';
      case GameMode.zen:
        return 'No walls - snake wraps around the screen';
      case GameMode.speedChallenge:
        return 'Speed increases rapidly for maximum challenge';
      case GameMode.multiFood:
        return 'Multiple food items appear at once';
      case GameMode.survival:
        return 'Survive as long as possible with limited lives';
      case GameMode.timeAttack:
        return 'Score as much as possible in limited time';
      case GameMode.powerUpMadness:
        return 'Power-ups spawn far more often — embrace the chaos';
      case GameMode.perfectGame:
        return 'Never cross your own trail. One step on a visited cell ends the run.';
    }
  }

  String get icon {
    switch (this) {
      case GameMode.classic:
        return '🐍';
      case GameMode.zen:
        return '🧘';
      case GameMode.speedChallenge:
        return '⚡';
      case GameMode.multiFood:
        return '🍎';
      case GameMode.survival:
        return '❤️';
      case GameMode.timeAttack:
        return '⏰';
      case GameMode.powerUpMadness:
        return '✨';
      case GameMode.perfectGame:
        return '🎯';
    }
  }

  // Game modes are uniformly free — premium subscription does not gate any
  // specific mode. Selection lives in Settings; the store no longer surfaces
  // a "Modes" tab.

  Duration? get timeLimit {
    switch (this) {
      case GameMode.timeAttack:
        return const Duration(minutes: 3);
      default:
        return null;
    }
  }

  int get initialLives {
    switch (this) {
      case GameMode.survival:
        return 3;
      default:
        return 1;
    }
  }

  bool get hasWalls {
    switch (this) {
      case GameMode.zen:
        return false;
      default:
        return true;
    }
  }

  bool get hasMultipleFood {
    switch (this) {
      case GameMode.multiFood:
        return true;
      default:
        return false;
    }
  }

  int get speedIncreaseRate {
    switch (this) {
      case GameMode.speedChallenge:
        return 15; // Faster speed increase
      case GameMode.timeAttack:
        return 20; // Very fast speed increase
      default:
        return 10; // Normal speed increase
    }
  }

  // Per-mode power-up spawn override. Returns null to fall back to
  // GameConstants.powerUpSpawnIntervalSeconds.
  int? get powerUpSpawnIntervalSecondsOverride {
    switch (this) {
      case GameMode.powerUpMadness:
        return 8;
      default:
        return null;
    }
  }

  // Per-mode power-up spawn probability override (0.0–1.0). Null falls back
  // to the default 0.5 chance inside _trySpawnPowerUp.
  double? get powerUpSpawnChanceOverride {
    switch (this) {
      case GameMode.powerUpMadness:
        return 0.9;
      default:
        return null;
    }
  }

  // PerfectGame rule: the snake's head must never re-enter any cell its
  // body has previously occupied. The cubit tracks visited cells in a Set
  // and crashes the run when this returns true and the head re-enters one.
  bool get enforcesNoRevisit {
    switch (this) {
      case GameMode.perfectGame:
        return true;
      default:
        return false;
    }
  }
}
