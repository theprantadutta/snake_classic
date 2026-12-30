import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:snake_classic/core/di/injection.dart';
import 'package:snake_classic/game/session/saved_run.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/presentation/bloc/game/game_cubit.dart';
import 'package:snake_classic/router/routes.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/analytics/retention_events.dart';
import 'package:snake_classic/services/haptic_service.dart';
import 'package:snake_classic/widgets/lb/lb.dart';

enum _Choice { resume, other }

/// Offers the run that was on the board when Android closed the app.
///
/// [startingNew]: the player is about to start a game, so the second choice
/// is NEW GAME, which drops the waiting run. Otherwise it is LATER, which
/// keeps it. Closing the dialog always keeps it.
///
/// Returns true when the caller may carry on: nothing was waiting, or the
/// player chose the second button.
Future<bool> offerSavedRun(
  BuildContext context, {
  bool startingNew = false,
}) async {
  final saved = SavedRunStore.instance.current;
  if (saved == null) return true;
  final cubit = context.read<GameCubit>();
  final l10n = AppLocalizations.of(context)!;
  void track(String stage) {
    if (!getIt.isRegistered<AnalyticsFacade>()) return;
    unawaited(getIt<AnalyticsFacade>().trackSavedRun(
      stage: stage,
      runNumber: saved.run.runNumber,
      score: saved.state.score,
      awayMinutes: DateTime.now().difference(saved.pausedAt).inMinutes,
    ));
  }

  track('offered');
  final choice = await showLBDialog<_Choice>(
    context: context,
    title: l10n.continueRunTitle,
    body: switch (saved.state.maze) {
      final maze? =>
        '${l10n.mazeName('${maze.number}')} · ${saved.state.mazeEaten}/${maze.target}',
      null when saved.state.isStep =>
        '${l10n.stepTitle} · ${l10n.lbScoreLabel} ${saved.state.score}',
      null => l10n.continueRunBody(
          '${saved.state.score}', '${saved.state.level}'),
    },
    primaryLabel: l10n.lbGoContinue,
    onPrimary: () => Navigator.of(context, rootNavigator: true).pop(_Choice.resume),
    secondaryLabel: startingNew ? l10n.continueRunNew : l10n.updateActionLater,
    onSecondary: () => Navigator.of(context, rootNavigator: true).pop(_Choice.other),
  );
  if (!context.mounted) return false;
  switch (choice) {
    case _Choice.resume:
      if (!cubit.continueSavedRun()) return false;
      track('continued');
      unawaited(HapticService().mediumImpact());
      unawaited(context.push(AppRoutes.game));
      return false;
    case _Choice.other:
      track(startingNew ? 'dropped' : 'later');
      if (startingNew) cubit.dropSavedRun();
      return true;
    case null:
      track('later');
      return false;
  }
}
