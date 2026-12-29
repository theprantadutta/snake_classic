import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/design/lb_tokens.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/widgets/app_update_dialog.dart';

import 'control_test_harness.dart';

class _Facade implements AnalyticsFacade {
  final List<(String, Map<String, Object>)> events = [];

  @override
  Future<void> trackEvent(String name, Map<String, Object> parameters) async =>
      events.add((name, parameters));

  @override
  dynamic noSuchMethod(Invocation invocation) => Future<void>.value();
}

/// The Android update offer: "Update now" hands over to Play's blocking
/// flow (no Restart button to forget), "Later" snoozes. Play's method
/// channel is mocked: it answers the way Play does when the player backs
/// out of its update screen.
const _play = MethodChannel('de.ffuf.in_app_update/methods');
final playCalls = <String>[];

void main() {
  late _Facade facade;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    PackageInfo.setMockInitialValues(
      appName: 'Snake Classic',
      packageName: 'com.pranta.snakeclassic',
      version: '9.5.3',
      buildNumber: '107',
      buildSignature: '',
    );
    facade = _Facade();
    GetIt.I.registerSingleton<AnalyticsFacade>(facade);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_play, (call) async {
      playCalls.add(call.method);
      if (call.method == 'checkForUpdate') {
        return {
          'updateAvailability': 2,
          'immediateAllowed': true,
          'flexibleAllowed': true,
          'installStatus': 0,
          'packageName': 'com.pranta.snakeclassic',
          'updatePriority': 0,
        };
      }
      throw PlatformException(code: 'USER_DENIED_UPDATE');
    });
  });
  tearDown(() {
    GetIt.I.unregister<AnalyticsFacade>();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_play, null);
    playCalls.clear();
  });

  Future<void> open(WidgetTester tester) async {
    await tester.pumpWidget(
      harness(
        Builder(
          builder: (context) => Center(
            child: TextButton(
              onPressed: () => showPlayUpdateOfferDialog(context),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  List<String> stages() =>
      [for (final e in facade.events) e.$2['stage'] as String];

  testWidgets('shows the offer and logs it', (tester) async {
    await open(tester);
    expect(find.textContaining('restarts by itself'), findsOneWidget);
    expect(find.text('Update now'), findsOneWidget);
    expect(find.text('Later'), findsOneWidget);
    expect(stages(), ['offered']);
  });

  testWidgets('Later closes and snoozes', (tester) async {
    await open(tester);
    await tester.tap(find.text('Later'));
    await tester.pumpAndSettle();
    expect(find.text('Update now'), findsNothing);
    expect(stages(), ['offered', 'snoozed']);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('in_app_update_declined_ms'), isNotNull);
  });

  testWidgets('a tap beside it does nothing; BACK counts as Later', (tester) async {
    await open(tester);
    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();
    expect(find.text('Update now'), findsOneWidget);
    expect(stages(), ['offered']);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(stages(), ['offered', 'snoozed']);
  });

  testWidgets("when Play comes back without updating, a dialog says so; "
      "Try again asks Play afresh, Later snoozes", (tester) async {
    await open(tester);
    await tester.tap(find.text('Update now'));
    await tester.pumpAndSettle();
    expect(playCalls.last, 'performImmediateUpdate');
    expect(find.text("The update didn't finish"), findsOneWidget);
    expect(stages().last, 'failure_shown');
    final result = facade.events.lastWhere(
      (e) => e.$2['stage'] == 'immediate_result',
    );
    expect(result.$2['result'], 'userDeniedUpdate');

    playCalls.clear();
    await tester.tap(find.text('Try Again'));
    await tester.pumpAndSettle();
    expect(playCalls, ['checkForUpdate', 'performImmediateUpdate']);
    expect(stages(), contains('retried'));
    expect(find.text("The update didn't finish"), findsOneWidget);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('in_app_update_declined_ms'), isNull);
    await tester.tap(find.text('Later'));
    await tester.pumpAndSettle();
    expect(stages().last, 'snoozed');
    expect(prefs.getInt('in_app_update_declined_ms'), isNotNull);
  });

  testWidgets("the \"didn't finish\" dialog fits every language, small phone, "
      'large text', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    for (final locale in AppLocalizations.supportedLocales) {
      late AppLocalizations l10n;
      await tester.pumpWidget(
        MaterialApp(
          key: ValueKey(locale),
          locale: locale,
          theme: ThemeData(extensions: [LBPalette.of(GameTheme.classic)]),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: const TextScaler.linear(1.3)),
            child: child!,
          ),
          home: Builder(
            builder: (context) {
              l10n = AppLocalizations.of(context)!;
              return TextButton(
                onPressed: () => showPlayUpdateOfferDialog(context),
                child: const Text('open'),
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.updateActionUpdateNow));
      await tester.pumpAndSettle();
      expect(find.text(l10n.updateFailedTitle), findsOneWidget,
          reason: '$locale');
      expect(tester.takeException(), isNull, reason: '$locale');
      for (final label in [l10n.sroTryAgain, l10n.updateOpenPlay]) {
        expect(tester.getSize(find.text(label)).height, lessThan(48),
            reason: '$locale "$label" leaves its 50 dp button');
      }
    }
  });

  testWidgets('closed by a screen change: no snooze', (tester) async {
    await open(tester);
    final context = tester.element(find.text('Update now'));
    Navigator.of(context).popUntil((r) => r.isFirst);
    await tester.pumpAndSettle();
    expect(stages(), ['offered', 'closed_unanswered']);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('in_app_update_declined_ms'), isNull);
  });

  testWidgets('Later never touches Play', (tester) async {
    await open(tester);
    await tester.tap(find.text('Later'));
    await tester.pumpAndSettle();
    expect(playCalls, isEmpty);
  });
}
