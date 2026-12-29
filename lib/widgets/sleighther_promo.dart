import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/core/di/injection.dart';
import 'package:snake_classic/design/scenes/theme_scene.dart';
import 'package:snake_classic/l10n/app_localizations.dart';
import 'package:snake_classic/presentation/bloc/game/game_cubit.dart';
import 'package:snake_classic/presentation/bloc/premium/premium_state.dart';
import 'package:snake_classic/presentation/bloc/theme/theme_cubit.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/widgets/lb/lb.dart';
import 'package:snake_classic/widgets/lb_screens/auth/lb_auth_widgets.dart';
import 'package:snake_classic/utils/upper_case.dart';

/// Device-local flag: the Sleighther invitation has been shown. Once per
/// install, never synced (it's a nudge, not an entitlement).
const String sleightherPromoSeenKey = 'event_promo_sleighther_seen_v1';

/// Whether the one-time Sleighther invitation is due at [now], ignoring the
/// seen flag and the live-run check: the window is open, at least one day
/// has passed since it opened (launch day belongs to the 18:00 local
/// notification; owner: "on dec 16 or later"), and the player isn't
/// already wearing it.
bool sleightherPromoDue({required GameTheme current, required DateTime now}) {
  if (current == GameTheme.sleighther) return false;
  final w = PremiumContent.sleightherWindow;
  if (!w.isOpen(now)) return false;
  final from = DateTime(w.start.year, w.start.month, w.start.day + 1);
  return !now.isBefore(from);
}

/// Show the one-time "try Sleighther" sheet if it's due. Returns whether it
/// was shown, so the Home prompt queue can count it as the visit's
/// interruption.
///
/// The Miami Nights Home pop-up was removed in 8.3 because it was hurting
/// players. The owner asked for this one on 2026-12-06, so it is kept
/// gentle: one ask, one NOT NOW that closes it (no second ask), never on a
/// player's first visit (the queue returns after the walkthrough), never
/// over a run or another prompt.
Future<bool> maybeShowSleightherPromo(BuildContext context) async {
  final themeCubit = context.read<ThemeCubit>();
  if (!sleightherPromoDue(
    current: themeCubit.state.currentTheme,
    now: DateTime.now(),
  )) {
    return false;
  }
  if (_runIsLive(context)) return false;

  final SharedPreferences prefs;
  try {
    prefs = await SharedPreferences.getInstance();
  } catch (_) {
    return false;
  }
  if (prefs.getBool(sleightherPromoSeenKey) ?? false) return false;
  // Marked before showing: a crash or kill mid-sheet must not re-show it.
  await prefs.setBool(sleightherPromoSeenKey, true);
  if (!context.mounted) return false;

  final analytics = getIt.isRegistered<AnalyticsFacade>()
      ? getIt<AnalyticsFacade>()
      : null;
  final l10n = AppLocalizations.of(context)!;
  final untilDate = AppFormats.monthDay(
    PremiumContent.sleightherWindow.lastDay,
    Localizations.localeOf(context),
  );
  analytics?.trackThemePromo(action: 'sleighther_shown');
  final accepted = await showLBSheet<bool>(
    context: context,
    title: l10n.promoMiamiTitle,
    builder: (_) => _SleightherPromoBody(untilDate: untilDate),
  );
  if (accepted == true) {
    analytics?.trackThemePromo(action: 'sleighther_accepted');
    await themeCubit.setTheme(GameTheme.sleighther);
  } else {
    analytics?.trackThemePromo(action: 'sleighther_dismissed');
  }
  return true;
}

bool _runIsLive(BuildContext context) {
  try {
    final status = context.read<GameCubit>().state.status;
    return status == GamePlayStatus.playing ||
        status == GamePlayStatus.paused ||
        status == GamePlayStatus.crashed;
  } catch (_) {
    return false;
  }
}

class _SleightherPromoBody extends StatelessWidget {
  const _SleightherPromoBody({required this.untilDate});

  final String untilDate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = context.lb;
    final scale = context.uiScale;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // A live preview of the theme's own scene, not a screenshot.
        ClipRRect(
          borderRadius: BorderRadius.circular(LB.blockRadius),
          child: SizedBox(
            height: 170 * scale,
            child: CustomPaint(
              painter: _PreviewPainter(
                pixelRatio: MediaQuery.devicePixelRatioOf(context),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          l10n.promoSleightherBody(untilDate),
          style: LBText.body(p, color: p.ink.withValues(alpha: .85), size: 13),
        ),
        const SizedBox(height: 16),
        LBPrimaryBlock(
          label: l10n.promoMiamiTry,
          height: 52 * scale,
          onTap: () => Navigator.of(context).pop(true),
        ),
        LBBlock(
          kind: LBBlockKind.muted,
          height: 48 * scale,
          alignment: Alignment.center,
          onTap: () => Navigator.of(context).pop(false),
          child: Text(
            l10n.dfNotNow.upper,
            style: LBText.button(p, color: p.inkMuted),
          ),
        ),
      ],
    );
  }
}

/// The Sleighther scene with a short candy-cane snake and a bauble.
class _PreviewPainter extends CustomPainter {
  const _PreviewPainter({required this.pixelRatio});

  final double pixelRatio;

  @override
  void paint(Canvas canvas, Size size) {
    ThemeScenes.paint(canvas, size, GameTheme.sleighther,
        menu: false, pixelRatio: pixelRatio);
    final cell = size.height / 9;
    final y = size.height * .5 - cell * .5;
    final x0 = size.width * .5 - cell * 4;
    const red = Color(0xFFD7263D);
    const white = Color(0xFFF4F1EA);
    final paint = Paint();
    for (var i = 0; i < 6; i++) {
      paint.color = i.isEven ? red : white;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x0 + i * cell * 1.08, y, cell, cell),
          Radius.circular(cell * (i == 5 ? .25 : .15)),
        ),
        paint,
      );
    }
    // The theme's own food (a present), drawn by its scene.
    ThemeScenes.of(GameTheme.sleighther)?.paintFood(
        canvas,
        Rect.fromLTWH(x0 + 7.2 * cell * 1.08, y - cell * .1, cell * 1.2, cell * 1.2),
        0,
        0);
  }

  @override
  bool shouldRepaint(_PreviewPainter old) => old.pixelRatio != pixelRatio;
}
