import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/l10n/enum_l10n.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/utils/upper_case.dart';

/// Day 7 of the daily bonus lent [theme] for 24 hours: tell the player and
/// let them choose. Resolves `true` for TRY IT, `false` for LATER, `null`
/// if the route is popped another way (system back), which counts as later.
///
/// Owner, 2026-12-17: the bonus used to put the theme on by itself; a
/// player's look changes only when they ask for it.
Future<bool?> showThemeUnlockedDialog(BuildContext context, GameTheme theme) {
  final l10n = AppLocalizations.of(context)!;
  final name = theme.localizedName(l10n);
  return showDialog<bool>(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withValues(alpha: .65),
    builder: (dialogContext) {
      final p = dialogContext.lb;
      final cell = dialogContext.lbCell;
      return Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(
          horizontal: LB.margin * 1.5,
          vertical: 24,
        ),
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
                    l10n.tuTitle.upper,
                    style: LBText.button(p, color: LB.gold, size: 15)
                        .copyWith(letterSpacing: 2.2),
                  ),
                ),
                const SizedBox(height: 12),
                _ThemeSwatch(theme: theme, name: name),
                const SizedBox(height: 12),
                Text(
                  l10n.tuBody(name),
                  style: LBText.body(
                    p,
                    color: p.ink.withValues(alpha: .8),
                    size: 12.5,
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      // Later is the way back, not a second choice: text.
                      child: LBTextAction(
                        label: l10n.tuLater,
                        size: 13,
                        color: p.inkMuted,
                        onTap: () => Navigator.of(dialogContext).pop(false),
                      ),
                    ),
                    Expanded(
                      child: LBBlock(
                        kind: LBBlockKind.fill,
                        height: cell * 2.5,
                        alignment: Alignment.center,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        onTap: () => Navigator.of(dialogContext).pop(true),
                        // One line in every locale ("ПОПРОБОВАТЬ" wrapped).
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            l10n.tuTry.upper,
                            maxLines: 1,
                            style: LBText.button(p, color: p.onLime, size: 13)
                                .copyWith(letterSpacing: 2),
                          ),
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

/// The lent theme's own colours, so the offer shows what "try it" means.
class _ThemeSwatch extends StatelessWidget {
  const _ThemeSwatch({required this.theme, required this.name});

  final GameTheme theme;
  final String name;

  @override
  Widget build(BuildContext context) {
    final p = context.lb;
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: theme.backgroundColor,
        borderRadius: BorderRadius.circular(LB.blockRadius),
        border: Border.all(color: theme.accentColor.withValues(alpha: .6)),
      ),
      child: Row(
        children: [
          for (var i = 0; i < 4; i++)
            Container(
              width: 14,
              height: 14,
              margin: const EdgeInsets.only(right: 3),
              decoration: BoxDecoration(
                color: theme.snakeColor.withValues(alpha: 1 - i * .15),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          const SizedBox(width: 6),
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: theme.foodColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              name.upper,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: LBText.button(p, color: theme.accentColor, size: 14)
                  .copyWith(letterSpacing: 2),
            ),
          ),
        ],
      ),
    );
  }
}
