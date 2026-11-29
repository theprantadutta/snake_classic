import 'package:flutter_test/flutter_test.dart';
import 'package:snake_classic/services/ads/game_over_ad_gate.dart';

/// The one rule behind "will an ad play when I press this?". The game over
/// screen asks it to warn the player, then the press honours the answer.
void main() {
  GameOverAdFormat decide({
    bool firstDone = true,
    int gamesSince = 1,
    int sinceInterstitial = 10 * 60 * 1000,
    int sinceAnyFullScreen = 10 * 60 * 1000,
    bool rewarded = true,
    bool interstitial = true,
  }) =>
      GameOverAdGate.decide(
        firstGameOverDone: firstDone,
        gamesSinceLastAd: gamesSince,
        msSinceInterstitial: sinceInterstitial,
        msSinceAnyFullScreenAd: sinceAnyFullScreen,
        rewardedLoaded: rewarded,
        interstitialLoaded: interstitial,
        everyNGames: 2,
        minGapMs: 90 * 1000,
        fullScreenGapMs: 2 * 60 * 1000,
      );

  test('the first game over of an install never interrupts', () {
    expect(decide(firstDone: false), GameOverAdFormat.none);
  });

  test('the slot opens every second game', () {
    expect(decide(gamesSince: 0), GameOverAdFormat.none,
        reason: 'first game since the last ad');
    expect(decide(gamesSince: 1), isNot(GameOverAdFormat.none),
        reason: 'second game since the last ad');
  });

  test('never back to back: the interstitial gap holds it', () {
    expect(decide(sinceInterstitial: 60 * 1000), GameOverAdFormat.none);
  });

  test('never back to back: any full-screen ad holds it too', () {
    // A rewarded revive a minute ago counts.
    expect(decide(sinceAnyFullScreen: 60 * 1000), GameOverAdFormat.none);
  });

  test('a rewarded interstitial is preferred when loaded', () {
    expect(decide(), GameOverAdFormat.rewarded);
  });

  test('the plain interstitial is the fallback', () {
    expect(decide(rewarded: false), GameOverAdFormat.interstitial);
  });

  test('nothing loaded, nothing plays', () {
    expect(
      decide(rewarded: false, interstitial: false),
      GameOverAdFormat.none,
    );
  });
  test('every outcome names the rule that settled it', () {
    String reason({
      bool firstDone = true,
      int gamesSince = 1,
      int sinceInterstitial = 10 * 60 * 1000,
      int sinceAnyFullScreen = 10 * 60 * 1000,
      bool rewarded = true,
      bool interstitial = true,
    }) =>
        GameOverAdGate.evaluate(
          firstGameOverDone: firstDone,
          gamesSinceLastAd: gamesSince,
          msSinceInterstitial: sinceInterstitial,
          msSinceAnyFullScreenAd: sinceAnyFullScreen,
          rewardedLoaded: rewarded,
          interstitialLoaded: interstitial,
          everyNGames: 2,
          minGapMs: 90 * 1000,
          fullScreenGapMs: 2 * 60 * 1000,
        ).reason;

    expect(reason(firstDone: false), GameOverAdReason.firstGame);
    expect(reason(gamesSince: 0), GameOverAdReason.cadence);
    expect(reason(sinceInterstitial: 60 * 1000),
        GameOverAdReason.interstitialGap);
    expect(reason(sinceAnyFullScreen: 60 * 1000),
        GameOverAdReason.fullScreenGap);
    expect(reason(rewarded: false, interstitial: false),
        GameOverAdReason.notLoaded);
    expect(reason(), GameOverAdReason.rewarded);
    expect(reason(rewarded: false), GameOverAdReason.interstitial);
  });

  group('HOME from game over (never an ad, the game still counts)', () {
    test('the first game over is marked done, counter untouched', () {
      final r = GameOverAdGate.home(firstGameOverDone: false, gamesSinceLastAd: 0);
      expect(r.firstGameOverDone, isTrue);
      expect(r.gamesSinceLastAd, 0);
      expect(r.reason, GameOverAdReason.firstGame);
    });

    test('later game overs advance the cadence counter', () {
      final r = GameOverAdGate.home(firstGameOverDone: true, gamesSinceLastAd: 0);
      expect(r.gamesSinceLastAd, 1);
      expect(r.reason, GameOverAdReason.home);
    });

    test('the ad HOME skipped comes up on the next AGAIN', () {
      // An ad just played (counter 0), then the player went HOME.
      final afterHome =
          GameOverAdGate.home(firstGameOverDone: true, gamesSinceLastAd: 0);
      final next = GameOverAdGate.evaluate(
        firstGameOverDone: afterHome.firstGameOverDone,
        gamesSinceLastAd: afterHome.gamesSinceLastAd,
        msSinceInterstitial: 10 * 60 * 1000,
        msSinceAnyFullScreenAd: 10 * 60 * 1000,
        rewardedLoaded: false,
        interstitialLoaded: true,
        everyNGames: 2,
        minGapMs: 90 * 1000,
        fullScreenGapMs: 120 * 1000,
      );
      expect(next.format, GameOverAdFormat.interstitial);
    });
  });
}
