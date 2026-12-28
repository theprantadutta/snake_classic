import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:snake_classic/core/di/injection.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/presentation/bloc/game/game_cubit.dart';
import 'package:snake_classic/presentation/bloc/theme/theme_cubit.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/analytics/retention_events.dart';
import 'package:snake_classic/services/telemetry/design_feedback.dart';
import 'package:snake_classic/services/telemetry/player_feedback.dart';
import 'package:snake_classic/widgets/arcade_snackbar.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/widgets/lb_screens/auth/lb_auth_widgets.dart';
import 'package:snake_classic/utils/upper_case.dart';

/// "Tell us what's wrong": pick what it is about, add a line if you like,
/// send. Open to everyone at any time, and never tied to the store rating.
Future<void> showPlayerFeedbackSheet(
  BuildContext context, {
  required FeedbackSource source,
  FeedbackCategory? category,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  final theme = context.read<ThemeCubit>().state.currentTheme;
  final game = context.read<GameCubit>();
  final analytics = getIt<AnalyticsFacade>();
  unawaited(analytics.trackPlayerFeedback(stage: 'opened', source: source.code));

  final answer = await showLBSheet<PlayerFeedbackAnswer>(
    context: context,
    title: l10n.pfTitle,
    builder: (_) => PlayerFeedbackSheet(initial: category),
  );
  if (answer == null) return;

  final saved = await getIt<PlayerFeedbackService>().submit(
    category: answer.category,
    source: source,
    message: answer.message,
    controlScheme: game.controlSchemeName,
    theme: theme.name.replaceAll(' ', '_'),
    lastRun: game.inputQuality.counts,
  );
  if (saved) {
    unawaited(
      analytics.trackPlayerFeedback(
        stage: 'sent',
        source: source.code,
        category: answer.category.name,
      ),
    );
  }
  messenger.showSnackBar(
    arcadeSnackBarFor(
      theme,
      message: saved ? l10n.dfThanks : l10n.pfFailed,
      tone: saved ? ArcadeSnackTone.success : ArcadeSnackTone.error,
    ),
  );
}

class PlayerFeedbackAnswer {
  const PlayerFeedbackAnswer(this.category, this.message);
  final FeedbackCategory category;
  final String message;
}

/// The body of the sheet. Pops a [PlayerFeedbackAnswer], or null.
class PlayerFeedbackSheet extends StatefulWidget {
  const PlayerFeedbackSheet({super.key, this.initial});

  final FeedbackCategory? initial;

  @override
  State<PlayerFeedbackSheet> createState() => _PlayerFeedbackSheetState();
}

class _PlayerFeedbackSheetState extends State<PlayerFeedbackSheet> {
  final _message = TextEditingController();
  late FeedbackCategory? _category = widget.initial;

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  /// "Something else" says nothing on its own, so it needs a few words.
  bool get _canSend =>
      _category != null &&
      (_category != FeedbackCategory.other || _message.text.trim().isNotEmpty);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final scale = context.uiScale;

    Widget option(FeedbackCategory c, String label) {
      final on = c == _category;
      return Expanded(
        child: Semantics(
          selected: on,
          child: LBBlock(
            kind: LBBlockKind.outline,
            selected: on,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
            alignment: Alignment.center,
            semanticLabel: label,
            onTap: () => setState(() => _category = c),
            child: Text(
              label.upper,
              textAlign: TextAlign.center,
              style: LBText.button(p, color: on ? p.lime : p.ink, size: 11.5),
            ),
          ),
        ),
      );
    }

    Widget row(List<Widget> children) => IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children,
          ),
        );

    return SingleChildScrollView(
      // Lifts the message field and the buttons above the keyboard.
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          row([
            option(FeedbackCategory.controls, l10n.pfControls),
            option(FeedbackCategory.ads, l10n.pfAds),
          ]),
          row([
            option(FeedbackCategory.performance, l10n.pfPerformance),
            option(FeedbackCategory.other, l10n.pfOther),
          ]),
          const SizedBox(height: 14),
          TextField(
            controller: _message,
            minLines: 2,
            maxLines: 4,
            maxLength: DesignFeedbackService.maxCommentLength,
            textCapitalization: TextCapitalization.sentences,
            style: LBText.body(p, color: p.ink, size: 13),
            cursorColor: p.lime,
            onChanged: (_) => setState(() {}),
            decoration: lbInputDecoration(
              context,
              label: _category == FeedbackCategory.other
                  ? l10n.pfMessage
                  : l10n.pfMessageOptional,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.pfSentWith,
            style: LBText.body(p, color: p.inkMuted, size: 11.5),
          ),
          const SizedBox(height: 14),
          LBPrimaryBlock(
            label: l10n.dfSend,
            height: 52 * scale,
            onTap: !_canSend
                ? null
                : () => Navigator.of(context).pop(
                      PlayerFeedbackAnswer(_category!, _message.text),
                    ),
          ),
          LBBlock(
            kind: LBBlockKind.muted,
            height: 48 * scale,
            alignment: Alignment.center,
            onTap: () => Navigator.of(context).pop(),
            child: Text(
              l10n.dfNotNow.upper,
              style: LBText.button(p, color: p.inkMuted, size: 12),
            ),
          ),
        ],
      ),
    );
  }
}
