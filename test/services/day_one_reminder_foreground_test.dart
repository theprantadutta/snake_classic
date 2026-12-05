import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/services/notification_service.dart';

/// The local Day-1 comeback reminder must not pop over a player who is
/// already in the app.
///
/// Two gaps let it: a cold start never fires `resumed`, and the cancel that
/// cold start could have made returned early because the notification plugin
/// is initialized unawaited during bootstrap. iOS additionally showed it as a
/// banner whenever it landed while the app was open.
void main() {
  test('a cancel requested before the plugin is ready is queued, not dropped',
      () async {
    final service = NotificationService();
    expect(service.initialized, isFalse);

    await service.cancelDayOneReminder();

    // initialize() applies this the moment the plugin can cancel.
    expect(service.dayOneCancelPending, isTrue);
  });

  test('iOS never presents the reminder while the app is in the foreground',
      () {
    const details = NotificationService.dayOneIosDetails;
    expect(details.presentAlert, isFalse);
    expect(details.presentBanner, isFalse);
    expect(details.presentList, isFalse);
    expect(details.presentSound, isFalse);
    expect(details.presentBadge, isFalse);
  });
}
