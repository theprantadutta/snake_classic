import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/lb_motion.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/services/native_splash.dart';
import 'package:snake_classic/services/telemetry/install_identity.dart';
import 'package:snake_classic/widgets/lb/lb.dart';

/// The loading screen's picture: logo, progress cells, tip, version.
///
/// Drawn twice in a row at launch and it has to look like one screen: first
/// as the launch cover (main.dart), before the bootstrap, then by
/// LoadingScreen, which does the actual work. So it reads nothing the
/// bootstrap sets up (no DI, no cubits), keeps one tip for the whole launch,
/// and picks the logo's fade-in up wherever the native splash's exit has got
/// to.
///
/// It also owns the hand-over from the native splash: [NativeSplash.ready]
/// goes out after the first frame that shows this view.
class LaunchLoadingView extends StatefulWidget {
  const LaunchLoadingView({
    super.key,
    this.progress = 0,
    this.stepLabel,
    this.version,
  });

  final double progress;

  /// What the progress bar tells a screen reader; "Initializing" if null.
  final String? stepLabel;

  /// App version for the footer.
  final String? version;

  /// The version, once the bootstrap has read it.
  static String? get knownVersion => InstallIdentity.current?.appVersion;

  @override
  State<LaunchLoadingView> createState() => _LaunchLoadingViewState();
}

class _LaunchLoadingViewState extends State<LaunchLoadingView>
    with SingleTickerProviderStateMixin {
  /// One tip per launch (COPY.md: "rotate one per launch").
  static final int _tipIndex = Random().nextInt(8);

  // Resolved at render time so the tips follow the ambient locale.
  List<String> _tips(AppLocalizations l10n) => [
        l10n.lbTip1,
        l10n.lbTip2,
        l10n.lbTip3,
        l10n.lbTip4,
        l10n.lbTip5,
        l10n.lbTip6,
        l10n.lbTip7,
        l10n.lbTip8,
      ];

  /// The logo, measured after the first frame so the native splash can land
  /// its mark exactly on it.
  final GlobalKey _markKey = GlobalKey();

  /// Logo + title opacity. Hidden while the native splash still covers the
  /// screen (Android), then faded in as the splash mark lands on the logo,
  /// so the two marks never show side by side.
  late final AnimationController _brand = AnimationController(
    vsync: this,
    value: NativeSplash.handoverPending ? 0 : 1,
  );
  late final ProxyAnimation _brandOpacity = ProxyAnimation(_brand);
  bool _revealStarted = false;

  @override
  void initState() {
    super.initState();
    // Only the first call of a launch does anything.
    unawaited(NativeSplash.ready(landingBoard: _logoBoard));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_revealStarted || _brand.value >= 1) return;
    _revealStarted = true;
    // Already leaving (this view replaced the cover mid-exit): join in now,
    // before this frame paints, or the logo would blink out for a frame.
    if (NativeSplash.exitStarted) {
      _revealBrand(NativeSplash.exitTiming);
    } else {
      unawaited(NativeSplash.exit.then(_revealBrand));
    }
  }

  void _revealBrand(NativeSplashExit? exit) {
    if (!mounted || _brand.value >= 1) return;
    if (exit == null || LBMotion.reduced(context)) {
      _brand.animateTo(1, duration: LBMotion.of(context, LBMotion.quick));
      return;
    }
    // Follow the native exit's clock: fade in over its logo window.
    final (from, to) = exit.logoFadeIn;
    final total = exit.delay + exit.duration;
    final totalMs = total.inMilliseconds;
    if (totalMs <= 0) {
      _brand.value = 1;
      return;
    }
    final start = (exit.delay + exit.duration * from).inMilliseconds / totalMs;
    final end = (exit.delay + exit.duration * to).inMilliseconds / totalMs;
    _brandOpacity.parent = CurvedAnimation(
      parent: _brand,
      curve: Interval(start, end, curve: LBMotion.standard),
    );
    final elapsed = NativeSplash.sinceExit.inMilliseconds / totalMs;
    _brand
      ..duration = total
      ..forward(from: elapsed.clamp(0.0, 1.0));
  }

  /// The 7x7 board of the logo in global logical pixels (the mark's frame is
  /// 12% padding on each side, see LBCellSMark).
  Rect? _logoBoard() {
    final box = _markKey.currentContext?.findRenderObject();
    if (box is! RenderBox || !box.hasSize || !box.attached) return null;
    final rect = Rect.fromPoints(
      box.localToGlobal(Offset.zero),
      box.localToGlobal(box.size.bottomRight(Offset.zero)),
    );
    return rect.deflate(rect.width * .12);
  }

  @override
  void dispose() {
    _brand.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final s = context.uiScale;
    final pct = (widget.progress.clamp(0.0, 1.0) * 100).round();
    return Scaffold(
      body: LBGridBackground(
        child: SafeArea(child: LayoutBuilder(
      builder: (context, constraints) {
        // Same never-scroll, never-overflow guarantee as before: on a very
        // short screen the whole column scales down instead.
        return FittedBox(
          fit: BoxFit.scaleDown,
          child: SizedBox(
            width: constraints.maxWidth,
            height: constraints.maxHeight < 560 ? 560 : constraints.maxHeight,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: context.lbGutter),
              child: Column(
                children: [
                  const Spacer(flex: 5),
                  FadeTransition(
                    opacity: _brandOpacity,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        LBCellSMark(key: _markKey, size: 146 * s),
                        SizedBox(height: 40 * s),
                        LBCellText('SNAKE', cell: 9 * s, glow: true, semanticsLabel: 'Snake Classic'),
                        SizedBox(height: 14 * s),
                        ExcludeSemantics(
                          child: Text(
                            'CLASSIC',
                            // Full-strength head colour plus a soft dark
                            // halo: it has to read on every theme's
                            // backdrop, including Miami Nights' sunset.
                            style: LBText.label(p, color: p.head).copyWith(
                              fontSize: 13,
                              letterSpacing: 13,
                              shadows: const [
                                Shadow(color: Color(0xCC000000), blurRadius: 8),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(flex: 4),
                  SizedBox(
                    width: 144 * s,
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(end: widget.progress),
                      duration: const Duration(milliseconds: 200),
                      builder: (context, v, _) => LBCellsBar(
                        count: 12,
                        value: v,
                        semanticsLabel: widget.stepLabel ?? l10n.ldInitializing,
                      ),
                    ),
                  ),
                  SizedBox(height: 16 * s),
                  Semantics(
                    liveRegion: true,
                    child: Text(
                      l10n.lbSplashStatus(context.formatInt(pct)),
                      style: LBText.label(p, color: p.inkDim).copyWith(fontSize: 10),
                    ),
                  ),
                  SizedBox(height: 40 * s),
                  LBBlock(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
                    child: Row(
                      children: [
                        const LBPixelIcon(LBIcon.flame, cell: 3.4, color: LB.gold, accent: LB.bonk),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: '${l10n.lbTipLabel} · ',
                                  style: TextStyle(color: p.head, fontWeight: FontWeight.w800),
                                ),
                                TextSpan(text: _tips(l10n)[_tipIndex]),
                              ],
                            ),
                            style: LBText.body(p, color: p.ink, size: 11.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(flex: 3),
                  Text(
                    l10n.lbSplashFooter(widget.version ?? ''),
                    style: LBText.label(p, color: p.inkDim.withValues(alpha: .3)).copyWith(fontSize: 8.5),
                  ),
                  SizedBox(height: 20 * s),
                ],
              ),
            ),
          ),
        );
      },
        )),
      ),
    );
  }
}
