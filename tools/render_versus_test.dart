// The real Versus match screen, without a device:
//   flutter test tools/render_versus_test.dart
// Writes build/versus_*.png: phones and tablets, every theme, long names and
// languages. Outside test/ so the normal suite never runs it.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/design/scenes/scenes.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/models/match_snapshot.dart';
import 'package:snake_classic/models/multiplayer_game.dart';
import 'package:snake_classic/models/position.dart';
import 'package:snake_classic/presentation/bloc/auth/auth_cubit.dart';
import 'package:snake_classic/presentation/bloc/game/game_settings_cubit.dart';
import 'package:snake_classic/presentation/bloc/multiplayer/multiplayer_cubit.dart';
import 'package:snake_classic/presentation/bloc/theme/theme_cubit.dart';
import 'package:snake_classic/screens/multiplayer_game_screen.dart';
import 'package:snake_classic/screens/multiplayer_lobby_screen.dart';
import 'package:snake_classic/services/unified_user_service.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/utils/direction.dart';
import 'package:snake_classic/widgets/lb/lb.dart';

const _me = 'me', _rival = 'rival';

MatchSnapshot _snapshot({
  int mine = 80,
  int theirs = 50,
  int ms = 65000,
  String name = 'JOLLY_PYTHON_5174',
  bool rivalAlive = true,
}) {
  MatchPlayerState player(
    int i,
    String id,
    String n,
    int score,
    Direction d,
    List<Position> body, [
    bool alive = true,
  ]) => MatchPlayerState(
    playerIndex: i,
    userId: id,
    username: n,
    alive: alive,
    connected: true,
    direction: d,
    score: score,
    body: body,
    deathReason: alive ? null : 'self',
  );
  return MatchSnapshot(
    tick: 1,
    tickMs: 300,
    elapsedGameMs: ms,
    food: const Position(13, 21),
    players: [
      player(0, _me, 'Me', mine, Direction.down, [
        for (var y = 17; y >= 14; y--) Position(11, y),
        for (var x = 12; x <= 15; x++) Position(x, 14),
        const Position(15, 15),
        const Position(15, 16),
      ]),
      player(1, _rival, name, theirs, Direction.right, [
        const Position(17, 8),
        const Position(16, 8),
        const Position(15, 8),
        const Position(15, 9),
        const Position(15, 10),
        const Position(14, 10),
        const Position(13, 10),
      ], rivalAlive),
    ],
  );
}

Future<void> _fonts() async {
  final byFamily = <String, List<String>>{
    'JetBrainsMono': ['Regular', 'Medium', 'SemiBold', 'Bold', 'ExtraBold'],
    'NotoSans': ['Regular', 'Bold'],
    'NotoSansArabic': ['Regular', 'Bold'],
    'NotoSansDevanagari': ['Regular', 'Bold'],
  };
  for (final MapEntry(:key, :value) in byFamily.entries) {
    final loader = FontLoader(key);
    for (final w in value) {
      final f = File('assets/fonts/$key-$w.ttf');
      if (f.existsSync()) {
        loader.addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
      }
    }
    await loader.load();
  }
}

void main() {
  setUpAll(() async {
    registerThemeScenes();
    await _fonts();
  });

  Future<void> shot(
    WidgetTester tester,
    String file, {
    Size size = const Size(384, 832),
    GameTheme theme = GameTheme.classic,
    String lang = 'en',
    MatchSnapshot? snapshot,
    double text = 1,
    EdgeInsets insets = const EdgeInsets.only(top: 32, bottom: 20),
    MultiplayerState? state,
    Widget home = const MultiplayerGameScreen(),
  }) async {
    tester.view.physicalSize = size * 2;
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    final key = GlobalKey();
    // The verdict only follows a match the screen has seen.
    final ends = state?.status == MultiplayerStatus.finished;
    final mp = _Mp(
      state != null && !ends
          ? state
          : MultiplayerState(
              status: MultiplayerStatus.playing,
              boardSize: 25,
              snapshot: snapshot ?? _snapshot(),
            ),
    );
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<MultiplayerCubit>(
            create: (_) => mp,
          ),
          BlocProvider<AuthCubit>(create: (_) => _Auth()),
          BlocProvider<ThemeCubit>(create: (_) => _Theme(theme)),
          BlocProvider<GameSettingsCubit>(create: (_) => _Settings()),
        ],
        child: RepaintBoundary(
          key: key,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            locale: Locale(lang),
            localizationsDelegates: const [
              AppLocalizations.delegate,
              ...GlobalMaterialLocalizations.delegates,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            theme: ThemeData(
              fontFamily: LB.font,
              extensions: [LBPalette.of(theme)],
            ),
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context).copyWith(
                padding: insets,
                viewPadding: insets,
                textScaler: TextScaler.linear(text),
              ),
              child: child!,
            ),
            home: home,
          ),
        ),
      ),
    );
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 60));
    }
    if (ends) {
      mp.emit(state!);
      for (var i = 0; i < 40; i++) {
        await tester.pump(const Duration(milliseconds: 60));
      }
    }
    final box = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    await tester.runAsync(() async {
      final image = await box.toImage(pixelRatio: 1.5);
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      File('build/versus_$file.png').writeAsBytesSync(png!.buffer.asUint8List());
    });
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 3));
  }

  final cases = <String, Future<void> Function(WidgetTester)>{
    'phone': (t) => shot(t, 'phone'),
    'phone_start': (t) =>
        shot(t, 'phone_start', snapshot: _snapshot(mine: 0, theirs: 0, ms: 900)),
    'phone_behind': (t) => shot(
      t,
      'phone_behind',
      snapshot: _snapshot(mine: 150, theirs: 1280, rivalAlive: false),
    ),
    'small': (t) => shot(t, 'small', size: const Size(360, 640)),
    'small_big_text': (t) => shot(
      t,
      'small_big_text',
      size: const Size(360, 640),
      text: 1.3,
      lang: 'de',
      snapshot: _snapshot(mine: 50, theirs: 80, name: 'WWWWWWWWWWWWWWWWWWWW'),
    ),
    'arabic': (t) => shot(t, 'arabic', lang: 'ar'),
    'tablet': (t) => shot(t, 'tablet', size: const Size(800, 1340)),
    'landscape': (t) => shot(t, 'landscape', size: const Size(1340, 800)),
    for (final (name, size) in [
      ('phone', const Size(384, 832)),
      ('landscape', const Size(1005, 600)),
    ]) ...{
      'result_$name': (t) =>
          shot(t, 'result_$name', size: size, state: _finished()),
      'lobby_$name': (t) => shot(
        t,
        'lobby_$name',
        size: size,
        state: _lobby(),
        home: const MultiplayerLobbyScreen(),
      ),
    },
    for (final theme in GameTheme.values)
      'theme_${theme.index}': (t) =>
          shot(t, 'theme_${theme.index.toString().padLeft(2, '0')}', theme: theme),
  };
  cases.forEach((name, run) => testWidgets(name, run));
}

MultiplayerState _finished() => MultiplayerState(
  status: MultiplayerStatus.finished,
  boardSize: 25,
  snapshot: _snapshot(mine: 40, theirs: 60, rivalAlive: false),
  matchEnd: const MatchEndResult(
    reason: 'mutual_crash',
    winnerUserId: _rival,
    winnerCoinReward: 0,
    players: [
      MatchEndPlayer(
        playerIndex: 0,
        userId: _me,
        username: 'Me',
        score: 40,
        foodsEaten: 4,
        alive: false,
        deathReason: 'head_on',
      ),
      MatchEndPlayer(
        playerIndex: 1,
        userId: _rival,
        username: 'JOLLY_PYTHON_5174',
        score: 60,
        foodsEaten: 6,
        alive: false,
        deathReason: 'head_on',
      ),
    ],
  ),
);

/// Everyone ready, you host: the tallest set of buttons.
MultiplayerState _lobby() => MultiplayerState(
  status: MultiplayerStatus.inLobby,
  currentGame: MultiplayerGame(
    id: 'g',
    mode: MultiplayerGameMode.classic,
    status: MultiplayerGameStatus.waiting,
    createdAt: DateTime(2026),
    roomCode: 'MEHKAJ',
    players: const [
      MultiplayerPlayer(
        userId: _me,
        displayName: 'Me',
        username: 'JOLLY_PYTHON_5174',
        status: PlayerStatus.ready,
      ),
      MultiplayerPlayer(
        userId: _rival,
        displayName: 'Rival',
        username: 'MIGHTY_EAGLE_6852',
        status: PlayerStatus.ready,
      ),
    ],
  ),
);

class _Mp extends Cubit<MultiplayerState> implements MultiplayerCubit {
  _Mp(super.initial);
  @override
  void emit(MultiplayerState state) => super.emit(state);
  @override
  String? get currentUserId => _me;
  @override
  bool get canSteer => true;
  @override
  bool get lastMatchWasQuickMatch => true;
  @override
  void attachBoard(double Function() drawnTick) {}
  @override
  void detachBoard(double Function() drawnTick) {}
  @override
  void playLocalEatFeedback() {}
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _Auth extends Cubit<AuthState> implements AuthCubit {
  _Auth()
    : super(
        AuthState(
          status: AuthStatus.authenticated,
          user: UnifiedUser(
            uid: _me,
            userType: UserType.google,
            username: 'me',
            displayName: 'Me',
            createdAt: DateTime(2026),
            lastSeen: DateTime(2026),
          ),
        ),
      );
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _Theme extends Cubit<ThemeState> implements ThemeCubit {
  _Theme(GameTheme t) : super(ThemeState(currentTheme: t));
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _Settings extends Cubit<GameSettingsState> implements GameSettingsCubit {
  _Settings()
    : super(GameSettingsState.initial().copyWith(dPadEnabled: true));
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}
