import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/lb_tokens.dart';
import 'package:snake_classic/widgets/lb/lb_feedback.dart';
import 'package:snake_classic/widgets/lb/lb_pixel_icon.dart';
import 'package:snake_classic/widgets/lb/lb_pressable.dart';

/// The text arrow that means "opens this": points left in Arabic and Persian.
String lbOpenArrow(BuildContext context) =>
    Directionality.of(context) == TextDirection.rtl ? '←' : '→';

/// A secondary action with no box: icon + label, pressed like every LB
/// surface. Boxes are for the main actions (PLAY, AGAIN, REVIVE); the ways
/// out and side trips (replay, home, see all) use this, so a screen has one
/// or two blocks that matter instead of a wall of them.
///
/// The hit area stays at least [minHeight] tall (48 dp tap target) even
/// though nothing is drawn around it.
class LBTextAction extends StatelessWidget {
  const LBTextAction({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.trailingArrow = false,
    this.color,
    this.size = 12.5,
    this.minHeight = 48,
    this.feedback = true,
    this.alignment = Alignment.center,
  });

  final String label;
  final VoidCallback? onTap;
  final LBIcon? icon;

  /// Adds a "→" after the label, for actions that open another screen.
  final bool trailingArrow;

  /// Defaults to the palette's lime.
  final Color? color;
  final double size;
  final double minHeight;
  final bool feedback;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    final p = context.lb;
    final fg = color ?? p.lime;
    final enabled = onTap != null;
    final style = LBText.button(
      p,
      color: enabled ? fg : p.inkDim,
      size: size,
    ).copyWith(letterSpacing: 1.4);
    return Semantics(
      button: true,
      enabled: enabled,
      label: label,
      excludeSemantics: true,
      child: LBPressable(
        onTap: enabled
            ? () {
                if (feedback) LBFeedback.tap();
                onTap!();
              }
            : null,
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: minHeight),
          child: Align(
            alignment: alignment,
            widthFactor: 1,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    LBPixelIcon(icon!, cell: 2.8, color: style.color),
                    const SizedBox(width: 8),
                  ],
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(label, maxLines: 1, style: style),
                    ),
                  ),
                  if (trailingArrow) ...[
                    const SizedBox(width: 6),
                    Text(lbOpenArrow(context), style: style),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
