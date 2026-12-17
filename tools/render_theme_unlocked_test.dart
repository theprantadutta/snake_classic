// Visual check of the day-7 "theme unlocked" dialog without a device:
//   flutter test tools/render_theme_unlocked_test.dart
// Writes build/tu/<locale>.png (390x844 dp phone at 2x).
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/lb_tokens.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/widgets/dialogs/theme_unlocked_dialog.dart';

Future<void> _loadFonts() async {
  final loader = FontLoader('JetBrainsMono');
  for (final w in ['Regular', 'Medium', 'SemiBold', 'Bold', 'ExtraBold']) {
    loader.addFont(Future.value(ByteData.sublistView(
        File('assets/fonts/JetBrainsMono-$w.ttf').readAsBytesSync())));
  }
  await loader.load();
}

void main() {
  for (final locale in ['en', 'ru', 'hi', 'ar', 'pl', 'fr']) {
    testWidgets('render $locale', (tester) async {
      await tester.runAsync(_loadFonts);
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final key = GlobalKey();
      await tester.pumpWidget(RepaintBoundary(
        key: key,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          locale: Locale(locale),
          theme: ThemeData(
            fontFamily: 'JetBrainsMono',
            extensions: [LBPalette.of(GameTheme.classic)],
          ),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(builder: (context) {
            return Scaffold(
              backgroundColor: LB.board,
              body: Center(
                child: TextButton(
                  onPressed: () =>
                      showThemeUnlockedDialog(context, GameTheme.cyberpunk),
                  child: const Text('open'),
                ),
              ),
            );
          }),
        ),
      ));
      await tester.tap(find.text('open'));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      final boundary =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final bytes = await tester.runAsync(() async {
        final image = await boundary.toImage(pixelRatio: 2);
        return image.toByteData(format: ui.ImageByteFormat.png);
      });
      File('build/tu/$locale.png').writeAsBytesSync(bytes!.buffer.asUint8List());
    });
  }
}
