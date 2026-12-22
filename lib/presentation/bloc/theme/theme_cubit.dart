import 'dart:async';

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/data/database/app_database.dart';
import 'package:snake_classic/launch/launch_look.dart';
import 'package:snake_classic/presentation/bloc/premium/premium_state.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/api_service.dart';
import 'package:snake_classic/services/storage_service.dart';
import 'package:snake_classic/utils/constants.dart';
import 'package:snake_classic/utils/logger.dart';
import 'package:snake_classic/widgets/theme_transition_system.dart';

import 'theme_state.dart';

export 'theme_state.dart';

/// Cubit for managing app theme state.
///
/// Persists through StorageService → Drift GameSettings (themeIndex +
/// trailSystemEnabled), which the SyncEngine round-trips to the backend.
/// Previously this went through the SharedPreferences-based
/// PreferencesService, which meant the synced Drift columns were never
/// written (they pushed stale defaults) and the trail toggle never crossed
/// devices.
class ThemeCubit extends Cubit<ThemeState> {
  final StorageService _storageService;
  final AnalyticsFacade _analytics;

  // Keeps state in lock-step with DB writes that don't originate here —
  // most importantly the first-sign-in snapshot pull, where SyncEngine
  // applies the backend's settings row via applySettingsSnapshot. Emit-only
  // (never writes back), so it can't loop with the snapshot apply.
  StreamSubscription<GameSetting?>? _settingsSubscription;

  ThemeCubit(this._storageService, this._analytics)
      // The theme this device last wore, so the first frames after the launch
      // cover don't flash Classic while Drift loads.
      : super(ThemeState.initial().copyWith(currentTheme: LaunchLook.theme));

  @override
  void onChange(Change<ThemeState> change) {
    super.onChange(change);
    if (change.nextState.status == ThemeStatus.ready) {
      unawaited(LaunchLook.rememberTheme(change.nextState.currentTheme));
    }
  }

  /// Initialize the theme cubit by loading saved preferences
  Future<void> initialize() async {
    if (state.status == ThemeStatus.ready) return;

    emit(state.copyWith(status: ThemeStatus.loading));

    try {
      var savedTheme = await _storageService.getSelectedTheme();
      final trailEnabled = await _storageService.isTrailSystemEnabled();

      // A limited theme whose window closed while the app was shut never
      // reaches the screen: the theme worn before it comes back right away
      // (offline included). PremiumCubit re-checks ownership of that
      // theme once it has loaded (ensureEquippedThemeAllowed).
      final leaveUnavailable = !PremiumContent.isThemeAvailable(savedTheme);
      if (leaveUnavailable) {
        savedTheme = await _themeBeforeLimited(null);
      }

      emit(
        state.copyWith(
          status: ThemeStatus.ready,
          currentTheme: savedTheme,
          trailSystemEnabled: trailEnabled,
        ),
      );
      if (leaveUnavailable) {
        await _storageService.saveSelectedTheme(savedTheme);
      }

      _settingsSubscription = _storageService.watchSettings().listen((row) {
        if (row == null) return;
        final theme = GameTheme.values[
            row.themeIndex.clamp(0, GameTheme.values.length - 1)];
        // A synced choice of a limited theme outside its window (another
        // device, a restore) is not worn; fall back instead.
        if (!PremiumContent.isThemeAvailable(theme)) {
          if (PremiumContent.isThemeAvailable(state.currentTheme)) {
            // Keep what this device wears, and put it back in the row.
            unawaited(_storageService.saveSelectedTheme(state.currentTheme));
          } else {
            unawaited(_leaveUnavailableTheme(null));
          }
          return;
        }
        if (theme != state.currentTheme ||
            row.trailSystemEnabled != state.trailSystemEnabled) {
          emit(state.copyWith(
            currentTheme: theme,
            trailSystemEnabled: row.trailSystemEnabled,
          ));
        }
      });
    } catch (e) {
      // On error, use defaults and mark as ready
      emit(state.copyWith(status: ThemeStatus.ready));
    }
  }

  /// Set the current theme.
  ///
  /// [pushToBackend] is false for a theme worn on a temporary unlock (daily
  /// bonus, ad trial): the backend keeps the last theme the account owns.
  Future<void> setTheme(GameTheme theme, {bool pushToBackend = true}) async {
    if (state.currentTheme == theme) return;
    // A limited theme can't be put on outside its window.
    if (!PremiumContent.isThemeAvailable(theme)) return;

    // Putting a limited theme on: remember what it replaces, so the end of
    // its window gives that theme back (device-local, never synced).
    final previous = state.currentTheme;
    if (PremiumContent.limitedThemes.contains(theme) &&
        !PremiumContent.limitedThemes.contains(previous)) {
      await _rememberThemeBeforeLimited(previous);
    }

    emit(state.copyWith(currentTheme: theme));
    await _storageService.saveSelectedTheme(theme);
    _analytics.trackThemeSelected(theme.name);

    // Push the choice to the backend so it survives reinstall/device-switch.
    // Premium themes are the typical case worth syncing, but we sync all
    // applied themes (including free ones) for simplicity — the value is
    // tiny and the API call is fire-and-forget.
    if (pushToBackend) {
      unawaited(ApiService().setEquippedCosmetics(themeId: theme.name));
    }
  }

  /// Apply a theme from the backend ONLY if the local choice is still the
  /// default (classic). Called by PremiumCubit during sync to restore
  /// the equipped theme after reinstall/device-switch without overriding
  /// a deliberate local pick. No backend push — the value came FROM there.
  Future<void> applyEquippedThemeFromBackend(String themeName) async {
    if (state.currentTheme != GameTheme.classic) return;
    final target = GameTheme.values.where((t) => t.name == themeName).firstOrNull;
    if (target == null || target == GameTheme.classic) return;
    if (!PremiumContent.isThemeAvailable(target)) return;
    emit(state.copyWith(currentTheme: target));
    await _storageService.saveSelectedTheme(target);
  }

  /// Drop back to Classic if the currently-applied premium theme is no
  /// longer in the user's owned set (refund / chargeback / sub lapse).
  /// Pro subscribers get all premium themes implicitly, so this only
  /// fires for free-tier users with a previously-purchased theme that
  /// got revoked.
  ///
  /// A limited theme (Sleighther) whose window has closed gives back the
  /// theme worn before it instead, if the player can still use that one,
  /// else Classic. No network call: runs at startup, on every resume and
  /// after a backend sync, so it works offline.
  Future<void> applyFallbackIfThemeRevoked(PremiumState premiumState) async {
    final current = state.currentTheme;
    if (!PremiumContent.isThemeAvailable(current)) {
      await _leaveUnavailableTheme(premiumState);
      return;
    }
    if (!PremiumContent.isPremiumTheme(current)) return;
    if (premiumState.isThemeUnlocked(current)) return;
    emit(state.copyWith(currentTheme: GameTheme.classic));
    await _storageService.saveSelectedTheme(GameTheme.classic);
  }

  /// SharedPreferences key: the enum identifier of the theme worn before a
  /// limited theme was put on. Device-only, like temporary unlocks.
  @visibleForTesting
  static const String themeBeforeLimitedKey = 'theme_before_limited_v1';

  Future<void> _rememberThemeBeforeLimited(GameTheme previous) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(themeBeforeLimitedKey, EnumName(previous).name);
    } catch (e) {
      AppLogger.warning('Could not remember the theme before $previous: $e');
    }
  }

  /// The theme to wear when a limited theme ends: the one worn before it,
  /// when it still exists and (given [premium]) is still usable; else
  /// Classic. With no [premium] (cold start, before PremiumCubit loaded)
  /// ownership is checked later by PremiumCubit.ensureEquippedThemeAllowed.
  Future<GameTheme> _themeBeforeLimited(PremiumState? premium) async {
    GameTheme? previous;
    try {
      final prefs = await SharedPreferences.getInstance();
      final id = prefs.getString(themeBeforeLimitedKey);
      previous = GameTheme.values
          .where((t) => EnumName(t).name == id)
          .firstOrNull;
    } catch (_) {}
    if (previous == null ||
        PremiumContent.limitedThemes.contains(previous) ||
        !PremiumContent.isThemeAvailable(previous) ||
        (premium != null && !premium.isThemeUnlocked(previous))) {
      return GameTheme.classic;
    }
    return previous;
  }

  bool _leaving = false;

  Future<void> _leaveUnavailableTheme(PremiumState? premium) async {
    if (_leaving) return;
    _leaving = true;
    try {
      final current = state.currentTheme;
      final target = await _themeBeforeLimited(premium);
      AppLogger.info('Theme $current is no longer available, back to $target');
      emit(state.copyWith(currentTheme: target));
      await _storageService.saveSelectedTheme(target);
    } finally {
      _leaving = false;
    }
  }

  /// Cycle to the next theme (only free themes; premium themes require explicit selection)
  void cycleTheme() {
    final themes = GameTheme.values
        .where((t) =>
            !PremiumContent.isPremiumTheme(t) &&
            PremiumContent.isThemeAvailable(t))
        .toList();
    if (themes.isEmpty) return;
    final currentIndex = themes.indexOf(state.currentTheme);
    final nextIndex = currentIndex == -1 ? 0 : (currentIndex + 1) % themes.length;
    setTheme(themes[nextIndex]);
  }

  /// Get the preferred transition type for a theme
  TransitionType getPreferredTransition(GameTheme theme) {
    return ThemeTransitionPresets.getPreferredTransition(theme);
  }

  /// Set trail system enabled/disabled
  Future<void> setTrailSystemEnabled(bool enabled) async {
    if (state.trailSystemEnabled == enabled) return;

    emit(state.copyWith(trailSystemEnabled: enabled));
    await _storageService.setTrailSystemEnabled(enabled);
  }

  /// Toggle trail system
  Future<void> toggleTrailSystem() async {
    await setTrailSystemEnabled(!state.trailSystemEnabled);
  }

  @override
  Future<void> close() {
    _settingsSubscription?.cancel();
    return super.close();
  }
}
