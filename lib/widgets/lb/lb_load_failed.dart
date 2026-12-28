import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/lb_tokens.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/widgets/lb/lb_grid_background.dart';
import 'package:snake_classic/widgets/lb/lb_block.dart';
import 'package:snake_classic/widgets/lb/lb_pixel_icon.dart';
import 'package:snake_classic/utils/upper_case.dart';

/// The empty state for a list that could NOT be fetched (offline, server
/// unreachable, no session yet), as opposed to one that is genuinely empty.
/// Saying "no quests yet, check back Monday" or "no friends yet" when the
/// fetch failed told players something false (owner, 2026-12-07); this says
/// what happened and offers TRY AGAIN.
///
/// Use it only when the screen has nothing cached to show: with cached data
/// on screen, a staleness line is the right signal instead.
class LBLoadFailedBlock extends StatelessWidget {
  const LBLoadFailedBlock({
    super.key,
    required this.onRetry,
    this.busy = false,
    this.icon = LBIcon.restart,
  });

  final VoidCallback onRetry;

  /// A retry is in flight: the button is disabled.
  final bool busy;
  final LBIcon icon;

  @override
  Widget build(BuildContext context) {
    final p = context.lb;
    final l10n = AppLocalizations.of(context)!;
    return LBBlock(
      kind: LBBlockKind.muted,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          LBPixelIcon(icon, cell: 6, color: p.inkDim),
          const SizedBox(height: 16),
          Text(
            l10n.lbLoadFailedTitle.upper,
            textAlign: TextAlign.center,
            style: LBText.button(p, color: p.inkMuted, size: 14)
                .copyWith(letterSpacing: 2),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.lbLoadFailedLine,
            textAlign: TextAlign.center,
            style: LBText.body(p, size: 12),
          ),
          const SizedBox(height: 20),
          LBBlock(
            kind: LBBlockKind.outline,
            height: context.lbCell * 2.2,
            padding: const EdgeInsets.symmetric(horizontal: 22),
            alignment: Alignment.center,
            onTap: busy ? null : onRetry,
            semanticLabel: l10n.mpLobbyTryAgain,
            child: Text(
              l10n.mpLobbyTryAgain,
              style: LBText.button(p, color: p.lime, size: 12.5)
                  .copyWith(letterSpacing: 1.8),
            ),
          ),
        ],
      ),
    );
  }
}
