// Visual check of the store's theme preview without a device:
//   flutter test tools/render_theme_preview_test.dart
// Writes build/preview_<theme>_{game,home}.png (a 390x844 dp phone at 2x).
// Outside test/ so the normal suite never runs it.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/design/scenes/scenes.dart';
import 'package:snake_classic/widgets/lb_screens/store/theme_preview.dart';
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
  File('build/preview_$name.png').writeAsBytesSync(bytes!.buffer.asUint8List());
}

Widget _app(GlobalKey key, Widget home) => RepaintBoundary(
  key: key,
  child: MaterialApp(
    debugShowCheckedModeBanner: false,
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
  setUp(() {
    LBBlock.idleGlowPulse = false;
    registerThemeScenes();
  });

  for (final theme in [
    GameTheme.space,
    GameTheme.miamiNights,
    GameTheme.crystal,
    GameTheme.forest,
  ]) {
    testWidgets('render ${theme.name}', (tester) async {
      await tester.runAsync(_loadFonts);
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final key = GlobalKey();
      await tester.pumpWidget(
        _app(
          key,
          ThemePreview(
            theme: theme,
            action: const ThemePreviewAction(
              choice: ThemePreviewChoice.buy,
              label: 'BUY · \$1.99',
              kind: LBBlockKind.goldFill,
            ),
          ),
        ),
      );
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await _shot(tester, key, '${theme.name}_game');
      await tester.tap(find.text('HOME'));
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await _shot(tester, key, '${theme.name}_home');
    });
  }
}
