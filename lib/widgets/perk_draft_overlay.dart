import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/game/perks/perk_draft.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/widgets/tap_arm_guard.dart';
import 'package:snake_classic/utils/upper_case.dart';

/// Level-up perk draft: the run is paused and the player picks one of
/// three perks (rendered while [GameCubitState.perkChoices] is non-empty).
/// No countdown and no way past it but a pick: the board stays frozen, and
/// every choice helps.
class PerkDraftOverlay extends StatelessWidget {
  const PerkDraftOverlay({
    super.key,
    required this.level,
    required this.choices,
    required this.onPick,
  });

  final int level;
  final List<Perk> choices;
  final ValueChanged<Perk> onPick;

  static (String, String) text(Perk perk, AppLocalizations l10n) =>
      switch (perk) {
        Perk.shield => (l10n.perkShield, l10n.perkShieldDesc),
        Perk.slow => (l10n.perkSlow, l10n.perkSlowDesc),
        Perk.doublePoints => (l10n.perkDouble, l10n.perkDoubleDesc),
        Perk.magnet => (l10n.puMagnet, l10n.perkMagnetDesc),
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final cell = context.lbCell;
    return Positioned.fill(
      child: ColoredBox(
        color: p.board.withValues(alpha: .86),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: context.lbGutter + cell,
                vertical: 20,
              ),
              // The draft opens mid-swipe: a finger still on the board must
              // not pick a perk by accident.
              child: TapArmGuard(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: Text(
                          l10n.perkLevelReached(level).upper,
                          style: LBText.label(p, color: LB.gold)
                              .copyWith(letterSpacing: 2.4),
                        ),
                      ),
                      SizedBox(height: cell * .6),
                      Center(
                        child: Semantics(
                          header: true,
                          child: LBCellText(
                            l10n.perkPickTitle,
                            cell: 7 * context.uiScale,
                            color: p.lime,
                            glow: true,
                          ),
                        ),
                      ),
                      SizedBox(height: cell * 1.2),
                      for (final perk in choices) ...[
                        _PerkCard(perk: perk, onTap: () => onPick(perk)),
                        const SizedBox(height: 10),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PerkCard extends StatelessWidget {
  const _PerkCard({required this.perk, required this.onTap});

  final Perk perk;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final (name, desc) = PerkDraftOverlay.text(perk, l10n);
    return Semantics(
      button: true,
      label: '$name. $desc',
      excludeSemantics: true,
      onTap: onTap,
      child: LBBlock(
        onTap: onTap,
        padding: const EdgeInsets.fromLTRB(14, 14, 16, 14),
        child: Row(
          children: [
            Image.asset(perk.powerUp.spriteAsset, width: 44, height: 44),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name.upper,
                    style: LBText.button(p, color: perk.powerUp.color, size: 14)
                        .copyWith(letterSpacing: 1.8),
                  ),
                  const SizedBox(height: 4),
                  Text(desc, style: LBText.body(p, color: p.inkMuted, size: 12.5)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
