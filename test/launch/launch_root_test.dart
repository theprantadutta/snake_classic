import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/l10n/supported_locales.dart';
import 'package:snake_classic/launch/launch_loading_view.dart';
import 'package:snake_classic/launch/launch_root.dart';
import 'package:snake_classic/services/native_splash.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/widgets/lb/lb.dart';

class _Probe extends StatefulWidget {
  const _Probe(this.inits, {this.reports = true});
  final List<int> inits;
  final bool reports;
  @override
  State<_Probe> createState() => _ProbeState();
}

class _ProbeState extends State<_Probe> {
  @override
  void initState() {
    super.initState();
    widget.inits.add(1);
    if (widget.reports) {
      WidgetsBinding.instance.addPostFrameCallback(
          (_) => LaunchController.firstScreenDrawn());
    }
  }

  @override
  Widget build(BuildContext context) =>
      const Text('app', textDirection: TextDirection.ltr);
}

Widget _view(Locale locale) => MaterialApp(
      locale: locale,
      supportedLocales: SupportedLocales.locales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      theme: ThemeData(extensions: [LBPalette.of(GameTheme.classic)]),
      builder: (_, _) => const LaunchLoadingView(),
    );

void main() {
  const cover = Text('cover', textDirection: TextDirection.ltr);

  testWidgets('cover first, then app under it, then the app alone',
      (tester) async {
    final c = LaunchController();
    final inits = <int>[];
    await tester.pumpWidget(LaunchRoot(controller: c, cover: cover));
    expect(find.text('cover'), findsOneWidget);

    c.show(_Probe(inits));
    await tester.pump();
    // The app's first frame is still covered.
    expect(find.text('app'), findsOneWidget);
    expect(find.text('cover'), findsOneWidget);

    await tester.pump();
    expect(find.text('cover'), findsNothing);
    // Uncovering must not rebuild the app from scratch.
    expect(inits, hasLength(1));
    await tester.pumpWidget(const SizedBox());
    c.dispose();
  });

  testWidgets('an app that never reports is uncovered by the timeout',
      (tester) async {
    final c = LaunchController();
    await tester.pumpWidget(LaunchRoot(controller: c, cover: cover));
    c.show(_Probe(<int>[], reports: false));
    await tester.pump();
    expect(find.text('cover'), findsOneWidget);
    await tester.pump(LaunchController.coverTimeout);
    await tester.pump();
    expect(find.text('cover'), findsNothing);
    c.dispose();
  });

  testWidgets('the recovery screen is never covered', (tester) async {
    final c = LaunchController();
    await tester.pumpWidget(LaunchRoot(controller: c, cover: cover));
    c.show(const Text('failed', textDirection: TextDirection.ltr),
        keepCover: false);
    await tester.pump();
    expect(find.text('failed'), findsOneWidget);
    expect(find.text('cover'), findsNothing);
    c.dispose();
  });

  // NativeSplash is once per process, so this is one test: the cover must
  // draw with nothing bootstrapped, and a second view must join the exit.
  testWidgets('the view draws before the bootstrap and joins the splash exit',
      (tester) async {
    const channel = MethodChannel('snake_classic/splash');
    final calls = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel,
        (call) async {
      calls.add(call.method);
      return false;
    });
    await tester.pumpWidget(_view(const Locale('en')));
    // Laid out on the very first frame, in its own language, no blank frame.
    expect(find.byType(LBCellSMark), findsOneWidget);
    await tester.pump();
    expect(calls, ['ready']);

    double opacity() => tester
        .widget<FadeTransition>(find
            .ancestor(
                of: find.byType(LBCellSMark),
                matching: find.byType(FadeTransition))
            .first)
        .opacity
        .value;
    expect(opacity(), 0);

    Future<void> native(String method, [Object? args]) =>
        tester.binding.defaultBinaryMessenger.handlePlatformMessage(
            channel.name,
            channel.codec.encodeMethodCall(MethodCall(method, args)),
            (_) {});
    await native('exit', {'delayMs': 0, 'durationMs': 1, 'landing': true});
    await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)));

    // The loading screen mounts after the exit window has passed: its logo
    // is there at once instead of blinking out and fading in again.
    await tester.pumpWidget(KeyedSubtree(
        key: UniqueKey(), child: _view(const Locale('en'))));
    expect(opacity(), 1);
    expect(calls, ['ready']);

    await native('gone');
    expect(NativeSplash.handoverPending, isFalse);

    // Every language builds and fits.
    for (final locale in SupportedLocales.locales) {
      await tester.pumpWidget(
          KeyedSubtree(key: UniqueKey(), child: _view(locale)));
      expect(find.byType(LBCellSMark), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 3));
  });
}
