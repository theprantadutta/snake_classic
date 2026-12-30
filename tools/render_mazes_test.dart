// Pictures of the maze picker and of maze boards without a device:
//   flutter test tools/render_mazes_test.dart
// Writes build/mazes_*.png. Outside test/ so the normal suite never runs it.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/scenes/scenes.dart';
import 'package:snake_classic/game/maze/maze_levels.dart';
import 'package:snake_classic/game/maze/maze_wall_painter.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/screens/mazes_screen.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/widgets/lb/lb.dart';

void main() {
  testWidgets('render mazes', (tester) async {
    registerThemeScenes();
    LBBlock.idleGlowPulse = false;
    await tester.runAsync(() async {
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
    });
    final key = GlobalKey();
    addTearDown(tester.view.reset);
    Future<void> shot(Widget child, Size size, String name) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      await tester.pumpWidget(RepaintBoundary(key: key, child: child));
      await tester.pumpAndSettle();
      final box =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final bytes = await tester.runAsync(() async {
        final image = await box.toImage();
        return image.toByteData(format: ui.ImageByteFormat.png);
      });
      Directory('build').createSync(recursive: true);
      File('build/mazes_$name.png')
          .writeAsBytesSync(bytes!.buffer.asUint8List());
    }

    Widget picker(String lang) => MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: Locale(lang),
      theme: ThemeData(
        fontFamily: 'JetBrainsMono',
        extensions: [LBPalette.of(GameTheme.classic)],
      ),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: const MazesScreen(stars: {'1': 3, '2': 2, '3': 3, '4': 1, '5': 3}),
    );
    await shot(picker('en'), const Size(384, 832), 'phone');
    await shot(picker('de'), const Size(320, 568), 'small_de');
    await shot(picker('en'), const Size(800, 1280), 'tablet');
    await shot(picker('en'), const Size(1280, 800), 'landscape');

    await shot(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Wrap(
          children: [
            for (final (i, t) in GameTheme.values.indexed)
              CustomPaint(
                size: const Size(300, 300),
                painter: _Board(t, MazeLevels.all[(i + 9) % MazeLevels.count]),
              ),
          ],
        ),
      ),
      const Size(1200, 900),
      'themes',
    );
  });
}

class _Board extends CustomPainter {
  _Board(this.theme, this.maze);
  final GameTheme theme;
  final MazeLevel maze;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.clipRect(Offset.zero & size);
    final p = LBPalette.of(theme);
    canvas.drawRect(Offset.zero & size, Paint()..color = p.board);
    ThemeScenes.of(theme)?.paintBackdrop(canvas, size, menu: false);
    MazeWallPainter().paint(canvas, size, p, maze);
    final c = size.width / maze.size;
    for (final (i, b) in maze.startBody.indexed) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(b.x * c + 1, b.y * c + 1, c - 2, c - 2),
          const Radius.circular(3),
        ),
        Paint()..color = i == 0 ? p.head : p.lime,
      );
    }
    final f = maze.start;
    canvas.drawCircle(
      Offset((f.x + 4.5) * c, (f.y + .5) * c),
      c * .4,
      Paint()..color = p.food,
    );
  }

  @override
  bool shouldRepaint(_Board old) => false;
}
