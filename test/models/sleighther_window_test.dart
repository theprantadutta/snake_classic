import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/models/sleighther_window.dart';
import 'package:snake_classic/services/tuning/game_tuning.dart';
import 'package:snake_classic/services/tuning/tuning_service.dart';

/// Sleighther exists Dec 15 2026 through Jan 1 2027 on the LOCAL clock, and
/// the server can move or switch it off through game tuning. An unreachable
/// server (or a bad value) must leave the built-in window untouched.
void main() {
  group('built-in window (local time)', () {
    final w = SleightherWindow.builtIn;

    test('is Dec 15 2026 .. Jan 1 2027 inclusive', () {
      expect(w.start, DateTime(2026, 12, 15));
      expect(w.lastDay, DateTime(2027, 1, 1));
      expect(w.endExclusive, DateTime(2027, 1, 2));
      expect(w.enabled, isTrue);
    });

    test('before / during / after', () {
      expect(w.isOpen(DateTime(2026, 12, 10, 12)), isFalse);
      expect(w.isOpen(DateTime(2026, 12, 14, 23, 59, 59)), isFalse);
      expect(w.isOpen(DateTime(2026, 12, 15)), isTrue);
      expect(w.isOpen(DateTime(2026, 12, 25, 9)), isTrue);
      expect(w.isOpen(DateTime(2027, 1, 1, 23, 59, 59)), isTrue);
      expect(w.isOpen(DateTime(2027, 1, 2)), isFalse);
      expect(w.isOpen(DateTime(2027, 1, 3, 12)), isFalse);
    });

    test('upcoming and over', () {
      expect(w.isUpcoming(DateTime(2026, 12, 10)), isTrue);
      expect(w.isUpcoming(DateTime(2026, 12, 16)), isFalse);
      expect(w.isOver(DateTime(2026, 12, 16)), isFalse);
      expect(w.isOver(DateTime(2027, 1, 2)), isTrue);
    });
  });

  group('tuning overrides', () {
    test('defaults equal the built-in window', () {
      expect(GameTuning.defaults.sleightherStart, 20261215);
      expect(GameTuning.defaults.sleightherEnd, 20270101);
      expect(GameTuning.defaults.sleightherEnabled, isTrue);
      expect(SleightherWindow.fromTuning(GameTuning.fromValues(const {})),
          SleightherWindow.builtIn);
    });

    test('the server can move the start and the end', () {
      final w = SleightherWindow.fromTuning(GameTuning.fromValues(const {
        'sleighther_start': 20261210,
        'sleighther_end': 20270106,
      }));
      expect(w.isOpen(DateTime(2026, 12, 10, 8)), isTrue);
      expect(w.isOpen(DateTime(2027, 1, 6, 22)), isTrue);
      expect(w.isOpen(DateTime(2027, 1, 7)), isFalse);
    });

    test('the server can force it off', () {
      final w = SleightherWindow.fromTuning(
          GameTuning.fromValues(const {'sleighther_enabled': false}));
      expect(w.enabled, isFalse);
      expect(w.isOpen(DateTime(2026, 12, 20)), isFalse);
      expect(w.isOver(DateTime(2026, 12, 20)), isTrue);
      expect(w.isUpcoming(DateTime(2026, 12, 1)), isFalse);
    });

    test('malformed dates keep the defaults', () {
      for (final bad in <Object?>[
        20261332, // month 13
        20260230, // Feb 30
        2026121, // too short
        20261215.5, // fractional
        '20261210', // string
        19991231, // out of range
        null,
      ]) {
        final t = GameTuning.fromValues({'sleighther_start': bad});
        expect(t.sleightherStart, 20261215, reason: '$bad');
      }
      expect(GameTuning.fromValues(const {'sleighther_enabled': 0})
          .sleightherEnabled, isTrue);
    });

    test('an end before the start means never open', () {
      final w = SleightherWindow.fromTuning(GameTuning.fromValues(const {
        'sleighther_start': 20261220,
        'sleighther_end': 20261218,
      }));
      expect(w.isOpen(DateTime(2026, 12, 19)), isFalse);
      expect(w.isOpen(DateTime(2026, 12, 21)), isFalse);
      expect(w.isUpcoming(DateTime(2026, 12, 1)), isFalse);
    });

    test('the keys are known to the app', () {
      expect(GameTuning.knownKeys,
          containsAll(['sleighther_start', 'sleighther_end', 'sleighther_enabled']));
    });
  });

  test('unreachable server: TuningService serves the built-in window', () async {
    SharedPreferences.setMockInitialValues({});
    final service = TuningService.createForTest();
    await service.initialize(installId: 'i', gamesStarted: 0);
    await service.refresh(
      fetch: () async => throw Exception('offline'),
      installId: 'i',
      gamesStarted: 0,
    );
    expect(SleightherWindow.fromTuning(service.current), SleightherWindow.builtIn);
  });

  test('a cached server override survives offline restarts', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final service = TuningService.createForTest();
    await service.initialize(installId: 'i', gamesStarted: 0, prefs: prefs);
    await service.refresh(
      fetch: () async => {
        'version': 3,
        'config': {
          'values': {'sleighther_end': 20270105},
          'experiments': [],
        },
      },
      installId: 'i',
      gamesStarted: 0,
    );
    final restarted = TuningService.createForTest();
    await restarted.initialize(installId: 'i', gamesStarted: 0, prefs: prefs);
    expect(SleightherWindow.fromTuning(restarted.current).lastDay,
        DateTime(2027, 1, 5));
  });
}
