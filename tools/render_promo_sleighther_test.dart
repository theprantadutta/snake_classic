// Promo images for the Sleighther event, no text (Play promotional content
// 1920x1080; App Store in-app event card 1920x1080 + details 1080x1920):
//   flutter test tools/render_promo_sleighther_test.dart
// Writes build/promo_sleighther_{1920x1080,1080x1920}.png. Outside test/ so the normal
// suite never runs it.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/lb_tokens.dart';
import 'package:snake_classic/design/scenes/sleighther.dart';
import 'package:snake_classic/utils/constants.dart';

void main() {
  for (final size in const [Size(1920, 1080), Size(1080, 1920)]) {
  testWidgets('render Sleighther promo image $size', (tester) async {
    await tester.runAsync(() async {
      const scene = SleightherThemeScene();
      final p = LBPalette.of(GameTheme.sleighther);
      final recorder = ui.PictureRecorder();
      final c = Canvas(recorder);
      c.drawRect(Offset.zero & size, Paint()..color = p.board);
      scene.paintBackdrop(c, size, menu: false);
      if (scene.hasMotion) scene.paintMotion(c, size, 3.7);

      // A 20-row grid, cells square, so the board reads like the game.
      const rows = 20;
      final cell = size.shortestSide / rows;
      final cols = (size.width / cell).ceil();
      final rowsTall = (size.height / cell).ceil();
      // Centre the snake drawing on the canvas.
      final ox = (size.width / cell / 2).floor() - 17;
      final oy = (size.height / cell / 2).floor() - 10;
      final grid = Paint()
        ..color = p.gridLine
        ..strokeWidth = 1;
      for (var i = 1; i < cols; i++) {
        c.drawLine(Offset(i * cell, 0), Offset(i * cell, size.height), grid);
      }
      for (var i = 1; i < rowsTall; i++) {
        c.drawLine(Offset(0, i * cell), Offset(size.width, i * cell), grid);
      }

      // Snake inside the centre safe zone: head (22,9) going right.
      const cells = [
        [22, 9], [21, 9], [20, 9], [19, 9], [18, 9], [17, 9], [16, 9],
        [16, 10], [16, 11], [15, 11], [14, 11], [13, 11], [12, 11],
        [12, 10], [11, 10],
      ];
      final rects = [
        for (final cc in cells)
          Rect.fromLTWH((cc[0] + ox) * cell, (cc[1] + oy) * cell, cell, cell)
              .deflate(cell * .05),
      ];
      final style = scene.snakeStyle;
      final n = rects.length;
      for (var i = n - 1; i >= 1; i--) {
        final t = i / (n - 1);
        c.drawRRect(
            RRect.fromRectAndRadius(rects[i], Radius.circular(cell * .15)),
            Paint()
              ..color = Color.alphaBlend(
                  style
                      .segmentColor(i, t, p.lime)
                      .withValues(alpha: 1 - style.tailFade * t),
                  p.board));
      }
      final head = rects.first;
      final headColor = style.head ?? p.head;
      c.drawRRect(
          RRect.fromRectAndRadius(
              head.inflate(cell * .12), Radius.circular(cell * .3)),
          Paint()
            ..color = headColor.withValues(alpha: .45)
            ..maskFilter = MaskFilter.blur(BlurStyle.normal, cell * .3));
      c.drawRRect(RRect.fromRectAndRadius(head, Radius.circular(cell * .25)),
          Paint()..color = headColor);
      for (final e in [
        head.center + Offset(cell * .2, -cell * .17),
        head.center + Offset(cell * .2, cell * .17),
      ]) {
        c.drawCircle(e, cell * .075, Paint()..color = p.onLime);
      }

      // Baubles ahead of the snake.
      for (final f in const [Offset(25.5, 9.5), Offset(28.5, 6.5), Offset(9.5, 7.5)]) {
        final fc = (f + Offset(ox.toDouble(), oy.toDouble())) * cell;
        if (!scene.paintFood(
            c, Rect.fromCenter(center: fc, width: cell, height: cell), 0, 0)) {
          c.drawCircle(fc, cell * .36, Paint()..color = p.food);
        }
      }

      final image = await recorder
          .endRecording()
          .toImage(size.width.toInt(), size.height.toInt());
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      Directory('build').createSync(recursive: true);
      File('build/promo_sleighther_${size.width.toInt()}x${size.height.toInt()}.png')
          .writeAsBytesSync(bytes!.buffer.asUint8List());
    });
  });
  }
}
