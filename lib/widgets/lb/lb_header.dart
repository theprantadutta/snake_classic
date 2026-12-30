import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/lb_tokens.dart';
import 'package:snake_classic/widgets/lb/lb_block.dart';
import 'package:snake_classic/widgets/lb/lb_cell_text.dart';
import 'package:snake_classic/widgets/lb/lb_feedback.dart';
import 'package:snake_classic/widgets/lb/lb_grid_background.dart';
import 'package:snake_classic/widgets/lb/lb_pixel_icon.dart';

/// Screen header (DESIGN_SPEC §2): a 2×2-cell back block, the title in the
/// cell font (cell 6), an optional right action, and a subtitle line.
class LBHeader extends StatelessWidget {
  const LBHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onBack,
    this.showBack = true,
    this.gutter,
  });

  final String title;
  final String? subtitle;

  /// Right-aligned action (usually a 2×2 [LBIconBlock]).
  final Widget? trailing;

  /// Defaults to popping the route.
  final VoidCallback? onBack;
  final bool showBack;

  /// Side margin; `context.lbGutter` when null.
  final double? gutter;

  @override
  Widget build(BuildContext context) {
    final p = context.lb;
    final cell = context.lbCell;
    // The back block is 2 cells (40 dp on a phone) but taps as 48 dp
    // (design-laws review, 2026-12-17). The row takes the extra height from
    // the top padding, so the header's total height and everything under it
    // stay put; the back block and title sit [pad] higher. Tablets' cells
    // are already big enough (pad 0, unchanged).
    final pad = ((48 - cell * 2) / 2).clamp(0.0, cell * .25);
    final rowH = cell * 2 + pad * 2;
    final side = gutter ?? context.lbGutter;
    return Padding(
      padding: EdgeInsets.fromLTRB(side, cell * .5 - pad * 2, side, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: rowH,
            child: Row(
              children: [
                if (showBack) ...[
                  // Pulled left by [pad] so the drawn block keeps its place
                  // on the gutter; the hit box overhangs into it.
                  Transform.translate(
                    offset: Offset(-pad, 0),
                    child: LBIconBlock(
                      icon: LBIcon.back,
                      semanticLabel: MaterialLocalizations.of(context).backButtonTooltip,
                      isBack: true,
                      minHitSize: rowH,
                      onTap: onBack ?? () => Navigator.of(context).maybePop(),
                    ),
                  ),
                  SizedBox(width: cell * .5 - pad * 2),
                ],
                Expanded(
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Semantics(
                      header: true,
                      child: LBCellText(title, cell: 6 * context.lbCell / LB.cell, glow: true),
                    ),
                  ),
                ),
                if (trailing != null) ...[SizedBox(width: cell * .5), trailing!],
              ],
            ),
          ),
          if (subtitle != null)
            Padding(
              // Lined up with the block edges below (they keep
              // LB.blockSpace inside the gutter).
              padding: EdgeInsetsDirectional.only(
                top: cell * .9,
                start: LB.blockSpace,
                end: LB.blockSpace,
              ),
              child: Text(subtitle!, style: LBText.body(p, size: 12)),
            ),
        ],
      ),
    );
  }
}

/// A round 2-cell button holding one pixel icon — back buttons, header
/// actions, pause, the home menu block.
class LBIconBlock extends StatelessWidget {
  const LBIconBlock({
    super.key,
    required this.icon,
    required this.onTap,
    required this.semanticLabel,
    this.kind = LBBlockKind.outline,
    this.size,
    this.minHitSize,
    this.isBack = false,
    this.color,
  });

  final LBIcon icon;
  final VoidCallback? onTap;
  final String semanticLabel;
  final LBBlockKind kind;

  /// Outer size in dp; defaults to 2 cells.
  final double? size;

  /// See [LBBlock.minHitSize].
  final double? minHitSize;
  final bool isBack;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final s = size ?? context.lbCell * 2;
    return LBBlock(
      kind: kind,
      width: s - LB.inset * 2,
      height: s - LB.inset * 2,
      // Round (Dec 2026): a lone icon button is a circle, so headers and
      // the game bar aren't rows of little boxes next to boxed content.
      radius: (s - LB.inset * 2) / 2,
      padding: EdgeInsets.zero,
      alignment: Alignment.center,
      semanticLabel: semanticLabel,
      minHitSize: minHitSize,
      feedback: !isBack,
      onTap: onTap == null
          ? null
          : () {
              if (isBack) LBFeedback.back();
              onTap!();
            },
      child: LBPixelIcon(icon, cell: s / 12.5, color: color),
    );
  }
}
