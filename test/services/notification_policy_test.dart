import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/services/notification_policy.dart';

void main() {
  group('categoryForPushType', () {
    test('reminder-class pushes map to the daily-reminder toggle', () {
      for (final type in [
        'streak_at_risk',
        'daily_challenge',
        'high_score_nudge',
        'challenge_announcement',
        'win_back',
      ]) {
        expect(
          NotificationPolicy.categoryForPushType(type),
          NotificationType.dailyReminder,
          reason: type,
        );
      }
    });

    test('promo pushes follow the special-events toggle', () {
      expect(
        NotificationPolicy.categoryForPushType('promo'),
        NotificationType.specialEvent,
      );
    });

    test('tournament announcements follow the tournament toggle', () {
      expect(
        NotificationPolicy.categoryForPushType('tournament'),
        NotificationType.tournament,
      );
    });

    test('untyped pushes have no category', () {
      expect(NotificationPolicy.categoryForPushType(null), isNull);
      expect(NotificationPolicy.categoryForPushType('dev_test'), isNull);
    });
  });

  group('showInForeground', () {
    test('never shows a reminder while the player is in the app', () {
      expect(
        NotificationPolicy.showInForeground(
          category: NotificationType.dailyReminder,
          categoryEnabled: true,
        ),
        isFalse,
      );
    });

    test('other categories follow their toggle', () {
      expect(
        NotificationPolicy.showInForeground(
          category: NotificationType.tournament,
          categoryEnabled: true,
        ),
        isTrue,
      );
      expect(
        NotificationPolicy.showInForeground(
          category: NotificationType.specialEvent,
          categoryEnabled: false,
        ),
        isFalse,
      );
    });

    test('untyped pushes are shown', () {
      expect(
        NotificationPolicy.showInForeground(
          category: null,
          categoryEnabled: false,
        ),
        isTrue,
      );
    });
  });

  group('topicsToRetire', () {
    test('covers the legacy topics and both languages', () {
      final topics = NotificationPolicy.topicsToRetire(
        lastSubscribedLang: 'fr',
        currentLang: 'en',
      );
      expect(
        topics,
        unorderedEquals([
          'tournaments',
          'tournaments_fr',
          'tournaments_en',
          'leaderboard_updates',
          'leaderboard_updates_fr',
          'leaderboard_updates_en',
        ]),
      );
    });

    test('does not repeat a language', () {
      final topics = NotificationPolicy.topicsToRetire(
        lastSubscribedLang: null,
        currentLang: 'hi',
      );
      expect(topics, [
        'tournaments',
        'tournaments_hi',
        'leaderboard_updates',
        'leaderboard_updates_hi',
      ]);
    });
  });
}
