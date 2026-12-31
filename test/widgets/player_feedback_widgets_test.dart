import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/services/telemetry/design_feedback.dart';
import 'package:snake_classic/services/telemetry/player_feedback.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/widgets/design_feedback_sheet.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/widgets/lb_screens/game_over/controls_check_row.dart';
import 'package:snake_classic/widgets/player_feedback_sheet.dart';

import 'control_test_harness.dart';

Widget _app(Widget Function(BuildContext) home,
        {Locale locale = const Locale('en'), double scale = 1}) =>
    MaterialApp(
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      theme: ThemeData(extensions: [LBPalette.of(GameTheme.classic)]),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(scale)),
        child: child!,
      ),
      home: Scaffold(body: Builder(builder: home)),
    );

void main() {
  testWidgets('SEND needs a topic, and words for "something else"',
      (tester) async {
    await useScreen(tester, const Size(400, 860));
    PlayerFeedbackAnswer? answer;
    await tester.pumpWidget(_app((context) => TextButton(
          onPressed: () async => answer = await showLBSheet(
            context: context,
            builder: (_) => const PlayerFeedbackSheet(),
          ),
          child: const Text('open'),
        )));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    final send = find.text('SEND');
    await tester.tap(send);
    await tester.pumpAndSettle();
    await tester.tap(find.text('SOMETHING ELSE'));
    await tester.pump();
    await tester.tap(send);
    await tester.pumpAndSettle();
    expect(answer, isNull);

    await tester.enterText(find.byType(TextField), 'Hello');
    await tester.pump();
    await tester.tap(send);
    await tester.pumpAndSettle();
    expect(answer?.category, FeedbackCategory.other);
    expect(answer?.message, 'Hello');
  });

  for (final undo in [false, true]) {
    testWidgets('the rating sheet sends the topic${undo ? ', or none after a second tap' : ''}',
        (tester) async {
      await useScreen(tester, const Size(400, 860));
      DesignFeedbackAnswer? answer;
      await tester.pumpWidget(_app((context) => TextButton(
            onPressed: () async => answer = await showLBSheet(
              context: context,
              builder: (_) => const DesignFeedbackSheet(),
            ),
            child: const Text('open'),
          )));
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      // A topic alone is not an answer: the rating is still needed.
      await tester.tap(find.text('TOO HARD'));
      await tester.pump();
      await tester.tap(find.text('SEND'));
      await tester.pumpAndSettle();
      expect(answer, isNull);

      if (undo) await tester.tap(find.text('TOO HARD'));
      await tester.tap(find.bySemanticsLabel('2 out of 5'));
      await tester.pump();
      await tester.tap(find.text('SEND'));
      await tester.pumpAndSettle();
      expect(answer?.rating, 2);
      expect(answer?.fixFirst, undo ? isNull : FixFirst.tooHard);
    });
  }

  for (final (name, screen, keyboard) in [
    ('phone', const Size(411, 891), 400.0),
    ('tablet on its side', const Size(1005, 600), 300.0),
  ]) {
    for (final (sheet, build) in [
      ('rating', () => const DesignFeedbackSheet()),
      ('message', () => const PlayerFeedbackSheet()),
    ]) {
      testWidgets('typing in the $sheet sheet: the field and SEND stay above '
          'the keyboard ($name)', (tester) async {
        await useScreen(tester, screen);
        addTearDown(tester.view.resetViewInsets);
        await tester.pumpWidget(_app((context) => TextButton(
              onPressed: () => showLBSheet<void>(
                context: context,
                title: 'A title',
                builder: (_) => build(),
              ),
              child: const Text('open'),
            )));
        await tester.tap(find.text('open'));
        await tester.pumpAndSettle();
        expect(find.text('SEND').hitTestable(), findsOneWidget);

        await tester.ensureVisible(find.byType(TextField));
        await tester.pumpAndSettle();
        await tester.tap(find.byType(TextField));
        tester.view.viewInsets = FakeViewPadding(
          bottom: keyboard * tester.view.devicePixelRatio,
        );
        await tester.pumpAndSettle();
        final top = screen.height - keyboard;
        expect(find.byType(EditableText).hitTestable(), findsOneWidget);
        expect(tester.getRect(find.byType(EditableText)).bottom,
            lessThanOrEqualTo(top));
        expect(tester.getRect(find.text('SEND')).bottom, lessThanOrEqualTo(top));
      });
    }
  }

  testWidgets('the check takes one answer and keeps its height',
      (tester) async {
    await useScreen(tester, const Size(400, 860));
    var good = 0, bad = 0;
    await tester.pumpWidget(_app((_) => Align(
          child: ControlsCheckRow(
            onGood: () => good++,
            onNotGreat: () => bad++,
          ),
        )));
    final before = tester.getSize(find.byType(ControlsCheckRow));
    await tester.tap(find.text('NOT GREAT'));
    await tester.pumpAndSettle();
    await tester.tapAt(tester.getTopLeft(find.byType(ControlsCheckRow)) +
        const Offset(60, 40));
    await tester.pumpAndSettle();
    expect((good, bad), (0, 1));
    expect(tester.getSize(find.byType(ControlsCheckRow)), before);
  });

  for (final locale in AppLocalizations.supportedLocales) {
    testWidgets('fits a narrow phone with large text: $locale', (tester) async {
      await useScreen(tester, const Size(360, 780));
      await tester.pumpWidget(_app(
        locale: locale,
        scale: 1.6,
        (_) => Column(
          children: [
            ControlsCheckRow(onGood: () {}, onNotGreat: () {}),
            const Expanded(child: PlayerFeedbackSheet()),
          ],
        ),
      ));
      await tester.pump();
      expect(tester.takeException(), isNull);
    });

    testWidgets('the rating sheet fits a small phone with large text: $locale',
        (tester) async {
      await useScreen(tester, const Size(360, 640));
      await tester.pumpWidget(_app(
        locale: locale,
        scale: 1.6,
        (_) => const DesignFeedbackSheet(),
      ));
      await tester.pump();
      expect(tester.takeException(), isNull);
    });
  }
}
