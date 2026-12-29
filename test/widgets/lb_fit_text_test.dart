import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/widgets/lb/lb_fit.dart';

/// The test font draws every glyph as a square of the font size.
void main() {
  Future<Text> pump(WidgetTester tester, String text, double width, int lines) async {
    await tester.pumpWidget(MaterialApp(
      home: Center(
        child: SizedBox(
          width: width,
          child: LBFitText(
            text,
            maxLines: lines,
            style: const TextStyle(fontSize: 10, letterSpacing: 0),
          ),
        ),
      ),
    ));
    return tester.widget<Text>(find.text(text));
  }

  testWidgets('text that fits keeps its size', (tester) async {
    final t = await pump(tester, 'GOLD SNAKE', 60, 2);
    expect(t.style!.fontSize, 10);
  });

  testWidgets('a long word shrinks instead of breaking', (tester) async {
    final t = await pump(tester, 'GOLDSCHLANGE', 100, 2);
    expect(t.style!.fontSize! * 12, lessThanOrEqualTo(100.01));
    expect(t.style!.fontSize, greaterThan(7));
  });

  testWidgets('a line that would be cut off shrinks', (tester) async {
    final t = await pump(tester, 'zum rest abcdefgh', 80, 2);
    expect(t.style!.fontSize, 10);
    final cut = await pump(tester, 'abc defgh ijklm no', 80, 2);
    expect(cut.style!.fontSize, lessThan(10));
  });

  testWidgets('never smaller than the floor', (tester) async {
    final t = await pump(tester, 'A' * 40, 50, 1);
    expect(t.style!.fontSize, closeTo(7, .001));
  });
}
