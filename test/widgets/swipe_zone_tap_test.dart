import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/utils/direction.dart';
import 'package:snake_classic/widgets/lb/lb_swipe_compass.dart';
import 'package:snake_classic/widgets/swipe_detector.dart';

/// The swipe control zone shows a compass that looks like a d-pad. New
/// players start on swipe and TAP it, so a tap must steer (owner,
/// 2026-12-06: "they don't work at all"), while swipes keep working.
void main() {
  group('compassTapDirection', () {
    test('each arm by the diagonal split', () {
      expect(compassTapDirection(const Offset(0, -40), deadZone: 10), Direction.up);
      expect(compassTapDirection(const Offset(0, 40), deadZone: 10), Direction.down);
      expect(compassTapDirection(const Offset(-40, 5), deadZone: 10), Direction.left);
      expect(compassTapDirection(const Offset(40, -5), deadZone: 10), Direction.right);
      // Far outside the compass still means the nearest arm.
      expect(compassTapDirection(const Offset(300, 20), deadZone: 10), Direction.right);
    });

    test('centre cell is no direction', () {
      expect(compassTapDirection(const Offset(4, -6), deadZone: 10), isNull);
    });
  });

  Widget harness(List<Direction> swipes, List<Offset> taps) => Directionality(
        textDirection: TextDirection.ltr,
        child: Center(
          child: SizedBox(
            width: 300,
            height: 200,
            child: SwipeDetector(
              sensitivity: SwipeSensitivity.normal,
              onSwipe: swipes.add,
              onTapAt: taps.add,
              child: const ColoredBox(color: Color(0xFF000000)),
            ),
          ),
        ),
      );

  testWidgets('a tap reports where it landed, not a swipe', (tester) async {
    final swipes = <Direction>[];
    final taps = <Offset>[];
    await tester.pumpWidget(harness(swipes, taps));
    final topLeft = tester.getTopLeft(find.byType(SwipeDetector));
    await tester.tapAt(topLeft + const Offset(250, 100));
    expect(taps, hasLength(1));
    expect(taps.single.dx, closeTo(250, .5));
    expect(swipes, isEmpty);
  });

  testWidgets('a swipe is still a swipe, not a tap', (tester) async {
    final swipes = <Direction>[];
    final taps = <Offset>[];
    await tester.pumpWidget(harness(swipes, taps));
    await tester.dragFrom(
      tester.getCenter(find.byType(SwipeDetector)),
      const Offset(0, -60),
    );
    expect(swipes, [Direction.up]);
    expect(taps, isEmpty);
  });

  testWidgets('a jittery tap with a fast release is still a tap', (tester) async {
    final swipes = <Direction>[];
    final taps = <Offset>[];
    await tester.pumpWidget(harness(swipes, taps));
    final start = tester.getCenter(find.byType(SwipeDetector)) + const Offset(60, 0);
    final g = await tester.startGesture(start);
    await tester.pump(const Duration(milliseconds: 8));
    await g.moveBy(const Offset(0, 6)); // 6 px roll in one frame
    await tester.pump(const Duration(milliseconds: 8));
    await g.up();
    expect(taps, hasLength(1));
    expect(swipes, isEmpty);
  });
}
