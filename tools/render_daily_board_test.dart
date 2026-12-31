// Pictures of the shared daily board without a device:
//   flutter test tools/render_daily_board_test.dart
// Writes build/daily_board_*.png. Outside test/ so the normal suite never
// runs it.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/design/scenes/scenes.dart';
import 'package:snake_classic/game/daily/daily_board.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/presentation/bloc/auth/auth_cubit.dart';
import 'package:snake_classic/screens/daily_board_screen.dart';
import 'package:snake_classic/services/daily_board_service.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/widgets/lb/lb.dart';

import '../test/screens/daily_board_screen_test.dart' show FakeAuth, answer;

void main() {
  testWidgets('render daily board', (tester) async {
    // ignore: invalid_use_of_visible_for_testing_member
    SharedPreferences.setMockInitialValues({});
    registerThemeScenes();
    LBBlock.idleGlowPulse = false;
    await tester.runAsync(() async {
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
    });
    final key = GlobalKey();
    addTearDown(tester.view.reset);
    Future<void> shot(
      String name,
      Size size, {
      String lang = 'en',
      GameTheme theme = GameTheme.classic,
      int players = 14,
      int? rank = 6,
      bool offline = false,
      Widget? body,
    }) async {
      DailyBoardService.forget();
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      await tester.pumpWidget(
        RepaintBoundary(
          key: key,
          child: BlocProvider<AuthCubit>.value(
            value: FakeAuth(),
            child: MaterialApp(
              key: UniqueKey(),
              debugShowCheckedModeBanner: false,
              locale: Locale(lang),
              theme: ThemeData(
                fontFamily: 'JetBrainsMono',
                extensions: [LBPalette.of(theme)],
              ),
              localizationsDelegates: const [
                AppLocalizations.delegate,
                ...GlobalMaterialLocalizations.delegates,
              ],
              supportedLocales: AppLocalizations.supportedLocales,
              home: body ??
                  DailyBoardScreen(
                    service: DailyBoardService(
                      push: () async {},
                      fetch: (_) async => offline
                          ? null
                          : answer(players: players, rank: rank),
                    ),
                  ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      final box =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final bytes = await tester.runAsync(() async {
        final image = await box.toImage();
        return image.toByteData(format: ui.ImageByteFormat.png);
      });
      Directory('build').createSync(recursive: true);
      File('build/daily_board_$name.png')
          .writeAsBytesSync(bytes!.buffer.asUint8List());
    }

    await shot('phone', const Size(384, 832));
    await shot('small_de', const Size(320, 568), lang: 'de', rank: null);
    await shot('ar', const Size(384, 832), lang: 'ar', theme: GameTheme.neon);
    await shot('empty', const Size(384, 832), players: 0, rank: null);
    await shot('offline', const Size(384, 832), offline: true);
    await shot('tablet', const Size(800, 1280));
    await shot('landscape', const Size(1280, 800));
    await DailyBoardBest.instance.offer(DailyBoard.today, 340);
    await shot(
      'rows',
      const Size(384, 300),
      body: Builder(
        builder: (context) => ColoredBox(
          color: context.lb.board,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Material(
                type: MaterialType.transparency,
                child: DailyBoardEntryRow(source: 'daily'),
              ),
              Material(
                type: MaterialType.transparency,
                child: DailyBoardPlaceRow(
                  day: DailyBoard.today,
                  onOpen: () {},
                  service: DailyBoardService(
                    push: () async {},
                    fetch: (_) async => answer(score: 340),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pumpWidget(const SizedBox());
  });
}
