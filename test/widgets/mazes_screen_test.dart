import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/lb_tokens.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/screens/mazes_screen.dart';
import 'package:snake_classic/widgets/lb/lb_header.dart';
import 'package:snake_classic/utils/constants.dart';

/// The maze picker in every language, on small and big screens.
void main() {
  const stars = {'1': 3, '2': 2, '3': 1};

  Widget app(Locale locale, double textScale) => MaterialApp(
    locale: locale,
    theme: ThemeData(extensions: [LBPalette.of(GameTheme.classic)]),
    localizationsDelegates: const [
      AppLocalizations.delegate,
      ...GlobalMaterialLocalizations.delegates,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(context)
          .copyWith(textScaler: TextScaler.linear(textScale)),
      child: child!,
    ),
    home: const MazesScreen(stars: stars),
  );

  for (final (name, size) in [
    ('small phone', const Size(320, 568)),
    ('phone', const Size(384, 832)),
    ('tablet', const Size(800, 1280)),
    ('tablet on its side', const Size(1280, 800)),
  ]) {
    testWidgets('fits a $name in every language', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      for (final locale in AppLocalizations.supportedLocales) {
        for (final scale in [1.0, 1.6]) {
          await tester.pumpWidget(app(locale, scale));
          await tester.pumpAndSettle();
          expect(
            tester.takeException(),
            isNull,
            reason: '$locale at ${scale}x',
          );
        }
      }
    });
  }

  testWidgets('a locked maze cannot be picked, an open one can', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(384, 832);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(app(const Locale('en'), 1));
    await tester.pumpAndSettle();
    MazeTile tile(int n) => tester.widget(
      find.byWidgetPredicate((w) => w is MazeTile && w.maze.number == n),
    );
    Finder at(int n) =>
        find.byWidgetPredicate((w) => w is MazeTile && w.maze.number == n);

    expect(tile(4).selected, isTrue, reason: 'the next one to clear');
    await tester.tap(at(7), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(tile(7).selected, isFalse);
    await tester.tap(at(2));
    await tester.pumpAndSettle();
    expect(tile(2).selected, isTrue);
  });

  testWidgets('the header lines up with the grid', (tester) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    for (final size in const [
      Size(384, 832),
      Size(800, 1340),
      Size(1340, 800),
    ]) {
      tester.view.physicalSize = size;
      await tester.pumpWidget(app(const Locale('en'), 1));
      await tester.pumpAndSettle();
      expect(
        tester.getTopLeft(find.byType(LBIconBlock).first).dx,
        moreOrLessEquals(
          tester.getTopLeft(find.byType(MazeTile).first).dx,
          epsilon: 6,
        ),
        reason: '$size',
      );
    }
  });
}
