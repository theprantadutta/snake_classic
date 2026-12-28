import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snake_classic/core/di/injection.dart';
import 'package:snake_classic/services/analytics/analytics_facade.dart';
import 'package:snake_classic/services/analytics/retention_events.dart';
import 'package:snake_classic/services/update_check.dart';
import 'package:snake_classic/services/update_policy.dart';
import 'package:snake_classic/utils/logger.dart';

/// How an attempt to update ended, when the app is still here to say so.
enum UpdateAttempt {
  /// Play took over; it normally restarts the app before this is seen.
  handedOver,

  /// The new version did not go in: the player backed out, Play reported an
  /// error, or Play could not start. The caller says so and offers a retry.
  notFinished,
}

/// In-app updates from the Play Store (Android only).
///
/// Checks once at launch, and again on a return to Home after
/// [recheckAfter] (BACK on Home keeps the process alive for days). It runs after the home screen is up rather than in
/// the start-up bootstrap, and picks the flow with [UpdatePolicy]:
///
/// * **offer** (routine release, since 8.1): [checkForUpdate] returns
///   [UpdateFlow.offer] and Home shows our "Update now / Later" dialog
///   (`showPlayUpdateOfferDialog`). "Update now" calls [acceptOffer], which
///   runs Play's blocking flow: download with progress, the game can't be
///   touched, and Play installs and restarts the app itself. The flexible
///   flow it replaced needed the player to tap Restart after the download,
///   and most never did (owner, 2026-11-23).
/// * **immediate** (urgent release, priority >= 4): the blocking flow
///   straight away.
/// * **flexible**: fallback when Play won't run the blocking flow.
///
/// A download that already finished (an older build's flexible flow, or the
/// fallback) is installed at the next launch on Home, before a game starts.
/// Deliberately NOT when the app goes to the background: a rewarded ad or a
/// paused mid-run game also backgrounds the app, and the install kills the
/// process.
///
/// **Nothing fails silently** (owner, 2026-12-28: an update "just stopped").
/// "Update now" leaves a note with the running build number. The next launch
/// compares: a higher build logs `installed`; the same build logs
/// `not_installed` and offers again without waiting out a snooze. An update
/// Play still calls "in progress" is offered again too, as Play asks.
/// Problems also go to Sentry with the tag `play_update`: AppLogger is
/// silent in release builds.
///
/// Analytics: `play_update` (`stage`, optional `result`), see
/// [RetentionEvents.trackAppUpdate].
///
/// Device-only state (the snooze stamp) lives in SharedPreferences: it is
/// about this handset's last refusal, nothing another device should see.
class InAppUpdateService {
  static final InAppUpdateService _instance = InAppUpdateService._internal();
  factory InAppUpdateService() => _instance;
  InAppUpdateService._internal();

  static const _kDeclinedAtMs = 'in_app_update_declined_ms';

  /// Build number that was running when the player accepted an update.
  static const _kAttemptBuild = 'in_app_update_attempt_build';

  /// How that attempt ended, as far as the app saw. `interrupted` until
  /// Play answers, so a killed process reads as exactly that.
  static const _kAttemptResult = 'in_app_update_attempt_result';

  /// Build number seen at the last launch, to notice an update.
  static const _kLastBuild = 'in_app_update_last_build';

  /// A return to Home asks Play again when the last check is this old.
  static const Duration recheckAfter = Duration(hours: 6);

  /// Play's answer is trusted this long before "Update now" asks afresh.
  static const Duration _infoFresh = Duration(minutes: 10);

  /// The plugin never answers a successful "install the download" call, so
  /// waiting without a limit held Home's popups (and the Settings row)
  /// for the rest of the session when the install did not happen.
  static const Duration _completeTimeout = Duration(seconds: 15);

  AppUpdateInfo? _updateInfo;
  DateTime? _infoAt;
  DateTime? _checkedAt;
  StreamSubscription<InstallStatus>? _installSub;

  /// True once a flexible update has finished downloading and only needs a
  /// restart to apply. The home screen strip and the pause menu button
  /// listen to this (fallback path only, plus the moment before the
  /// automatic install at launch).
  final ValueNotifier<bool> updateReadyToInstall = ValueNotifier(false);

  AnalyticsFacade? get _analytics =>
      getIt.isRegistered<AnalyticsFacade>() ? getIt<AnalyticsFacade>() : null;

  void _log(String stage, {String? result}) =>
      unawaited(_analytics?.trackAppUpdate(stage: stage, result: result));

  /// Sentry gets what analytics can't show: the message and the stack.
  void _report(String what, [Object? error, StackTrace? stackTrace]) {
    AppLogger.error('Play update: $what', error, stackTrace);
    try {
      void tag(Scope scope) => scope.setTag('play_update', what);
      unawaited(
        error == null
            ? Sentry.captureMessage(
                'Play update: $what',
                level: SentryLevel.warning,
                withScope: tag,
              )
            : Sentry.captureException(
                error,
                stackTrace: stackTrace,
                withScope: tag,
              ),
      );
    } catch (_) {
      // Reporting must never break the update.
    }
  }

  /// A short value for analytics: `play_-6` for a Play install error code,
  /// else `timeout`, else the plugin's own code, else `error`.
  @visibleForTesting
  static String describe(Object error) {
    if (error is TimeoutException) return 'timeout';
    final code = RegExp(r'\((-\d{1,3})\)|Install Error:? ?(-\d{1,3})')
        .firstMatch('$error');
    if (code != null) return 'play_${code[1] ?? code[2]}';
    if (error is PlatformException) return error.code.toLowerCase();
    return 'error';
  }

  Future<AppUpdateInfo> _askPlay(Duration timeout) async {
    final info = await InAppUpdate.checkForUpdate().timeout(timeout);
    _updateInfo = info;
    _infoAt = DateTime.now();
    return info;
  }

  static bool _hasUpdate(AppUpdateInfo info) =>
      info.updateAvailability == UpdateAvailability.updateAvailable ||
      info.updateAvailability ==
          UpdateAvailability.developerTriggeredUpdateInProgress;

  static Future<int?> _currentBuild() async {
    try {
      return int.tryParse((await PackageInfo.fromPlatform()).buildNumber);
    } catch (_) {
      return null;
    }
  }

  Future<void> _noteAttempt(SharedPreferences prefs) async {
    final build = await _currentBuild();
    if (build == null) return;
    await prefs.setInt(_kAttemptBuild, build);
    await prefs.setString(_kAttemptResult, 'interrupted');
  }

  Future<void> _clearAttempt(SharedPreferences prefs) async {
    await prefs.remove(_kAttemptBuild);
    await prefs.remove(_kAttemptResult);
  }

  /// Compares this build with what the last launch left behind. True when
  /// the player accepted an update and is still on the old version.
  Future<bool> _settleLastAttempt(SharedPreferences prefs) async {
    final build = await _currentBuild();
    if (build == null) return false;
    final last = prefs.getInt(_kLastBuild);
    final attempt = prefs.getInt(_kAttemptBuild);
    final result = prefs.getString(_kAttemptResult) ?? 'interrupted';
    await prefs.setInt(_kLastBuild, build);
    await _clearAttempt(prefs);
    if (build > (attempt ?? last ?? build)) {
      await prefs.remove(_kDeclinedAtMs);
      // `elsewhere`: Play's own auto-update, or the Play listing.
      _log('installed', result: attempt == null ? 'elsewhere' : 'accepted');
      return false;
    }
    if (attempt == null) return false;
    _log('not_installed', result: result);
    // Errors were reported when they happened; this one nobody saw.
    if (result == 'interrupted') _report('not installed after accepting');
    return true;
  }

  /// Check once per session. Runs the flows that need no UI from us
  /// (immediate, flexible, installing a finished download) and resolves to
  /// [UpdateFlow.offer] when Home should show the offer dialog. Later calls
  /// get the same future, so Home's post-frame kick-off and its prompt
  /// queue share one check. Never throws; a failed check is a log line and
  /// [UpdateFlow.none].
  Future<UpdateFlow> checkForUpdate() => _check ??= _runCheck();
  Future<UpdateFlow>? _check;

  /// True from an offer until the player answers it, so a re-created Home
  /// doesn't ask twice in one session.
  bool get offerPending => _offerPending;
  bool _offerPending = false;

  Future<UpdateFlow> _runCheck() async {
    if (!Platform.isAndroid) return UpdateFlow.none;
    if (kDebugMode) {
      AppLogger.info('Skipping in-app update check in debug mode');
      return UpdateFlow.none;
    }

    return launchCheck();
  }

  /// Home came back to the front. Asks Play again when the last answer is
  /// older than [recheckAfter]; otherwise [UpdateFlow.none].
  Future<UpdateFlow> checkOnReturn() {
    final last = _checkedAt;
    if (last == null || DateTime.now().difference(last) < recheckAfter) {
      return Future.value(UpdateFlow.none);
    }
    return _check = _runCheck();
  }

  /// [_runCheck] without the platform and debug guards.
  @visibleForTesting
  Future<UpdateFlow> launchCheck() async {
    _checkedAt = DateTime.now();
    try {
      final prefs = await SharedPreferences.getInstance();
      final unfinished = await _settleLastAttempt(prefs);

      final info = await _askPlay(const Duration(seconds: 5));

      // A download from a previous session that finished while we were
      // away. We are on Home at launch, before any game: install it now
      // (Play restarts into the new version) instead of waiting for a
      // Restart tap that rarely comes.
      if (info.installStatus == InstallStatus.downloaded) {
        updateReadyToInstall.value = true;
        _log('auto_completed', result: 'home');
        await _noteAttempt(prefs);
        await completeUpdate();
        return UpdateFlow.none;
      }

      final declinedMs = prefs.getInt(_kDeclinedAtMs);
      // An update the player said yes to is not something they put off.
      final sinceDeclined = declinedMs == null || unfinished
          ? null
          : Duration(
              milliseconds:
                  DateTime.now().millisecondsSinceEpoch - declinedMs,
            );

      final flow = UpdatePolicy.decide(
        updateAvailable: _hasUpdate(info),
        priority: info.updatePriority,
        immediateAllowed: info.immediateUpdateAllowed,
        flexibleAllowed: info.flexibleUpdateAllowed,
        sinceDeclined: sinceDeclined,
      );
      AppLogger.info(
        'In-app update: available=${info.updateAvailability.name}, '
        'priority=${info.updatePriority}, flow=${flow.name}',
      );
      if (info.updateAvailability ==
          UpdateAvailability.developerTriggeredUpdateInProgress) {
        _log('found_unfinished', result: info.installStatus.name);
      }

      switch (flow) {
        case UpdateFlow.none:
          if (_hasUpdate(info) &&
              !info.immediateUpdateAllowed &&
              !info.flexibleUpdateAllowed) {
            _log('blocked_by_play');
          }
          return UpdateFlow.none;
        case UpdateFlow.offer:
          _offerPending = true;
          return UpdateFlow.offer;
        case UpdateFlow.immediate:
          _log('urgent');
          final attempt = await _runImmediate(prefs);
          if (attempt == UpdateAttempt.notFinished) {
            await _recordDeclined(prefs);
          }
          return UpdateFlow.none;
        case UpdateFlow.flexible:
          _log('flexible_fallback');
          // Not awaited: it only answers once the download is done, and
          // Home's other popups wait for this check.
          unawaited(_runFlexible(prefs));
          return UpdateFlow.none;
      }
    } catch (e) {
      // Offline, or a copy that did not come from Play. Expected, so it is
      // counted but not sent to Sentry.
      AppLogger.warning('In-app update check failed: $e');
      _log('check_failed', result: describe(e));
      return UpdateFlow.none;
    }
  }

  /// "Update now" on the offer dialog, or "Try again" ([retry]) after an
  /// attempt that did not finish: Play's blocking flow. Never throws.
  Future<UpdateAttempt> acceptOffer({bool retry = false}) async {
    _offerPending = false;
    _log(retry ? 'retried' : 'accepted');
    try {
      final prefs = await SharedPreferences.getInstance();
      final at = _infoAt;
      // Play's answer is good for one attempt and goes stale.
      if (retry || at == null || DateTime.now().difference(at) > _infoFresh) {
        final info = await _askPlay(const Duration(seconds: 8));
        if (info.installStatus == InstallStatus.downloaded) {
          await _noteAttempt(prefs);
          return await completeUpdate()
              ? UpdateAttempt.handedOver
              : UpdateAttempt.notFinished;
        }
        if (!_hasUpdate(info) || !info.immediateUpdateAllowed) {
          _log('immediate_result', result: 'unavailable');
          _report('no longer available after accepting');
          return UpdateAttempt.notFinished;
        }
      }
      return await _runImmediate(prefs);
    } catch (e, stackTrace) {
      _log('immediate_result', result: describe(e));
      _report('could not start', e, stackTrace);
      return UpdateAttempt.notFinished;
    }
  }

  /// "Later" on the offer, or on the "didn't finish" dialog.
  Future<void> snoozeOffer() async {
    _offerPending = false;
    _log('snoozed');
    final prefs = await SharedPreferences.getInstance();
    await _clearAttempt(prefs);
    await _recordDeclined(prefs);
  }

  /// The offer went away without an answer (another screen replaced Home).
  /// Not a "Later": it stays pending and Home shows it again.
  void offerInterrupted() => _log('closed_unanswered');

  /// The "didn't finish" dialog: shown, or its Google Play button.
  void markFailureShown() => _log('failure_shown');
  void markStoreOpened({required bool opened}) =>
      _log(opened ? 'store_opened' : 'store_open_failed');

  Future<void> _recordDeclined(SharedPreferences prefs) => prefs.setInt(
    _kDeclinedAtMs,
    DateTime.now().millisecondsSinceEpoch,
  );

  /// The blocking Play flow. On success Play installs and restarts the app,
  /// so this usually never returns; it does when the player backs out of
  /// Play's screen or it fails.
  Future<UpdateAttempt> _runImmediate(SharedPreferences prefs) async {
    await _noteAttempt(prefs);
    String outcome;
    var attempt = UpdateAttempt.notFinished;
    try {
      final result = await InAppUpdate.performImmediateUpdate();
      outcome = result.name;
      if (result == AppUpdateResult.success) {
        attempt = UpdateAttempt.handedOver;
      } else if (result == AppUpdateResult.inAppUpdateFailed) {
        _report('Play reported a failed update');
      }
    } catch (e, stackTrace) {
      outcome = describe(e);
      _report('immediate update threw', e, stackTrace);
    }
    _log('immediate_result', result: outcome);
    await prefs.setString(_kAttemptResult, outcome);
    return attempt;
  }

  /// Fallback: ask Play to download in the background. The player sees one
  /// small Play dialog; "No thanks" is remembered for [UpdatePolicy.snooze].
  Future<void> _runFlexible(SharedPreferences prefs) async {
    _installSub ??= InAppUpdate.installUpdateListener.listen(
      (status) {
        AppLogger.info('In-app update install status: ${status.name}');
        if (status == InstallStatus.downloaded) {
          updateReadyToInstall.value = true;
        } else if (status == InstallStatus.installed ||
            status == InstallStatus.failed ||
            status == InstallStatus.canceled) {
          updateReadyToInstall.value = false;
          _log('flexible_status', result: status.name);
          if (status == InstallStatus.failed) {
            _report('background download failed');
          }
        }
      },
      onError: (Object e) =>
          AppLogger.error('In-app update status stream failed', e),
    );

    try {
      final result = await InAppUpdate.startFlexibleUpdate();
      AppLogger.info('Flexible update: ${result.name}');
      _log('flexible_result', result: result.name);
      if (result == AppUpdateResult.userDeniedUpdate) {
        await _recordDeclined(prefs);
      }
    } catch (e, stackTrace) {
      _log('flexible_result', result: describe(e));
      _report('background update failed', e, stackTrace);
    }
  }

  /// The dashboard declared this build below the minimum supported version
  /// (the blocking dialog from [AppReleaseService]). Runs Play's blocking
  /// flow regardless of snoozes or priority. Returns false when Play can't
  /// run it (no update visible to this device yet, flow not allowed, or an
  /// error), so the caller can open the Play listing instead; true when
  /// Play's screen ran, whether or not the player went through with it.
  Future<bool> runRequiredUpdate() async {
    if (!Platform.isAndroid) return false;
    return requiredUpdate();
  }

  /// [runRequiredUpdate] without the platform guard.
  @visibleForTesting
  Future<bool> requiredUpdate() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final info = await _askPlay(const Duration(seconds: 5));
      if (info.installStatus == InstallStatus.downloaded) {
        _log('required', result: 'downloaded');
        await _noteAttempt(prefs);
        return await completeUpdate();
      }
      if (!_hasUpdate(info) || !info.immediateUpdateAllowed) {
        _log('required', result: 'unavailable');
        return false;
      }
      _log('required');
      await _runImmediate(prefs);
      // Backing out is the player's choice; anything else opens the listing.
      final result = prefs.getString(_kAttemptResult);
      return result == AppUpdateResult.success.name ||
          result == AppUpdateResult.userDeniedUpdate.name;
    } catch (e, stackTrace) {
      _log('required', result: describe(e));
      _report('required update failed', e, stackTrace);
      return false;
    }
  }

  /// The player tapped "Check for updates". Asks Play afresh and never
  /// starts anything by itself, except installing a finished download.
  Future<UpdateCheckResult> checkNow() async {
    if (!Platform.isAndroid) return UpdateCheckResult.failed;
    var result = UpdateCheckResult.upToDate;
    try {
      final info = await _askPlay(const Duration(seconds: 8));
      if (info.installStatus == InstallStatus.downloaded) {
        _log('manual_check', result: 'downloaded');
        await _noteAttempt(await SharedPreferences.getInstance());
        await completeUpdate();
        return UpdateCheckResult.available;
      }
      if (_hasUpdate(info)) {
        result = UpdateCheckResult.available;
      } else if (info.updateAvailability == UpdateAvailability.unknown) {
        result = UpdateCheckResult.failed;
      }
    } catch (e) {
      // Offline, or a build that didn't come from Play. Expected, not an
      // error to report.
      AppLogger.warning('Manual update check failed: $e');
      _log('check_failed', result: describe(e));
      result = UpdateCheckResult.failed;
    }
    _log('manual_check', result: result.name);
    return result;
  }

  /// Whether Play can update without leaving the app (last check).
  bool get canUpdateInApp => _updateInfo?.immediateUpdateAllowed ?? false;

  /// Our dialog is on screen (logged here, not at decision time, so
  /// `offered` counts players who actually saw it).
  void markOfferShown() => _log('offered');

  /// Apply a downloaded update. Play restarts the app, so a call that comes
  /// back means it did not go in: false, logged and reported.
  Future<bool> completeUpdate() async {
    try {
      await InAppUpdate.completeFlexibleUpdate().timeout(_completeTimeout);
      return true;
    } catch (e, stackTrace) {
      _log('install_failed', result: describe(e));
      _report('installing the download failed', e, stackTrace);
      // After a timeout the download is still there: keep the Restart strip.
      if (e is! TimeoutException) updateReadyToInstall.value = false;
      return false;
    }
  }

  /// Whether Play reported an update on the last check (for UI purposes).
  bool get isUpdateAvailable {
    final info = _updateInfo;
    return info != null && _hasUpdate(info);
  }
}
