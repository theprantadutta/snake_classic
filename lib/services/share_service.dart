import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:share_plus/share_plus.dart';
import 'package:snake_classic/core/di/injection.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/analytics/retention_events.dart';
import 'package:snake_classic/utils/logger.dart';

/// Where a share came from, as the `share` event's `source`.
enum ShareSource { settings, about, gameOver, versusRoom }

/// The phone's own share sheet: the game itself, a score, or a Versus room
/// code (Dec 2026). Never tied to a reward: both stores forbid paying
/// players for shares or installs.
class ShareService {
  ShareService._();

  /// The landing page has both store buttons, so one link works for a
  /// friend on either phone.
  static const link = 'https://snakeclassic.pranta.dev/';

  /// Replaces the real share sheet in tests.
  @visibleForTesting
  static Future<String> Function(String text, Rect? origin)? debugShare;

  static bool _open = false;

  /// Opens the share sheet with [text] and the game's link. Never throws.
  static Future<void> share(
    BuildContext context, {
    required String text,
    required ShareSource source,
  }) async {
    // A second tap while the sheet is still coming up would open two.
    if (_open) return;
    _open = true;
    final message = '$text\n$link';
    final origin = _origin(context);
    String result;
    try {
      result = await (debugShare ?? _system)(message, origin);
    } catch (e, stackTrace) {
      AppLogger.error('Sharing failed', e, stackTrace);
      result = 'error';
    } finally {
      _open = false;
    }
    if (getIt.isRegistered<AnalyticsFacade>()) {
      unawaited(
        getIt<AnalyticsFacade>().trackShare(source: source.name, result: result),
      );
    }
  }

  static Future<String> _system(String text, Rect? origin) async {
    final result = await SharePlus.instance.share(
      ShareParams(text: text, sharePositionOrigin: origin),
    );
    return result.status.name;
  }

  /// iPad shows the sheet as a popover and needs to know what it points at.
  /// The rectangle must lie inside the screen.
  static Rect? _origin(BuildContext context) {
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return null;
    final screen = Offset.zero & MediaQuery.sizeOf(context);
    final rect = (box.localToGlobal(Offset.zero) & box.size).intersect(screen);
    if (rect.width > 0 && rect.height > 0) return rect;
    return Rect.fromCenter(center: screen.center, width: 1, height: 1);
  }
}
