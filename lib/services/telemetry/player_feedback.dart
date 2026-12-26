import 'dart:async';
import 'dart:convert';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:snake_classic/data/daos/telemetry_dao.dart';
import 'package:snake_classic/game/session/input_quality_tracker.dart';
import 'package:snake_classic/services/api_service.dart';
import 'package:snake_classic/services/telemetry/design_feedback.dart';
import 'package:snake_classic/services/telemetry/install_identity.dart';
import 'package:snake_classic/utils/logger.dart';
import 'package:uuid/uuid.dart';

/// What a message from "Tell us what's wrong" is about.
enum FeedbackCategory { controls, ads, performance, other }

/// Where the form was opened from.
enum FeedbackSource {
  settings('settings'),
  pause('pause'),
  controlsCheck('controls_check');

  const FeedbackSource(this.code);
  final String code;
}

/// The phone, in the words a person would use to look it up.
class DeviceDescription {
  const DeviceDescription({this.model, this.osVersion});

  /// `samsung SM-A245F`, `iPhone15,2`.
  final String? model;

  /// `Android 16`, `iOS 26.1`.
  final String? osVersion;

  static Future<DeviceDescription> read() async {
    try {
      final plugin = DeviceInfoPlugin();
      switch (defaultTargetPlatform) {
        case TargetPlatform.android:
          final a = await plugin.androidInfo;
          return DeviceDescription(
            model: '${a.manufacturer} ${a.model}'.trim(),
            osVersion: 'Android ${a.version.release}',
          );
        case TargetPlatform.iOS:
          final i = await plugin.iosInfo;
          return DeviceDescription(
            model: i.utsname.machine,
            osVersion: '${i.systemName} ${i.systemVersion}',
          );
        default:
          return const DeviceDescription();
      }
    } catch (e) {
      AppLogger.error('PlayerFeedback: device info unavailable', e);
      return const DeviceDescription();
    }
  }
}

/// Sends what players write in "Tell us what's wrong".
///
/// A message is saved on the phone first and removed once the server has it,
/// so one written offline goes out later. It has its own endpoint
/// (`POST /telemetry/player-feedback`), one message per request: a refused
/// message must not take telemetry sessions down with it, or the reverse.
class PlayerFeedbackService {
  PlayerFeedbackService({
    required this._dao,
    required this._api,
    required this._identity,
    required this._locale,
    required this._gamesStarted,
    Future<DeviceDescription> Function()? device,
    bool Function()? canAttempt,
    DateTime Function()? clock,
    this._uuid = const Uuid(),
  })  : _device = device ?? DeviceDescription.read,
        _canAttempt = canAttempt ?? (() => true),
        _clock = clock ?? DateTime.now;

  /// A message that never got through is dropped after this long.
  static const Duration staleAfter = Duration(days: 30);

  final TelemetryDao _dao;
  final ApiService _api;
  final InstallIdentity? Function() _identity;
  final String Function() _locale;
  final int Function() _gamesStarted;
  final Future<DeviceDescription> Function() _device;
  final bool Function() _canAttempt;
  final DateTime Function() _clock;
  final Uuid _uuid;

  Future<void>? _inFlight;
  bool _again = false;

  /// Save the message and start sending it. Returns whether it was saved.
  Future<bool> submit({
    required FeedbackCategory category,
    required FeedbackSource source,
    String? message,
    String? controlScheme,
    String? theme,
    InputQuality? lastRun,
  }) async {
    final identity = _identity();
    if (identity == null) return false;
    final id = _uuid.v4();
    final now = _clock();
    final device = await _device();
    final touches = lastRun != null && lastRun.touches > 0 ? lastRun : null;
    try {
      await _dao.insertPlayerFeedback(
        id,
        jsonEncode({
          'feedback_id': id,
          'install_id': identity.installId,
          'category': category.name,
          'message': ?DesignFeedbackService.clampComment(message),
          'source': source.code,
          'app_version': identity.appVersion,
          'build': identity.build,
          'platform': identity.platform,
          'os_version': ?device.osVersion,
          'device_model': ?device.model,
          'locale': _locale(),
          'control_scheme': ?controlScheme,
          'theme': ?theme,
          'runs_played': _gamesStarted(),
          'touches': ?touches?.touches,
          'touches_missed': ?touches?.missed,
          'touches_outside': ?touches?.outside,
          'created_at': now.toUtc().toIso8601String(),
        }),
        now,
      );
    } catch (e) {
      AppLogger.error('PlayerFeedback: message could not be saved', e);
      return false;
    }
    unawaited(flush());
    return true;
  }

  /// Send everything waiting. A call during a flush runs one more pass after
  /// it, so a message written meanwhile still goes out now.
  Future<void> flush() {
    final running = _inFlight;
    if (running != null) {
      _again = true;
      return running;
    }
    return _inFlight = _run();
  }

  Future<void> _run() async {
    try {
      do {
        _again = false;
        await _flushOnce();
      } while (_again);
    } catch (e) {
      AppLogger.error('PlayerFeedback: flush failed', e);
    } finally {
      _inFlight = null;
    }
  }

  Future<void> _flushOnce() async {
    await _dao.prunePlayerFeedback(_clock().subtract(staleAfter));
    if (!_canAttempt()) return;
    for (final row in await _dao.pendingPlayerFeedback()) {
      final result = await _api.postPlayerFeedback(
        jsonDecode(row.payload) as Map<String, dynamic>,
      );
      final status = result.statusCode ?? 0;
      if (status == 200) {
        await _dao.deletePlayerFeedback(row.feedbackId);
      } else if (status == 400 || status == 413) {
        // Refused for good: sending it again can only fail the same way.
        AppLogger.warning('PlayerFeedback: message refused ($status)');
        await _dao.deletePlayerFeedback(row.feedbackId);
      } else {
        // Offline, rate limited, server trouble, or a server that does not
        // have the endpoint yet: keep it, and the rest, for the next flush.
        return;
      }
    }
  }
}
