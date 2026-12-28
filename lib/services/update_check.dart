import 'package:flutter/foundation.dart';
import 'package:snake_classic/services/app_release_service.dart';
import 'package:snake_classic/services/in_app_update_service.dart';

/// Answer to a tap on "Check for updates".
enum UpdateCheckResult { upToDate, available, failed }

/// The player asked, so this always asks the store again: no once-per-session
/// cache and no 24 h snooze after an earlier "Later". Android asks Google
/// Play, iOS compares with the version on the dashboard's App releases page.
class UpdateCheck {
  UpdateCheck._();

  static Future<UpdateCheckResult> run() =>
      defaultTargetPlatform == TargetPlatform.android
      ? InAppUpdateService().checkNow()
      : AppReleaseService().checkNow();
}
