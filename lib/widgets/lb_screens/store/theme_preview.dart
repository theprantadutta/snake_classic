import 'dart:math' as math;

import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/core/di/injection.dart';
import 'package:snake_classic/design/lb_motion.dart';
import 'package:snake_classic/design/scenes/theme_scene.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/l10n/enum_l10n.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/utils/upper_case.dart';

/// What the player chose in a theme preview. The preview itself never acts
/// on it: the store does, after checking again that the choice is still
/// allowed (see [showThemePreview]).
enum ThemePreviewChoice { buy, apply }

/// The one action a preview may offer, decided by the store when it opens.
class ThemePreviewAction {
  const ThemePreviewAction({
    required this.choice,
    required this.label,
    required this.kind,
  });

  final ThemePreviewChoice choice;
  final String label;
  final LBBlockKind kind;
}

/// Opens a full-screen look at [theme] (in a game and on Home) WITHOUT
/// equipping it.
///
/// Guardrails, so a preview can never hand out a theme:
/// - It is paint only. The previewed palette lives in a [Theme] around the
///   preview's own subtree; nothing here calls ThemeCubit, PremiumCubit,
///   SharedPreferences, Drift or the sync engine. Closing it (X, CLOSE,
///   system back) changes nothing.
/// - [action] (BUY / APPLY) only closes the preview and reports the choice.
///   The caller must re-check ownership, availability and pending purchases
///   at that moment and go through its normal purchase / apply path.
Future<ThemePreviewChoice?> showThemePreview(
  BuildContext context, {
  required GameTheme theme,
  ThemePreviewAction? action,
}) {
  _track('opened', theme);
  return Navigator.of(context)
      .push<ThemePreviewChoice>(
        PageRouteBuilder<ThemePreviewChoice>(
          opaque: true,
          transitionDuration: LBMotion.base,
          reverseTransitionDuration: LBMotion.quick,
          pageBuilder: (_, _, _) => ThemePreview(theme: theme, action: action),
          transitionsBuilder: (_, animation, _, child) => FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: LBMotion.standard,
            ),
            child: child,
          ),
        ),
      )
      .then((choice) {
        _track(switch (choice) {
          ThemePreviewChoice.buy => 'buy_tapped',
          ThemePreviewChoice.apply => 'apply_tapped',
          null => 'closed',
        }, theme);
        return choice;
      });
}

/// `theme_preview` (stage `opened` / `closed` / `buy_tapped` /
/// `apply_tapped`). Uses the registered `funnel_stage` / `cosmetic_type` /
/// `cosmetic_id` dimensions, so it shows in reports without new
/// definitions. Purchases themselves are logged by the purchase flow.
void _track(String stage, GameTheme theme) {
  if (!getIt.isRegistered<AnalyticsFacade>()) return;
  getIt<AnalyticsFacade>().trackEvent('theme_preview', {
    'stage': stage,
    'cosmetic_type': 'theme',
    'cosmetic_id': EnumName(theme).name,
  });
}

/// The preview screen. Public for tests; open it with [showThemePreview].
class ThemePreview extends StatefulWidget {
  const ThemePreview({super.key, required this.theme, this.action});

  final GameTheme theme;
  final ThemePreviewAction? action;

  @override
  State<ThemePreview> createState() => _ThemePreviewState();
}

class _ThemePreviewState extends State<ThemePreview> {
  /// 0 = in a game, 1 = Home.
  int _page = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final palette = LBPalette.of(widget.theme);
    // The previewed palette is scoped to this subtree only.
    return Theme(
      data: Theme.of(context).copyWith(extensions: [palette]),
      child: Builder(
        builder: (context) {
          final p = context.lb;
          return Scaffold(
            backgroundColor: p.deep,
            body: LBGridBackground(
              child: SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: LB.margin + context.sideInset(),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 8),
                      _header(context, l10n),
                      const SizedBox(height: 10),
                      _tabs(context, l10n),
                      const SizedBox(height: 10),
                      Expanded(
                        child: ExcludeSemantics(
                          // A picture of a screen: nothing in it responds.
                          child: IgnorePointer(
                            child: AnimatedSwitcher(
                              duration: LBMotion.base,
                              child: _page == 0
                                  ? _GamePage(
                                      key: const ValueKey('game'),
                                      theme: widget.theme,
                                    )
                                  : _HomePage(
                                      key: const ValueKey('home'),
                                      theme: widget.theme,
                                    ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        l10n.storePreviewNote,
                        textAlign: TextAlign.center,
                        style: LBText.body(p, color: p.inkMuted, size: 11),
                      ),
                      const SizedBox(height: 8),
                      if (widget.action != null)
                        LBBlock(
                          key: const ValueKey('theme-preview-action'),
                          kind: widget.action!.kind,
                          height: 52,
                          alignment: Alignment.center,
                          feedback: false,
                          onTap: () =>
                              Navigator.of(context).pop(widget.action!.choice),
                          child: Text(
                            widget.action!.label.upper,
                            style: LBText.button(
                              p,
                              color: LBBlock.foregroundOf(
                                widget.action!.kind,
                                p,
                              ),
                              size: 13,
                            ),
                          ),
                        ),
                      LBTextAction(
                        key: const ValueKey('theme-preview-close'),
                        label: l10n.commonClose,
                        color: p.inkMuted,
                        onTap: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _header(BuildContext context, AppLocalizations l10n) {
    final p = context.lb;
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.storePreviewTitle.upper,
                style: LBText.label(p, color: p.inkMuted),
              ),
              const SizedBox(height: 4),
              Text(
                widget.theme.localizedName(l10n).upper,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: LBText.button(
                  p,
                  color: p.head,
                  size: 18,
                ).copyWith(letterSpacing: 2),
              ),
            ],
          ),
        ),
        LBIconBlock(
          icon: LBIcon.x,
          semanticLabel: l10n.commonClose,
          minHitSize: 48,
          onTap: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }

  Widget _tabs(BuildContext context, AppLocalizations l10n) {
    final p = context.lb;
    Widget tab(int index, String label) {
      final on = _page == index;
      return Expanded(
        child: Semantics(
          selected: on,
          button: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => setState(() => _page = index),
            child: SizedBox(
              height: 48,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    label.upper,
                    style: LBText.label(p, color: on ? p.head : p.inkDim),
                  ),
                  const SizedBox(height: 6),
                  AnimatedContainer(
                    duration: LBMotion.quick,
                    height: 2,
                    width: on ? 36 : 0,
                    decoration: BoxDecoration(
                      color: p.lime,
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Row(
      children: [
        tab(0, l10n.storePreviewInGame),
        tab(1, l10n.storePreviewHome),
      ],
    );
  }
}

/// A game in this theme: HUD, level meter, the board with its painted
/// scene and a snake going round, the info row and the D-pad.
class _GamePage extends StatelessWidget {
  const _GamePage({super.key, required this.theme});

  final GameTheme theme;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    return LayoutBuilder(
      builder: (context, c) {
        const meterH = 16.0;
        const infoH = 26.0;
        final padSize = math.min(c.maxHeight * .24, 150.0);
        final boardMax = c.maxHeight - 40 - meterH - 6 - infoH - padSize - 8;
        final side = math.max(80.0, math.min(c.maxWidth, boardMax));
        return Column(
          children: [
            SizedBox(
              height: 40,
              child: Row(
                children: [
                  Text('LV 3', style: LBText.label(p, color: p.head)),
                  const Spacer(),
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: p.blockStroke),
                    ),
                    child: Center(
                      child: LBPixelIcon(
                        LBIcon.pause,
                        cell: 2.4,
                        color: p.head,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: side,
              height: meterH,
              child: CustomPaint(
                painter: LBSnakeMeterPainter.level(
                  palette: p,
                  level: 3,
                  progress: .45,
                ),
              ),
            ),
            const SizedBox(height: 6),
            SizedBox(
              width: side,
              height: side,
              child: _PreviewBoard(theme: theme),
            ),
            SizedBox(
              width: side,
              height: infoH,
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  l10n.lbHudLen('7'),
                  style: LBText.label(p, color: p.inkMuted),
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: padSize,
              height: padSize,
              child: CustomPaint(painter: LBCrossPadPainter(palette: p)),
            ),
            const SizedBox(height: 8),
          ],
        );
      },
    );
  }
}

/// The board: the theme's own game backdrop (the same baked scene the real
/// board draws), its grid, a food and a snake circling the board.
class _PreviewBoard extends StatefulWidget {
  const _PreviewBoard({required this.theme});

  final GameTheme theme;

  @override
  State<_PreviewBoard> createState() => _PreviewBoardState();
}

class _PreviewBoardState extends State<_PreviewBoard>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  final ValueNotifier<double> _seconds = ValueNotifier(0);

  @override
  void initState() {
    super.initState();
    _ticker = createTicker((elapsed) {
      _seconds.value = elapsed.inMicroseconds / 1e6;
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Reduce motion: a still board.
    final still = LBMotion.reduced(context);
    if (still && _ticker.isActive) _ticker.stop();
    if (!still && !_ticker.isActive) _ticker.start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    _seconds.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        painter: _PreviewBoardPainter(
          theme: widget.theme,
          palette: context.lb,
          seconds: _seconds,
          pixelRatio: MediaQuery.devicePixelRatioOf(context),
        ),
      ),
    );
  }
}

class _PreviewBoardPainter extends CustomPainter {
  _PreviewBoardPainter({
    required this.theme,
    required this.palette,
    required this.seconds,
    required this.pixelRatio,
  }) : super(repaint: seconds);

  final GameTheme theme;
  final LBPalette palette;
  final ValueNotifier<double> seconds;
  final double pixelRatio;

  static const int cells = 12;
  static const int length = 7;
  static const double stepSeconds = .22;

  /// A loop round the board, two cells in from the wall.
  static final List<(int, int)> _loop = () {
    const a = 2, b = cells - 3;
    return <(int, int)>[
      for (var x = a; x < b; x++) (x, a),
      for (var y = a; y < b; y++) (b, y),
      for (var x = b; x > a; x--) (x, b),
      for (var y = b; y > a; y--) (a, y),
    ];
  }();

  @override
  void paint(Canvas canvas, Size size) {
    final p = palette;
    final c = size.width / cells;
    final rr = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(c * .28),
    );
    canvas.save();
    canvas.clipRRect(rr);
    final scene = ThemeScenes.of(theme);
    canvas.drawRect(Offset.zero & size, Paint()..color = p.board);
    if (scene != null) {
      ThemeScenes.paint(
        canvas,
        size,
        theme,
        menu: false,
        pixelRatio: pixelRatio,
      );
      if (scene.hasMotion) scene.paintMotion(canvas, size, seconds.value);
    }
    final grid = Paint()
      ..color = p.lime.withValues(alpha: .09)
      ..strokeWidth = 1;
    for (var i = 1; i < cells; i++) {
      canvas.drawLine(Offset(i * c, 0), Offset(i * c, size.height), grid);
      canvas.drawLine(Offset(0, i * c), Offset(size.width, i * c), grid);
    }

    Rect cell(int x, int y) =>
        Rect.fromLTWH(x * c + c * .06, y * c + c * .06, c * .88, c * .88);

    // Food, in the middle of the loop.
    canvas.drawCircle(
      Offset((cells / 2) * c, (cells / 2) * c),
      c * .32,
      Paint()..color = p.food,
    );

    final style = scene?.snakeStyle ?? const SnakeStyle();
    final step = (seconds.value / stepSeconds).floor();
    for (var i = length - 1; i >= 0; i--) {
      final (x, y) = _loop[(step - i) % _loop.length];
      final t = i / (length - 1);
      final color = i == 0
          ? (style.head ?? p.head)
          : Color.alphaBlend(
              style
                  .segmentColor(i, t, p.lime)
                  .withValues(alpha: 1 - style.tailFade * t),
              p.board,
            );
      canvas.drawRRect(
        RRect.fromRectAndRadius(cell(x, y), Radius.circular(c * .22)),
        Paint()..color = color,
      );
    }
    canvas.restore();

    canvas.drawRRect(
      rr.deflate(.5),
      Paint()
        ..color = p.wall
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
  }

  @override
  bool shouldRepaint(_PreviewBoardPainter old) =>
      old.theme != theme || old.palette != palette || old.seconds != seconds;
}

/// Home in this theme: title, best score, PLAY and the tiles. Sample
/// numbers, not the player's: this is how it looks, not what they have.
class _HomePage extends StatelessWidget {
  const _HomePage({super.key, required this.theme});

  final GameTheme theme;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    Widget tile(String title, String sub) => Expanded(
      child: LBBlock(
        height: 64,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(title, maxLines: 1, style: LBText.button(p, size: 12)),
            const SizedBox(height: 4),
            Text(
              sub,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: LBText.body(p, size: 10.5),
            ),
          ],
        ),
      ),
    );
    return LayoutBuilder(
      builder: (context, c) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'SNAKE CLASSIC',
            style: LBText.button(
              p,
              color: p.lime,
              size: 13,
            ).copyWith(letterSpacing: 2),
          ),
          const SizedBox(height: 14),
          Text(l10n.lbYourBest, style: LBText.label(p, color: LB.gold)),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: LBCellText(
              '1280',
              cell: math.min(10, c.maxHeight * .025),
              color: p.head.withValues(alpha: .55),
            ),
          ),
          const Spacer(),
          LBBlock(
            kind: LBBlockKind.fill,
            height: math.min(110, c.maxHeight * .2),
            alignment: Alignment.center,
            child: Text(
              l10n.lbPlay,
              style: LBText.value(p, color: p.onLime, size: 34),
            ),
          ),
          const Spacer(),
          Row(
            children: [
              tile(l10n.lbHomeVersus, l10n.lbHomeVersusSubOffline),
              tile(l10n.lbHomeSeason, l10n.lbHomeSeasonSubNone),
            ],
          ),
          Row(
            children: [
              tile(l10n.lbHomeStore, l10n.lbHomeStoreSub),
              tile(l10n.lbHomeRanks, l10n.lbHomeRanksSubNone('1280')),
            ],
          ),
        ],
      ),
    );
  }
}
