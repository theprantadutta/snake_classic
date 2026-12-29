import 'package:material_ui/material_ui.dart';

/// Lays [child] out at the full available width and natural height, then
/// shrinks it uniformly if that height does not fit.
///
/// For text inside fixed-size grid blocks (Home tiles, PLAY, the CONTINUE
/// block): at ordinary text sizes it is a no-op, and at large accessibility
/// sizes the block's content gets smaller instead of overflowing the block.
/// Body copy in scrolling screens should wrap instead; use this only where
/// the block's size is fixed by the grid.
class LBFitHeight extends StatelessWidget {
  const LBFitHeight({
    super.key,
    required this.child,
    this.alignment = AlignmentDirectional.centerStart,
  });

  final Widget child;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, box) => FittedBox(
          fit: BoxFit.scaleDown,
          alignment: alignment,
          child: SizedBox(
            width: box.maxWidth.isFinite ? box.maxWidth : null,
            child: child,
          ),
        ),
      );
}

/// Text whose type shrinks, down to [minScale], until no word is broken in
/// the middle and nothing is cut off in [maxLines]. For names and one-liners
/// in narrow blocks: German compounds ("GOLDSCHLANGE") and long Russian
/// words don't fit a third of a phone at the English size.
class LBFitText extends StatelessWidget {
  const LBFitText(
    this.text, {
    super.key,
    required this.style,
    this.maxLines = 1,
    this.textAlign,
    this.minScale = .7,
  });

  final String text;
  final TextStyle style;
  final int maxLines;
  final TextAlign? textAlign;
  final double minScale;

  @override
  Widget build(BuildContext context) {
    final scaler = MediaQuery.textScalerOf(context);
    final dir = Directionality.of(context);
    final full = DefaultTextStyle.of(context).style.merge(style);
    return LayoutBuilder(
      builder: (context, box) => Text(
        text,
        maxLines: maxLines,
        textAlign: textAlign,
        overflow: TextOverflow.ellipsis,
        style: style.apply(
          fontSizeFactor: !box.maxWidth.isFinite
              ? 1
              : _factor(full, box.maxWidth, scaler, dir),
        ),
      ),
    );
  }

  double _factor(
    TextStyle style,
    double width,
    TextScaler scaler,
    TextDirection dir,
  ) {
    for (var f = 1.0; f > minScale; f -= .05) {
      if (_fits(style.apply(fontSizeFactor: f), width, scaler, dir)) return f;
    }
    return minScale;
  }

  bool _fits(
    TextStyle style,
    double width,
    TextScaler scaler,
    TextDirection dir,
  ) {
    final tp = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: dir,
      textScaler: scaler,
      maxLines: maxLines,
    )..layout();
    // The longest piece that can't be wrapped. Read before the real layout:
    // once a word has been broken, this no longer counts it whole.
    var fits = tp.minIntrinsicWidth <= width;
    if (fits) {
      tp.layout(maxWidth: width);
      fits = !tp.didExceedMaxLines;
    }
    tp.dispose();
    return fits;
  }
}
