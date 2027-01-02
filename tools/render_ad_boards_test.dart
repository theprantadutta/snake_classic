// Square gameplay boards for ad pictures, drawn with the current theme scenes:
//   flutter test tools/render_ad_boards_test.dart
// Writes build/ad_board_<name>.png (1200x1200, no text). Outside test/ so the
// normal suite never runs it. tools/ad_images/gen_ad_images.py adds the text.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/lb_tokens.dart';
import 'package:snake_classic/design/scenes/scenes.dart';
import 'package:snake_classic/utils/constants.dart';

/// Expands corner points into every cell between them, head first.
List<(int, int)> _path(List<(int, int)> corners) {
  final out = <(int, int)>[corners.first];
  for (final (tx, ty) in corners.skip(1)) {
    var (x, y) = out.last;
    while (x != tx || y != ty) {
      x += (tx - x).sign;
      y += (ty - y).sign;
      out.add((x, y));
    }
  }
  return out;
}

Future<ui.Image> _sprite(String name) async {
  final bytes = await File('assets/images/food/$name.png').readAsBytes();
  final codec = await ui.instantiateImageCodec(bytes);
  return (await codec.getNextFrame()).image;
}

void main() {
  testWidgets('render ad boards', (tester) async {
    registerThemeScenes();
    await tester.runAsync(() async {
      final apple = await _sprite('food_apple');
      final star = await _sprite('food_star');
      // Head first; every head points right at the apple.
      final boards =
          <String, (GameTheme, List<(int, int)>, (int, int), (int, int))>{
        // A very long snake that only just has room left.
        'challenge': (
          GameTheme.classic,
          _path([
            (11, 10), (4, 10), (4, 13), (16, 13), (16, 7), (2, 7), (2, 15), //
            (18, 15), (18, 5), (4, 5), (4, 3), (15, 3),
          ]),
          (14, 10),
          (9, 17),
        ),
        'classic': (
          GameTheme.classic,
          _path([(12, 7), (4, 7), (4, 12), (14, 12), (14, 16), (6, 16)]),
          (15, 7),
          (3, 3),
        ),
        // More green poses, for the offline and modes pictures.
        'green2': (
          GameTheme.classic,
          _path([(13, 11), (9, 11), (9, 6), (3, 6), (3, 13), (6, 13), (6, 16)]),
          (16, 11),
          (14, 4),
        ),
        'green3': (
          GameTheme.classic,
          _path([(12, 6), (6, 6), (6, 9), (15, 9), (15, 12), (4, 12), (4, 15), (13, 15)]),
          (16, 6),
          (17, 14),
        ),
        'space': (
          GameTheme.space,
          _path([(11, 10), (5, 10), (5, 5), (13, 5), (13, 2), (16, 2)]),
          (14, 10),
          (3, 16),
        ),
        'ocean': (
          GameTheme.ocean,
          _path([(13, 8), (8, 8), (8, 13), (3, 13), (3, 6), (6, 6)]),
          (16, 8),
          (12, 4),
        ),
        'neon': (
          GameTheme.neon,
          _path([(13, 11), (7, 11), (7, 6), (11, 6), (11, 3), (4, 3)]),
          (16, 11),
          (9, 15),
        ),
      };
      const size = Size(1200, 1200);
      const cell = 60.0;
      for (final MapEntry(key: name, value: (theme, cells, food, bonus))
          in boards.entries) {
        final scene = ThemeScenes.of(theme)!;
        final p = LBPalette.of(theme);
        final recorder = ui.PictureRecorder();
        final c = Canvas(recorder);
        c.drawRect(Offset.zero & size, Paint()..color = p.board);
        c.save();
        c.scale(3); // scenes are tuned for the 400-unit board world
        scene.paintBackdrop(c, size / 3, menu: false);
        if (scene.hasMotion) scene.paintMotion(c, size / 3, 3.7);
        c.restore();
        final grid = Paint()
          ..color = p.gridLine
          ..strokeWidth = 1.5;
        for (var i = 1; i < 20; i++) {
          c.drawLine(Offset(i * cell, 0), Offset(i * cell, 1200), grid);
          c.drawLine(Offset(0, i * cell), Offset(1200, i * cell), grid);
        }
        final style = scene.snakeStyle;
        final n = cells.length;
        for (var i = n - 1; i >= 1; i--) {
          final t = i / (n - 1);
          final (x, y) = cells[i];
          c.drawRRect(
              RRect.fromRectAndRadius(
                  Rect.fromLTWH(x * cell, y * cell, cell, cell).deflate(3),
                  const Radius.circular(9)),
              Paint()
                ..color = Color.alphaBlend(
                    style
                        .segmentColor(i, t, p.lime)
                        .withValues(alpha: 1 - style.tailFade * t),
                    p.board));
        }
        final (hx, hy) = cells.first;
        final head = Rect.fromLTWH(hx * cell, hy * cell, cell, cell).deflate(3);
        final headColor = style.head ?? p.head;
        c.drawRRect(
            RRect.fromRectAndRadius(head.inflate(7), const Radius.circular(18)),
            Paint()
              ..color = headColor.withValues(alpha: .45)
              ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18));
        c.drawRRect(RRect.fromRectAndRadius(head, const Radius.circular(15)),
            Paint()..color = headColor);
        for (final dy in [-10.0, 10.0]) {
          c.drawCircle(head.center + Offset(12, dy), 4.5,
              Paint()..color = p.onLime);
        }
        for (final (img, (fx, fy)) in [(apple, food), (star, bonus)]) {
          c.drawImageRect(
              img,
              Rect.fromLTWH(0, 0, img.width.toDouble(), img.height.toDouble()),
              Rect.fromLTWH(fx * cell, fy * cell, cell, cell).inflate(6),
              Paint()..filterQuality = FilterQuality.high);
        }
        final image = await recorder.endRecording().toImage(1200, 1200);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        Directory('build').createSync(recursive: true);
        File('build/ad_board_$name.png')
            .writeAsBytesSync(bytes!.buffer.asUint8List());
      }
    });
  });
}
