import 'dart:async';

import 'package:flutter/widgets.dart';

/// Drives [LaunchRoot]: the cover first, then the app under it, then the app
/// alone.
class LaunchController extends ChangeNotifier {
  /// If the app never reports its first screen, uncover it anyway.
  static const Duration coverTimeout = Duration(milliseconds: 1500);

  static LaunchController? _active;

  Widget? _app;
  bool _covered = true;
  Timer? _timer;

  Widget? get app => _app;
  bool get covered => _covered;

  /// Mounts [app]. With [keepCover] the cover stays on top until
  /// [firstScreenDrawn], so the app's own first frames (router, delegates)
  /// can never show as a blank flash.
  void show(Widget app, {bool keepCover = true}) {
    _app = app;
    _covered = keepCover;
    _timer?.cancel();
    if (keepCover) {
      _active = this;
      _timer = Timer(coverTimeout, _uncover);
    }
    notifyListeners();
  }

  void _uncover() {
    _timer?.cancel();
    if (identical(_active, this)) _active = null;
    if (!_covered) return;
    _covered = false;
    notifyListeners();
  }

  /// Called by the app's first screen once its first frame has drawn. Does
  /// nothing when no cover is up.
  static void firstScreenDrawn() => _active?._uncover();

  @override
  void dispose() {
    _timer?.cancel();
    if (identical(_active, this)) _active = null;
    super.dispose();
  }
}

/// The root widget of a launch. [cover] is drawn on the very first frame,
/// before the bootstrap has done anything.
class LaunchRoot extends StatelessWidget {
  const LaunchRoot({super.key, required this.controller, required this.cover});

  final LaunchController controller;
  final Widget cover;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          final app = controller.app;
          // Keyed, so uncovering never rebuilds the app underneath.
          return Stack(
            textDirection: TextDirection.ltr,
            fit: StackFit.expand,
            children: [
              if (app != null)
                KeyedSubtree(key: const ValueKey('launch-app'), child: app),
              if (controller.covered)
                KeyedSubtree(
                  key: const ValueKey('launch-cover'),
                  child: ExcludeSemantics(
                    excluding: app != null,
                    child: AbsorbPointer(child: cover),
                  ),
                ),
            ],
          );
        },
      );
}
