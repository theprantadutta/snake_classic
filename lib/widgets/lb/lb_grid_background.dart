import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/lb_tokens.dart';
import 'package:snake_classic/design/scenes/scenes.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/utils/responsive.dart';
import 'package:snake_classic/widgets/lb/scene_menu_motion.dart';

/// The board every screen sits on (DESIGN_SPEC §3): the palette's board
/// colour with 1 dp grid lines every [LB.cell] (scaled on tablets).
///
/// The grid is painted once into its own layer, so a screen animating above
/// it never repaints the lines.
class LBGridBackground extends StatefulWidget {
  const LBGridBackground({super.key, required this.child, this.color});

  final Widget child;

  /// Board colour override (e.g. the gameplay board's deeper tone).
  final Color? color;

  /// Whether the board behind a screen is a painted theme scene rather
  /// than the flat palette board colour.
  static bool paintsScene(BuildContext context) =>
      ThemeScenes.ofPalette(context.lb) != null;

  @override
  State<LBGridBackground> createState() => _LBGridBackgroundState();
}

/// Where a game board sits inside an [LBGridBackground], and how many cells
/// it has across: the background grid then takes the board's cell size and
/// lines, so the squares outside the board run straight into the board's
/// own (owner, Dec 2026: the board looked out of place on a grid of a
/// different size). Reported by [LBGridAligned].
@immutable
class LBGridAnchor {
  const LBGridAnchor(this.rect, this.columns, {this.strength = 1});

  /// The board, in the background's own coordinates.
  final Rect rect;
  final int columns;

  /// Multiplies the grid lines' alpha (below 1 = quieter grid).
  final double strength;

  double get cell => rect.width / columns;

  @override
  bool operator ==(Object other) =>
      other is LBGridAnchor &&
      other.rect == rect &&
      other.columns == columns &&
      other.strength == strength;

  @override
  int get hashCode => Object.hash(rect, columns, strength);
}

class _LBGridScope extends InheritedWidget {
  const _LBGridScope({
    required this.anchor,
    required this.paintKey,
    required super.child,
  });

  final ValueNotifier<LBGridAnchor?> anchor;
  final GlobalKey paintKey;

  @override
  bool updateShouldNotify(_LBGridScope old) => false;
}

/// Wrap a game board in this to line the background grid up with it: see
/// [LBGridAnchor]. It measures itself after every layout; outside an
/// [LBGridBackground] it does nothing.
class LBGridAligned extends StatefulWidget {
  const LBGridAligned({
    super.key,
    required this.columns,
    required this.child,
    this.strength = 1,
  });

  final int columns;
  final Widget child;

  /// How strong the background grid is while this board is on screen
  /// (Versus uses a quieter grid).
  final double strength;

  @override
  State<LBGridAligned> createState() => _LBGridAlignedState();
}

class _LBGridAlignedState extends State<LBGridAligned> {
  _LBGridScope? _scope;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _scope = context.getInheritedWidgetOfExactType<_LBGridScope>();
  }

  void _measure() {
    if (!mounted) return;
    final scope = _scope;
    final me = context.findRenderObject();
    final host = scope?.paintKey.currentContext?.findRenderObject();
    if (scope == null ||
        me is! RenderBox ||
        host is! RenderBox ||
        !me.hasSize ||
        !host.hasSize ||
        widget.columns <= 0) {
      return;
    }
    final topLeft = me.localToGlobal(Offset.zero, ancestor: host);
    final next = LBGridAnchor(
      topLeft & me.size,
      widget.columns,
      strength: widget.strength,
    );
    if (scope.anchor.value != next) scope.anchor.value = next;
  }

  @override
  void dispose() {
    final scope = _scope;
    if (scope != null) {
      // Not during the tree's teardown frame: the notifier may repaint.
      SchedulerBinding.instance.addPostFrameCallback((_) {
        // The background may have gone in the same frame (the whole screen
        // closed); its notifier is disposed then.
        if (scope.paintKey.currentContext == null) return;
        if (scope.anchor.value?.columns == widget.columns) {
          scope.anchor.value = null;
        }
      });
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // After every layout, so a rotation or a resized banner moves the grid
    // with the board.
    SchedulerBinding.instance.addPostFrameCallback((_) => _measure());
    return widget.child;
  }
}

class _LBGridBackgroundState extends State<LBGridBackground> {
  final ValueNotifier<LBGridAnchor?> _anchor = ValueNotifier(null);
  final GlobalKey _paintKey = GlobalKey();

  Widget get child => widget.child;
  Color? get color => widget.color;

  @override
  void dispose() {
    _anchor.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Fill the space we are given. The background sizes to its child, and a
    // body that shrink-wraps (a SingleChildScrollView under the Scaffold's
    // loose constraints) left a flat, grid-less band under short content:
    // the bottom quarter of game over on an iPad, with or without a banner
    // (owner, 2026-12-13). Unbounded (inside a scroll or a Column): as before.
    return LayoutBuilder(
      builder: (context, constraints) => _LBGridScope(
        anchor: _anchor,
        paintKey: _paintKey,
        child: _paint(
          context,
          constraints.hasBoundedWidth && constraints.hasBoundedHeight
              ? SizedBox.expand(child: child)
              : child,
        ),
      ),
    );
  }

  Widget _paint(BuildContext context, Widget child) {
    final p = context.lb;
    final cell = LB.cell * context.uiScale;
    // Themes with a scene paint it behind the grid instead of the flat
    // board colour (screens that pass their own colour keep it).
    final sceneTheme = color == null ? ThemeScenes.themeOfPalette(p) : null;
    final scene = sceneTheme == null ? null : ThemeScenes.of(sceneTheme);
    final hasScene = sceneTheme != null && scene != null;
    // The screen sits under the same parents whatever the theme: a fixed
    // Stack with the screen keyed in it, below the keyed grid painter
    // (a GlobalKey, so it moves across the outer box/scene switch). Picking
    // a theme with menu motion used to swap a bare child for a Stack, which
    // rebuilt the screen and threw its scroll list back to the top.
    final grid = CustomPaint(
      key: _paintKey,
      painter: _GridPainter(cell: cell, color: p.gridLine, anchor: _anchor),
      isComplex: true,
      willChange: false,
      child: Stack(
        fit: StackFit.passthrough,
        children: [
          if (hasScene && scene.hasMenuMotion)
            Positioned.fill(child: SceneMenuMotion(scene: scene)),
          KeyedSubtree(key: const ValueKey('lb-grid-screen'), child: child),
        ],
      ),
    );
    if (hasScene) {
      return CustomPaint(
        painter: _ScenePainter(sceneTheme),
        isComplex: true,
        willChange: false,
        child: grid,
      );
    }
    return ColoredBox(color: color ?? p.board, child: grid);
  }
}

extension LBLayout on BuildContext {
  /// The grid cell size on this device ([LB.cell] × uiScale).
  double get lbCell => LB.cell * uiScale;

  /// Horizontal content padding: block edges land [LB.screenEdge] (16 dp)
  /// from the screen edge, since every block keeps [LB.blockSpace] around
  /// itself. Centred and capped on tablets via [sideInset].
  ///
  /// It used to be one grid cell (~22 dp) plus the block's space: 26 dp of
  /// margin on a 384 dp phone read as a narrow column (owner, 2026-12-12).
  /// [lbGutter] without the tablet centring inset: the 16 dp block edge
  /// alone. Use it inside a box that is already width-capped (a dialog, a
  /// side column), where adding the screen-wide inset again would squeeze
  /// the content to nothing on a landscape tablet.
  double get lbEdge => (LB.screenEdge - LB.blockSpace) * uiScale;

  double get lbGutter {
    final edge = (LB.screenEdge - LB.blockSpace) * uiScale;
    final inset = sideInset();
    return inset > 0 ? inset + edge : edge;
  }
}

class _ScenePainter extends CustomPainter {
  const _ScenePainter(this.theme);

  final GameTheme theme;

  // The menu variant of the scene: calmer, since text sits on it.
  @override
  void paint(Canvas canvas, Size size) => ThemeScenes.paint(
    canvas,
    size,
    theme,
    menu: true,
    pixelRatio: ThemeScenes.devicePixelRatio,
  );

  @override
  bool shouldRepaint(_ScenePainter old) => old.theme != theme;
}

class _GridPainter extends CustomPainter {
  _GridPainter({required this.cell, required this.color, this.anchor})
    : super(repaint: anchor);

  final double cell;
  final Color color;

  /// A board to line up with ([LBGridAligned]); null: the plain grid.
  final ValueListenable<LBGridAnchor?>? anchor;

  @override
  void paint(Canvas canvas, Size size) {
    final a = anchor?.value;
    final paint = Paint()
      ..color = a == null
          ? color
          : color.withValues(alpha: color.a * a.strength)
      ..strokeWidth = 1;
    if (a != null && a.cell > 2) {
      // The board's own cell size and lines, carried out to the screen's
      // edges, each running right up to the board's border (it sits one
      // cell-gap outside the cells, BoardFrame). Inside, the board draws
      // its own lines.
      final pitch = a.cell;
      final out = pitch * .06 + 1;
      final r = a.rect;
      final x0 = r.left % pitch;
      final y0 = r.top % pitch;
      const eps = .5;
      for (var x = x0; x <= size.width; x += pitch) {
        if (x >= r.left - eps && x <= r.right + eps) {
          canvas.drawLine(Offset(x, 0), Offset(x, r.top - out), paint);
          canvas.drawLine(
            Offset(x, r.bottom + out),
            Offset(x, size.height),
            paint,
          );
        } else {
          canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
        }
      }
      for (var y = y0; y <= size.height; y += pitch) {
        if (y >= r.top - eps && y <= r.bottom + eps) {
          canvas.drawLine(Offset(0, y), Offset(r.left - out, y), paint);
          canvas.drawLine(
            Offset(r.right + out, y),
            Offset(size.width, y),
            paint,
          );
        } else {
          canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
        }
      }
      return;
    }
    // Centre the grid horizontally so the lines line up with content that is
    // centred by sideInset() on tablets; on a 360 dp phone this is 0.
    final x0 = ((size.width % cell) / 2);
    for (var x = x0; x <= size.width; x += cell) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (var y = 0.0; y <= size.height; y += cell) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_GridPainter old) =>
      old.cell != cell || old.color != color || old.anchor != anchor;
}
