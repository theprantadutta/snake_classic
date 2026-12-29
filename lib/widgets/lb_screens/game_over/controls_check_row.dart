import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/utils/upper_case.dart';

/// "How do the controls feel?" GOOD / NOT GREAT, in NEXT UP's place on the
/// game-over screen. Once answered it says thanks and keeps its size, so
/// nothing under it moves.
class ControlsCheckRow extends StatefulWidget {
  const ControlsCheckRow({
    super.key,
    required this.onGood,
    required this.onNotGreat,
  });

  final VoidCallback onGood;
  final VoidCallback onNotGreat;

  @override
  State<ControlsCheckRow> createState() => _ControlsCheckRowState();
}

class _ControlsCheckRowState extends State<ControlsCheckRow> {
  bool _answered = false;

  void _answer(VoidCallback then) {
    if (_answered) return;
    setState(() => _answered = true);
    then();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;

    Widget button(String label, Color color, VoidCallback onTap) => Expanded(
          child: LBBlock(
            kind: LBBlockKind.outline,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 15),
            alignment: Alignment.center,
            semanticLabel: label,
            onTap: () => _answer(onTap),
            child: Text(
              label.upper,
              textAlign: TextAlign.center,
              style: LBText.button(p, color: color, size: 12),
            ),
          ),
        );

    return Stack(
      alignment: Alignment.center,
      children: [
        Visibility(
          visible: !_answered,
          maintainSize: true,
          maintainAnimation: true,
          maintainState: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.ccQuestion,
                textAlign: TextAlign.center,
                style: LBText.body(p, color: p.ink, size: 13),
              ),
              const SizedBox(height: 6),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    button(l10n.ccGood, p.lime, widget.onGood),
                    button(l10n.ccNotGreat, p.ink, widget.onNotGreat),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (_answered)
          Text(
            l10n.dfThanks,
            textAlign: TextAlign.center,
            style: LBText.body(p, color: p.inkMuted, size: 13),
          ),
      ],
    );
  }
}
