import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/services/purchase_service.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/widgets/lb_screens/store/store_parts.dart';

import 'control_test_harness.dart';

/// The store's chrome: on a landscape tablet the balance, coin goal and the
/// offline notice move into a rail in the side margin so the tab pages get
/// the height; portrait tablets and phones keep the stacked header. The
/// offline notice tells the player why prices are in USD.
void main() {
  const labels = ['Pro', 'Coins', 'Themes', 'Skins', 'Trails', 'Power-Ups'];
  const balanceKey = Key('balance');
  const goalKey = Key('goal');

  Widget layout({StorePriceNotice notice = StorePriceNotice.offlineUsd}) {
    return DefaultTabController(
      length: labels.length,
      child: Builder(
        builder: (context) => SizedBox.expand(
          child: StoreLayout(
            balance: (stacked) => StoreBalanceRow(
              key: balanceKey,
              balance: 1234,
              stacked: stacked,
            ),
            goal: (inRail) => Text(
              '38¢ to Glow Trail',
              key: goalKey,
              maxLines: inRail ? 3 : 1,
            ),
            notice: notice == StorePriceNotice.none
                ? null
                : (inRail) =>
                      StorePriceNoticeBlock(notice: notice, stacked: inRail),
            tabs: StoreTabStrip(
              controller: DefaultTabController.of(context),
              labels: labels,
            ),
            pages: TabBarView(
              children: [
                for (final l in labels)
                  ListView(
                    children: [
                      for (var i = 0; i < 30; i++) Text('$l row $i'),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  group('storePriceNoticeFor', () {
    test('offline with local prices: purchases need a connection', () {
      expect(
        storePriceNoticeFor(linkDown: true, storePrices: true, loading: false),
        StorePriceNotice.offline,
      );
    });
    test('offline without local prices: USD fallback', () {
      expect(
        storePriceNoticeFor(linkDown: true, storePrices: false, loading: true),
        StorePriceNotice.offlineUsd,
      );
    });
    test('online, no prices, not loading: USD fallback', () {
      expect(
        storePriceNoticeFor(linkDown: false, storePrices: false, loading: false),
        StorePriceNotice.usd,
      );
    });
    test('online and loading or loaded: nothing', () {
      expect(
        storePriceNoticeFor(linkDown: false, storePrices: false, loading: true),
        StorePriceNotice.none,
      );
      expect(
        storePriceNoticeFor(linkDown: false, storePrices: true, loading: false),
        StorePriceNotice.none,
      );
    });
  });

  test('fallback prices are marked approximate', () {
    expect(PurchaseService.fallbackPriceLabel(4.99), '≈ \$4.99');
  });

  testWidgets('offline notice says prices are in USD', (tester) async {
    await tester.pumpWidget(
      harness(
        const SizedBox(
          width: 340,
          child: StorePriceNoticeBlock(notice: StorePriceNotice.offlineUsd),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('OFFLINE'), findsOneWidget);
    expect(find.textContaining('US dollars'), findsOneWidget);
    expect(find.textContaining('internet connection'), findsOneWidget);
  });

  testWidgets('no notice renders nothing', (tester) async {
    await tester.pumpWidget(
      harness(const StorePriceNoticeBlock(notice: StorePriceNotice.none)),
    );
    expect(find.byType(LBBlock), findsNothing);
  });

  testWidgets('every locale has the notice strings and fits at 1.6x text',
      (tester) async {
    for (final locale in const [
      'en', 'ar', 'es', 'fr', 'hi', 'it', 'pl', 'pt', 'ru', //
      'de', 'tr', 'nl', 'id', 'ro', 'hu', 'uk', 'vi', 'cs', 'uz', 'fa', //
    ]) {
      await useScreen(tester, const Size(360, 640));
      await tester.pumpWidget(
        harness(
          const SizedBox(
            width: 320,
            child: StorePriceNoticeBlock(notice: StorePriceNotice.offlineUsd),
          ),
          locale: Locale(locale),
          textScale: 1.6,
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: locale);
    }
  });

  testWidgets('tablet landscape (Tab A9+): side rail, no overflow',
      (tester) async {
    const size = Size(1006, 600);
    await useScreen(tester, size);
    await tester.pumpWidget(harness(layout(), size: size));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    final ctx = tester.element(find.byType(StoreLayout));
    final rail = StoreLayout.railWidthOf(ctx);
    expect(rail, isNotNull);

    // The rail sits left of the content column, the tabs at the top.
    final balance = tester.getRect(find.byKey(balanceKey));
    final tabs = tester.getRect(find.text('PRO'));
    expect(balance.right, lessThan(tabs.left));
    expect(tabs.top, lessThan(40));
    expect(find.text('OFFLINE'), findsOneWidget);
    expect(find.byKey(goalKey), findsOneWidget);

    // The pages start right under the tabs: well over half the height.
    final firstRow = tester.getRect(find.text('Pro row 0'));
    expect(firstRow.top, lessThan(size.height * .2));
  });

  testWidgets('tablet portrait: stacked header', (tester) async {
    const size = Size(600, 1006);
    await useScreen(tester, size);
    await tester.pumpWidget(harness(layout(), size: size));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(
      StoreLayout.railWidthOf(tester.element(find.byType(StoreLayout))),
      isNull,
    );
    final balance = tester.getRect(find.byKey(balanceKey));
    final tabs = tester.getRect(find.text('PRO'));
    expect(balance.bottom, lessThanOrEqualTo(tabs.top));
  });

  testWidgets('phone, even wide and short: stacked header, no rail',
      (tester) async {
    for (final size in const [Size(360, 640), Size(800, 360)]) {
      await useScreen(tester, size);
      await tester.pumpWidget(
        harness(layout(notice: StorePriceNotice.none), size: size),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final ctx = tester.element(find.byType(StoreLayout));
      expect(StoreLayout.railWidthOf(ctx), isNull, reason: '$size');
      expect(ctx.uiScale, 1.0);
      final balance = tester.getRect(find.byKey(balanceKey));
      final tabs = tester.getRect(find.text('PRO'));
      expect(balance.bottom, lessThanOrEqualTo(tabs.top), reason: '$size');
    }
  });
}
