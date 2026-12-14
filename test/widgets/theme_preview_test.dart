import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/widgets/lb_screens/store/theme_preview.dart';

/// The preview is built with NO ThemeCubit, PremiumCubit or storage in the
/// tree: if it ever reached for one to equip or unlock something, these
/// tests would throw. What the player chose comes back to the caller only.
void main() {
  late ThemePreviewChoice? result;
  late bool returned;

  Future<void> open(
    WidgetTester tester, {
    GameTheme theme = GameTheme.space,
    ThemePreviewAction? action,
  }) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);
    returned = false;
    result = null;
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(extensions: [LBPalette.of(GameTheme.classic)]),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Center(
            child: TextButton(
              onPressed: () async {
                result = await showThemePreview(
                  context,
                  theme: theme,
                  action: action,
                );
                returned = true;
              },
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
  }

  testWidgets('X closes with no choice', (tester) async {
    await open(tester);
    expect(find.byType(ThemePreview), findsOneWidget);
    await tester.tap(find.byType(LBIconBlock));
    await tester.pump(const Duration(milliseconds: 400));
    expect(returned, isTrue);
    expect(result, isNull);
  });

  testWidgets('CLOSE closes with no choice', (tester) async {
    await open(tester);
    await tester.tap(find.byKey(const ValueKey('theme-preview-close')));
    await tester.pump(const Duration(milliseconds: 400));
    expect(result, isNull);
  });

  testWidgets('system back closes with no choice', (tester) async {
    await open(tester);
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.maybePop();
    await tester.pump(const Duration(milliseconds: 400));
    expect(returned, isTrue);
    expect(result, isNull);
  });

  testWidgets('no action offered: no action button', (tester) async {
    await open(tester);
    expect(find.byKey(const ValueKey('theme-preview-action')), findsNothing);
  });

  testWidgets('BUY only reports the choice', (tester) async {
    await open(
      tester,
      action: const ThemePreviewAction(
        choice: ThemePreviewChoice.buy,
        label: 'BUY · \$1.99',
        kind: LBBlockKind.goldFill,
      ),
    );
    await tester.tap(find.byKey(const ValueKey('theme-preview-action')));
    await tester.pump(const Duration(milliseconds: 400));
    expect(result, ThemePreviewChoice.buy);
  });

  testWidgets('APPLY only reports the choice', (tester) async {
    await open(
      tester,
      action: const ThemePreviewAction(
        choice: ThemePreviewChoice.apply,
        label: 'APPLY',
        kind: LBBlockKind.fill,
      ),
    );
    await tester.tap(find.byKey(const ValueKey('theme-preview-action')));
    await tester.pump(const Duration(milliseconds: 400));
    expect(result, ThemePreviewChoice.apply);
  });

  testWidgets('the sample screens do not respond to taps', (tester) async {
    await open(tester);
    // Tapping the middle of the fake game does nothing (no pop, no error).
    await tester.tapAt(const Offset(196, 420));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(ThemePreview), findsOneWidget);
    expect(returned, isFalse);
  });

  testWidgets('both pages build for every theme', (tester) async {
    for (final theme in GameTheme.values) {
      await open(tester, theme: theme);
      await tester.tap(find.text('HOME'));
      await tester.pump(const Duration(milliseconds: 400));
      expect(tester.takeException(), isNull, reason: theme.name);
      await tester.tap(find.byKey(const ValueKey('theme-preview-close')));
      await tester.pump(const Duration(milliseconds: 400));
    }
  });
}
