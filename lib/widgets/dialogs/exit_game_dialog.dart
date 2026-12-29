import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/utils/upper_case.dart';

/// The exit-confirmation dialog UI. Pure presentation: resolves with `true`
/// when the player confirms Exit, `false` on Cancel, and `null` if the route
/// is popped some other way (e.g. system back). The caller (game screen)
/// owns the pause-on-open, resume-on-cancel and navigation side effects.
Future<bool?> showExitGameDialog(BuildContext context, GameTheme theme) {
  final l10n = AppLocalizations.of(context)!;
  return _showRunConfirmDialog(
      context, l10n.xgTitle, l10n.xgBody, l10n.xgExit);
}

/// "Restart game?" from the pause menu: a restart throws the current run
/// away, so it asks first, like Exit does. Same results as
/// [showExitGameDialog]: `true` confirm, `false` cancel.
Future<bool?> showRestartGameDialog(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  return _showRunConfirmDialog(
      context, l10n.rgTitle, l10n.rgBody, l10n.rgRestart);
}

Future<bool?> _showRunConfirmDialog(
  BuildContext context,
  String title,
  String body,
  String confirm,
) {
  final l10n = AppLocalizations.of(context)!;
  return showDialog<bool>(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withValues(alpha: .65),
    builder: (dialogContext) {
      final p = dialogContext.lb;
      final cell = dialogContext.lbCell;
      return Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: LB.margin * 1.5, vertical: 24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: LBBlock(
            kind: LBBlockKind.sheet,
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    title.upper,
                    style: LBText.button(p, color: p.head, size: 15).copyWith(letterSpacing: 2.2),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  body,
                  style: LBText.body(p, color: p.ink.withValues(alpha: .8), size: 12.5),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      // Cancel is the way back, not a second choice: text.
                      child: LBTextAction(
                        label: l10n.lbCancel,
                        size: 13,
                        color: p.inkMuted,
                        onTap: () => Navigator.of(dialogContext).pop(false),
                      ),
                    ),
                    Expanded(
                      child: LBBlock(
                        kind: LBBlockKind.danger,
                        height: cell * 2.5,
                        alignment: Alignment.center,
                        onTap: () => Navigator.of(dialogContext).pop(true),
                        child: Text(
                          confirm.upper,
                          style: LBText.button(p, color: LB.bonk, size: 13).copyWith(letterSpacing: 2),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
