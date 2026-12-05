/// Pure decisions behind push handling, kept out of [NotificationService]
/// (which needs Firebase and platform plugins) so they can be unit-tested.
library;

enum NotificationType {
  tournament('tournament', 'Tournament Update'),
  social('social', 'Social Notification'),
  achievement('achievement', 'Achievement Unlocked'),
  dailyReminder('daily_reminder', 'Daily Challenge'),
  specialEvent('special_event', 'Special Event');

  const NotificationType(this.key, this.displayName);
  final String key;
  final String displayName;
}

class NotificationPolicy {
  const NotificationPolicy._();

  /// Map the backend's data-payload `type` discriminator onto the client's
  /// preference categories. Unknown / absent types (dev test pushes) return
  /// null and are always rendered.
  static NotificationType? categoryForPushType(Object? type) {
    switch (type) {
      case 'streak_at_risk':
      case 'daily_challenge':
      case 'high_score_nudge':
      case 'challenge_announcement':
      case 'win_back':
        return NotificationType.dailyReminder;
      case 'social':
      case 'match_ping':
        return NotificationType.social;
      case 'tournament':
        return NotificationType.tournament;
      // Promo pushes (free Pro granted / ending) carry `promo` since the
      // Dec 2026 push-volume fix; before that they had no type and skipped
      // every preference. They follow the special-events toggle, the same
      // category the backend now checks before sending them.
      case 'special_event':
      case 'promo':
        return NotificationType.specialEvent;
      case 'achievement':
        return NotificationType.achievement;
      default:
        return null;
    }
  }

  /// Whether a push that arrives while the app is in the FOREGROUND should be
  /// shown as a system notification.
  ///
  /// Reminder-class pushes ("play today", "your challenges are live",
  /// "come back") are never shown in the foreground: the player is already
  /// in the app, so the banner can only interrupt them, and it used to cover
  /// the game board. That includes late deliveries of yesterday's reminder.
  /// Everything else follows its category toggle.
  static bool showInForeground({
    required NotificationType? category,
    required bool categoryEnabled,
  }) {
    if (category == NotificationType.dailyReminder) return false;
    if (category != null && !categoryEnabled) return false;
    return true;
  }

  /// FCM topics the backend used to broadcast to. No scheduled backend job
  /// sends to a topic any more (a topic send can't be counted against the
  /// per-player weekly push cap), so a device leaves them all: the legacy
  /// unsuffixed pair from pre-i18n builds and the per-language pair for every
  /// language it may have subscribed under.
  static const List<String> retiredTopicBases = [
    'tournaments',
    'leaderboard_updates',
  ];

  static List<String> topicsToRetire({
    required String? lastSubscribedLang,
    required String currentLang,
  }) {
    final langs = <String>{
      ?lastSubscribedLang,
      currentLang,
    };
    return [
      for (final base in retiredTopicBases) ...[
        base,
        for (final lang in langs) '${base}_$lang',
      ],
    ];
  }
}
