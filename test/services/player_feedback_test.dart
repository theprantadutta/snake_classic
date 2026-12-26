import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/data/database/app_database.dart';
import 'package:snake_classic/game/session/input_quality_tracker.dart';
import 'package:snake_classic/services/api_result.dart';
import 'package:snake_classic/services/api_service.dart';
import 'package:snake_classic/services/controls_check.dart';
import 'package:snake_classic/services/telemetry/install_identity.dart';
import 'package:snake_classic/services/telemetry/player_feedback.dart';

class _FakeApi implements ApiService {
  int status = 200;
  final List<Map<String, dynamic>> bodies = [];

  @override
  Future<ApiResult<Map<String, dynamic>>> postPlayerFeedback(
    Map<String, dynamic> body,
  ) async {
    bodies.add(body);
    if (status == 200) return ApiResult.success(const {}, statusCode: 200);
    return ApiResult.failed(
      ApiFailureClassifier.forStatus(status) ?? ApiFailure.offlineOrTransport,
      statusCode: status == 0 ? null : status,
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late AppDatabase db;
  late _FakeApi api;
  late DateTime now;
  var online = true;

  PlayerFeedbackService service() => PlayerFeedbackService(
        dao: db.telemetryDao,
        api: api,
        identity: () => InstallIdentity(
          installId: '8f3c1a52-1c1e-4c43-9a55-3d0b6f4d2f10',
          appVersion: '9.6.0',
          build: 106,
          platform: 'android',
          design: 'living_board',
        ),
        locale: () => 'pl',
        gamesStarted: () => 4,
        device: () async => const DeviceDescription(
          model: 'samsung SM-A245F',
          osVersion: 'Android 16',
        ),
        canAttempt: () => online,
        clock: () => now,
      );

  Future<void> send(PlayerFeedbackService s, [String? message]) async {
    await s.submit(
      category: FeedbackCategory.controls,
      source: FeedbackSource.controlsCheck,
      message: message,
      controlScheme: 'dpad',
      theme: 'classic',
      lastRun: const InputQuality(touches: 40, missed: 6, outside: 2),
    );
    await s.flush();
  }

  Future<int> waiting() async =>
      (await db.telemetryDao.pendingPlayerFeedback()).length;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    api = _FakeApi();
    now = DateTime.utc(2026, 12, 26, 9, 30);
    online = true;
  });
  tearDown(() => db.close());

  test('sends every field the server stores, then forgets the message',
      () async {
    await send(service(), '  Touches are not picked up ');
    final body = Map.of(api.bodies.single);
    expect(body.remove('feedback_id'), matches(RegExp(r'^[0-9a-f-]{36}$')));
    expect(body, {
      'install_id': '8f3c1a52-1c1e-4c43-9a55-3d0b6f4d2f10',
      'category': 'controls',
      'message': 'Touches are not picked up',
      'source': 'controls_check',
      'app_version': '9.6.0',
      'build': 106,
      'platform': 'android',
      'os_version': 'Android 16',
      'device_model': 'samsung SM-A245F',
      'locale': 'pl',
      'control_scheme': 'dpad',
      'theme': 'classic',
      'runs_played': 4,
      'touches': 40,
      'touches_missed': 6,
      'touches_outside': 2,
      'created_at': '2026-12-26T09:30:00.000Z',
    });
    expect(await waiting(), 0);
  });

  test('an empty message is left out', () async {
    await send(service(), '   ');
    expect(api.bodies.single.containsKey('message'), isFalse);
  });

  test('written offline, it goes out later with the same id', () async {
    online = false;
    final s = service();
    await send(s, 'offline');
    expect(api.bodies, isEmpty);
    expect(await waiting(), 1);
    online = true;
    await s.flush();
    expect(api.bodies.single['message'], 'offline');
    expect(await waiting(), 0);
  });

  test('kept through 0, 404, 429 and 500; dropped on 400', () async {
    final s = service();
    api.status = 500;
    await send(s, 'x');
    for (final status in [0, 404, 429]) {
      api.status = status;
      await s.flush();
      expect(await waiting(), 1, reason: '$status');
    }
    expect(api.bodies.map((b) => b['feedback_id']).toSet(), hasLength(1));
    api.status = 400;
    await s.flush();
    expect(await waiting(), 0);
  });

  test('dropped after 30 days of never getting through', () async {
    online = false;
    final s = service();
    await send(s, 'x');
    now = now.add(const Duration(days: 31));
    await s.flush();
    expect(await waiting(), 0);
  });

  test('an account switch does not lose a waiting message', () async {
    online = false;
    await send(service(), 'x');
    await db.clearAllData();
    expect(await waiting(), 1);
  });

  group('controls check', () {
    bool due({bool on = true, int run = 3, bool t = false, bool best = false}) =>
        ControlsCheck.isDue(
          enabled: on,
          runNumber: run,
          tournament: t,
          newBest: best,
        );

    test('only when switched on, runs 3 to 8, not a tournament or new best',
        () {
      expect(due(), isTrue);
      expect(due(run: 8), isTrue);
      expect(due(on: false), isFalse);
      expect(due(run: 2), isFalse);
      expect(due(run: 9), isFalse);
      expect(due(t: true), isFalse);
      expect(due(best: true), isFalse);
    });

    test('asked once per install', () async {
      SharedPreferences.setMockInitialValues({});
      expect(await ControlsCheck.claim(), isTrue);
      expect(await ControlsCheck.claim(), isFalse);
    });
  });
}
