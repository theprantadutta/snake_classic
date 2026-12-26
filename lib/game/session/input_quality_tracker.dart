/// Where a touch landed, as the game screen's layout knows it.
enum TouchZone {
  /// On the control the player steers with.
  steering,

  /// On something that is not for steering (the HUD's pause button).
  ignored,
}

/// The touch counts of one run.
class InputQuality {
  const InputQuality({
    this.touches = 0,
    this.missed = 0,
    this.outside = 0,
    this.cancelled = 0,
    this.refused = 0,
  });

  /// Every counted touch, finger down to finger up.
  final int touches;

  /// On the control, but no turn came of it.
  final int missed;

  /// Away from the control, and no turn came of it.
  final int outside;

  /// Taken away by the system before it did anything (palm, edge gesture).
  final int cancelled;

  /// Asked only for turns the snake cannot make (straight back, same way).
  final int refused;
}

/// Counts the touches of a run that did not turn the snake, so "it does not
/// pick up my touches" can be measured per phone model and control type.
///
/// The game screen feeds it from a Listener wrapped around the play area.
/// Listeners fire from the inside out, so by the time that outer Listener
/// sees a pointer event, the control under the finger has already handled
/// it: a [markZone] or [noteSteer] that arrives before a pointer call belongs
/// to that pointer.
class InputQualityTracker {
  final Map<int, _Touch> _open = {};
  TouchZone? _zone;
  bool _accepted = false;
  bool _refused = false;

  int _touches = 0;
  int _missed = 0;
  int _outside = 0;
  int _cancelled = 0;
  int _refusedCount = 0;

  InputQuality get counts => InputQuality(
        touches: _touches,
        missed: _missed,
        outside: _outside,
        cancelled: _cancelled,
        refused: _refusedCount,
      );

  void reset() {
    _open.clear();
    _zone = null;
    _accepted = false;
    _refused = false;
    _touches = _missed = _outside = _cancelled = _refusedCount = 0;
  }

  /// The finger now going down is in [zone].
  void markZone(TouchZone zone) => _zone = zone;

  /// A control asked for a turn: [accepted], or refused by the snake.
  void noteSteer({required bool accepted}) {
    if (accepted) {
      _accepted = true;
    } else {
      _refused = true;
    }
  }

  /// [live] = the snake can be steered right now.
  void pointerDown(int pointer, {required bool live}) {
    final zone = _zone;
    _zone = null;
    if (live && zone != TouchZone.ignored) {
      _open[pointer] = _Touch(onControl: zone == TouchZone.steering);
    }
    _collect(pointer);
  }

  void pointerMove(int pointer) => _collect(pointer);

  void pointerUp(int pointer, {required bool live}) =>
      _close(pointer, live: live, cancelled: false);

  void pointerCancel(int pointer, {required bool live}) =>
      _close(pointer, live: live, cancelled: true);

  void _collect(int pointer) {
    final touch = _open[pointer];
    if (touch != null) {
      touch.accepted |= _accepted;
      touch.refused |= _refused;
    }
    _accepted = false;
    _refused = false;
  }

  void _close(int pointer, {required bool live, required bool cancelled}) {
    _collect(pointer);
    final touch = _open.remove(pointer);
    // A touch the run did not outlast (crash, pause) says nothing about the
    // controls, unless it did turn the snake.
    if (touch == null || (!live && !touch.accepted)) return;
    _touches++;
    if (touch.accepted) return;
    if (touch.refused) {
      _refusedCount++;
    } else if (cancelled) {
      _cancelled++;
    } else if (touch.onControl) {
      _missed++;
    } else {
      _outside++;
    }
  }
}

class _Touch {
  _Touch({required this.onControl});

  final bool onControl;
  bool accepted = false;
  bool refused = false;
}
