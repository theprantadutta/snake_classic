import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/core/di/injection.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/router/routes.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/analytics/retention_events.dart';
import 'package:snake_classic/services/cross_promo.dart';
import 'package:snake_classic/utils/upper_case.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/widgets/lb_screens/settings/settings_rows.dart';

/// Settings → "More games from us": one row that opens the More games
/// screen. Hidden when no game has a store link on this platform (web,
/// desktop).
class MoreGamesSection extends StatelessWidget {
  const MoreGamesSection({super.key, this.platform, this.isWeb = kIsWeb});

  /// Overrides [defaultTargetPlatform] (tests).
  final TargetPlatform? platform;
  final bool isWeb;

  @override
  Widget build(BuildContext context) {
    final p = platform ?? defaultTargetPlatform;
    final games = CrossPromo.forPlatform(p, isWeb: isWeb);
    if (games.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    return SettingsSection(
      label: l10n.settingsSectionMoreGames,
      children: [
        LBBlock(
          onTap: () => openMoreGames(context, source: 'settings'),
          semanticLabel: l10n.moreGamesTitle,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: ExcludeSemantics(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.moreGamesTitle.upper,
                        style: LBText.button(context.lb, size: 13),
                      ),
                    ),
                    LBPixelIcon(LBIcon.next, cell: 2.4, color: context.lb.lime),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    for (final (i, g) in games.indexed) ...[
                      if (i > 0) const SizedBox(width: 8),
                      Flexible(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            maxWidth: 48 * context.uiScale,
                          ),
                          child: MoreGameIcon(game: g),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  games.map((g) => g.name).join(', '),
                  style: LBText.body(context.lb, size: 11),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// A promoted game's store icon: a square as wide as it is given.
class MoreGameIcon extends StatelessWidget {
  const MoreGameIcon({super.key, required this.game});

  final PromotedGame game;

  @override
  Widget build(BuildContext context) => AspectRatio(
    aspectRatio: 1,
    child: LayoutBuilder(
      builder: (_, box) => ClipRRect(
        borderRadius: BorderRadius.circular(box.maxWidth * .22),
        child: Image.asset(
          game.iconAsset,
          fit: BoxFit.cover,
          filterQuality: FilterQuality.medium,
          // Never let a missing asset break the screen.
          errorBuilder: (_, _, _) => const SizedBox.expand(),
        ),
      ),
    ),
  );
}

/// Opens the More games screen and logs where from (`menu` / `settings`).
void openMoreGames(BuildContext context, {required String source}) {
  if (getIt.isRegistered<AnalyticsFacade>()) {
    unawaited(
      getIt<AnalyticsFacade>().trackMoreGames(stage: 'opened', source: source),
    );
  }
  context.push(AppRoutes.moreGames);
}
