import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/services/app_release_policy.dart';
import 'package:snake_classic/services/app_release_service.dart';
import 'package:snake_classic/services/in_app_update_service.dart';
import 'package:snake_classic/utils/logger.dart';
import 'package:snake_classic/widgets/lb/lb.dart';

/// Tell the player there is a newer build (iOS), or that this build is
/// below the dashboard's minimum supported version (iOS and Android).
///
/// Two shapes from one widget, because the two cases differ only in whether
/// there is a way out:
///
///   [UpdatePrompt.optional]  title, body, Later + Update. Dismissible by
///                            barrier or back; declining snoozes 24h.
///   [UpdatePrompt.required]  no Later, no barrier dismiss, and a PopScope
///                            that refuses the system back gesture. The
///                            build has been declared unfit to keep using,
///                            so the dialog is the whole app until it is
///                            resolved.
///
/// The required case does NOT force-quit or block the game loop; it just
/// cannot be dismissed. If the store link fails to open, the player is told
/// and the dialog stays — which is a dead end by design, but an honest one,
/// and it is reachable only when an operator has deliberately raised the
/// floor above the running build.
Future<void> showAppUpdateDialog(
  BuildContext context,
  UpdatePrompt prompt,
) async {
  if (prompt == UpdatePrompt.none) return;

  final service = AppReleaseService();
  final storeUrl = service.storeUrl;
  // Nothing to send them to — saying "update" with no way to do it is worse
  // than saying nothing.
  if (storeUrl == null) return;

  final blocking = prompt == UpdatePrompt.required;
  final l10n = AppLocalizations.of(context)!;
  final play = !kIsWeb && Platform.isAndroid;

  await showDialog<void>(
    context: context,
    barrierDismissible: !blocking,
    barrierColor: Colors.black.withValues(alpha: .65),
    builder: (dialogContext) {
      final p = dialogContext.lb;
      return PopScope(
        canPop: !blocking,
        child: Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: LB.margin * 1.5, vertical: 24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: LBBlock(
              kind: LBBlockKind.sheet,
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 18),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      LBPixelIcon(
                        blocking ? LBIcon.lock : LBIcon.gift,
                        cell: 3.4,
                        color: blocking ? LB.gold : p.lime,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          blocking ? l10n.updateRequiredTitle : l10n.updateAvailableTitle,
                          style: LBText.button(p, color: p.head, size: 14),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    blocking
                        ? (play ? l10n.updateRequiredBodyPlay : l10n.updateRequiredBody)
                        : l10n.updateAvailableBody(service.latestVersion ?? ''),
                    style: LBText.body(p, color: p.ink.withValues(alpha: .8), size: 12),
                  ),
                  const SizedBox(height: 18),
                  LBBlock(
                    kind: LBBlockKind.fill,
                    height: 50,
                    alignment: Alignment.center,
                    onTap: () async {
                      final messenger = ScaffoldMessenger.maybeOf(dialogContext);
                      // Android: Play's own blocking update first (download,
                      // install and restart without leaving the app); the
                      // listing only when Play can't run it.
                      if (blocking &&
                          play &&
                          await InAppUpdateService().runRequiredUpdate()) {
                        return;
                      }
                      final opened = await _openStore(storeUrl);
                      if (!opened) {
                        messenger?.showSnackBar(
                          SnackBar(
                            content: Text(
                              play ? l10n.updateOpenPlayFailed : l10n.updateOpenStoreFailed,
                            ),
                          ),
                        );
                        return;
                      }
                      // Close only the dismissible one. The blocking dialog
                      // stays up behind the App Store so that returning
                      // without having updated does not silently drop the
                      // player into a build we have already said is unfit.
                      if (!blocking && dialogContext.mounted) {
                        Navigator.of(dialogContext).pop();
                      }
                    },
                    child: Text(
                      l10n.updateActionUpdate,
                      style: LBText.button(p, color: p.onLime, size: 13),
                    ),
                  ),
                  if (!blocking)
                    LBBlock(
                      kind: LBBlockKind.muted,
                      height: 46,
                      alignment: Alignment.center,
                      onTap: () {
                        // Record the refusal before closing so the snooze is
                        // written even if the frame after this is the last
                        // one.
                        service.recordDeclined();
                        Navigator.of(dialogContext).pop();
                      },
                      child: Text(
                        l10n.updateActionLater,
                        style: LBText.button(p, color: p.inkMuted, size: 12),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}

/// "Check for updates" found a newer build. Android: the usual offer, or the
/// Play listing when Play can't update in place. iOS: the optional dialog.
Future<void> showManualUpdateDialog(BuildContext context) async {
  if (defaultTargetPlatform != TargetPlatform.android) {
    // Never hide a forced update behind the optional dialog.
    final required = AppReleaseService().updateRequired;
    return showAppUpdateDialog(
      context,
      required ? UpdatePrompt.required : UpdatePrompt.optional,
    );
  }
  if (InAppUpdateService().canUpdateInApp) {
    return showPlayUpdateOfferDialog(context);
  }
  await _openPlayListing(context);
}

/// The Play listing, or a line saying it would not open.
Future<void> _openPlayListing(BuildContext context) async {
  final messenger = ScaffoldMessenger.maybeOf(context);
  final failed = AppLocalizations.of(context)!.updateOpenPlayFailed;
  final opened = await _openStore(AppReleaseService.playStoreUrl);
  InAppUpdateService().markStoreOpened(opened: opened);
  if (!opened) messenger?.showSnackBar(SnackBar(content: Text(failed)));
}

/// Android: our "Update now / Later" offer for a Play update (UpdateFlow
/// .offer). "Update now" hands over to Play's blocking flow, which shows the
/// download, keeps the game untouchable and restarts the app itself, so the
/// player never has to remember a Restart button.
///
/// Only an answer closes it: "Later" and BACK snooze for a day, a tap beside
/// it does nothing (it pops up over Home just as a finger is heading for
/// PLAY, and that tap used to hide the offer for 24 hours unread).
///
/// When Play comes back without having updated, [_showUpdateFailedDialog]
/// says so, with a retry and the Play listing. Returns when all is closed.
Future<void> showPlayUpdateOfferDialog(BuildContext context) async {
  final service = InAppUpdateService();
  final l10n = AppLocalizations.of(context)!;
  service.markOfferShown();
  final accepted = await _showUpdateChoice<bool>(
    context,
    icon: LBIcon.gift,
    title: l10n.updateAvailableTitle,
    body: l10n.updatePlayOfferBody,
    actions: [(l10n.updateActionUpdateNow, true)],
    later: (l10n.updateActionLater, false),
  );
  if (accepted == null) return service.offerInterrupted();
  if (!accepted) return service.snoozeOffer();

  var attempt = await service.acceptOffer();
  while (attempt == UpdateAttempt.notFinished) {
    if (!context.mounted) return;
    final choice = await _showUpdateFailedDialog(context);
    if (!context.mounted) return;
    switch (choice) {
      case _FailedChoice.retry:
        attempt = await service.acceptOffer(retry: true);
      case _FailedChoice.store:
        return _openPlayListing(context);
      case _FailedChoice.later:
        return service.snoozeOffer();
      case null:
        // Closed by a screen change: the next launch offers it again.
        return;
    }
  }
}

enum _FailedChoice { retry, store, later }

Future<_FailedChoice?> _showUpdateFailedDialog(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  InAppUpdateService().markFailureShown();
  return _showUpdateChoice<_FailedChoice>(
    context,
    icon: LBIcon.restart,
    title: l10n.updateFailedTitle,
    body: l10n.updateFailedBody,
    actions: [
      (l10n.sroTryAgain, _FailedChoice.retry),
      (l10n.updateOpenPlay, _FailedChoice.store),
    ],
    later: (l10n.updateActionLater, _FailedChoice.later),
  );
}

/// The sheet both Android dialogs share: the first action is the filled
/// button. BACK answers [later]; null means something else closed it.
Future<T?> _showUpdateChoice<T>(
  BuildContext context, {
  required LBIcon icon,
  required String title,
  required String body,
  required List<(String, T)> actions,
  required (String, T) later,
}) {
  return showDialog<T>(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withValues(alpha: .65),
    builder: (dialogContext) {
      final p = dialogContext.lb;
      void answer(T value) => Navigator.of(dialogContext).pop(value);
      return PopScope<T>(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) answer(later.$2);
        },
        child: Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: LB.margin * 1.5, vertical: 24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: LBBlock(
              kind: LBBlockKind.sheet,
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 18),
              // Scrolls when large text meets a short (landscape) screen.
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        LBPixelIcon(icon, cell: 3.4, color: p.lime),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            title,
                            style: LBText.button(p, color: p.head, size: 14),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      body,
                      style: LBText.body(p, color: p.ink.withValues(alpha: .8), size: 12),
                    ),
                    const SizedBox(height: 18),
                    for (final (i, (label, value)) in actions.indexed) ...[
                      if (i > 0) const SizedBox(height: 8),
                      LBBlock(
                        kind: i == 0 ? LBBlockKind.fill : LBBlockKind.outline,
                        height: 50,
                        alignment: Alignment.center,
                        onTap: () => answer(value),
                        child: Text(
                          label,
                          style: LBText.button(p, color: i == 0 ? p.onLime : p.head, size: 13),
                        ),
                      ),
                    ],
                    LBBlock(
                      kind: LBBlockKind.muted,
                      height: 46,
                      alignment: Alignment.center,
                      onTap: () => answer(later.$2),
                      child: Text(
                        later.$1,
                        style: LBText.button(p, color: p.inkMuted, size: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}

Future<bool> _openStore(String url) async {
  try {
    final uri = Uri.tryParse(url);
    if (uri == null) return false;
    return await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (e, stackTrace) {
    AppLogger.error('Could not open the store listing', e, stackTrace);
    return false;
  }
}
