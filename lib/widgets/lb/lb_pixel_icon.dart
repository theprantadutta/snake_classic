import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/lb_glyphs.dart';
import 'package:snake_classic/design/lb_tokens.dart';
import 'package:snake_classic/widgets/lb/lb_cell_text.dart';

/// The 36 icons in the kit's 5x5 set. Typed so a typo is a compile error.
enum LBIcon {
  apple,
  back,
  bolt,
  buzz,
  calendar,
  chart,
  check,
  coin,
  copy,
  crown,
  eye,
  film,
  flame,
  friends,
  gear,
  gift,
  grid,
  heart,
  hourglass,
  invite,
  lock,
  music,
  next,
  pause,
  play,
  plus,
  restart,
  share,
  shield,
  skull,
  sound,
  star,
  swords,
  target,
  trophy,
  tv,
  user,
  x,
}

/// A 5x5 pixel icon (DESIGN_SPEC §3). Replaces Material icons app-wide.
/// [cell] is the dp size of one pixel: 3 inline, 4–6 in buttons.
class LBPixelIcon extends StatelessWidget {
  const LBPixelIcon(
    this.icon, {
    super.key,
    this.cell = 3,
    this.color,
    this.accent,
    this.semanticLabel,
  });

  final LBIcon icon;
  final double cell;
  final Color? color;

  /// Colour for the icon's 'o' pixels; falls back to [color].
  final Color? accent;
  final String? semanticLabel;

  /// The rounded line icon each [LBIcon] maps to when [LB.pixelIcons] is
  /// off. Apple and coin have no good Material match and are drawn by hand.
  static const Map<LBIcon, IconData> _calm = {
    LBIcon.back: Icons.arrow_back_rounded,
    LBIcon.bolt: Icons.bolt_rounded,
    LBIcon.buzz: Icons.vibration_rounded,
    LBIcon.calendar: Icons.calendar_today_rounded,
    LBIcon.chart: Icons.bar_chart_rounded,
    LBIcon.check: Icons.check_rounded,
    LBIcon.copy: Icons.content_copy_rounded,
    LBIcon.crown: Icons.workspace_premium_rounded,
    LBIcon.eye: Icons.visibility_rounded,
    LBIcon.film: Icons.movie_rounded,
    LBIcon.flame: Icons.local_fire_department_rounded,
    LBIcon.friends: Icons.group_rounded,
    LBIcon.gear: Icons.settings_rounded,
    LBIcon.gift: Icons.card_giftcard_rounded,
    LBIcon.grid: Icons.grid_view_rounded,
    LBIcon.heart: Icons.favorite_rounded,
    LBIcon.hourglass: Icons.hourglass_bottom_rounded,
    LBIcon.invite: Icons.person_add_rounded,
    LBIcon.lock: Icons.lock_rounded,
    LBIcon.music: Icons.music_note_rounded,
    LBIcon.next: Icons.chevron_right_rounded,
    LBIcon.pause: Icons.pause_rounded,
    LBIcon.play: Icons.play_arrow_rounded,
    LBIcon.plus: Icons.add_rounded,
    LBIcon.restart: Icons.replay_rounded,
    LBIcon.share: Icons.share_rounded,
    LBIcon.shield: Icons.shield_rounded,
    LBIcon.skull: Icons.sentiment_very_dissatisfied_rounded,
    LBIcon.sound: Icons.volume_up_rounded,
    LBIcon.star: Icons.star_rounded,
    LBIcon.swords: Icons.sports_esports_rounded,
    LBIcon.target: Icons.track_changes_rounded,
    LBIcon.trophy: Icons.emoji_events_rounded,
    LBIcon.tv: Icons.ondemand_video_rounded,
    LBIcon.user: Icons.person_rounded,
    LBIcon.x: Icons.close_rounded,
  };

  @override
  Widget build(BuildContext context) {
    final c = color ?? DefaultTextStyle.of(context).style.color ?? context.lb.lime;
    if (!LB.pixelIcons) {
      final box = cell * 5;
      // Material glyphs leave ~2/24 padding; a touch larger keeps the
      // optical size of the solid pixel icons they replace.
      final Widget glyph = switch (icon) {
        LBIcon.apple => CustomPaint(
            size: Size.square(box),
            painter: _AppleIconPainter(c, accent ?? c),
          ),
        LBIcon.coin => CustomPaint(
            size: Size.square(box),
            painter: _CoinIconPainter(c),
          ),
        _ => Icon(_calm[icon], size: box * 1.15, color: c),
      };
      final sized = SizedBox.square(
        dimension: box,
        child: OverflowBox(maxWidth: box * 1.2, maxHeight: box * 1.2, child: glyph),
      );
      if (semanticLabel == null) return ExcludeSemantics(child: sized);
      return Semantics(label: semanticLabel, image: true, child: sized);
    }
    final paint = CustomPaint(
      size: Size.square(cell * 5),
      painter: _PixelIconPainter(icon, cell, c, accent ?? c),
    );
    if (semanticLabel == null) return ExcludeSemantics(child: paint);
    return Semantics(label: semanticLabel, image: true, child: paint);
  }
}

class _PixelIconPainter extends CustomPainter {
  _PixelIconPainter(this.icon, this.cell, this.color, this.accent);

  final LBIcon icon;
  final double cell;
  final Color color;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final rows = lbPixelIconData[icon.name]!;
    final primary = Path();
    final second = Path();
    for (var r = 0; r < rows.length; r++) {
      for (var c = 0; c < rows[r].length; c++) {
        final ch = rows[r][c];
        if (ch == '.') continue;
        (ch == 'o' ? second : primary).addRRect(lbCellRect(c * cell, r * cell, cell));
      }
    }
    canvas.drawPath(primary, Paint()..color = color);
    canvas.drawPath(second, Paint()..color = accent);
  }

  @override
  bool shouldRepaint(_PixelIconPainter old) =>
      old.icon != icon || old.cell != cell || old.color != color || old.accent != accent;
}

/// A plain round apple with a leaf: the food icon in the calm set.
class _AppleIconPainter extends CustomPainter {
  _AppleIconPainter(this.color, this.leaf);

  final Color color;
  final Color leaf;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    canvas.drawCircle(Offset(w * .5, w * .58), w * .38, Paint()..color = color);
    final leafPath = Path()
      ..moveTo(w * .5, w * .22)
      ..quadraticBezierTo(w * .56, w * .02, w * .78, w * .06)
      ..quadraticBezierTo(w * .7, w * .24, w * .5, w * .22)
      ..close();
    canvas.drawPath(leafPath, Paint()..color = leaf);
  }

  @override
  bool shouldRepaint(_AppleIconPainter old) => old.color != color || old.leaf != leaf;
}

/// A coin: a solid disc with a thin inner ring cut out of it.
class _CoinIconPainter extends CustomPainter {
  _CoinIconPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final c = Offset(w / 2, w / 2);
    final path = Path()
      ..fillType = PathFillType.evenOdd
      ..addOval(Rect.fromCircle(center: c, radius: w * .46))
      ..addOval(Rect.fromCircle(center: c, radius: w * .33))
      ..addOval(Rect.fromCircle(center: c, radius: w * .25));
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_CoinIconPainter old) => old.color != color;
}
