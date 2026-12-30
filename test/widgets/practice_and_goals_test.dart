import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/lb_tokens.dart';
import 'package:snake_classic/game/practice/practice_clip.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/models/first_goals.dart';
import 'package:snake_classic/models/food.dart';
import 'package:snake_classic/models/game_state.dart';
import 'package:snake_classic/models/game_statistics.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/models/snake.dart';
import 'package:snake_classic/presentation/bloc/game/game_settings_cubit.dart';
import 'package:snake_classic/presentation/bloc/premium/premium_cubit.dart';
import 'package:snake_classic/presentation/bloc/theme/theme_cubit.dart';
import 'package:snake_classic/screens/practice_screen.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/utils/direction.dart';
import 'package:snake_classic/widgets/lb_screens/game_over/first_goals_panel.dart';

/// The practice screen and the first-goals panel in every language, on
/// small and big screens. With `--dart-define=SHOTS=true` also writes
/// build/practice_*.png and build/goals_*.png.
void main() {
  const shots = bool.fromEnvironment('SHOTS');

  setUpAll(() async {
    if (!shots) return;
    for (final family in [
      'JetBrainsMono', 'NotoSans', 'NotoSansArabic', 'NotoSansDevanagari', //
    ]) {
      final loader = FontLoader(family);
      for (final weight in ['Regular', 'Bold', 'ExtraBold']) {
        final f = File('assets/fonts/$family-$weight.ttf');
        if (f.existsSync()) {
          loader.addFont(
            Future.value(ByteData.sublistView(f.readAsBytesSync())),
          );
        }
      }
      await loader.load();
    }
  });

  final key = GlobalKey();

  Widget app(
    Widget home, {
    Locale locale = const Locale('en'),
    double text = 1,
    GameSettingsState? settings,
  }) => MultiBlocProvider(
    providers: [
      BlocProvider<GameSettingsCubit>(
        create: (_) => _Settings(settings ?? GameSettingsState.initial()),
      ),
      BlocProvider<ThemeCubit>(create: (_) => _Theme()),
      BlocProvider<PremiumCubit>(create: (_) => _Premium()),
    ],
    child: RepaintBoundary(
      key: key,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: locale,
        theme: ThemeData(extensions: [LBPalette.of(GameTheme.classic)]),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(text)),
          child: child!,
        ),
        home: home,
      ),
    ),
  );

  Future<void> shoot(WidgetTester tester, String name) async {
    if (!shots) return;
    await tester.runAsync(() async {
      final box =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await box.toImage(pixelRatio: 2);
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      File('build/$name.png').writeAsBytesSync(png!.buffer.asUint8List());
    });
  }

  final clip = PracticeClip(
    start: GameState.initial().copyWith(
      snake: Snake.fromPositions([
        for (var i = 0; i < 6; i++) Position(16 - i, 8),
      ], Direction.right),
      food: Food(position: const Position(6, 14), type: FoodType.normal),
      status: GameStatus.playing,
      lastMoveTime: DateTime.now(),
    ),
    untilCrashMs: 1500,
  );

  const screens = [
    ('small_phone', Size(320, 568)),
    ('phone', Size(384, 832)),
    ('tablet', Size(800, 1280)),
    ('tablet_side', Size(1280, 800)),
  ];

  for (final (name, size) in screens) {
    testWidgets('practice fits a $name in every language', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      for (final locale in AppLocalizations.supportedLocales) {
        final text = locale.languageCode == 'en' ? 1.0 : 1.6;
        await tester.pumpWidget(app(
          PracticeScreen(key: ValueKey(locale), clip: clip),
          locale: locale,
          text: text,
        ));
        await tester.pump(const Duration(milliseconds: 100));
        expect(tester.takeException(), isNull, reason: '$locale ready');
        if (text == 1) await shoot(tester, 'practice_${name}_start');
        for (var i = 0; i < 60; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
        final l10n = await AppLocalizations.delegate.load(locale);
        expect(find.text(l10n.practiceAgain), findsWidgets, reason: '$locale');
        expect(tester.takeException(), isNull, reason: '$locale crashed');
        if (text == 1) await shoot(tester, 'practice_${name}_end');
      }
      await tester.pumpWidget(const SizedBox());
    });
  }

  for (final layout in ControlLayout.values) {
    testWidgets('practice keeps the player\'s controls: $layout', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(384, 832);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(app(
        PracticeScreen(clip: clip),
        settings: GameSettingsState.initial().copyWith(
          dPadEnabled: true,
          controlLayout: layout,
        ),
      ));
      await tester.pump(const Duration(milliseconds: 1600));
      expect(tester.takeException(), isNull);
      await shoot(tester, 'practice_${layout.name}');
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('the goals panel and streak line fit in every language', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    const states = [
      FirstGoals(GameStatistics(totalFoodConsumed: 3)),
      FirstGoals(GameStatistics(totalFoodConsumed: 9, highScore: 60)),
      FirstGoals(GameStatistics(
        totalFoodConsumed: 90,
        highScore: 160,
        totalPowerUpsCollected: 2,
        totalGamesPlayed: 5,
      )),
    ];
    for (final (name, size) in screens) {
      tester.view.physicalSize = size;
      for (final locale in AppLocalizations.supportedLocales) {
        for (final text in [1.0, 1.6]) {
          await tester.pumpWidget(app(
            Scaffold(
              body: ListView(
                children: [
                  const PlayStreakLine(days: 6),
                  for (final goals in states)
                    FirstGoalsPanel(goals: goals, before: 0),
                ],
              ),
            ),
            locale: locale,
            text: text,
          ));
          await tester.pump(const Duration(milliseconds: 400));
          expect(tester.takeException(), isNull, reason: '$name $locale $text');
          if (name == 'phone' &&
              text == 1 &&
              {'en', 'de', 'ar'}.contains(locale.languageCode)) {
            await shoot(tester, 'goals_${locale.languageCode}');
          }
        }
      }
    }
  });
}

mixin _Quiet {
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _Settings extends Cubit<GameSettingsState>
    with _Quiet
    implements GameSettingsCubit {
  _Settings(super.state);
}

class _Theme extends Cubit<ThemeState> with _Quiet implements ThemeCubit {
  _Theme() : super(ThemeState.initial());
}

class _Premium extends Cubit<PremiumState>
    with _Quiet
    implements PremiumCubit {
  _Premium() : super(PremiumState.initial());
}
