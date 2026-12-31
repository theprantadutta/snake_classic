import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/game/daily/daily_board.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/presentation/bloc/auth/auth_cubit.dart';
import 'package:snake_classic/screens/daily_board_screen.dart';
import 'package:snake_classic/services/daily_board_service.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/widgets/lb_screens/ranks/lb_list_bits.dart';

class FakeAuth implements AuthCubit {
  @override
  AuthState get state => AuthState.initial();
  @override
  Stream<AuthState> get stream => const Stream.empty();
  @override
  dynamic noSuchMethod(Invocation i) => Future<void>.value();
}

const _names = [
  'ada', 'QuickCobra88', 'mamba_max', 'noodle', 'a_very_long_player_name_here',
  'viper', 'player7', 'player8', 'player9', 'player10',
];

Map<String, dynamic> answer({int players = 14, int? rank = 6, int score = 410}) => {
  'entries': [
    for (var i = 0; i < players && i < _names.length; i++)
      {
        'rank': i + 1,
        'user_id': 'u$i',
        'username': _names[i],
        'score': 1240 - i * 137,
      },
  ],
  'current_user_rank': rank,
  'current_user_score': rank == null ? null : score,
  'total_players': players,
};

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await DailyBoardBest.instance.clear();
    DailyBoardService.forget();
  });

  Future<void> open(
    WidgetTester tester, {
    required Future<Map<String, dynamic>?> Function(String day) fetch,
    String lang = 'en',
    Size size = const Size(384, 832),
    double textScale = 1,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      BlocProvider<AuthCubit>.value(
        value: FakeAuth(),
        child: MaterialApp(
          key: UniqueKey(),
          locale: Locale(lang),
          theme: ThemeData(extensions: [LBPalette.of(GameTheme.classic)]),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: TextScaler.linear(textScale),
            ),
            child: child!,
          ),
          home: DailyBoardScreen(
            service: DailyBoardService(push: () async {}, fetch: fetch),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  double playTop(WidgetTester tester) =>
      tester.getTopLeft(find.text('20×20')).dy;

  testWidgets('nothing moves when the ranking arrives', (tester) async {
    await open(
      tester,
      fetch: (_) => Future.delayed(
        const Duration(seconds: 2),
        () => answer(),
      ),
    );
    expect(find.byType(LBSkeletonList), findsOneWidget);
    final before = playTop(tester);
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('ada'), findsOneWidget);
    expect(find.text('#6 of 14'), findsOneWidget);
    expect(playTop(tester), before);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('yesterday has its own ranking', (tester) async {
    final today = DailyBoard.today;
    await open(
      tester,
      fetch: (day) async =>
          day == today ? answer(players: 0, rank: null) : answer(),
    );
    await tester.pump(const Duration(seconds: 1));
    expect(find.textContaining('NOBODY HAS PLAYED'), findsOneWidget);
    await tester.tap(find.text('YESTERDAY'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('ada'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('offline: my own best stays, and TRY AGAIN loads', (tester) async {
    await DailyBoardBest.instance.offer(DailyBoard.today, 340);
    var online = false;
    await open(
      tester,
      fetch: (_) async => online ? answer(score: 340) : null,
    );
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(LBLoadFailedBlock), findsOneWidget);
    expect(find.text("Your best run hasn't been sent yet"), findsOneWidget);
    online = true;
    tester
        .widget<LBLoadFailedBlock>(find.byType(LBLoadFailedBlock))
        .onRetry();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('ada'), findsOneWidget);
    expect(find.text('#6 of 14'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('fits every language, small and large', (tester) async {
    for (final locale in AppLocalizations.supportedLocales) {
      for (final (size, scale) in const [
        (Size(320, 568), 1.6),
        (Size(1280, 800), 1.0),
      ]) {
        await open(
          tester,
          fetch: (_) async => answer(),
          lang: locale.languageCode,
          size: size,
          textScale: scale,
        );
        await tester.pump(const Duration(seconds: 1));
        expect(tester.takeException(), isNull, reason: '$locale $size');
      }
    }
    await tester.pumpWidget(const SizedBox());
  });
}
