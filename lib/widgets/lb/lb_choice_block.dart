import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/lb_tokens.dart';
import 'package:snake_classic/widgets/lb/lb_block.dart';
import 'package:snake_classic/widgets/lb/lb_fit.dart';
import 'package:snake_classic/widgets/lb/lb_grid_background.dart';
import 'package:snake_classic/utils/upper_case.dart';

/// A selectable block: uppercase title + one-liner. Selected = lime fill.
class LBChoiceBlock extends StatelessWidget {
  const LBChoiceBlock({
    super.key,
    required this.title,
    required this.line,
    required this.selected,
    required this.onTap,
    this.centered = false,
  });

  final String title;
  final String line;
  final bool selected;
  final VoidCallback onTap;
  final bool centered;

  @override
  Widget build(BuildContext context) {
    final p = context.lb;
    final kind = selected ? LBBlockKind.fill : LBBlockKind.outline;
    final fg = LBBlock.foregroundOf(kind, p);
    return Semantics(
      selected: selected,
      child: LBBlock(
        kind: kind,
        height: context.lbCell * 3.5,
        onTap: onTap,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        // Two lines at a large text size are taller than the block.
        child: LBFitHeight(
          alignment: centered ? Alignment.center : AlignmentDirectional.centerStart,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: centered ? Alignment.center : AlignmentDirectional.centerStart,
                child: Text(
                  title.upper,
                  maxLines: 1,
                  style: LBText.button(p, color: fg, size: 13).copyWith(letterSpacing: 1.8),
                ),
              ),
              const SizedBox(height: 5),
              LBFitText(
                line,
                maxLines: 2,
                textAlign: centered ? TextAlign.center : TextAlign.start,
                style: LBText.body(p, color: fg.withValues(alpha: selected ? .75 : .6), size: 10.5)
                    .copyWith(height: 1.25),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

