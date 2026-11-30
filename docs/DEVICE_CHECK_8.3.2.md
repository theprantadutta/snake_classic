# Device check before 8.3.2 (owner rule: nothing ships untested on a device)

Commits waiting (local, unpushed): `f5a9a73` score badges + Versus login,
`7359510` no ad on Home, `c87e066` licenses row removed from About.

Build: `flutter build apk --profile` + `adb -s RR8W901JDRL install -r`
(profile = same debug key, keeps data, talks to PRODUCTION). Check the
foreground app first; never restart adb; media volume 0.

## Results so far (Tab A9+ R83X309RLNR, 2026-11-30, normal profile build)
- PASS About: Legal shows Privacy policy + Terms of use only.
- PASS Home from game over: straight to the menu, no curtain, no ad.
- PASS Notice reads "Short ad before your next game · +25 coins".
- PASS AGAIN after a HOME: the ad break comes up (cadence carried over),
  rewarded ad filled and played (Unity token generated, no Liftoff/Vungle
  errors in logcat), closed with BACK only, +25 coins granted, new run started.
- PASS Banners (A24, registered AdMob test device): banner filled at once on
  Home and stayed on Home and in Versus. The tablet's empty slot was live
  no-fill, not the Liftoff removal.
- PASS Versus login (A24): create room -> negotiate 200, joined MGTDUW;
  airplane mode 8 s -> reconnect -> negotiate 200 again, no 401, no sign-in
  prompt.
- FOUND (server, pre-existing, not in this release): after that reconnect
  the lobby showed PLAYERS 0/2. GameHub.OnDisconnectedAsync fires for the
  OLD socket ~30 s later (when the server times it out) and removes the
  user's lobby seat / marks them disconnected in a live match, even though
  they already reconnected on a new connection. Needs a "is this the
  user's current connection" guard. Owner to decide.
- FIXED + DEPLOYED (backend 2121113, owner's go): late disconnects from a
  replaced socket are ignored (HubConnectionRegistry + seat check, 5 new
  tests, 661 pass). On production afterwards, the A24 run hit the OTHER
  order (server noticed the drop 1 s BEFORE the reconnect), so the seat was
  still removed: lobbies have no reconnect grace. Known gap, later change.
  Normal create room / negotiate 200 / leave still work on production.
- PASS Score badges (autopilot profile build, 40-frame burst): small pill on
  the eaten cell, always inside the board; left edge "+100 x2" (special,
  purple), right edge "+150 x3", bottom-right corner "+30 x3" all fully
  visible; combos same size as plain badges; one at a time; never over the
  HUD or the d-pad. Top-row "floats down" case not caught on camera (unit
  tested). Normal build reinstalled on the tablet afterwards.
- OPEN Versus login.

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
