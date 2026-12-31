// Visual check of the "How's the game feeling?" sheet without a device:
//   flutter test tools/render_feedback_test.dart
// Writes build/feedback_*.png. Outside
// test/ so the normal suite never runs it.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/widgets/design_feedback_sheet.dart';
import 'package:snake_classic/widgets/lb/lb.dart';

Future<void> _loadFonts() async {
  final loader = FontLoader('JetBrainsMono');
  for (final w in ['Regular', 'Medium', 'SemiBold', 'Bold', 'ExtraBold']) {
    loader.addFont(
      Future.value(
        ByteData.sublistView(
          File('assets/fonts/JetBrainsMono-$w.ttf').readAsBytesSync(),
        ),
      ),
    );
  }
  await loader.load();
}

Future<void> _shot(WidgetTester tester, GlobalKey key, String name) async {
  final boundary =
      key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final bytes = await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 2);
    return image.toByteData(format: ui.ImageByteFormat.png);
  });
  Directory('build').createSync(recursive: true);
  File('build/feedback_$name.png').writeAsBytesSync(bytes!.buffer.asUint8List());
}

Widget _app(GlobalKey key, Locale locale, Widget home) => RepaintBoundary(
  key: key,
  child: MaterialApp(
    debugShowCheckedModeBanner: false,
    locale: locale,
    theme: ThemeData(
      fontFamily: 'JetBrainsMono',
      extensions: [LBPalette.of(GameTheme.classic)],
    ),
    localizationsDelegates: const [
      AppLocalizations.delegate,
      ...GlobalMaterialLocalizations.delegates,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: home,
  ),
);

void main() {
  setUp(() => LBBlock.idleGlowPulse = false);

  for (final (name, size, locale, taps) in [
    ('phone', const Size(390, 844), 'en', true),
    ('small', const Size(360, 640), 'en', false),
    ('tablet', const Size(800, 1340), 'en', true),
    ('landscape', const Size(1340, 800), 'en', true),
    ('de', const Size(360, 780), 'de', false),
  ]) {
    testWidgets('render $name', (tester) async {
      await tester.runAsync(_loadFonts);
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final key = GlobalKey();
      await tester.pumpWidget(
        _app(
          key,
          Locale(locale),
          Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => showLBSheet<void>(
                  context: context,
                  title: AppLocalizations.of(context)!.dfTitle,
                  builder: (_) => const DesignFeedbackSheet(),
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      if (taps) {
        await tester.tap(find.bySemanticsLabel('2 out of 5'));
        await tester.tap(find.text('TOO HARD'));
        await tester.pumpAndSettle();
      }
      await _shot(tester, key, name);
    });
  }
}
