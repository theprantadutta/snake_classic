import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/core/di/injection.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/analytics/retention_events.dart';
import 'package:snake_classic/services/cross_promo.dart';
import 'package:snake_classic/utils/upper_case.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/widgets/lb_screens/auth/lb_auth_widgets.dart';
import 'package:snake_classic/widgets/lb_screens/settings/more_games_section.dart';
import 'package:snake_classic/widgets/more_games/shooter_scene.dart';
import 'package:url_launcher/url_launcher.dart';

/// "More from us": the owner's other games, one card each, opened from the
/// Home menu and from Settings. Only games with a listing on this platform's
/// store are shown (see [CrossPromo.forPlatform]).
///
/// Store-policy rules live on [PromotedGame]: no rewards for installing,
/// tap-only, each platform links to its own store. Analytics: `more_games`
/// (`stage`: `shown` per card when built, `tapped`, `open_failed`).
class MoreGamesScreen extends StatelessWidget {
  const MoreGamesScreen({super.key, this.platform, this.isWeb = kIsWeb});

  /// Overrides [defaultTargetPlatform] (tests).
  final TargetPlatform? platform;
  final bool isWeb;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return LBScaffold(
      title: l10n.moreGamesTitle,
      subtitle: l10n.moreGamesSubtitle,
      gutter: MoreGamesList.gutter(context),
      body: MoreGamesList(platform: platform, isWeb: isWeb),
    );
  }
}

/// The screen's body. The first game gets a big card with game pictures, the
/// others a card each: one column on a phone, two where there is room.
class MoreGamesList extends StatelessWidget {
  const MoreGamesList({super.key, this.platform, this.isWeb = kIsWeb});

  final TargetPlatform? platform;
  final bool isWeb;

  /// Wider than other lists: the pictures carry it.
  static const double _maxWidth = 1000;

  static double gutter(BuildContext context) =>
      context.lbEdge + context.sideInset(maxWidth: _maxWidth);

  @override
  Widget build(BuildContext context) {
    final p = platform ?? defaultTargetPlatform;
    final games = CrossPromo.forPlatform(p, isWeb: isWeb);
    final side = gutter(context);
    final wide = MediaQuery.sizeOf(context).width >= 600;
    Widget card(PromotedGame g, {bool featured = false}) => MoreGameCard(
      game: g,
      url: g.urlFor(p, isWeb: isWeb)!,
      featured: featured,
      sideways: featured && wide,
    );
    final rest = games.skip(1).toList();
    return ListView(
      padding: EdgeInsets.fromLTRB(
        side,
        context.lbCell * .9,
        side,
        context.lbCell * 1.5,
      ),
      children: [
        if (games.isNotEmpty) card(games.first, featured: true),
        if (wide)
          for (var i = 0; i < rest.length; i += 2)
            // Cards side by side end at the same height.
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: card(rest[i])),
                  Expanded(
                    child: i + 1 < rest.length
                        ? card(rest[i + 1])
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            )
        else
          for (final g in rest) card(g),
      ],
    );
  }
}

/// The translated one-liner for a promoted game, or null if it has none.
String? moreGameDescription(AppLocalizations l10n, String id) => switch (id) {
  'cosmo_strike' => l10n.moreGamesSpaceShooter,
  'sunstone' => l10n.moreGamesSunstone,
  'pourfect' => l10n.moreGamesPourfect,
  'screw_out' => l10n.moreGamesScrewOut,
  'gridwell' => l10n.moreGamesGridwell,
  'jadewell' => l10n.moreGamesJadewell,
  'featherwell' => l10n.moreGamesFeatherwell,
  _ => null,
};

/// Three short facts per game. Each one is a claim of that game's own store
/// page (checked 2026-12-31); check again before changing one.
List<String> moreGameFacts(AppLocalizations l10n, String id) => switch (id) {
  'cosmo_strike' => [
    l10n.moreGamesOffline,
    l10n.moreGamesModes(8),
    l10n.moreGamesDaily,
  ],
  'sunstone' => [
    l10n.moreGamesOffline,
    l10n.moreGamesDaily,
    l10n.moreGamesWorldRanks,
  ],
  'pourfect' => [
    l10n.moreGamesLevels(150),
    l10n.moreGamesSolvable,
    l10n.moreGamesDaily,
  ],
  'screw_out' => [
    l10n.moreGamesLevels(160),
    l10n.moreGamesNoTimers,
    l10n.moreGamesOffline,
  ],
  'gridwell' => [
    l10n.moreGamesLevels(150),
    l10n.moreGamesOffline,
    l10n.moreGamesDaily,
  ],
  'jadewell' => [
    l10n.moreGamesOffline,
    l10n.moreGamesSolvable,
    l10n.moreGamesDaily,
  ],
  'featherwell' => [
    l10n.moreGamesLevels(150),
    l10n.moreGamesNoTimers,
    l10n.moreGamesOffline,
  ],
  _ => const [],
};

class MoreGameCard extends StatefulWidget {
  const MoreGameCard({
    super.key,
    required this.game,
    required this.url,
    this.featured = false,
    this.sideways = false,
  });

  final PromotedGame game;
  final String url;

  /// The big card on top: more text, game pictures and a filled button.
  final bool featured;

  /// Picture beside the text instead of above it (tablets).
  final bool sideways;

  @override
  State<MoreGameCard> createState() => _MoreGameCardState();
}

class _MoreGameCardState extends State<MoreGameCard> {
  AnalyticsFacade? get _analytics =>
      getIt.isRegistered<AnalyticsFacade>() ? getIt<AnalyticsFacade>() : null;

  @override
  void initState() {
    super.initState();
    // A ListView builds a card when it comes near the viewport: a fair
    // "seen" count without a visibility package.
    unawaited(_analytics?.trackMoreGames(stage: 'shown', game: widget.game.id));
  }

  Future<void> _open() async {
    final analytics = _analytics;
    unawaited(analytics?.trackMoreGames(stage: 'tapped', game: widget.game.id));
    var opened = false;
    try {
      opened = await launchUrl(
        Uri.parse(widget.url),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      opened = false;
    }
    if (!opened) {
      unawaited(
        analytics?.trackMoreGames(stage: 'open_failed', game: widget.game.id),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final game = widget.game;
    final line = moreGameDescription(l10n, game.id);

    final text = Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.featured) ...[
            Text(
              l10n.moreGamesOurPick.upper,
              style: LBText.label(p, color: LB.gold),
            ),
            const SizedBox(height: 10),
          ],
          Row(
            children: [
              SizedBox(
                width: 52 * context.uiScale,
                child: MoreGameIcon(game: game),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      game.name.toUpperCase(),
                      style: LBText.button(p, size: 14),
                    ),
                    if (line != null) ...[
                      const SizedBox(height: 3),
                      Text(
                        line,
                        style: LBText.body(
                          p,
                          color: p.ink.withValues(alpha: .85),
                          size: 11.5,
                        ).copyWith(height: 1.3),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          if (widget.featured) ...[
            const SizedBox(height: 12),
            Text(
              l10n.moreGamesSpaceShooterMore,
              style: LBText.body(p, size: 11.5),
            ),
          ],
          const SizedBox(height: 12),
          Wrap(
            spacing: 14,
            runSpacing: 6,
            children: [
              for (final fact in moreGameFacts(l10n, game.id)) _Fact(fact),
            ],
          ),
          if (widget.featured && !widget.sideways) ...[
            const SizedBox(height: 14),
            _Shots(game.shots),
          ],
          const SizedBox(height: 14),
          if (widget.featured)
            LBPrimaryBlock(label: l10n.moreGamesGet, onTap: _open, height: 48)
          else
            Row(
              children: [
                Flexible(
                  child: Text(
                    l10n.moreGamesGet.upper,
                    style: LBText.button(p, color: p.lime, size: 12.5),
                  ),
                ),
                const SizedBox(width: 9),
                LBPixelIcon(LBIcon.next, cell: 2.2, color: p.lime),
              ],
            ),
        ],
      ),
    );

    final artAsset = game.artAsset;
    final art = artAsset == null
        ? const AspectRatio(aspectRatio: 2, child: ShooterScene())
        : _Picture(artAsset, aspect: 2);
    return LBBlock(
      onTap: _open,
      semanticLabel: [game.name, ?line, l10n.moreGamesGet].join('. '),
      padding: EdgeInsets.zero,
      child: ExcludeSemantics(
        child: widget.sideways
            ? Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(5),
                            child: art,
                          ),
                          const SizedBox(height: 8),
                          _Shots(game.shots),
                        ],
                      ),
                    ),
                  ),
                  Expanded(child: text),
                ],
              )
            : Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [art, text],
              ),
      ),
    );
  }
}

/// Two pictures of the game being played, side by side.
class _Shots extends StatelessWidget {
  const _Shots(this.shots);

  final List<String> shots;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      for (final (i, shot) in shots.indexed) ...[
        if (i > 0) const SizedBox(width: 8),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: _Picture(shot, aspect: 702 / 324),
          ),
        ),
      ],
    ],
  );
}

/// A game picture. Its room is kept while it loads, so nothing moves.
class _Picture extends StatelessWidget {
  const _Picture(this.asset, {required this.aspect});

  final String asset;
  final double aspect;

  @override
  Widget build(BuildContext context) => AspectRatio(
    aspectRatio: aspect,
    child: Image.asset(
      asset,
      fit: BoxFit.cover,
      filterQuality: FilterQuality.medium,
      errorBuilder: (_, _, _) => const SizedBox.expand(),
    ),
  );
}

class _Fact extends StatelessWidget {
  const _Fact(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final p = context.lb;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        LBPixelIcon(LBIcon.check, cell: 2.2, color: p.lime),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            text,
            style: LBText.body(p, color: p.ink, size: 11),
          ),
        ),
      ],
    );
  }
}
