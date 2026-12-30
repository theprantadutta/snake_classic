import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/game/step/step_best.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/presentation/bloc/game/game_cubit.dart';
import 'package:snake_classic/router/routes.dart';
import 'package:snake_classic/services/haptic_service.dart';
import 'package:snake_classic/utils/legal_acceptance.dart';
import 'package:snake_classic/utils/upper_case.dart';
import 'package:snake_classic/widgets/dialogs/continue_run_dialog.dart';
import 'package:snake_classic/widgets/lb/lb.dart';

/// Starts a Step mode run, straight onto the board.
Future<void> startStepRun(BuildContext context) async {
  unawaited(LegalAcceptance.recordAccepted());
  unawaited(HapticService().mediumImpact());
  if (!await offerSavedRun(context, startingNew: true)) return;
  if (!context.mounted) return;
  context.read<GameCubit>()
    ..resetGame()
    ..stageStep();
  unawaited(context.push(AppRoutes.game));
}

/// The way in from Run Setup: one tap starts a run.
class StepEntryBlock extends StatelessWidget {
  const StepEntryBlock({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final cell = context.lbCell;
    final best = StepBest.instance.value;
    return LBBlock(
      height: cell * 4,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      semanticLabel: '${l10n.stepTitle}. ${l10n.stepHow}',
      onTap: () => startStepRun(context),
      child: Row(
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: CustomPaint(painter: _StepPainter(p)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.stepTitle.upper,
                  maxLines: 1,
                  style: LBText.button(
                    p,
                    color: p.head,
                    size: 13,
                  ).copyWith(letterSpacing: 1.8),
                ),
                const SizedBox(height: 4),
                LBFitText(
                  l10n.stepHow,
                  maxLines: 2,
                  style: LBText.body(
                    p,
                    color: p.head.withValues(alpha: .6),
                    size: 10.5,
                  ).copyWith(height: 1.25),
                ),
              ],
            ),
          ),
          if (best > 0) ...[
            const SizedBox(width: 10),
            const LBPixelIcon(LBIcon.crown, cell: 2.6, color: LB.gold),
            const SizedBox(width: 6),
            Text('$best', style: LBText.button(p, color: LB.gold, size: 12)),
          ],
        ],
      ),
    );
  }
}

/// A small board: the snake, the squares of its next moves, the apple.
class _StepPainter extends CustomPainter {
  _StepPainter(this.palette);

  final LBPalette palette;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.width / 5;
    void square(int x, int y, Color color, {double inset = .06}) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x * c, y * c, c, c).deflate(c * inset),
          Radius.circular(c * .22),
        ),
        Paint()..color = color,
      );
    }

    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(c * .5)),
      Paint()..color = palette.board,
    );
    square(0, 3, palette.lime);
    square(1, 3, palette.lime);
    square(2, 3, palette.head);
    for (final (x, y) in const [(3, 3), (3, 2), (3, 1)]) {
      square(x, y, palette.lime.withValues(alpha: .35), inset: .34);
    }
    canvas.drawCircle(
      Offset(4.4 * c, 1.5 * c),
      c * .4,
      Paint()..color = LB.apple,
    );
  }

  @override
  bool shouldRepaint(_StepPainter old) => old.palette != palette;
}
