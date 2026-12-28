import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/presentation/bloc/theme/theme_cubit.dart';
import 'package:snake_classic/services/share_service.dart';
import 'package:snake_classic/services/update_check.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/widgets/lb_screens/settings/app_rows.dart';

/// "Check for updates" and "Share Snake Classic" (9.5.3).
void main() {
  Widget app(Widget child, {Locale locale = const Locale('en')}) =>
      BlocProvider<ThemeCubit>(
        create: (_) => _StubThemeCubit(),
        child: MaterialApp(
          locale: locale,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: MediaQuery(
              data: const MediaQueryData(
                size: Size(360, 640),
                textScaler: TextScaler.linear(1.6),
              ),
              child: ListView(children: [child]),
            ),
          ),
        ),
      );

  tearDown(() => ShareService.debugShare = null);

  for (final (result, text) in [
    (UpdateCheckResult.upToDate, 'You have the newest version'),
    (UpdateCheckResult.failed, "Couldn't check. Try again later."),
  ]) {
    testWidgets('check for updates says ${result.name}', (tester) async {
      var calls = 0;
      await tester.pumpWidget(app(CheckForUpdatesRow(
        version: '9.5.3',
        check: () async {
          calls++;
          await Future<void>.delayed(const Duration(milliseconds: 100));
          return result;
        },
      )));
      expect(find.text('Version 9.5.3'), findsOneWidget);
      await tester.tap(find.text('CHECK FOR UPDATES'));
      await tester.pump();
      expect(find.text('Checking…'), findsOneWidget);
      // A second tap while it runs does nothing.
      await tester.tap(find.text('CHECK FOR UPDATES'));
      await tester.pumpAndSettle();
      expect(calls, 1);
      expect(find.text(text), findsOneWidget);
    });
  }

  testWidgets('no update row where there is no store', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    await tester.pumpWidget(app(const CheckForUpdatesRow(version: '1')));
    expect(find.text('CHECK FOR UPDATES'), findsNothing);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('share sends the text, the link and a spot on screen', (
    tester,
  ) async {
    String? sent;
    Rect? origin;
    ShareService.debugShare = (text, rect) async {
      sent = text;
      origin = rect;
      return 'success';
    };
    await tester.pumpWidget(app(const ShareAppRow(source: ShareSource.about)));
    await tester.tap(find.text('SHARE SNAKE CLASSIC'));
    await tester.pumpAndSettle();
    expect(sent, startsWith("I'm playing Snake Classic."));
    expect(sent, endsWith('\n${ShareService.link}'));
    expect(origin, isNotNull);
    expect(origin!.isEmpty, isFalse);
  });

  testWidgets('a failing share sheet never throws', (tester) async {
    ShareService.debugShare = (_, _) async => throw StateError('no app');
    await tester.pumpWidget(app(const ShareAppRow(source: ShareSource.about)));
    await tester.tap(find.text('SHARE SNAKE CLASSIC'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('both rows fit in every language at the largest text', (
    tester,
  ) async {
    for (final locale in AppLocalizations.supportedLocales) {
      await tester.pumpWidget(app(
        const Column(
          children: [
            ShareAppRow(source: ShareSource.settings),
            CheckForUpdatesRow(version: '9.5.3'),
          ],
        ),
        locale: locale,
      ));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: '$locale');
    }
  });
}

class _StubThemeCubit extends Cubit<ThemeState> implements ThemeCubit {
  _StubThemeCubit() : super(const ThemeState(currentTheme: GameTheme.classic));

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
