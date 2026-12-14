// Visual check of the daily bonus popup and the run-confirm dialog without a
// device:
//   flutter test tools/render_dialogs_test.dart
// Writes build/dialog_{bonus,exit}.png (a 390x844 dp phone at 2x). Outside
// test/ so the normal suite never runs it.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/widgets/daily_bonus_popup.dart';
import 'package:snake_classic/widgets/dialogs/exit_game_dialog.dart';
import 'package:snake_classic/widgets/lb/lb.dart';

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
  File('build/dialog_$name.png').writeAsBytesSync(bytes!.buffer.asUint8List());
}

Widget _app(GlobalKey key, Widget home) => RepaintBoundary(
  key: key,
  child: MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      fontFamily: 'JetBrainsMono',
      extensions: [LBPalette.of(GameTheme.classic)],
    ),
    localizationsDelegates: const [
      AppLocalizations.delegate,
      ...GlobalMaterialLocalizations.delegates,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: home,
  ),
);

void main() {
  setUp(() => LBBlock.idleGlowPulse = false);

  testWidgets('render daily bonus', (tester) async {
    await tester.runAsync(_loadFonts);
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final key = GlobalKey();
    const week = [
      DailyBonusReward(day: 1, coins: 10, claimed: true),
      DailyBonusReward(day: 2, coins: 15, claimed: true),
      DailyBonusReward(day: 3, coins: 20, bonusItem: 'Speed Boost'),
      DailyBonusReward(day: 4, coins: 25),
      DailyBonusReward(day: 5, coins: 30, bonusItem: '2x XP Boost'),
      DailyBonusReward(day: 6, coins: 40),
      DailyBonusReward(day: 7, coins: 50, bonusItem: 'Premium Theme'),
    ];
    await tester.pumpWidget(
      _app(
        key,
        LBGridBackground(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: DailyBonusPopup(
                theme: GameTheme.classic,
                status: const DailyBonusStatus(
                  canClaim: true,
                  currentStreak: 2,
                  todayReward: DailyBonusReward(
                    day: 3,
                    coins: 20,
                    bonusItem: 'Speed Boost',
                  ),
                  weekRewards: week,
                ),
                onClaim: () async {},
                onClose: () {},
                onClaimDoubled: () async {},
                doubleAvailable: ValueNotifier(true),
              ),
            ),
          ),
        ),
      ),
    );
    for (var i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    await _shot(tester, key, 'bonus');
  });

  testWidgets('render exit dialog', (tester) async {
    await tester.runAsync(_loadFonts);
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final key = GlobalKey();
    await tester.pumpWidget(
      _app(
        key,
        LBGridBackground(
          child: Builder(
            builder: (context) => Center(
              child: TextButton(
                onPressed: () => showExitGameDialog(context, GameTheme.classic),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    await _shot(tester, key, 'exit');
  });
}
