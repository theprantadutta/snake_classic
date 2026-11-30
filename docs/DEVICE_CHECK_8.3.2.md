# Device check before 8.3.2 (owner rule: nothing ships untested on a device)

Commits waiting (local, unpushed): `f5a9a73` score badges + Versus login,
`7359510` no ad on Home, `c87e066` licenses row removed from About.

Build: `flutter build apk --profile` + `adb -s RR8W901JDRL install -r`
(profile = same debug key, keeps data, talks to PRODUCTION). Check the
foreground app first; never restart adb; media volume 0.

## 1. Score badges (f5a9a73)
- [ ] Eat normal / bonus (amber) / special (purple) food: a small badge appears
      ON the food, centred, never over the HUD or the controls.
- [ ] Food in the top row: badge floats DOWN and stays inside the board.
- [ ] Food at the left/right edge: label fully visible, not cut off.
- [ ] Combo (eat fast, x2 / x3): badge is the same size, slightly brighter.
- [ ] Eat several quickly: one badge at a time, no stack.
- [ ] Swipes still work while a badge is on screen.
- [ ] Each control layout (swipe, d-pad, turn buttons, stick) and Huge
      control size: badges stay on the board.
- [ ] Tablet landscape (if the tablet is free): badges on the board too.

## 2. Versus login (f5a9a73)
- [ ] Quick match / create room connects normally.
- [ ] Expired-token path: clear the stored JWT (or wait for expiry is not
      practical) -> e.g. `adb shell run-as` is not available on profile, so:
      sign in, background the app, toggle airplane mode during a lobby,
      come back: it reconnects without a sign-in prompt.
- [ ] Server log shows no new /hubs/game/negotiate 401 from the test install
      (`docker logs snake-classic-api | grep negotiate`).

## 3. No ad on Home (7359510)
- [ ] Notice above the buttons reads "A short ad plays before your next game"
      (or the rewarded variant).
- [ ] Game over -> HOME: straight to Home, no "Ad starting" curtain, no ad.
- [ ] Next game over -> AGAIN: the ad comes up (cadence carried over).
- [ ] First game over on a fresh install never shows an ad either way.
- [ ] Never tap blind during ad flows (accidental clicks = policy risk).

## 4. About (c87e066)
- [ ] About -> Legal shows Privacy policy and Terms only; no licenses row.

## 5. Liftoff removed (gma_mediation_liftoffmonetize dropped)
- [ ] App launches, no crash at ad init (logcat: no Vungle/Liftoff class errors).
- [ ] Banner loads on Home and in a game.
- [ ] Rewarded (2x coins / revive) and the game-over interstitial still load and show.
- [ ] Never tap an ad by accident while checking.

## 6. Regression smoke
- [ ] Launch, play a classic run to game over, scores save (check server).
- [ ] Settings -> Controls panel, pause sheet, game mode picker open fine.

After all pass: bump to 8.3.2+92, release_android.sh, Play upload by owner.
