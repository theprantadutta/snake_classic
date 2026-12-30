import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/game/maze/maze_levels.dart';
import 'package:snake_classic/game/maze/maze_wall_painter.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/presentation/bloc/game/game_cubit.dart';
import 'package:snake_classic/router/routes.dart';
import 'package:snake_classic/services/haptic_service.dart';
import 'package:snake_classic/services/statistics_service.dart';
import 'package:snake_classic/utils/legal_acceptance.dart';
import 'package:snake_classic/utils/upper_case.dart';
import 'package:snake_classic/widgets/dialogs/continue_run_dialog.dart';
import 'package:snake_classic/widgets/lb/lb.dart';

/// The maze picker: every maze as a small map with its stars. A tap picks
/// one, PLAY starts it.
class MazesScreen extends StatefulWidget {
  const MazesScreen({super.key, this.stars});

  /// For tests and preview pictures; the player's own stars when null.
  final Map<String, int>? stars;

  @override
  State<MazesScreen> createState() => _MazesScreenState();
}

class _MazesScreenState extends State<MazesScreen> {
  /// Null until the player picks: the maze to play next.
  int? _picked;

  Future<void> _play(MazeLevel maze) async {
    unawaited(LegalAcceptance.recordAccepted());
    unawaited(HapticService().mediumImpact());
    if (!await offerSavedRun(context, startingNew: true)) return;
    if (!mounted) return;
    final cubit = context.read<GameCubit>();
    // Straight to the board: the picker already said what comes.
    cubit
      ..resetGame()
      ..stageMaze(maze);
    await context.push(AppRoutes.game);
    // Quit mid-maze lands back here.
    if (mounted) setState(() {});
  }

  /// The column count that gives the biggest maps with every maze in view.
  /// Rows never get lower than [least]; the list scrolls instead.
  SliverGridDelegate _gridFor(Size area, {required double least}) {
    var columns = 4;
    var best = 0.0;
    var height = least;
    for (final n in const [4, 5, 7, 10]) {
      final rows = (MazeLevels.count / n).ceil();
      final h = math.max(area.height / rows, least);
      // The number and stars take about 40 under the map.
      final map = math.min(area.width / n, h - 40);
      if (map > best) {
        (best, columns, height) = (map, n, h);
      }
    }
    return SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: columns,
      mainAxisExtent: height,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final size = MediaQuery.sizeOf(context);
    final landscape = size.width > size.height * 1.25;
    final g = landscape ? context.lbCell * 1.5 : context.lbGutter;
    return ListenableBuilder(
      listenable: widget.stars == null
          ? StatisticsService()
          : const AlwaysStoppedAnimation(0),
      builder: (context, _) {
        final stars = widget.stars ?? StatisticsService().statistics.mazeStars;
        final picked =
            MazeLevels.byNumber(_picked) ??
            MazeLevels.byNumber(MazeLevels.next(stars)) ??
            MazeLevels.all.first;
        return LBScaffold(
          title: l10n.mazesTitle,
          subtitle: l10n.mazesHow,
          banner: false,
          gutter: g,
          body: LayoutBuilder(
            builder: (context, box) => GridView.builder(
              padding: EdgeInsets.fromLTRB(g, 8, g, 8),
              gridDelegate: _gridFor(
                Size(box.maxWidth - g * 2, box.maxHeight - 16),
                least: 96 * context.uiScale,
              ),
              itemCount: MazeLevels.count,
              itemBuilder: (context, i) {
                final maze = MazeLevels.all[i];
                return MazeTile(
                  maze: maze,
                  stars: stars['${maze.number}'] ?? 0,
                  open: MazeLevels.isOpen(maze.number, stars),
                  selected: maze.number == picked.number,
                  onTap: () => setState(() => _picked = maze.number),
                );
              },
            ),
          ),
          bottom: Padding(
            padding: EdgeInsets.fromLTRB(g, 4, g, 10),
            child: LBBlock(
              kind: LBBlockKind.fill,
              height: context.lbCell * 4,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              semanticLabel:
                  '${l10n.lbPlay}, ${l10n.mazeName('${picked.number}')}, ${l10n.mazeGoal('${picked.target}')}',
              onTap: () => _play(picked),
              child: Row(
                children: [
                  LBPixelIcon(LBIcon.play, cell: 4.2, color: p.onLime),
                  const SizedBox(width: 14),
                  Expanded(
                    flex: 3,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: LBCellText(
                        l10n.lbPlay,
                        cell: 7 * context.uiScale,
                        color: p.onLime,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerEnd,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            l10n.mazeName('${picked.number}'),
                            style: LBText.button(p, color: p.onLime, size: 13),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              LBPixelIcon(
                                LBIcon.apple,
                                cell: 2.8,
                                color: p.onLime,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                '${picked.target}',
                                style: LBText.button(
                                  p,
                                  color: p.onLime,
                                  size: 13,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// One maze in the picker: its map, its number and its stars.
class MazeTile extends StatelessWidget {
  const MazeTile({
    super.key,
    required this.maze,
    required this.stars,
    required this.open,
    required this.selected,
    required this.onTap,
  });

  final MazeLevel maze;
  final int stars;
  final bool open;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    return Semantics(
      selected: selected,
      enabled: open,
      child: LBBlock(
        kind: open ? LBBlockKind.outline : LBBlockKind.muted,
        selected: selected,
        padding: const EdgeInsets.all(8),
        semanticLabel: open
            ? '${l10n.mazeName('${maze.number}')}, ${l10n.mazeStars('$stars')}'
            : '${l10n.mazeName('${maze.number}')}, ${l10n.mazeLocked}',
        onTap: open ? onTap : null,
        child: MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.2,
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Opacity(
                          opacity: open ? 1 : .35,
                          child: CustomPaint(
                            painter: _MapPainter(maze, p, snake: open),
                          ),
                        ),
                        if (!open)
                          Center(
                            child: LBPixelIcon(
                              LBIcon.lock,
                              cell: 4,
                              color: p.inkMuted,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${maze.number}',
                      style: LBText.button(
                        p,
                        color: open ? p.head : p.inkDim,
                        size: 13,
                      ),
                    ),
                    const SizedBox(width: 8),
                    MazeStars(stars: stars, cell: 2.2),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Three stars, the earned ones in gold.
class MazeStars extends StatelessWidget {
  const MazeStars({super.key, required this.stars, required this.cell});

  final int stars;
  final double cell;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (var i = 0; i < MazeLevels.lives; i++)
        Padding(
          padding: EdgeInsets.symmetric(horizontal: cell * .5),
          child: LBPixelIcon(
            LBIcon.star,
            cell: cell,
            color: i < stars ? LB.gold : context.lb.ink.withValues(alpha: .22),
          ),
        ),
    ],
  );
}

/// The way in from Run Setup: how far the player is, one tap from the maps.
class MazeEntryBlock extends StatelessWidget {
  const MazeEntryBlock({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final cell = context.lbCell;
    return ListenableBuilder(
      listenable: StatisticsService(),
      builder: (context, _) {
        final stars = StatisticsService().statistics.mazeStars;
        final next =
            MazeLevels.byNumber(MazeLevels.next(stars)) ?? MazeLevels.all.last;
        return LBBlock(
          height: cell * 4,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          semanticLabel: '${l10n.mazesTitle}. ${l10n.mazesHow}',
          onTap: () => context.push(AppRoutes.mazes),
          child: Row(
            children: [
              AspectRatio(
                aspectRatio: 1,
                child: CustomPaint(painter: _MapPainter(next, p, snake: true)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.mazesTitle.upper,
                      maxLines: 1,
                      style: LBText.button(
                        p,
                        color: p.head,
                        size: 13,
                      ).copyWith(letterSpacing: 1.8),
                    ),
                    const SizedBox(height: 4),
                    LBFitText(
                      l10n.mazesHow,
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
              const SizedBox(width: 10),
              const LBPixelIcon(LBIcon.star, cell: 2.6, color: LB.gold),
              const SizedBox(width: 6),
              Text(
                '${MazeLevels.total(stars)}/${MazeLevels.count * MazeLevels.lives}',
                style: LBText.button(p, color: LB.gold, size: 12),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MapPainter extends CustomPainter {
  _MapPainter(this.maze, this.palette, {required this.snake});

  final MazeLevel maze;
  final LBPalette palette;
  final bool snake;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(3)),
      Paint()..color = palette.lime.withValues(alpha: .08),
    );
    MazeWallPainter().paint(canvas, size, palette, maze);
    if (!snake) return;
    final c = size.width / maze.size;
    final body = maze.startBody;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(
          body.last.x * c,
          body.last.y * c,
          (body.first.x + 1) * c,
          (body.first.y + 1) * c,
        ),
        Radius.circular(c * .4),
      ),
      Paint()..color = palette.lime,
    );
  }

  @override
  bool shouldRepaint(_MapPainter old) =>
      old.maze != maze || old.palette != palette || old.snake != snake;
}
