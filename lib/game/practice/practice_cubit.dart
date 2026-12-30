import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:snake_classic/game/engine/late_turn_grace.dart';
import 'package:snake_classic/game/engine/snake_simulation.dart';
import 'package:snake_classic/game/engine/tick_result.dart';
import 'package:snake_classic/game/practice/practice_clip.dart';
import 'package:snake_classic/models/game_state.dart';
import 'package:snake_classic/models/input_result.dart';
import 'package:snake_classic/presentation/bloc/game/game_state.dart';
import 'package:snake_classic/utils/direction.dart';

/// Plays a [PracticeClip]. A board and a clock, nothing else: no coins, no
/// score, no statistics, no saved run, no ads. It never sees `GameCubit`,
/// so the finished run behind it can't change.
///
/// Status: `ready` before the start, `playing`, `crashed`, and `gameOver`
/// for "you made it" (past the crash by [clearMs]).
class PracticeCubit extends Cubit<GameCubitState> {
  PracticeCubit(this.clip, {this.onEvents}) : super(_ready(clip));

  final PracticeClip clip;

  /// Sounds and haptics for one move.
  final void Function(List<TickEvent> events)? onEvents;

  /// How long past the old crash counts as having made it.
  static const int clearMs = 3000;

  final SnakeSimulation _simulation = SnakeSimulation();
  final LateTurnGrace _grace = LateTurnGrace();
  Timer? _timer;
  int _playedMs = 0;

  static GameCubitState _ready(PracticeClip clip) => GameCubitState(
    status: GamePlayStatus.ready,
    gameState: clip.fresh(DateTime.now()),
  );

  /// Back to the start of the clip, standing still.
  void rewind() {
    _timer?.cancel();
    emit(_ready(clip));
  }

  void start() {
    if (state.status != GamePlayStatus.ready) return;
    final board = clip.fresh(DateTime.now());
    _playedMs = 0;
    _grace.reset();
    _simulation
      ..reset(snakeBody: board.snake.body)
      ..blockedCells = board.maze?.walls ?? const {}
      ..visitedCells.addAll(board.visitedCells);
    emit(GameCubitState(
      status: GamePlayStatus.playing,
      gameState: board,
      tickDurationMs: board.gameSpeed,
    ));
    _schedule(board.gameSpeed);
  }

  InputResult changeDirection(Direction direction) {
    final snake = state.gameState?.snake;
    if (state.status != GamePlayStatus.playing || snake == null) {
      return InputResult.ignored;
    }
    if (!snake.changeDirection(direction)) return InputResult.rejected;
    emit(state.copyWith(
      lastAcceptedInputAt: DateTime.now(),
      lastAcceptedDirection: direction,
    ));
    if (_grace.held) {
      // Held at the crash: the turn goes now.
      _timer?.cancel();
      _tick(0);
    }
    return InputResult.accepted;
  }

  void _schedule(int ms) =>
      _timer = Timer(Duration(milliseconds: ms), () => _tick(ms));

  void _tick(int ms) {
    final before = state.gameState;
    if (isClosed || before == null) return;
    _playedMs += ms;
    final result = _simulation.step(before);
    final crash = result.crashEvent;
    if (crash != null) {
      if (_grace.onFatalMove()) {
        _schedule(LateTurnGrace.holdMs(before.gameSpeed));
        return;
      }
      emit(GameCubitState(
        status: GamePlayStatus.crashed,
        gameState: before.copyWith(
          snake: crash.fatalSnake,
          status: GameStatus.crashed,
          crashReason: crash.reason,
          crashPosition: crash.position,
          collisionBodyPart: crash.collisionBodyPart,
        ),
        previousGameState: before,
      ));
      return;
    }
    _grace.onMoved();
    final after = result.nextState!;
    onEvents?.call(result.events);
    final madeIt = _playedMs >= clip.untilCrashMs + clearMs;
    emit(state.copyWith(
      status: madeIt ? GamePlayStatus.gameOver : null,
      gameState: after,
      previousGameState: before,
      tickDurationMs: after.gameSpeed,
      tickEvents: result.events,
    ));
    if (!madeIt) _schedule(after.gameSpeed);
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
