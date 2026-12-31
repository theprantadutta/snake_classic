import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/core/di/injection.dart';
import 'package:snake_classic/game/daily/daily_board.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/presentation/bloc/auth/auth_cubit.dart';
import 'package:snake_classic/presentation/bloc/game/game_cubit.dart';
import 'package:snake_classic/router/routes.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/analytics/retention_events.dart';
import 'package:snake_classic/services/daily_board_service.dart';
import 'package:snake_classic/services/haptic_service.dart';
import 'package:snake_classic/utils/legal_acceptance.dart';
import 'package:snake_classic/utils/upper_case.dart';
import 'package:snake_classic/widgets/dialogs/continue_run_dialog.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/widgets/lb_screens/daily/lb_daily_parts.dart';
import 'package:snake_classic/widgets/lb_screens/profile/lb_profile_parts.dart'
    show LBCenteredScroll;
import 'package:snake_classic/widgets/lb_screens/ranks/lb_list_bits.dart';
import 'package:snake_classic/widgets/lb_screens/ranks/ranks_widgets.dart';

/// Opens the shared daily board. [source] is for analytics: `home`, `daily`,
/// `setup` or `game_over`.
Future<void> openDailyBoard(BuildContext context, {required String source}) {
  if (getIt.isRegistered<AnalyticsFacade>()) {
    unawaited(
      getIt<AnalyticsFacade>().trackDailyBoard(stage: 'opened', source: source),
    );
  }
  return context.push(AppRoutes.dailyBoard);
}

/// The shared daily board: today's ranking and yesterday's, and PLAY.
class DailyBoardScreen extends StatefulWidget {
  const DailyBoardScreen({super.key, this.service, this.now});

  /// For tests and preview pictures.
  final DailyBoardService? service;
  final DateTime Function()? now;

  @override
  State<DailyBoardScreen> createState() => _DailyBoardScreenState();
}

class _DailyBoardScreenState extends State<DailyBoardScreen>
    with SingleTickerProviderStateMixin {
  late final DailyBoardService _service = widget.service ?? DailyBoardService();
  late final TabController _tabs = TabController(length: 2, vsync: this);

  /// [today, yesterday] in UTC.
  late List<String> _days;
  final Map<String, DailyBoardRanking?> _rankings = {};
  final Set<String> _loading = {};
  Timer? _clock;

  DateTime get _now => (widget.now ?? DateTime.now)();

  @override
  void initState() {
    super.initState();
    _openDays();
    _clock = Timer.periodic(const Duration(minutes: 1), (_) {
      if (!mounted) return;
      // Midnight UTC with the screen open: the next board.
      setState(() {
        if (DailyBoard.dayOf(_now) != _days.first) _openDays();
      });
    });
  }

  @override
  void dispose() {
    _clock?.cancel();
    _tabs.dispose();
    super.dispose();
  }

  void _openDays() {
    _days = [DailyBoard.dayOf(_now), DailyBoard.yesterday(_now)];
    for (final day in _days) {
      _rankings[day] ??= DailyBoardService.lastSeen(day);
      unawaited(_load(day));
    }
  }

  Future<void> _load(String day) async {
    if (!_loading.add(day)) return;
    final ranking = await _service.load(day);
    if (!mounted) return;
    setState(() {
      _loading.remove(day);
      // A failed refresh keeps what was there.
      _rankings[day] = ranking ?? _rankings[day];
    });
  }

  Future<void> _retry(String day) {
    final loading = _load(day);
    setState(() {});
    return loading;
  }

  Future<void> _play() async {
    unawaited(LegalAcceptance.recordAccepted());
    unawaited(HapticService().mediumImpact());
    if (!await offerSavedRun(context, startingNew: true)) return;
    if (!mounted) return;
    context.read<GameCubit>()
      ..resetGame()
      ..stageDailyBoard();
    await context.push(AppRoutes.game);
    // Quit mid-run lands back here.
    if (mounted) _openDays();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final auth = context.watch<AuthCubit>().state;
    final uid = auth.isSignedIn ? auth.userId : null;
    final cell = context.lbCell;
    final g = context.lbGutter;
    final size = MediaQuery.sizeOf(context);
    final landscape = size.width > size.height * 1.25;
    final resets = l10n.lbResetsIn(
      lbResetCountdown(l10n, lbUntilUtcMidnight(now: _now)),
    );

    return LBScaffold(
      title: l10n.dailyBoardTitle,
      // No room for it on a tiny phone with very large text.
      subtitle: size.height / MediaQuery.textScalerOf(context).scale(1) < 480
          ? null
          : l10n.dailyBoardHow,
      banner: false,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(g, cell * .9, g, 0),
            child: LBTabBlocks(
              controller: _tabs,
              labels: [l10n.dailyBoardToday, l10n.rpYesterday],
            ),
          ),
          AnimatedBuilder(
            animation: _tabs,
            builder: (context, _) {
              final players = _rankings[_days[_tabs.index]]?.players;
              // Always one line, so the ranking doesn't move when it loads.
              return Padding(
                padding: EdgeInsets.fromLTRB(g + 4, 6, g + 4, 8),
                child: Text(
                  [
                    if (players != null && players > 0)
                      l10n.dailyBoardPlayers(players),
                    if (_tabs.index == 0) resets,
                  ].join(' · '),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: LBText.body(
                    context.lb,
                    color: context.lb.inkMuted,
                    size: 11,
                  ),
                ),
              );
            },
          ),
          Expanded(
            child: TabBarView(
              controller: _tabs,
              children: [for (final day in _days) _board(l10n, day, uid)],
            ),
          ),
        ],
      ),
      bottom: Padding(
        padding: EdgeInsets.fromLTRB(g, 4, g, 10),
        child: AnimatedBuilder(
          animation: _tabs,
          builder: (context, _) {
            final you = _youRow(l10n, _days[_tabs.index], auth);
            final play = _PlayBlock(onTap: _play);
            return landscape
                ? Row(
                    children: [
                      Expanded(child: you),
                      const SizedBox(width: 8),
                      Expanded(child: play),
                    ],
                  )
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [you, play],
                  );
          },
        ),
      ),
    );
  }

  Widget _board(AppLocalizations l10n, String day, String? uid) {
    final ranking = _rankings[day];
    final loading = ranking == null && _loading.contains(day);
    return LBSkeletonSwitch(
      loading: loading,
      skeleton: LBSkeletonList(
        label: l10n.dailyBoardTitle,
        leadHeight: context.lbCell * 9.5,
      ),
      child: loading ? const SizedBox.shrink() : _content(l10n, day, uid),
    );
  }

  Widget _content(AppLocalizations l10n, String day, String? uid) {
    final ranking = _rankings[day];
    if (ranking == null) {
      return LBRefresh(
        onRefresh: () => _retry(day),
        child: LBCenteredScroll(
          child: LBLoadFailedBlock(onRetry: () => _retry(day)),
        ),
      );
    }
    if (ranking.entries.isEmpty) {
      return LBEmptyState(icon: LBIcon.grid, title: l10n.dailyBoardEmpty);
    }
    final entries = [
      for (final e in ranking.entries)
        RanksEntry(
          rank: e.rank,
          name: e.name ?? l10n.lbAnonymous,
          score: e.score,
          isYou: uid != null && e.userId == uid,
        ),
    ];
    final g = context.lbGutter;
    return LBRefresh(
      onRefresh: () => _load(day),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(g, 4, g, context.lbCell * .5),
        children: [
          RanksPodium(top: entries.take(3).toList()),
          for (final e in entries.skip(3)) RanksRow(entry: e),
        ],
      ),
    );
  }

  /// The player's own place. Two lines in every state, so PLAY never moves.
  Widget _youRow(AppLocalizations l10n, String day, AuthState auth) {
    final ranking = _rankings[day];
    final local = DailyBoardBest.instance.scoreOn(day);
    final sent = ranking?.myScore ?? 0;
    final waiting = local > sent;
    final rank = waiting ? null : ranking?.myRank;
    final score = waiting ? local : sent;
    final name = auth.isSignedIn ? auth.publicLabel : l10n.lbAnonymous;
    return RanksYouRow(
      quiet: true,
      title: rank == null
          ? l10n.lbRanksYouUnranked(name)
          : l10n.lbRanksYouRow(context.formatInt(rank), name),
      rank: rank,
      rankTitle: (r) => l10n.lbRanksYouRow(context.formatInt(r), name),
      score: score > 0 ? score : null,
      line: waiting
          ? l10n.dailyBoardWaiting
          : rank != null
          ? l10n.dailyBoardPlace(
              context.formatInt(rank),
              context.formatInt(ranking!.players),
            )
          : ranking == null
          ? ''
          : l10n.dailyBoardNotPlayed,
    );
  }
}

class _PlayBlock extends StatelessWidget {
  const _PlayBlock({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    return LBBlock(
      kind: LBBlockKind.fill,
      height: context.lbCell * 4,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      semanticLabel: '${l10n.lbPlay}, ${l10n.dailyBoardTitle}',
      onTap: onTap,
      child: Row(
        children: [
          LBPixelIcon(LBIcon.play, cell: 4.2, color: p.onLime),
          const SizedBox(width: 14),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: LBCellText(
                l10n.lbPlay,
                cell: 7 * context.uiScale,
                color: p.onLime,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            '${DailyBoard.size}×${DailyBoard.size}',
            textDirection: TextDirection.ltr,
            style: LBText.button(p, color: p.onLime, size: 13),
          ),
        ],
      ),
    );
  }
}

/// The way in from Daily and Run Setup. Its second line is the player's best
/// today once there is one, the rules until then.
class DailyBoardEntryRow extends StatelessWidget {
  const DailyBoardEntryRow({super.key, required this.source});

  final String source;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final best = DailyBoardBest.instance.scoreOn(DailyBoard.today);
    return LBRow(
      height: context.lbCell * 4,
      leading: LBPixelIcon(LBIcon.grid, cell: 4, color: p.lime),
      title: l10n.dailyBoardTitle.upper,
      titleColor: p.head,
      subtitle: best > 0
          ? l10n.dailyBoardBest(context.formatInt(best))
          : l10n.dailyBoardHow,
      trailing: Text(
        lbOpenArrow(context),
        style: LBText.button(p, color: p.lime, size: 14),
      ),
      onTap: () => openDailyBoard(context, source: source),
    );
  }
}

/// On game over after a run on the board: the player's place, once the
/// server knows the run. Same height before and after.
class DailyBoardPlaceRow extends StatefulWidget {
  const DailyBoardPlaceRow({
    super.key,
    required this.day,
    required this.onOpen,
    this.service,
  });

  final String day;
  final VoidCallback onOpen;
  final DailyBoardService? service;

  @override
  State<DailyBoardPlaceRow> createState() => _DailyBoardPlaceRowState();
}

class _DailyBoardPlaceRowState extends State<DailyBoardPlaceRow> {
  DailyBoardRanking? _ranking;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final ranking = await (widget.service ?? DailyBoardService()).load(
      widget.day,
      tries: 4,
    );
    if (mounted) setState(() => _ranking = ranking);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final ranking = _ranking;
    final rank = ranking?.myRank;
    final known = rank != null &&
        (ranking!.myScore ?? 0) >=
            DailyBoardBest.instance.scoreOn(widget.day);
    return LBRow(
      kind: LBBlockKind.gold,
      height: context.lbCell * 3.5,
      leading: const LBPixelIcon(LBIcon.trophy, cell: 4, color: LB.gold),
      title: l10n.dailyBoardTitle.upper,
      titleColor: LB.gold,
      subtitle: known
          ? l10n.dailyBoardPlace(
              context.formatInt(rank),
              context.formatInt(ranking.players),
            )
          : l10n.dailyBoardSee,
      trailing: Text(
        lbOpenArrow(context),
        style: LBText.button(p, color: LB.gold, size: 14),
      ),
      onTap: widget.onOpen,
    );
  }
}
