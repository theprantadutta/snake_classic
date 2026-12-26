import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/game/session/input_quality_tracker.dart';
import 'package:snake_classic/models/input_result.dart';
import 'package:snake_classic/utils/direction.dart';
import 'package:snake_classic/widgets/swipe_detector.dart';

void main() {
  late InputQualityTracker t;
  setUp(() => t = InputQualityTracker());

  void expectCounts({
    int touches = 1,
    int missed = 0,
    int outside = 0,
    int cancelled = 0,
    int refused = 0,
  }) {
    final c = t.counts;
    expect(
      (c.touches, c.missed, c.outside, c.cancelled, c.refused),
      (touches, missed, outside, cancelled, refused),
    );
  }

  test('a press that turned the snake is not a miss', () {
    // A d-pad press steers on finger-down, before the root sees the event.
    t.markZone(TouchZone.steering);
    t.noteSteer(accepted: true);
    t.pointerDown(1, live: true);
    t.pointerUp(1, live: true);
    expectCounts();
  });

  test('a swipe that turned mid-drag counts once, however many turns', () {
    t.markZone(TouchZone.steering);
    t.pointerDown(1, live: true);
    t.noteSteer(accepted: true);
    t.pointerMove(1);
    t.noteSteer(accepted: false);
    t.pointerMove(1);
    t.pointerUp(1, live: true);
    expectCounts();
  });

  test('missed on the control, outside away from it', () {
    t.markZone(TouchZone.steering);
    t.pointerDown(1, live: true);
    t.pointerUp(1, live: true);
    t.pointerDown(2, live: true);
    t.pointerUp(2, live: true);
    expectCounts(touches: 2, missed: 1, outside: 1);
  });

  test('refused and cancelled are kept apart from missed', () {
    t.markZone(TouchZone.steering);
    t.noteSteer(accepted: false);
    t.pointerDown(1, live: true);
    t.pointerUp(1, live: true);
    t.markZone(TouchZone.steering);
    t.pointerDown(2, live: true);
    t.pointerCancel(2, live: true);
    expectCounts(touches: 2, refused: 1, cancelled: 1);
  });

  test('two fingers: a turn belongs to the finger that made it', () {
    t.markZone(TouchZone.steering);
    t.pointerDown(1, live: true);
    t.markZone(TouchZone.steering);
    t.noteSteer(accepted: true);
    t.pointerDown(2, live: true);
    t.pointerUp(1, live: true);
    t.pointerUp(2, live: true);
    expectCounts(touches: 2, missed: 1);
  });

  test('the pause button, a paused run and a crash are not misses', () {
    t.markZone(TouchZone.ignored);
    t.pointerDown(1, live: true);
    t.pointerUp(1, live: true);
    t.pointerDown(2, live: false);
    t.pointerUp(2, live: true);
    t.markZone(TouchZone.steering);
    t.pointerDown(3, live: true);
    t.pointerUp(3, live: false);
    expectCounts(touches: 0);
  });

  test('reset forgets the last run and fingers still down', () {
    t.markZone(TouchZone.steering);
    t.pointerDown(1, live: true);
    t.reset();
    t.pointerUp(1, live: true);
    expectCounts(touches: 0);
  });

  testWidgets('around the real swipe surface: tap = missed, swipe = turned',
      (tester) async {
    // The order this rests on: the control handles an event before the
    // Listener around it.
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: (e) => t.pointerDown(e.pointer, live: true),
          onPointerMove: (e) => t.pointerMove(e.pointer),
          onPointerUp: (e) => t.pointerUp(e.pointer, live: true),
          onPointerCancel: (e) => t.pointerCancel(e.pointer, live: true),
          child: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: 300,
              height: 300,
              child: SwipeDetector(
                onSwipe: (Direction d) =>
                    t.noteSteer(accepted: InputResult.accepted.isAccepted),
                child: Listener(
                  behavior: HitTestBehavior.translucent,
                  onPointerDown: (_) => t.markZone(TouchZone.steering),
                  child: const SizedBox.expand(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tapAt(const Offset(100, 100));
    await tester.dragFrom(const Offset(100, 100), const Offset(80, 0));
    await tester.tapAt(const Offset(500, 500));
    await tester.pump(const Duration(seconds: 1));
    expectCounts(touches: 3, missed: 1, outside: 1);
  });
}
