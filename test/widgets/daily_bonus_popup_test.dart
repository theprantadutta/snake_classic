import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/widgets/daily_bonus_popup.dart';
import 'package:snake_classic/widgets/lb/lb.dart';

void main() {
  late int claims;
  late int doubled;
  late Completer<bool> ad;

  Future<void> open(WidgetTester tester, {String locale = 'en'}) async {
    claims = 0;
    doubled = 0;
    ad = Completer<bool>();
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        locale: Locale(locale),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: DailyBonusPopup(
          theme: GameTheme.classic,
          status: const DailyBonusStatus(
            canClaim: true,
            currentStreak: 1,
            todayReward: DailyBonusReward(day: 1, coins: 2),
            weekRewards: [],
          ),
          onClaim: () async => claims++,
          onClose: () {},
          onClaimDoubled: () async => doubled++,
          prepareDouble: () => ad.future,
        ),
      ),
    );
    // Past the opening animation, which scales the whole popup.
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Rect sheet(WidgetTester tester) =>
      tester.getRect(find.byType(LBBlock).first);

  testWidgets('an early tap waits in place, then plays the ad', (tester) async {
    await open(tester);
    final before = sheet(tester);
    await tester.tap(find.text('CLAIM 2× — WATCH AD'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Loading ad…'), findsOneWidget);
    expect(sheet(tester), before);
    expect(doubled, 0);
    ad.complete(true);
    await tester.pump(const Duration(milliseconds: 50));
    expect(doubled, 1);
    expect(claims, 0);
    expect(sheet(tester), before);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('no ad: nothing is claimed and the button comes back',
      (tester) async {
    for (final locale in ['en', 'fr', 'ru']) {
      await open(tester, locale: locale);
      final l10n = lookupAppLocalizations(Locale(locale));
      final before = sheet(tester);
      await tester.tap(find.text(l10n.dbClaim2x));
      await tester.pump();
      ad.complete(false);
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.text(l10n.homeNoAdReady), findsOneWidget);
      expect(sheet(tester), before);
      expect(claims + doubled, 0);
      await tester.pump(const Duration(seconds: 5));
      expect(find.text(l10n.dbClaim2x), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 5));
    }
  });

  testWidgets('claiming the normal way while the ad loads plays no ad',
      (tester) async {
    await open(tester);
    await tester.tap(find.text('CLAIM 2× — WATCH AD'));
    await tester.pump();
    await tester.tap(find.text('CLAIM REWARD'));
    await tester.pump();
    expect(claims, 1);
    await tester.pumpWidget(const SizedBox());
    ad.complete(true);
    await tester.pump(const Duration(seconds: 5));
    expect(doubled, 0);
  });
}
