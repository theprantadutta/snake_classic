// Visual check of the snake meter above the board, without a device:
//   flutter test tools/render_meter_test.dart
// Writes build/meter.png: the solo meter at rest at a few lengths, frames
// of the level-up, and the Versus tug-of-war. Outside test/ so the normal
// suite never runs it.
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/lb_tokens.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/widgets/lb/lb_meter.dart';

Future<void> _loadFonts() async {
  final loader = FontLoader('JetBrainsMono');
  for (final w in ['Regular', 'Bold', 'ExtraBold']) {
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

void main() {
  testWidgets('render the snake meter', (tester) async {
    await tester.runAsync(_loadFonts);
    final p = LBPalette.of(GameTheme.classic);
    const w = 360.0, rowH = 40.0, scale = 3.0;
    const laneH = LBMeter.laneDp + LBMeter.gapDp + 1;

    final rows = <(String, CustomPainter)>[
      for (final v in [0.0, .15, .5, .85])
        ('rest ${(v * 100).round()}%', LBSnakeMeterPainter.level(palette: p, level: 2, progress: v, wave: 1)),
      for (final t in [.1, .24, .4, .55, .7, .85])
        (
          'level-up t=$t',
          LBSnakeMeterPainter.level(
            palette: p,
            level: 2,
            progress: .08,
            oldProgress: .6 + .4 * (t / .18).clamp(0.0, 1.0),
            levelUp: true,
            wave: 1,
            beat: LBMeterBeat(
              chomp: ((t - .18) / .16).clamp(0.0, 1.0),
              burst: ((t - .2) / .4).clamp(0.0, 1.0),
              glow: math.sin(math.pi * ((t - .3) / .35).clamp(0.0, 1.0)),
              oldFade: ((t - .6) / .2).clamp(0.0, 1.0),
              newIn: ((t - .75) / .25).clamp(0.0, 1.0),
              appleDrop: t < .7 ? 0 : ((t - .7) / .3).clamp(0.0, 1.0),
            ),
          ),
        ),
      for (final s in [.5, .25, .8])
        ('versus ${(s * 100).round()}%', LBSnakeMeterPainter.split(palette: p, share: s, wave: 1, leftFlash: s > .7 ? .8 : 0)),
    ];

    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    canvas.scale(scale);
    canvas.drawRect(Rect.fromLTWH(0, 0, w + 20, rows.length * rowH + 10), Paint()..color = p.deep);
    for (var i = 0; i < rows.length; i++) {
      canvas.save();
      canvas.translate(10, 10 + i * rowH + 8);
      rows[i].$2.paint(canvas, const Size(w, laneH));
      // A strip of board under the wall line.
      canvas.drawRect(Rect.fromLTWH(0, laneH, w, 6), Paint()..color = p.board);
      canvas.restore();
    }
    final image = await tester.runAsync(
      () => recorder.endRecording().toImage(((w + 20) * scale).round(), ((rows.length * rowH + 10) * scale).round()),
    );
    final bytes = await tester.runAsync(() => image!.toByteData(format: ui.ImageByteFormat.png));
    File('build/meter.png').writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}
