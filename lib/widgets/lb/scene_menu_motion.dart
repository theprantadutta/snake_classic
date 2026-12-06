import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/scenes/theme_scene.dart';

/// An event theme's motion behind a menu screen (the Sleighther snowfall),
/// between the scene and the screen's content.
///
/// Stepped by a 30 fps timer, not a vsync ticker: Home was profiled
/// redrawing 90 times a second under a ticker (see LBHomeSnake). It stops
/// whenever the screen is covered by another route (TickerMode) and stays
/// still with "reduce motion" on (the cached backdrop already carries
/// resting snow). Its own RepaintBoundary, and it never takes a pointer.
class SceneMenuMotion extends StatefulWidget {
  const SceneMenuMotion({super.key, required this.scene});

  final ThemeScene scene;

  @override
  State<SceneMenuMotion> createState() => _SceneMenuMotionState();
}

class _SceneMenuMotionState extends State<SceneMenuMotion> {
  static const Duration _frame = Duration(milliseconds: 33);

  Timer? _timer;
  ValueListenable<TickerModeData>? _tickerMode;
  final _clock = Stopwatch();
  final _repaint = ValueNotifier<double>(0);
  bool _still = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final mode = TickerMode.getValuesNotifier(context);
    if (!identical(mode, _tickerMode)) {
      _tickerMode?.removeListener(_sync);
      _tickerMode = mode..addListener(_sync);
    }
    _still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    _sync();
  }

  void _sync() {
    if (!mounted) return;
    final run = !_still && (_tickerMode?.value.enabled ?? true);
    if (!run) {
      _timer?.cancel();
      _timer = null;
      _clock.stop();
    } else if (_timer == null) {
      _clock.start();
      _timer = Timer.periodic(_frame, (_) {
        _repaint.value = _clock.elapsedMicroseconds / 1e6;
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _tickerMode?.removeListener(_sync);
    _repaint.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_still) return const SizedBox.shrink();
    return IgnorePointer(
      child: RepaintBoundary(
        child: CustomPaint(
          painter: _MotionPainter(widget.scene, _repaint),
        ),
      ),
    );
  }
}

class _MotionPainter extends CustomPainter {
  _MotionPainter(this.scene, this.seconds) : super(repaint: seconds);

  final ThemeScene scene;
  final ValueListenable<double> seconds;

  @override
  void paint(Canvas canvas, Size size) =>
      scene.paintMenuMotion(canvas, size, seconds.value);

  @override
  bool shouldRepaint(_MotionPainter old) => old.scene != scene;
}
