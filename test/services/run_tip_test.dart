import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/services/run_tip.dart';
import 'package:snake_classic/services/mode_suggestion.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/widgets/lb/lb_crash_copy.dart';

RunTip? _tip({
  int run = 1,
  int score = 20,
  LBEndReason reason = LBEndReason.wall,
  String controls = 'swipe',
  bool tournament = false,
}) => RunTip.forRun(
  runNumber: run,
  score: score,
  reason: reason,
  controlScheme: controls,
  tournament: tournament,
);

void main() {
  test('the tip fits the crash and the controls', () {
    expect(_tip(controls: 'joystick'), RunTip.tapToTurn);
    for (final c in ['swipe', 'dpad', 'turn_buttons']) {
      expect(_tip(controls: c), RunTip.turnEarlier);
    }
    expect(
      _tip(controls: 'joystick', reason: LBEndReason.self),
      RunTip.mindTheTail,
    );
  });

  test('only short runs in the first ten games get one', () {
    expect(_tip(run: 10, score: 99), isNotNull);
    expect(_tip(run: 11), isNull);
    expect(_tip(score: 100), isNull);
    expect(_tip(tournament: true), isNull);
    for (final r in [
      LBEndReason.quit,
      LBEndReason.timeout,
      LBEndReason.stepped,
    ]) {
      expect(_tip(reason: r), isNull);
    }
  });

  test('Zen is offered only to someone in trouble with walls', () {
    for (final run in [4, 8]) {
      expect(ModeSuggestion.modeForRun(run), isNull);
      expect(
        ModeSuggestion.modeForRun(run, wallTrouble: true),
        GameMode.zen,
      );
    }
    // The other suggestions keep their games.
    expect(
      ModeSuggestion.modeForRun(5, wallTrouble: true),
      GameMode.powerUpMadness,
    );
    expect(GameMode.zen.hasWalls, isFalse);
  });
}
