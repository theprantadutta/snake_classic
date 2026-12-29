import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/services/share_service.dart';
import 'package:snake_classic/services/update_check.dart';
import 'package:snake_classic/widgets/app_update_dialog.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/widgets/lb_screens/settings/settings_rows.dart';

/// "Share Snake Classic": Settings → Help and About.
class ShareAppRow extends StatelessWidget {
  const ShareAppRow({super.key, required this.source});

  final ShareSource source;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SettingsValueRow(
      title: l10n.shareAppTitle,
      subtitle: l10n.shareAppSub,
      leading: const LBPixelIcon(LBIcon.share, cell: 3.4),
      onTap: () => ShareService.share(
        context,
        text: l10n.shareAppText,
        source: source,
      ),
    );
  }
}

/// "Check for updates": Settings → Help and About. The answer replaces the
/// version line in place; an available update opens the usual dialog.
/// Hidden where there is no store to ask (web, desktop).
class CheckForUpdatesRow extends StatefulWidget {
  const CheckForUpdatesRow({super.key, this.version, this.check});

  /// Overrides for tests.
  final String? version;
  final Future<UpdateCheckResult> Function()? check;

  @override
  State<CheckForUpdatesRow> createState() => _CheckForUpdatesRowState();
}

class _CheckForUpdatesRowState extends State<CheckForUpdatesRow> {
  String? _version;
  bool _checking = false;
  UpdateCheckResult? _result;

  @override
  void initState() {
    super.initState();
    _version = widget.version;
    if (_version == null) {
      PackageInfo.fromPlatform().then((info) {
        if (mounted) setState(() => _version = info.version);
      }).catchError((_) {});
    }
  }

  Future<void> _check() async {
    if (_checking) return;
    setState(() => _checking = true);
    final result = await (widget.check ?? UpdateCheck.run)();
    if (!mounted) return;
    setState(() {
      _checking = false;
      _result = result;
    });
    if (result == UpdateCheckResult.available) {
      await showManualUpdateDialog(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final onPhone = !kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.android ||
            defaultTargetPlatform == TargetPlatform.iOS);
    if (!onPhone) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    final String subtitle;
    if (_checking) {
      subtitle = l10n.updCheckChecking;
    } else {
      subtitle = switch (_result) {
        UpdateCheckResult.upToDate => l10n.updCheckUpToDate,
        UpdateCheckResult.failed => l10n.updCheckFailed,
        UpdateCheckResult.available => l10n.updateAvailableTitle,
        // The blank keeps the row's height while the version is read.
        null => _version == null ? ' ' : l10n.updCheckVersion(_version!),
      };
    }
    return SettingsValueRow(
      title: l10n.updCheckTitle,
      subtitle: subtitle,
      leading: const LBPixelIcon(LBIcon.restart, cell: 3.4),
      onTap: _check,
    );
  }
}
