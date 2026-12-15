import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/scenes/scenes.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/widgets/lb/lb.dart';

/// Picking a theme in Settings must not throw the screen back to the top.
/// Themes with menu motion (Sleighther's snow) used to wrap the screen in an
/// extra Stack, which rebuilt it from scratch: the scroll list started over
/// at the top (owner, 2026-12-15, on 9.0.0).
void main() {
  setUpAll(registerThemeScenes);

  testWidgets('the screen is kept, not rebuilt, on every theme switch',
      (tester) async {
    final theme = ValueNotifier(GameTheme.classic);
    addTearDown(theme.dispose);
    var created = 0;

    await tester.pumpWidget(
      ValueListenableBuilder<GameTheme>(
        valueListenable: theme,
        builder: (context, t, _) => MaterialApp(
          theme: ThemeData(extensions: [LBPalette.of(t)]),
          home: Scaffold(
            body: LBGridBackground(
              child: _CountsCreation(onCreate: () => created++),
            ),
          ),
        ),
      ),
    );
    expect(created, 1);

    for (final t in [
      GameTheme.sleighther,
      GameTheme.classic,
      GameTheme.miamiNights,
      GameTheme.sleighther,
      GameTheme.space,
    ]) {
      theme.value = t;
      // MaterialApp animates the theme (~200 ms). Mid-animation the palette
      // is a blend that matches no theme, so the background takes the flat
      // path even between two scene themes: every switch crossed both.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 400));
      expect(created, 1, reason: 'screen rebuilt from scratch after $t');
    }
  });
}

class _CountsCreation extends StatefulWidget {
  const _CountsCreation({required this.onCreate});

  final VoidCallback onCreate;

  @override
  State<_CountsCreation> createState() => _CountsCreationState();
}

class _CountsCreationState extends State<_CountsCreation> {
  @override
  void initState() {
    super.initState();
    widget.onCreate();
  }

  @override
  Widget build(BuildContext context) => const SizedBox.expand();
}
