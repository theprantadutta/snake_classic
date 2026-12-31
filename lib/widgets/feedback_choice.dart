import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/utils/upper_case.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/widgets/lb_screens/auth/lb_auth_widgets.dart';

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

/// The frame of both feedback sheets: the fields scroll, NOT NOW and SEND
/// stay in view under them, and everything sits above the keyboard. The
/// keyboard's room is taken outside the scroll view on purpose: inside it, the
/// text field counts as visible while the keyboard covers it.
class FeedbackSheetForm extends StatelessWidget {
  const FeedbackSheetForm({
    super.key,
    required this.children,
    required this.onSend,
  });

  final List<Widget> children;

  /// Null while there is nothing to send yet.
  final VoidCallback? onSend;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final height = 52 * context.uiScale;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Flexible(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: LBBlock(
                  kind: LBBlockKind.muted,
                  height: height,
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  alignment: Alignment.center,
                  onTap: () => Navigator.of(context).pop(),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      l10n.dfNotNow.upper,
                      style: LBText.button(p, color: p.inkMuted, size: 12),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: LBPrimaryBlock(
                  label: l10n.dfSend,
                  height: height,
                  onTap: onSend,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
