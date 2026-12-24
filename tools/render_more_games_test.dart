// Visual check of the More games screen without a device:
//   flutter test tools/render_more_games_test.dart
// Writes build/more_games_{android,ios,it}.png (a 360x740 dp phone at 2x) with the
// real JetBrains Mono font. Outside test/ so the normal suite never runs it.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/presentation/bloc/premium/premium_cubit.dart';
import 'package:snake_classic/presentation/bloc/theme/theme_cubit.dart';
import 'package:snake_classic/screens/more_games_screen.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/design/lb_tokens.dart';

Future<void> _loadFonts() async {
  final loader = FontLoader('JetBrainsMono');
  for (final w in ['Regular', 'Medium', 'SemiBold', 'Bold', 'ExtraBold']) {
    loader.addFont(
      Future.value(
        ByteData.sublistView(
          File('assets/fonts/JetBrainsMono-$w.ttf').readAsBytesSync(),
        ),
      ),
    );
  }
  await loader.load();
}

Future<void> _shot(WidgetTester tester, GlobalKey key, String name) async {
  final boundary =
      key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final bytes = await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 2);
    return image.toByteData(format: ui.ImageByteFormat.png);
  });
  Directory('build').createSync(recursive: true);
  File('build/more_games_$name.png').writeAsBytesSync(bytes!.buffer.asUint8List());
}

void main() {
  for (final (name, platform, locale) in [
    ('android', TargetPlatform.android, 'en'),
    ('ios', TargetPlatform.iOS, 'en'),
    ('it', TargetPlatform.android, 'it'),
  ]) {
    testWidgets('render More games: $name', (tester) async {
      await tester.runAsync(_loadFonts);
      tester.view.physicalSize = const Size(360, 740);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final key = GlobalKey();
      await tester.pumpWidget(
        MultiBlocProvider(
          providers: [
            BlocProvider<ThemeCubit>(create: (_) => _StubThemeCubit()),
            BlocProvider<PremiumCubit>(create: (_) => _StubPremiumCubit()),
          ],
          child: RepaintBoundary(
            key: key,
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              locale: Locale(locale),
              theme: ThemeData(
                fontFamily: 'JetBrainsMono',
                extensions: [LBPalette.of(GameTheme.classic)],
              ),
              localizationsDelegates: const [
                AppLocalizations.delegate,
                ...GlobalMaterialLocalizations.delegates,
              ],
              supportedLocales: AppLocalizations.supportedLocales,
              home: MoreGamesScreen(platform: platform, isWeb: false),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.runAsync(() async {
        for (final e in find.byType(Image).evaluate()) {
          await precacheImage((e.widget as Image).image, e);
        }
      });
      await tester.pumpAndSettle();
      await _shot(tester, key, name);
    });
  }
}

class _StubThemeCubit extends Cubit<ThemeState> implements ThemeCubit {
  _StubThemeCubit() : super(const ThemeState(currentTheme: GameTheme.classic));

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      super.noSuchMethod(invocation);
}

class _StubPremiumCubit extends Cubit<PremiumState> implements PremiumCubit {
  _StubPremiumCubit() : super(PremiumState.initial());

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      super.noSuchMethod(invocation);
}
