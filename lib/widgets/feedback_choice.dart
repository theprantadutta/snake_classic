import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/utils/upper_case.dart';
import 'package:snake_classic/widgets/lb/lb.dart';

/// Pick-one tiles, two to a row, for the feedback sheets. An odd last tile
/// takes the whole row.
class FeedbackChoices<T> extends StatelessWidget {
  const FeedbackChoices({
    super.key,
    required this.options,
    required this.selected,
    required this.onTap,
  });

  final List<(T, String)> options;
  final T? selected;
  final ValueChanged<T> onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.lb;

    Widget tile((T, String) option) {
      final (value, label) = option;
      final on = value == selected;
      return Expanded(
        child: Semantics(
          selected: on,
          child: LBBlock(
            kind: LBBlockKind.outline,
            selected: on,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
            alignment: Alignment.center,
            semanticLabel: label,
            onTap: () => onTap(value),
            child: Text(
              label.upper,
              textAlign: TextAlign.center,
              style: LBText.button(p, color: on ? p.lime : p.ink, size: 11.5),
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < options.length; i += 2)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                tile(options[i]),
                if (i + 1 < options.length) tile(options[i + 1]),
              ],
            ),
          ),
      ],
    );
  }
}
