import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/lb_tokens.dart';
import 'package:snake_classic/design/scenes/theme_scene.dart';
import 'package:snake_classic/game/multiplayer/snake_glide.dart';
import 'package:snake_classic/models/match_snapshot.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/utils/direction.dart';
import 'package:snake_classic/utils/constants.dart';

/// Player colors for multi-player games (matches backend).
///
/// No longer drawn: the Living Board paints you in the palette lime and every
/// rival in [LB.rival] (render 19). Kept for anything that still keys a
/// colour off `playerIndex`.
const List<Color> multiplayerColors = [
  Color(0xFF4CAF50), // Green
  Color(0xFFF44336), // Red
  Color(0xFF2196F3), // Blue
  Color(0xFFFF9800), // Orange
  Color(0xFF9C27B0), // Purple
  Color(0xFF00BCD4), // Cyan
  Color(0xFFFFEB3B), // Yellow
  Color(0xFFE91E63), // Pink
];

/// The Versus playfield: the theme's painted scene (or its flat board colour)
/// under a soft checkerboard. Squares rather than hairlines: they show the
/// lanes without putting a line through two snakes. Public so the Flame
/// multiplayer renderer can reuse it (lib/game/flame/multiplayer_flame_game.dart).
class MultiplayerGridBackgroundPainter extends CustomPainter {
  final GameTheme theme;
  final int boardSize;

  /// Device pixels per world unit, so a painted scene is baked sharp.
  final double pixelRatio;

  /// Drives the scene's own motion (snow, stars); null keeps it still.
  final double? seconds;

  MultiplayerGridBackgroundPainter(
    this.theme,
    this.boardSize, {
    this.pixelRatio = 1,
    this.seconds,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final palette = LBPalette.of(theme);
    canvas.drawRect(Offset.zero & size, Paint()..color = palette.board);

    final scene = ThemeScenes.of(theme);
    if (scene != null) {
      ThemeScenes.paint(
        canvas,
        size,
        theme,
        menu: false,
        pixelRatio: pixelRatio,
      );
      final at = seconds;
      if (scene.hasMotion && at != null) scene.paintMotion(canvas, size, at);
    }

    final cellWidth = size.width / boardSize;
    final cellHeight = size.height / boardSize;
    final paint = Paint()..color = palette.lime.withValues(alpha: .045);
    final squares = Path();
    for (var x = 0; x < boardSize; x++) {
      for (var y = x.isEven ? 1 : 0; y < boardSize; y += 2) {
        squares.addRect(
          Rect.fromLTWH(
            x * cellWidth,
            y * cellHeight,
            cellWidth,
            cellHeight,
          ),
        );
      }
    }
    canvas.drawPath(squares, paint);
  }

  @override
  bool shouldRepaint(covariant MultiplayerGridBackgroundPainter oldDelegate) =>
      oldDelegate.theme != theme ||
      oldDelegate.boardSize != boardSize ||
      oldDelegate.pixelRatio != pixelRatio ||
      oldDelegate.seconds != seconds;
}

/// Main painter for all game content - snakes, food, name tags.
///
/// Renders the server-authoritative [MatchSnapshot], but WHERE each snake
/// is drawn comes from the game's render clocks, handed in as [poses] (cell
/// centres in grid units, facing, alive), keyed by player index: your own
/// snake from the prediction, the rival from the playout buffer (see
/// `MultiplayerFlameGame`). A player without a pose is drawn exactly as the
/// snapshot has it. [food] is where the food is shown, which trails the
/// snapshot while the rival's playback has not yet reached the bite.
///
/// Every snake is one smooth, solid tube with a big round head looking where
/// it is going: no gaps and no per-cell fade, which flickered once a long
/// snake sped up. You are the theme's snake colour, the rival is
/// [LBPalette.rival]. A crashed snake fades and its head turns red with a
/// cross. The names live in the header; only YOU is painted, for the first
/// moments, so you find yourself.
class MultiplayerBoardPainter extends CustomPainter {
  final MatchSnapshot snapshot;
  final String currentUserId;
  final GameTheme theme;
  final Animation<double> pulseAnimation;
  final int boardSize;

  /// How long YOU stays over your snake at the start of a match.
  static const int youTagMs = 3500;

  /// Localized label drawn above the local player's snake. The painter has
  /// no BuildContext, so the widget layer threads the translation in.
  final String youLabel;

  /// How each snake is drawn this frame, by player index.
  final Map<int, SnakePose> poses;

  /// Where the food is drawn; the snapshot's when null.
  final Position? food;

  /// Eaten on screen, the next one not known yet: nothing to draw.
  final bool foodHidden;

  /// Clock for a theme's own food drawing.
  final double seconds;

  MultiplayerBoardPainter({
    required this.snapshot,
    required this.currentUserId,
    required this.theme,
    required this.pulseAnimation,
    required this.boardSize,
    this.youLabel = 'You',
    this.poses = const {},
    this.food,
    this.foodHidden = false,
    this.seconds = 0,
  }) : super(repaint: pulseAnimation);

  static const Color _rivalInk = Color(0xFF2A0705);

  @override
  void paint(Canvas canvas, Size size) {
    final palette = LBPalette.of(theme);
    final cellWidth = size.width / boardSize;
    final cellHeight = size.height / boardSize;

    // Draw food first (below snakes)
    if (!foodHidden) _drawFood(canvas, cellWidth, cellHeight);

    // Rivals first, you last: where the snakes overlap at a collision your
    // own head is the one that stays readable.
    final ordered = [
      ...snapshot.players.where((p) => p.userId != currentUserId),
      ...snapshot.players.where((p) => p.userId == currentUserId),
    ];

    final drawn = <(MatchPlayerState, SnakePose)>[];
    for (final player in ordered) {
      final pose = poses[player.playerIndex];
      if (pose != null && pose.cells.isNotEmpty) {
        drawn.add((player, pose));
        continue;
      }
      if (player.body.isEmpty) continue;
      drawn.add((
        player,
        SnakePose(
          cells: glideBody(player.body, player.body, 0),
          facing: player.direction,
          alive: player.alive,
        ),
      ));
    }

    final pixels = [
      for (final (_, pose) in drawn)
        [
          for (final c in pose.cells)
            Offset(c.dx * cellWidth, c.dy * cellHeight),
        ],
    ];

    for (var i = 0; i < drawn.length; i++) {
      final (player, pose) = drawn[i];
      _drawSnake(
        canvas,
        pixels[i],
        pose.facing,
        pose.alive,
        palette,
        cellWidth,
        cellHeight,
        isCurrentPlayer: player.userId == currentUserId,
      );
    }

    if (snapshot.elapsedGameMs >= youTagMs) return;
    for (var i = 0; i < drawn.length; i++) {
      if (drawn[i].$1.userId != currentUserId) continue;
      _drawYouTag(
        canvas,
        pixels[i].first,
        drawn[i].$2.facing,
        palette.lime,
        cellWidth,
        cellHeight,
      );
    }
  }

  void _drawFood(Canvas canvas, double cellWidth, double cellHeight) {
    final foodPos = food ?? snapshot.food;
    final c = Offset(
      foodPos.x * cellWidth + cellWidth / 2,
      foodPos.y * cellHeight + cellHeight / 2,
    );
    final cell = math.min(cellWidth, cellHeight);
    final own = ThemeScenes.of(theme)?.paintFood(
      canvas,
      Rect.fromCenter(center: c, width: cell * 1.15, height: cell * 1.15),
      0,
      seconds,
    );
    if (own ?? false) return;

    // A gentle breath, a third of the legacy pulse's swing.
    final breath = 1 + (pulseAnimation.value - 1) * .35;

    // Living Board: food sits in a soft gold glow, so a reward always reads
    // as gold on every theme.
    canvas.drawCircle(
      c,
      cell * .68,
      Paint()
        ..color = LB.foodGlow.withValues(alpha: .35)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, cell * .3),
    );

    final radius = cell * .5 * breath;
    canvas.drawCircle(
      c,
      radius,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-.35, -.35),
          colors: [
            LB.appleHighlight,
            LB.apple,
            Color.lerp(LB.apple, Colors.black, .25)!,
          ],
          stops: const [0.0, .45, 1.0],
        ).createShader(Rect.fromCircle(center: c, radius: radius)),
    );
  }

  void _drawSnake(
    Canvas canvas,
    List<Offset> centers,
    Direction direction,
    bool isAlive,
    LBPalette palette,
    double cellWidth,
    double cellHeight, {
    required bool isCurrentPlayer,
  }) {
    if (centers.isEmpty) return;
    final cell = math.min(cellWidth, cellHeight);

    var bodyColor = isCurrentPlayer ? palette.lime : palette.rival;
    var headColor = isCurrentPlayer ? palette.head : palette.rivalHead;
    if (!isAlive) {
      // A crashed snake fades into the board; its head says why it stopped.
      bodyColor = Color.lerp(bodyColor, palette.board, .55)!;
      headColor = LB.bonk;
    }

    final tube = snakeTube(centers, cellWidth, cellHeight);
    final body = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    // One stroke per colour, never one per segment: nothing overlaps, so
    // nothing shimmers as the body slides through a bend.
    canvas.drawPath(
      tube,
      body
        ..strokeWidth = cell * .82
        ..color = bodyColor,
    );
    canvas.drawPath(
      tube,
      body
        ..strokeWidth = cell * .26
        ..color = Color.lerp(bodyColor, Colors.white, isAlive ? .22 : .06)!,
    );

    final side = cell * 1.14;
    final head = Rect.fromCenter(
      center: centers.first,
      width: side,
      height: side,
    );
    if (isAlive) {
      canvas.drawCircle(
        head.center,
        cell * .72,
        Paint()
          ..color = headColor.withValues(alpha: .4)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, cell * .3),
      );
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(head, Radius.circular(cell * .42)),
      Paint()..color = headColor,
    );

    if (!isAlive) {
      final c = head.center;
      final r = head.width * .2;
      final x = Paint()
        ..color = _rivalInk
        ..strokeWidth = head.width * .12
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(c + Offset(-r, -r), c + Offset(r, r), x);
      canvas.drawLine(c + Offset(r, -r), c + Offset(-r, r), x);
    } else {
      final ink = Paint()..color = isCurrentPlayer ? palette.onLime : _rivalInk;
      final eyeR = head.width * .115;
      final f = head.width * .2;
      final sp = head.width * .19;
      final c = head.center;
      final (Offset a, Offset b) = switch (direction) {
        Direction.right => (c + Offset(f, -sp), c + Offset(f, sp)),
        Direction.left => (c + Offset(-f, -sp), c + Offset(-f, sp)),
        Direction.up => (c + Offset(-sp, -f), c + Offset(sp, -f)),
        Direction.down => (c + Offset(-sp, f), c + Offset(sp, f)),
      };
      canvas.drawCircle(a, eyeR, ink);
      canvas.drawCircle(b, eyeR, ink);
    }
  }

  /// The line down the middle of a snake, through every bend.
  ///
  /// While it glides, two neighbouring segments can sit on either side of a
  /// corner; joined directly they would cut across it. The corner they are
  /// passing is the one of the two candidates that lies on a cell centre.
  @visibleForTesting
  static Path snakeTube(List<Offset> centers, double cellW, double cellH) {
    final path = Path()..moveTo(centers.first.dx, centers.first.dy);
    double offCentre(Offset o) {
      final x = o.dx / cellW - .5, y = o.dy / cellH - .5;
      return (x - x.roundToDouble()).abs() + (y - y.roundToDouble()).abs();
    }

    for (var i = 1; i < centers.length; i++) {
      final a = centers[i - 1], b = centers[i];
      final dx = (a.dx - b.dx).abs() / cellW, dy = (a.dy - b.dy).abs() / cellH;
      if (dx + dy > 2.5) {
        path.moveTo(b.dx, b.dy); // a resync: two pieces, not a streak
        continue;
      }
      if (dx > .02 && dy > .02) {
        final p = Offset(b.dx, a.dy), q = Offset(a.dx, b.dy);
        final corner = offCentre(p) <= offCentre(q) ? p : q;
        path.lineTo(corner.dx, corner.dy);
      }
      path.lineTo(b.dx, b.dy);
    }
    // A one-cell snake still needs a mark for the round cap.
    if (centers.length == 1) path.lineTo(centers.first.dx + .01, centers.first.dy);
    return path;
  }

  /// YOU by your own head for the first moments: over it, or under it when
  /// the snake heads down (its body is above) or is at the top edge.
  void _drawYouTag(
    Canvas canvas,
    Offset head,
    Direction facing,
    Color color,
    double cellWidth,
    double cellHeight,
  ) {
    final text = TextPainter(
      text: TextSpan(
        text: youLabel,
        style: TextStyle(
          fontFamily: LB.font,
          fontFamilyFallback: LB.fontFallback,
          color: color,
          fontSize: cellWidth * .95,
          fontWeight: FontWeight.w800,
        ),
      ),
      textDirection: TextDirection.ltr,
      maxLines: 1,
    )..layout();
    final board = cellWidth * boardSize;
    final above = head.dy - cellHeight * .8 - text.height;
    final below = head.dy + cellHeight * .8;
    final under = below + text.height < board &&
        (facing == Direction.down || above < 2);
    final x = (head.dx - text.width / 2).clamp(
      2.0,
      math.max(2.0, board - text.width - 2),
    );
    text.paint(
      canvas,
      Offset(x.toDouble(), under ? below : above),
    );
    text.dispose();
  }

  @override
  bool shouldRepaint(covariant MultiplayerBoardPainter oldDelegate) {
    return oldDelegate.snapshot != snapshot ||
        oldDelegate.poses != poses ||
        oldDelegate.food != food ||
        oldDelegate.foodHidden != foodHidden ||
        oldDelegate.seconds != seconds ||
        oldDelegate.theme != theme ||
        oldDelegate.currentUserId != currentUserId;
  }
}
