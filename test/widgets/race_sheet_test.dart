import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/utils/upper_case.dart';
import 'package:snake_classic/game/race/race_run.dart';
import 'package:snake_classic/game/race/race_trace.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/widgets/race/race_chart.dart';
import 'package:snake_classic/widgets/race/race_sheet.dart';

RaceTrace _trace(int score) {
  final r = RaceRecorder(
    seed: 7,
    boardWidth: 20,
    boardHeight: 20,
    startBody: const [Position(5, 5), Position(4, 5), Position(3, 5)],
  );
  for (var i = 1; i <= 10; i++) {
    r.add(ms: i * 300, head: Position(5 + i, 5), length: 3, score: score * i ~/ 10);
  }
  return r.finish()!;
}

void main() {
  Future<void> pump(WidgetTester tester, String locale, double scale) async {
    tester.view.physicalSize = const Size(360, 740);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        locale: Locale(locale),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: MediaQuery(
          data: MediaQueryData(
            size: const Size(360, 740),
            textScaler: TextScaler.linear(scale),
          ),
          child: Scaffold(
            body: Column(
              children: [
                const RaceSheet(boardWidth: 20, boardHeight: 20),
                RaceChart(run: _trace(120), rival: _trace(90), height: 100),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
  }

  testWidgets('fits a phone in every language, never changes size',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    await RaceStore.warmUp();
    await RaceStore.save(_trace(1230), course: 0, isBest: true);
    for (final locale in AppLocalizations.supportedLocales) {
      for (final scale in [1.0, 1.6]) {
        await RaceStore.setCourse(0);
        await pump(tester, locale.languageCode, scale);
        expect(tester.takeException(), isNull, reason: '$locale x$scale');
        final l10n = lookupAppLocalizations(locale);
        final start = tester.getRect(find.text(l10n.raceStart.upper));
        // An empty course, back again, and the erase question.
        await tester.tap(find.text('2'));
        await tester.pump(const Duration(milliseconds: 300));
        await tester.tap(find.text('1'));
        await tester.pump(const Duration(milliseconds: 300));
        if (scale == 1.0) {
          await tester.tap(find.text(l10n.raceNewFood));
          await tester.pump(const Duration(milliseconds: 300));
          expect(find.text(l10n.raceNewFoodConfirm), findsOneWidget);
          expect(RaceStore.best(20, 20), isNotNull);
        }
        expect(
          tester.getRect(find.text(l10n.raceStart.upper)),
          start,
          reason: '$locale x$scale moved',
        );
        expect(tester.takeException(), isNull, reason: '$locale x$scale');
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 1));
      }
    }
  });

  testWidgets('erasing takes two taps', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await RaceStore.warmUp();
    await RaceStore.setCourse(0);
    await RaceStore.save(_trace(50), course: 0, isBest: true);
    await pump(tester, 'en', 1);
    await tester.tap(find.text('New food order for this course'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(RaceStore.best(20, 20), isNotNull);
    await tester.tap(find.textContaining('Tap again'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(RaceStore.best(20, 20), isNull);
    expect(find.byType(LBChoiceBlock), findsNWidgets(5));
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });
}
