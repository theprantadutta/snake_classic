import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/models/food.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/widgets/score_popup.dart';
import 'package:snake_classic/widgets/score_popup_layer.dart';

/// Score badges ("+10", "+20 x2") after a bite. Owner, 2026-11-29: they
/// landed in random places, once over the controls, and grew huge on combos.
/// These pin: always inside the board, centred on the food, one at a time,
/// and one modest size for every combo.
void main() {
  const board = Size(400, 400); // 20x20 cells of 20 px

  group('ScorePopupPlacement', () {
    ScorePopupPlacement at(int x, int y) => ScorePopupPlacement.forCell(
          cellX: x,
          cellY: y,
          boardWidth: 20,
          boardHeight: 20,
          boardSize: board,
        );

    test('centred on the eaten cell in the middle of the board', () {
      final p = at(10, 10);
      expect(p.center, const Offset(210, 210));
      expect(p.risesUp, isTrue);
    });

    test('every cell lands inside the board, with room for the label', () {
      for (var x = 0; x < 20; x++) {
        for (var y = 0; y < 20; y++) {
          final c = at(x, y).center;
          expect(c.dx, inInclusiveRange(ScorePopupPlacement.edgeMargin,
              board.width - ScorePopupPlacement.edgeMargin));
          expect(c.dy, inInclusiveRange(0, board.height));
        }
      }
    });

    test('floats down near the top edge, up everywhere else', () {
      expect(at(5, 0).risesUp, isFalse);
      expect(at(5, 1).risesUp, isFalse);
      expect(at(5, 2).risesUp, isTrue);
      expect(at(5, 19).risesUp, isTrue);
    });

    test('a tiny board still places the badge inside it', () {
      final p = ScorePopupPlacement.forCell(
        cellX: 0,
        cellY: 0,
        boardWidth: 10,
        boardHeight: 10,
        boardSize: const Size(40, 40),
      );
      expect(p.center.dx, inInclusiveRange(0, 40));
      expect(p.center.dy, inInclusiveRange(0, 40));
    });
  });

  group('ScorePopupLayer', () {
    Future<GlobalKey<ScorePopupLayerState>> pumpBoard(WidgetTester tester) async {
      final key = GlobalKey<ScorePopupLayerState>();
      await tester.pumpWidget(
        MaterialApp(
          home: Center(
            child: SizedBox(
              width: board.width,
              height: board.height,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  const ColoredBox(color: Colors.black),
                  ScorePopupLayer(key: key),
                ],
              ),
            ),
          ),
        ),
      );
      return key;
    }

    Rect boardRect(WidgetTester tester) =>
        tester.getRect(find.byType(ScorePopupLayer));

    testWidgets('the badge stays inside the board, even at the corners',
        (tester) async {
      final key = await pumpBoard(tester);
      for (final cell in const [Position(0, 0), Position(19, 19), Position(0, 19), Position(19, 0)]) {
        key.currentState!.addPopup(
          food: Food(position: cell),
          points: 150,
          boardWidth: 20,
          boardHeight: 20,
          comboMultiplier: 3,
        );
        await tester.pump(const Duration(milliseconds: 120));
        final badge = tester.getRect(find.text('+150 x3'));
        final rect = boardRect(tester).inflate(0.5);
        expect(rect.contains(badge.topLeft), isTrue, reason: '$cell $badge');
        expect(rect.contains(badge.bottomRight), isTrue, reason: '$cell $badge');
      }
    });

    testWidgets('a new bite replaces the previous badge', (tester) async {
      final key = await pumpBoard(tester);
      key.currentState!.addPopup(
          food: Food(position: const Position(3, 3)),
          points: 10,
          boardWidth: 20,
          boardHeight: 20);
      await tester.pump(const Duration(milliseconds: 50));
      key.currentState!.addPopup(
          food: Food(position: const Position(4, 3), type: FoodType.bonus),
          points: 25,
          boardWidth: 20,
          boardHeight: 20);
      await tester.pump(const Duration(milliseconds: 50));

      expect(find.text('+10'), findsNothing);
      expect(find.text('+25'), findsOneWidget);
    });

    testWidgets('a combo is no bigger than a plain badge', (tester) async {
      final key = await pumpBoard(tester);
      key.currentState!.addPopup(
          food: Food(position: const Position(10, 10)),
          points: 10,
          boardWidth: 20,
          boardHeight: 20);
      await tester.pump(const Duration(milliseconds: 600));
      final plainHeight = tester.getSize(find.text('+10')).height;

      key.currentState!.addPopup(
          food: Food(position: const Position(10, 10)),
          points: 30,
          boardWidth: 20,
          boardHeight: 20,
          comboMultiplier: 3);
      await tester.pump(const Duration(milliseconds: 600));
      final comboHeight = tester.getSize(find.text('+30 x3')).height;

      expect(comboHeight, plainHeight);
    });

    testWidgets('it clears itself after the animation', (tester) async {
      final key = await pumpBoard(tester);
      key.currentState!.addPopup(
          food: Food(position: const Position(10, 10)),
          points: 10,
          boardWidth: 20,
          boardHeight: 20);
      await tester.pump();
      expect(key.currentState!.hasPopup, isTrue);
      await tester.pumpAndSettle();
      expect(key.currentState!.hasPopup, isFalse);
      expect(find.text('+10'), findsNothing);
    });

    testWidgets('never takes a swipe from the board', (tester) async {
      final key = await pumpBoard(tester);
      key.currentState!.addPopup(
          food: Food(position: const Position(10, 10)),
          points: 10,
          boardWidth: 20,
          boardHeight: 20);
      await tester.pump();
      expect(
        find.ancestor(of: find.text('+10'), matching: find.byType(IgnorePointer)),
        findsWidgets,
      );
    });
  });
}
