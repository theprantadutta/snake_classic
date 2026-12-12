import 'analytics_client.dart';

/// Online Versus diagnostics, added with the 8.2 Versus fixes after a
/// two-device test against production (2026-11-26). Documented in CLAUDE.md,
/// "Versus analytics (8.2)".
///
/// They answer what the device test could only answer for two phones on one
/// Wi-Fi: how often lobbies die and why, how often players drop mid-match and
/// whether they get back, and what the link quality of real matches is.
extension VersusEvents on AnalyticsClient {
  /// A matchmade lobby closed without a match. [reason]: `ready_timeout`
  /// (somebody never pressed READY) or `host_did_not_start` (everyone was
  /// ready, the host never pressed START).
  Future<void> trackVersusLobbyClosed({required String reason}) =>
      trackEvent('versus_lobby_closed', {'reason': reason});

  /// The live link mid-match. [stage]: `reconnecting` (socket dropped),
  /// `recovered` (back in the match), `ended_away` (the match ended while we
  /// were offline), `lost` (gave up reconnecting).
  Future<void> trackVersusConnection({required String stage}) =>
      trackEvent('versus_connection', {'stage': stage});

  /// One per finished match: link quality as this device saw it.
  /// [roundTripMs] is the measured input round trip; [lateSnapshots] counts
  /// gaps over 400 ms between server ticks (tick is ~300 ms); [maxGapMs] is
  /// the longest gap; [correctionPct] is the share of locally predicted steps
  /// the server corrected. [result] is `win` / `loss` / `draw`. [local] is
  /// 1 for a bot match played on the phone (8.6+), whose gaps are the
  /// phone's own frame timing, not the network's. [botSkill] is the bot's
  /// tier (`rookie`, `starter`, `beginner`, `skilled`, `expert`) or `human`;
  /// with `result` it gives the win rate per tier.
  Future<void> trackVersusMatchQuality({
    required int roundTripMs,
    required int lateSnapshots,
    required int maxGapMs,
    required int correctionPct,
    required String result,
    bool local = false,
    String? botSkill,
  }) =>
      trackEvent('versus_match_quality', {
        'local': local ? 1 : 0,
        'bot_skill': botSkill ?? 'human',
        'rtt_ms': roundTripMs,
        'late_snapshots': lateSnapshots,
        'max_gap_ms': maxGapMs,
        'correction_pct': correctionPct,
        'result': result,
      });

  /// The opt-in "2× coins, watch an ad" offer on a Versus win. [stage]:
  /// `shown` (offered on the result card), `tapped`, `rewarded`,
  /// `unavailable` (no ad to show).
  /// [botSkill] as in [trackVersusMatchQuality], so ad uptake can be split
  /// by tier (and so by the versus_rookie_v1 arm).
  Future<void> trackVersusDoubleCoins({required String stage, String? botSkill}) =>
      trackEvent('versus_double_coins', {'stage': stage, 'bot_skill': botSkill ?? 'human'});

  /// The versus_rookie_v1 arm (`rookie` / `control`) as a user property, so
  /// GA4 retention reports can be split by arm. Set at each bot match while
  /// the server runs the test; the arm never changes for a user.
  Future<void> setVersusRookieArm(String arm) =>
      setUserProperty('versus_rookie_v1', arm);
}
