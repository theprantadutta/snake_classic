import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/core/di/injection.dart';
import 'package:snake_classic/game/engine/tap_steer.dart';
import 'package:snake_classic/game/practice/practice_clip.dart';
import 'package:snake_classic/game/practice/practice_cubit.dart';
import 'package:snake_classic/game/session/game_feedback.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/models/game_state.dart' show CrashReason;
import 'package:snake_classic/models/input_result.dart';
import 'package:snake_classic/presentation/bloc/game/game_cubit.dart';
import 'package:snake_classic/presentation/bloc/theme/theme_cubit.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/analytics/retention_events.dart';
import 'package:snake_classic/services/audio_service.dart';
import 'package:snake_classic/services/haptic_service.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/utils/direction.dart';
import 'package:snake_classic/widgets/flame_game_board.dart';
import 'package:snake_classic/widgets/game_bottom_bar.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/widgets/swipe_control_zone.dart';
import 'package:snake_classic/widgets/swipe_detector.dart';
import 'package:snake_classic/widgets/tap_arm_guard.dart';

/// "TRY THAT AGAIN": the seconds before a crash, as often as the player
/// likes. Nothing in here counts, and there are no ads.
class PracticeScreen extends StatefulWidget {
  const PracticeScreen({super.key, required this.clip});

  final PracticeClip clip;

  static Future<void> open(BuildContext context, PracticeClip clip) =>
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => PracticeScreen(clip: clip)),
      );

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen>
    with WidgetsBindingObserver {
  late final GameFeedback _feedback = GameFeedback(
    audioService: AudioService(),
    hapticService: HapticService(),
  );
  late final PracticeCubit _practice = PracticeCubit(
    widget.clip,
    onEvents: _feedback.onTickEvents,
  );
  final ValueNotifier<LBSwipeCue?> _cue = ValueNotifier(null);
  final GlobalKey _boardKey = GlobalKey();

  static const int _countFrom = 3;
  static const Duration _countStep = Duration(milliseconds: 450);
  int _count = _countFrom;
  Timer? _countTimer;
  int _tries = 1;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _track('started');
    _countDown();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _countTimer?.cancel();
    _cue.dispose();
    unawaited(_practice.close());
    super.dispose();
  }

  /// Left mid-try: it starts over when the player is back.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final open = _practice.state.status == GamePlayStatus.ready ||
        _practice.state.status == GamePlayStatus.playing;
    if (state == AppLifecycleState.resumed) {
      if (open) _countDown();
    } else if (open) {
      _countTimer?.cancel();
      _practice.rewind();
    }
  }

  void _track(String result) {
    if (!getIt.isRegistered<AnalyticsFacade>()) return;
    unawaited(getIt<AnalyticsFacade>().trackPractice(
      result: result,
      tries: _tries,
    ));
  }

  void _countDown() {
    _countTimer?.cancel();
    setState(() => _count = _countFrom);
    _countTimer = Timer.periodic(_countStep, (timer) {
      setState(() => _count--);
      if (_count > 0) return;
      timer.cancel();
      _practice.start();
    });
  }

  void _again() {
    _tries++;
    _feedback.resetForNewRun();
    _practice.rewind();
    _countDown();
  }

  void _onEnd(GameCubitState state) {
    if (state.status == GamePlayStatus.crashed) {
      AudioService().playSound('crash_wall', volume: 0.8);
      unawaited(HapticService().wallHit());
      _track('crashed');
    } else {
      AudioService().playSound('level_up');
      unawaited(HapticService().mediumImpact());
      _track('made_it');
    }
  }

  void _steer(Direction direction) {
    if (!mounted) return;
    final result = _practice.changeDirection(direction);
    if (result != InputResult.ignored) {
      _cue.value = LBSwipeCue(direction, rejected: result.isRejected);
    }
  }

  void _tapBoard(Offset at) {
    final board = _boardKey.currentContext?.size;
    final run = _practice.state.gameState;
    if (board == null || run == null) return;
    final direction = tapSteer(
      tap: at,
      board: board,
      columns: run.boardWidth,
      rows: run.boardHeight,
      head: run.snake.head,
      heading: run.snake.plannedDirection,
    );
    if (direction != null) _steer(direction);
  }

  Widget _board(GameSettingsState controls) => Center(
    child: AspectRatio(
      aspectRatio: widget.clip.start.boardWidth / widget.clip.start.boardHeight,
      child: SwipeDetector(
        key: _boardKey,
        onSwipe: _steer,
        onTapAt: controls.dPadEnabled &&
                controls.controlLayout == ControlLayout.joystick
            ? _tapBoard
            : null,
        child: Stack(
          fit: StackFit.expand,
          children: [
            FlameGameBoard(gameState: widget.clip.start, source: _practice),
            if (_count > 0)
              IgnorePointer(
                child: Center(
                  child: LBCellText(
                    '$_count',
                    cell: 12 * context.uiScale,
                    color: context.lb.head,
                  ),
                ),
              ),
          ],
        ),
      ),
    ),
  );

  Widget _controls(GameCubitState state, GameSettingsState controls) =>
      LayoutBuilder(
        builder: (context, zone) => GameBottomBar(
          gameState: state.gameState,
          theme: context.read<ThemeCubit>().state.currentTheme,
          isSmallScreen: false,
          height: zone.maxHeight,
          dPadEnabled: controls.dPadEnabled,
          dPadPosition: controls.dPadPosition,
          controlLayout: controls.controlLayout,
          controlSize: controls.controlSize,
          onDirection: _steer,
          onRelativeTurn: (turn) {
            final snake = _practice.state.gameState?.snake;
            if (snake != null) _steer(turn.applyTo(snake.plannedDirection));
          },
          swipeZone: SwipeControlZone(
            height: zone.maxHeight,
            onDirection: _steer,
            cue: _cue,
          ),
          canSteerOverride: state.status == GamePlayStatus.playing,
        ),
      );

  /// What happened, and once more or back. Takes the controls' place.
  Widget _result(bool madeIt, CrashReason? crash) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: LBCellText(
                madeIt
                    ? l10n.practiceMadeIt
                    : crash == CrashReason.selfCollision
                    ? l10n.lbCrashSelfTitle
                    : l10n.lbCrashWallTitle,
                cell: 5.5 * context.uiScale,
                color: madeIt ? p.lime : LB.bonk,
              ),
            ),
            const SizedBox(height: 14),
            // A thumb was steering here a moment ago.
            TapArmGuard(
              delay: const Duration(milliseconds: 500),
              child: Row(
                children: [
                  Expanded(
                    child: LBBlock(
                      kind: madeIt ? LBBlockKind.outline : LBBlockKind.fill,
                      height: 56 * context.uiScale,
                      alignment: Alignment.center,
                      onTap: _again,
                      semanticLabel: l10n.practiceAgain,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          l10n.practiceAgain,
                          style: LBText.button(
                            p,
                            color: madeIt ? p.head : p.onLime,
                            size: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: LBBlock(
                      kind: madeIt ? LBBlockKind.fill : LBBlockKind.outline,
                      height: 56 * context.uiScale,
                      alignment: Alignment.center,
                      onTap: () => Navigator.of(context).pop(),
                      semanticLabel: l10n.practiceBack,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          l10n.practiceBack,
                          style: LBText.button(
                            p,
                            color: madeIt ? p.onLime : p.head,
                            size: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// The header fades out the first few dp under it; the board's top wall
  /// must stay clear of that.
  static const double _topGap = 16;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final controls = context.watch<GameSettingsCubit>().state;
    final g = context.lbEdge;
    return LBScaffold(
      title: l10n.practiceTitle,
      subtitle: l10n.practiceHow,
      banner: false,
      gutter: g,
      body: BlocConsumer<PracticeCubit, GameCubitState>(
        bloc: _practice,
        listenWhen: (a, b) => a.status != b.status,
        listener: (context, state) {
          if (state.status == GamePlayStatus.crashed ||
              state.status == GamePlayStatus.gameOver) {
            _onEnd(state);
          }
        },
        // The board follows the cubit by itself, move by move.
        buildWhen: (a, b) => a.status != b.status,
        builder: (context, state) {
          final ended = state.status == GamePlayStatus.crashed ||
              state.status == GamePlayStatus.gameOver;
          final below = ended
              ? _result(
                  state.status == GamePlayStatus.gameOver,
                  state.gameState?.crashReason,
                )
              : _controls(state, controls);
          return LayoutBuilder(
            builder: (context, box) {
              final least = GameBottomBar.zoneMin(
                context,
                dPadEnabled: controls.dPadEnabled,
                layout: controls.controlLayout,
                size: controls.controlSize,
              );
              if (box.maxWidth > box.maxHeight * 1.25) {
                final side = math.min(
                  box.maxHeight - _topGap - g,
                  box.maxWidth * .6,
                );
                return Padding(
                  padding: EdgeInsets.fromLTRB(g, _topGap, g, g),
                  child: Row(
                    children: [
                      SizedBox(width: side, child: _board(controls)),
                      SizedBox(width: g),
                      Expanded(child: below),
                    ],
                  ),
                );
              }
              return Padding(
                padding: EdgeInsets.fromLTRB(g, _topGap, g, 0),
                child: Column(
                  children: [
                    SizedBox(
                      height: math.min(
                        box.maxWidth - g * 2,
                        math.max(0.0, box.maxHeight - _topGap - least),
                      ),
                      child: _board(controls),
                    ),
                    Expanded(child: below),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
