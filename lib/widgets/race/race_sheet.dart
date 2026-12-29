import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/utils/upper_case.dart';
import 'package:snake_classic/game/race/race_run.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/widgets/lb/lb.dart';

/// Pick the course and the rival, then race. Resolves to true when the player
/// pressed START. [RaceStore.warmUp] must have run.
Future<bool> showRaceSheet(
  BuildContext context, {
  required int boardWidth,
  required int boardHeight,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final go = await showLBSheet<bool>(
    context: context,
    title: l10n.raceTitle.upper,
    subtitle: l10n.raceLine,
    builder: (_) => RaceSheet(boardWidth: boardWidth, boardHeight: boardHeight),
  );
  return go ?? false;
}

/// The body of [showRaceSheet]. Nothing in it appears or disappears with the
/// choices, so the sheet never changes size under a finger.
class RaceSheet extends StatefulWidget {
  const RaceSheet({
    super.key,
    required this.boardWidth,
    required this.boardHeight,
  });

  final int boardWidth;
  final int boardHeight;

  @override
  State<RaceSheet> createState() => _RaceSheetState();
}

class _RaceSheetState extends State<RaceSheet> {
  late int _course = RaceStore.course;
  late bool _versusLast = RaceStore.versusLast;

  /// "New food order" was tapped once and asks for a second tap.
  bool _confirmClear = false;

  /// Final scores, read once: decoding a long run on every rebuild is waste.
  late List<int?> _best;
  late List<int?> _last;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    final w = widget.boardWidth;
    final h = widget.boardHeight;
    _best = [
      for (var c = 0; c < RaceStore.courses; c++)
        RaceStore.best(w, h, course: c)?.finalScore,
    ];
    _last = [
      for (var c = 0; c < RaceStore.courses; c++)
        RaceStore.last(w, h, course: c)?.finalScore,
    ];
  }

  Future<void> _clear() async {
    if (_best[_course] == null) return;
    if (!_confirmClear) {
      setState(() => _confirmClear = true);
      return;
    }
    await RaceStore.clear(widget.boardWidth, widget.boardHeight, _course);
    if (!mounted) return;
    setState(() {
      _confirmClear = false;
      _load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    String score(int? s) =>
        s == null ? l10n.raceNoRun : context.formatInt(s);
    final raced = _best[_course] != null;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 14),
          LBSectionLabel(
            l10n.raceCourse.upper,
            trailing: '${widget.boardWidth}×${widget.boardHeight}',
          ),
          Row(
            children: [
              for (var c = 0; c < RaceStore.courses; c++)
                Expanded(
                  child: LBChoiceBlock(
                    title: '${c + 1}',
                    line: score(_best[c]),
                    centered: true,
                    selected: _course == c,
                    onTap: () {
                      setState(() {
                        _course = c;
                        _confirmClear = false;
                      });
                      unawaited(RaceStore.setCourse(c));
                    },
                  ),
                ),
            ],
          ),
          const SizedBox(height: 14),
          LBSectionLabel(l10n.raceRival.upper),
          Row(
            children: [
              for (final last in const [false, true])
                Expanded(
                  child: LBChoiceBlock(
                    title: last ? l10n.raceRivalLast : l10n.raceRivalBest,
                    line: score((last ? _last : _best)[_course]),
                    selected: _versusLast == last,
                    onTap: () {
                      setState(() => _versusLast = last);
                      unawaited(RaceStore.setVersusLast(last));
                    },
                  ),
                ),
            ],
          ),
          Semantics(
            button: true,
            enabled: raced,
            child: InkWell(
              onTap: raced ? _clear : null,
              child: Container(
                constraints: const BoxConstraints(minHeight: 48),
                alignment: Alignment.center,
                child: Text(
                  _confirmClear ? l10n.raceNewFoodConfirm : l10n.raceNewFood,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: LBText.body(
                    p,
                    size: 12,
                    color: !raced
                        ? p.inkDim
                        : _confirmClear
                            ? LB.bonk
                            : p.inkMuted,
                  ),
                ),
              ),
            ),
          ),
          LBBlock(
            kind: LBBlockKind.fill,
            height: context.lbCell * 3.5,
            alignment: Alignment.center,
            onTap: () => Navigator.of(context).pop(true),
            child: Text(
              l10n.raceStart.upper,
              style: LBText.button(p, color: p.onLime, size: 16)
                  .copyWith(letterSpacing: 2),
            ),
          ),
        ],
      ),
    );
  }
}
