import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/game/race/race_trace.dart';
import 'package:snake_classic/widgets/lb/lb.dart';

/// Both runs of a race as two score lines over play time: the player's in
/// lime, the rival's in the pale colour it had on the board.
class RaceChart extends StatelessWidget {
  const RaceChart({
    super.key,
    required this.run,
    required this.rival,
    required this.height,
  });

  static const rivalColor = Color(0xFFB9C9D3);

  final RaceTrace run;
  final RaceTrace rival;
  final double height;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
        // The label above says who won and by how much.
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: LB.blockSpace),
          child: SizedBox(
            height: height,
            width: double.infinity,
            child: CustomPaint(
              painter: _RaceChartPainter(run, rival, context.lb.lime),
            ),
          ),
        ),
      );
}

class _RaceChartPainter extends CustomPainter {
  _RaceChartPainter(this.run, this.rival, this.lime);

  final RaceTrace run;
  final RaceTrace rival;
  final Color lime;

  @override
  void paint(Canvas canvas, Size size) {
    const pad = 6.0;
    final area = Rect.fromLTRB(pad, pad, size.width - pad, size.height - pad);
    final maxMs = math.max(1, math.max(run.durationMs, rival.durationMs));
    final maxScore = math.max(1, math.max(run.finalScore, rival.finalScore));
    canvas.drawLine(
      area.bottomLeft,
      area.bottomRight,
      Paint()
        ..color = lime.withValues(alpha: .25)
        ..strokeWidth = 1,
    );

    void line(RaceTrace t, Color color, double width) {
      Offset at(int step) => Offset(
            area.left + area.width * t.times[step] / maxMs,
            area.bottom - area.height * t.scores[step] / maxScore,
          );
      final path = Path()..moveTo(at(0).dx, at(0).dy);
      for (var i = 1; i < t.times.length; i++) {
        if (t.scores[i] == t.scores[i - 1]) continue;
        path.lineTo(at(i).dx, at(i).dy);
      }
      final end = at(t.times.length - 1);
      path.lineTo(end.dx, end.dy);
      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = width
          ..strokeJoin = StrokeJoin.round
          ..strokeCap = StrokeCap.round
          ..color = color,
      );
      canvas.drawCircle(end, width + 2, Paint()..color = color);
    }

    line(rival, RaceChart.rivalColor, 2.5);
    line(run, lime, 3);
  }

  @override
  bool shouldRepaint(_RaceChartPainter old) =>
      old.run != run || old.rival != rival || old.lime != lime;
}
