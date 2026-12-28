import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/in_app_update_service.dart';
import 'package:snake_classic/services/update_policy.dart';

class _Facade implements AnalyticsFacade {
  final List<String> log = [];

  @override
  Future<void> trackEvent(String name, Map<String, Object> p) async =>
      log.add([p['stage'], ?p['result']].join(':'));

  @override
  dynamic noSuchMethod(Invocation invocation) => Future<void>.value();
}

const _play = MethodChannel('de.ffuf.in_app_update/methods');
const _declined = 'in_app_update_declined_ms';
const _attempt = 'in_app_update_attempt_build';
const _attemptResult = 'in_app_update_attempt_result';

/// Every way an update can go wrong leaves a trace and a way forward.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final service = InAppUpdateService();
  late _Facade facade;
  late Future<Object?> Function(String method) play;

  Map<String, Object?> info({
    int availability = 2,
    int installStatus = 0,
    bool allowed = true,
  }) => {
    'updateAvailability': availability,
    'immediateAllowed': allowed,
    'immediateAllowedPreconditions': <int>[],
    'flexibleAllowed': false,
    'flexibleAllowedPreconditions': <int>[],
    'availableVersionCode': 108,
    'installStatus': installStatus,
    'packageName': 'com.pranta.snakeclassic',
    'clientVersionStalenessDays': null,
    'updatePriority': 0,
  };

  Future<SharedPreferences> start(
    Map<String, Object> values, {
    String build = '107',
  }) async {
    SharedPreferences.setMockInitialValues(values);
    PackageInfo.setMockInitialValues(
      appName: 'Snake Classic',
      packageName: 'com.pranta.snakeclassic',
      version: '9.5.3',
      buildNumber: build,
      buildSignature: '',
    );
    return SharedPreferences.getInstance();
  }

  setUp(() {
    facade = _Facade();
    GetIt.I.registerSingleton<AnalyticsFacade>(facade);
    play = (_) async => info();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_play, (call) => play(call.method));
  });
  tearDown(() {
    GetIt.I.unregister<AnalyticsFacade>();
    service.updateReadyToInstall.value = false;
  });

  int hourAgo() => DateTime.now()
      .subtract(const Duration(hours: 1))
      .millisecondsSinceEpoch;

  test('an update Play calls "in progress" is offered again', () async {
    await start({});
    play = (_) async => info(availability: 3, installStatus: 2);
    expect(await service.launchCheck(), UpdateFlow.offer);
    expect(facade.log, ['found_unfinished:downloading']);
  });

  test('accepted but still the old build: logged and offered again, '
      'even inside a snooze', () async {
    final prefs = await start({
      _attempt: 107,
      _attemptResult: 'interrupted',
      _declined: hourAgo(),
    });
    expect(await service.launchCheck(), UpdateFlow.offer);
    expect(facade.log, ['not_installed:interrupted']);
    // Once per attempt: the next launch respects the snooze again.
    expect(prefs.getInt(_attempt), isNull);
    expect(await service.launchCheck(), UpdateFlow.none);
  });

  test('a newer build after accepting counts as installed', () async {
    await start({_attempt: 106, _attemptResult: 'interrupted'});
    play = (_) async => info(availability: 1);
    expect(await service.launchCheck(), UpdateFlow.none);
    expect(facade.log, ['installed:accepted']);
  });

  test("Play's own auto-update counts as installed elsewhere", () async {
    await start({'in_app_update_last_build': 106});
    play = (_) async => info(availability: 1);
    await service.launchCheck();
    await service.launchCheck();
    expect(facade.log, ['installed:elsewhere']);
  });

  test('"Update now" leaves a note before Play takes the screen', () async {
    final prefs = await start({});
    final answer = Completer<Object?>();
    play = (m) => m == 'checkForUpdate' ? Future.value(info()) : answer.future;
    final done = service.acceptOffer(retry: true);
    await pumpEventQueue();
    expect(prefs.getInt(_attempt), 107);
    expect(prefs.getString(_attemptResult), 'interrupted');
    answer.completeError(PlatformException(code: 'IN_APP_UPDATE_FAILED'));
    expect(await done, UpdateAttempt.notFinished);
    expect(prefs.getString(_attemptResult), 'inAppUpdateFailed');
    expect(facade.log, ['retried', 'immediate_result:inAppUpdateFailed']);
  });

  test('Play gone or offline on a retry: not finished, never a throw',
      () async {
    await start({});
    play = (_) async => throw PlatformException(
      code: 'TASK_FAILURE',
      message: '-6: Install Error(-6): The download/install is not allowed',
    );
    expect(await service.acceptOffer(retry: true), UpdateAttempt.notFinished);
    expect(facade.log, ['retried', 'immediate_result:play_-6']);
  });

  test('a failed launch check is counted, not thrown', () async {
    await start({});
    play = (_) async => throw PlatformException(
      code: 'TASK_FAILURE',
      message: '-10: Install Error(-10): The app is not owned',
    );
    expect(await service.launchCheck(), UpdateFlow.none);
    expect(facade.log, ['check_failed:play_-10']);
  });

  test('a finished download that will not install does not hang', () async {
    await start({});
    play = (m) async {
      if (m == 'checkForUpdate') return info(installStatus: 11);
      throw PlatformException(code: 'NOPE');
    };
    expect(await service.launchCheck(), UpdateFlow.none);
    expect(facade.log, ['auto_completed:home', 'install_failed:nope']);
    expect(service.updateReadyToInstall.value, isFalse);
  });

  testWidgets('an install call Play never answers gives up after 15 s',
      (tester) async {
    play = (_) => Completer<Object?>().future;
    bool? installed;
    unawaited(service.completeUpdate().then((v) => installed = v));
    await tester.pump(const Duration(seconds: 14));
    expect(installed, isNull);
    await tester.pump(const Duration(seconds: 2));
    expect(installed, isFalse);
    expect(facade.log, ['install_failed:timeout']);
  });

  test('required update: an error sends the player to the listing', () async {
    await start({});
    play = (m) async => m == 'checkForUpdate'
        ? info()
        : throw PlatformException(code: 'IN_APP_UPDATE_FAILED');
    expect(await service.requiredUpdate(), isFalse);
    play = (m) async => m == 'checkForUpdate'
        ? info()
        : throw PlatformException(code: 'USER_DENIED_UPDATE');
    expect(await service.requiredUpdate(), isTrue);
  });

  test('a return right after a check does not ask Play again', () async {
    await start({});
    await service.launchCheck();
    play = (_) async => fail('asked again');
    expect(await service.checkOnReturn(), UpdateFlow.none);
  });
}
