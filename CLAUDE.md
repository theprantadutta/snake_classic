# Snake Classic - Flutter Game Project

## Project Requirements

### Core Objective
Create a classic Snake game in Flutter with premium game-quality UI/UX, running at 60FPS smoothly.

### Technical Requirements
- **Framework**: Flutter
- **Performance**: 60FPS smooth gameplay
- **Platform**: Multi-platform support (Android, iOS, Web, Desktop). **We ship a proper tablet/iPad release too** — the app must look and play correctly on large screens, not just phones.
- **UI Quality**: Professional game-level UI, not placeholder/basic interfaces
- **Assets**: Generate custom images, audio, and visual effects as needed

### Tablet / iPad Responsiveness (LOAD-BEARING)
The app is phone-first but ships a proper tablet/iPad experience. It stays **portrait-only on every device** (portrait lock in `main.dart`); tablets get a scaled-up portrait layout, NOT landscape. All responsiveness flows through **`lib/utils/responsive.dart`** — a `BuildContext` extension. When adding or changing UI, use it instead of new ad-hoc `MediaQuery`/`isSmallScreen` checks:
- `context.isTablet` / `context.deviceSize` — device class via `shortestSide` (≥600 tablet, ≥840 large tablet).
- `context.uiScale` (1.0 phone / 1.2 / 1.35) — multiply fixed pixel sizes (heights, paddings, icon/button sizes). Do NOT scale `fontSize` — the root `MediaQuery.textScaler` in `main.dart` already grows text on tablets; scaling the surrounding heights is what keeps it fitting.
- `context.sideInset()` — add to a scroll body's HORIZONTAL padding to cap menu/list content to a centered column on tablets. Prefer this over centered `ConstrainedBox` (it's safe inside `ListView`/`TabBarView`).
- Card grids use `SliverGridDelegateWithMaxCrossAxisExtent` (not fixed `crossAxisCount`) so columns grow with width.
- **Invariant: every responsive branch must be a no-op on phones** (`uiScale == 1.0`, `sideInset() == 0`) so phone layouts never regress.

### Game Features
- Classic snake gameplay mechanics
- Grid-based movement (20x20 tiles)
- Swipe/tap controls for direction changes
- Snake growth mechanics
- Collision detection (walls & self)
- Score system with high score persistence
- Sound effects and visual feedback
- Particle effects and animations
- Multiple themes/visual styles
- Pause/resume functionality
- Game over screen with animations

### Development Approach
- Complete creative freedom for implementation
- Use modern Flutter best practices
- Choose appropriate libraries for audio, animations, storage
- Focus on smooth performance and responsive controls
- No tests required for this project

### Store Layout
The unified store screen (`lib/screens/store_screen.dart`) has exactly 6 tabs in this order: **Pro / Coins / Themes / Skins / Trails / Power-Ups**. Modes and Boards are NOT sold as standalone products — both modes and board sizes are uniformly free (every `BoardSize` in `GameConstants.availableBoardSizes` is selectable by anyone; the `isPremium` flag on the model is retained for compatibility but is `false` everywhere). See `STORE_SETUP.md` for the full Play Store catalog (37 products). The cosmetic bundles, championship/VIP tournament entries, bronze tournament entry, and the battle-pass IAP were removed from the store (App Store cleanup): the Battle Pass remains a gameplay feature earned via XP, and bronze (daily) tournament entries are still earned via rewarded ad / Pro — they're just no longer sold.

### Offline-First Sync Architecture (LOAD-BEARING)

**Every user-mutable piece of state writes to Drift first, and the SyncEngine pushes it to the backend.** The app must remain fully functional offline — playing a game, earning coins, claiming a challenge, picking a cosmetic, changing settings — and any state that changes during the offline window must converge to the server on the next online tick.

**Single source of truth per piece of data.** Pick exactly ONE storage layer per data point:
- **Drift** — anything the backend cares about, anything that should travel with the user across devices (coin balance, high score, statistics, owned cosmetics, claim history, etc.). Cubits / services hydrate FROM Drift, write THROUGH Drift, and SyncEngine pushes from Drift outbox rows.
- **SharedPreferences** — device-only state that never travels. First-run flags (`hasSeenGameModePicker`, `hasAcceptedPrivacyPolicy`), UI preferences (`lastSelectedTabIndex`), debug toggles, FCM token cache, JWT — things the user re-picks if they switch devices.

The rule is **strictly mutually exclusive**: a given piece of data lives in ONE of those two storage layers, not both. Loading the same value from SharedPreferences in one place and Drift in another guarantees drift, which guarantees mismatched dashboard / device displays, which is the bug class we keep hitting.

The rule, applied to every new code path:

1. **Write through Drift.** No `SharedPreferences`-only writes for state the server cares about. SharedPreferences is fine for ephemeral UI state (toast preferences, last-tab-index), but anything the dashboard or another device should see goes into a Drift table.

2. **Enqueue a sync_outbox row in the same transaction.** Drift DAOs that mutate a synced table must call `attachedDatabase.enqueueSyncOutbox(dataType: ..., entityKey: ...)` inside the same `transaction { ... }` block. If the row write succeeds but the outbox enqueue fails, the sync engine never learns about the change. See `GameDao.upsertWeeklyQuest`, `StoreDao.addCoins`, `GameDao.updateStatisticsFromJson` for the pattern.

3. **SyncEngine is the single pusher.** No service-level direct `api.postX(...)` calls for stateful writes. The SyncEngine drains the outbox, dispatches to the matching `ApiService.syncX(...)` method, and handles retries / failure buckets. A direct `unawaited(api.claim...)` "fast path" is only acceptable as a duplicate signal on top of the sync (the canonical claim still goes through Drift + outbox).

4. **Cubits hydrate from Drift on cold start, then optionally refresh from the server.** `initialize()` should set up usable in-memory state from Drift before any network call. Background refresh from the server is fine but never blocking. See `WeeklyQuestService.initialize`, `DailyChallengeService.refreshChallenges`.

5. **Backend client-mirror tables are what the dashboard reads.** `UserCoinBalance`, `UserBattlePassSnapshot`, `UserDailyChallengeClaim`, `UserWeeklyQuestClaim`, `UserStatistics.ModelJson` — these are the targets of the sync endpoints, and `GetUserDetailQueryHandler` reads from them (NOT the canonical `User.Coins` / `UserBattlePassProgress` / `UserDailyChallenge` gameplay tables). The operator wants to see what the client believes.

6. **Sync handlers must accept the client snapshot as authoritative for client-mirror state.** Reject-on-stale-timestamp is the wrong reconciliation strategy for any field the client owns — the client's local clock is the only place that fully captures offline writes. Per-field absorbing merges (MAX for monotonic counters, OR for absorbing-true flags) are the correct pattern for shared-write fields like achievements; pure last-write-wins is correct for client-owned fields like coin balance, settings, statistics.

### Anti-patterns to refuse
- Adding a service method that writes to a Drift table without enqueueing a sync_outbox row.
- Adding a cubit method that writes to `SharedPreferences` for state the dashboard or another device should see.
- Calling `ApiService.x()` from a service for a stateful mutation when a sync handler exists for that data type.
- A backend sync handler that silently rejects a client push because `server.UpdatedAt > client.UpdatedAt`. Either accept it (last-write-wins) or do a per-field merge — never drop on the floor.
- Storing replays on the backend. Replays are phone-only — they live in the Drift `replays` table and never enter the sync surface (no outbox row, no API endpoint, no DTO). Do not add a `GameReplay` entity or any cloud-side storage for them.

### Sounds are not in this repo (Jan 2027) (LOAD-BEARING)
- The 25 effects and 2 music loops live in the **private** backend repo, `app-audio/`. Their licence covers use inside the game, not handing out the files, and this repo is public. `assets/audio/lb/**/*.wav` is gitignored: **never force-add them.**
- **After every clone or pull: `dart tools/sync_sounds.dart`.** It expects `snake-classic-backend` next to this repo, or `SNAKE_BACKEND` set to its folder. Without it the game runs silent and nothing warns you. The release scripts run it and stop if a sound is missing.
- To change a sound: replace it in `app-audio/`, run the script, commit in the backend repo. Keep the names (`sync_sounds.dart` lists them) and the format: mono 16-bit wav, effects 44.1 kHz, music 22.05 kHz.

### Development Commands
- **`./tools/release_android.sh`** (Git Bash) / **`.\tools\release_android.ps1`**
  (PowerShell) - Build a Play release AND upload its Sentry debug symbols. Use
  these instead of a bare `flutter build appbundle` for anything that ships: a
  plain build produces an artifact whose crash reports have unreadable frames,
  and nothing warns you until a crash arrives. The two scripts are twins —
  change one, change the other. They refuse to build if the version has
  already been released (`--force` / `-Force` overrides) or if a Sentry token
  is sitting in `.env`, which would ship it inside the app.
- **`./tools/release_ios.sh`** - The App Store equivalent: builds the IPA and
  uploads its Dart symbols and dSYMs to Sentry (token in `.sentry-auth-token`).
  Upload the IPA from that same run with Transporter; symbols only match the
  binary they were built with.
- `flutter pub get` - Install dependencies
- `flutter run` - Run the app (ask user for platform preference first)
- `flutter run -d android` - Run on Android device/emulator
- `flutter run -d chrome` - Run on web browser
- `flutter build` - Build for production
- `flutter analyze` - Static analysis (run regularly during development)
- `flutter clean` - Clean build cache

### Seeding Test Data (store screenshots, empty-screen testing)
A fresh install has empty stats, trophies, Season and ranks. To give a **test account** a believable history, run a DEBUG build with:

```
flutter run -d <device> --dart-define=LB_SEED=true
```

- `lib/debug/dev_data_seeder.dart` (`DevDataSeeder`, hooked from Home) plays synthetic finished runs through `GameEndPipeline`, the same path real games use, so stats, coins, XP, achievements, daily/weekly progress, Season XP and scores all agree and sync to the backend. It sets the high score at the end (never lowers it).
- **Sign in first.** It waits for a signed-in, non-guest account and does nothing for a guest. If it gave up, sign in and relaunch with the define.
- Runs **once per install**. `--dart-define=LB_SEED_FORCE=true` runs it again (adds another batch). `LB_SEED_RUNS` (default 40) and `LB_SEED_BEST` (default 3840) tune it.
- Debug-only by construction (`kDebugMode` + the define), so it is compiled out of release builds; nothing to remove before shipping.
- **Only seed test accounts** — kdstabsystem@gmail.com (tablet) and realjohndoe276@gmail.com (A24) were used for the 7.0.0 store shots. For screenshots without ads, give the account Pro: `dotnet run grant-pro-to-user.cs -- grant <email>` in `snake-classic-backend`.
- Works on any platform the app runs on (Android, iOS, macOS). Replays only come from real games, so play a couple by hand if a shot needs them.
- The Android test devices are shared with other agents: check the foreground app (`adb -s <id> shell dumpsys window | grep mCurrentFocus`) and do not launch over another app.

### Regenerating Icons and Splash (LOAD-BEARING)
- **The launch splash is native and animated** (Dec 2026; `flutter_native_splash` was removed). Android: `androidx.core:core-splashscreen`, `installSplashScreen()` in `MainActivity.kt`, `LaunchTheme` in `values/styles.xml`; Android 12+ plays the animated vector `drawable-v31/splash_cell_s.xml`, Android 7–11 shows the static `drawable/splash_cell_s.xml`. iOS: `LaunchScreen.storyboard` shows `LaunchImage` (the empty board + apple, the animation's first frame), then `NativeSplashOverlay` in `AppDelegate.swift` draws the snake over it with Core Animation. Both stay up until Dart calls `NativeSplash.ready()` (`lib/services/native_splash.dart`, channel `snake_classic/splash`, called from `LaunchLoadingView.initState`, first shown by the launch cover) and leave on a 5 s timeout otherwise. On Android the splash also waits for the engine to report Flutter UI on screen.
- **Android exit = hand-over to the LoadingScreen logo** (Dec 2026): `ready` carries the logo's board rect, the splash S flies onto it (420 ms, `playSplashExit`) and LoadingScreen fades its own logo + title in underneath (`NativeSplashExit.logoFadeIn` mirrors the native timeline: change both). When Home is reached first (usual on a cold start since Dec 2026), LoadingScreen sends `firstScreenLeft` and the mark fades out in place instead of flying over Home. The exit runs on the main thread, which Flutter shares, so **`AdService.initialize()` waits for `NativeSplash.gone`** (main.dart): the AdMob SDK's WebView/JS start-up is ~400 ms of main-thread work on the A24, and before the wait the fade showed 3-6 frames with 80-250 ms stalls. Never start anything that heavy during the exit. LoadingScreen's `_initializeApp()` does NOT wait (A/B on the A24, 2026-12-06, 5+ cold starts each): waiting gave 22-25 exit frames but 5.29 s median to Home; starting right after the first frame gives 19-22 frames, max gap 32-70 ms, and 4.69 s to Home. The first launch after an install is slower for both (17-20 frames). `NormalTheme` must keep `windowDrawsSystemBarBackgrounds` too, or the gesture-bar strip turns black once the splash leaves.
- **On a WARM start the first frame is drawn BEFORE the bootstrap** (Dec 2026, `lib/launch/`; warm = process alive, new activity, `NativeSplash.isWarmStart`; cold starts and iOS keep the splash until the bootstrap is done, because the cover brought Home ~0.1 s later there): `_startApp` mounts `LaunchRoot` with `_LaunchCover` (the LoadingScreen's picture, `LaunchLoadingView`), then runs `_bootstrap()`, then mounts the app under the cover, which goes once LoadingScreen has drawn (`LaunchController.firstScreenDrawn`, 1.5 s fallback). Before this the native splash waited for the whole bootstrap. So nothing the cover builds may touch DI, cubits or the router. `LaunchLook` is a device-only prefs copy of the last theme + language for that frame; Drift stays the owner. `LaunchTrace` prints each step's time in debug and profile builds: `adb logcat -s flutter | grep LAUNCH`.
- **Splash assets come from `python tools/gen_native_splash.py`** (the two vectors and the three LaunchImage PNGs, one geometry). The timeline is mirrored by hand in `AppDelegate.swift`: change both. Nothing rewrites `styles.xml` any more; `android:windowDrawsSystemBarBackgrounds` must stay `true` (Android 15 edge-to-edge). The window background (`NormalTheme`) and the FlutterView background are splash green so no gap flashes black or white.
- **Never put a splash bitmap in an unqualified `drawable/` folder.** Android treats it as mdpi and prescales it by density: the 1290×2796 Miami backdrop became ~109 MB on xxhdpi phones, over the 100 MB canvas limit, and crashed the app on launch on every Android 11-and-older xxhdpi+ device (SNAKE-CLASSIC-FLUTTER-23, fixed in 8.0.4). The splash is all vectors now; a bitmap would go in `drawable-nodpi/` only. Android 12+ never shows the pre-12 splash, so modern test phones can't reproduce this.
- `web/index.html` still carries the static splash markup the old generator wrote; it is plain HTML/CSS and works without the package.
- `@mipmap/launcher_icon` is the app icon; **`@mipmap/ic_launcher` is not an icon at all any more** — the status-bar icon is `drawable/ic_notification`, a white-on-transparent glyph, because Android renders a small icon from its alpha alone and a colour icon arrives as a white blob.
- `dart run flutter_launcher_icons` owns `values/colors.xml`. Hand-written colours go in `values/colors_brand.xml` or they get overwritten.
- The Android 12+ splash icon is cropped by the system to a circle 2/3 the 288 dp box wide (192 dp). The Cell S board is 126 dp, so its corners sit 89 dp from the centre, inside the circle. Keep any new mark inside it.
- Every splash asset is true alpha over the `#0F380F` window colour. Delivered "transparent" artwork must be checked by compositing over magenta — matte fringing and inverted drop shadows are invisible on dark green.

### Development Workflow
- Run `flutter analyze` regularly to catch issues early
- Always ask user before running the project on specific platforms
- Prefer Android for testing unless user specifies otherwise

### Libraries to Consider
- **Audio**: `audioplayers` or `just_audio` for sound effects
- **Storage**: `shared_preferences` for high scores
- **Animations**: Flutter's built-in animation framework
- **State Management**: `provider` or `riverpod`
- **Particle Effects**: Custom implementation or `flame` particles

### Asset Structure
```
assets/
  audio/
    - background_music.mp3
    - eat_sound.wav
    - game_over.wav
    - click.wav
  images/
    - snake_head.png
    - snake_body.png
    - food_apple.png
    - background_textures/
  fonts/
    - game_font.ttf
```

### Performance Targets
- Maintain consistent 60FPS during gameplay
- Smooth animations and transitions
- Responsive touch controls (<50ms latency)
- Fast game state updates
- Efficient memory usage

### Ad Load Diagnostics (`ad_load_stats`)
`lib/services/ads/ad_load_stats.dart` (`AdLoadStats`, held as `AdService.loadStats`) counts every ad request and its outcome for the session, per format, and sends ONE Firebase Analytics event per format, `ad_load_stats`, when the app is backgrounded (`AdService.markBackgrounded`). It exists because AdMob reports only a match rate, never the reason (most banner requests came back empty in Oct 2026), and the app's logs do not reach Sentry.
- Params: `format`, `requests`, `filled`, `failed`, `refresh_ok`, `refresh_failed` (auto-refreshes of a banner already on screen, which keeps its old creative when one fails), `codes` (`code:count`, most frequent first: `3` no fill = demand, `2` network, `1` invalid request / `0` internal = our request), `last_error`.
- Every new ad load path must report `requested` / `filled` / `failed` to it, or the numbers stop adding up to AdMob's request count.
- Aggregated on purpose: an event per failure would be ~200K events a month from banners alone.
- Registered 2026-10-14 as GA4 custom definitions (property `snake-classic-2a376`, Admin → Data display → Custom definitions; Firebase's own page no longer hosts them). Dimensions: `app_ad_format` (param `format`, shared with `ad_revenue`), `ad_failure_codes` (`codes`), `ad_last_error` (`last_error`). Metrics: `ad_requests`, `ad_filled`, `ad_failed`, `ad_refresh_ok`, `ad_refresh_failed`. A new param needs its own definition before it shows in reports, and only from that day on.
- **Why its fill rate is lower than AdMob's match rate**. `requests` counts every load the app sends: the startup preload, each retry in the backoff (`_loadRetryDelays`, up to 5 per format until a re-arm), the reload after every show, and App Open's one request per session (held up to 4 h, shown rarely). AdMob's match rate also counts banner auto-refreshes, which here sit in `refresh_ok` / `refresh_failed` and not in `requests`. So compare `filled / requests` with itself across releases, not with AdMob. Averages over a window that spans a release mix builds: `failed` per event fell from ~5 to ~2 when 7.4.x shipped (Oct 27, startup stagger and shared banner backoff).

### Ad mediation (Unity Ads, Liftoff Monetize)
> **Liftoff Monetize was removed on 2026-11-30** (owner): it earned too little to keep. The adapter is out of pubspec, Liftoff is paused in all 8 Snake mediation groups and both Snake apps are archived on publisher.vungle.com. Ignore the Liftoff steps below (Ad Inspector, frameworks, single-source tests): an iOS build no longer contains `LiftoffMonetizeAdapter` / `VungleAdsSDK`. Its SKAdNetwork IDs can stay in Info.plist (harmless). Unity stays: it is worth keeping. Exact figures: private backend repo, `docs/private/AD_NUMBERS_FROM_APP_REPO.md`. **Never put click rates, eCPM, match rate, request or impression counts in this public repo** (Google's publisher terms treat them as confidential; earnings are fine).
Added 2026-11-13 after the November audit found AdMob Network was the only bidder: the three partners were "Active" in AdMob but had 0 ad-unit mappings, so they never bid.
- **App side:** `gma_mediation_unity` and `gma_mediation_liftoffmonetize` in pubspec; from 8.0.0 also `gma_mediation_meta`, `gma_mediation_mintegral` and `gma_mediation_inmobi` (Mintegral's Android SDK comes from its own Maven repo, listed in `android/build.gradle.kts`). Pangle was removed: it only accepts registered companies. **AppLovin is not integrated:** its publisher account showed "disabled, can't be reactivated" on 2026-11-13, most likely because it sat idle (0 mappings on every app). If AppLovin support reinstates it, add `gma_mediation_applovin` back (built against the same google_mobile_ads version) and map its units; it bids on interstitial, rewarded and App Open, not banner. No Dart code: the adapters register themselves, and GDPR consent reaches them through the UMP/TCF signal `AdService` already collects. Each adapter is built against one `google_mobile_ads` version (its CHANGELOG says which); bump them together or the build can break.
- **Formats by network (bidding):** Unity: banner, interstitial, rewarded. Liftoff: all formats, but rewarded interstitial needs Liftoff's account manager to enable.
- **Console side:** each network needs the app and one placement per format in its own dashboard, then AdMob → Mediation → Bidding sources → (network) → Ad unit mapping for every Snake Classic ad unit (Android and iOS), then the network added as a bidding source in each mediation group, and its lines in the website's `app-ads.txt`. Verify with AdMob Ad Inspector on a registered test device; watch AdMob → Reports → Mediation for a week.
- **Current state:** see `docs/AD_MEDIATION_PARTNERS.md` (IDs, what is live, what is pending). It starts with a quick-status table covering every partner: the SDK networks, the no-SDK Open Bidding exchanges (Index Exchange applied and Magnite filled in on 2026-11-16, more queued), the app inventory those sign-up forms need, and the plan for Meta / Mintegral / Pangle. Keep that table current whenever a partner's status changes. Android ships the adapters from 7.6.0+74. iOS was built and checked on macOS on 2026-11-13 (steps 1–4 below); the real-device Ad Inspector and consent checks (steps 5–6) are still open.

#### macOS session: the toolkit (written 2026-12-29, Windows)
**`docs/MACOS_TOOLKIT.md`**: autopilot and every test switch, seeding a test account, App Store screenshots in each language, and how to choose keywords. Read it before any screenshot, video or App Store text work.

#### macOS session: READ FIRST — Race Your Best (written 2026-12-26, Windows)
**This repo is public.** The steps are in the private backend repo: pull `snake-classic-backend` and follow `docs/private/MACOS_RACE_YOUR_BEST.md`. Put plans, dates, account details and money figures there, not here.

#### macOS session: READ FIRST — App Store privacy answers + next iOS build (written 2026-12-26, Windows)
**State on 2026-12-26:** iOS **9.5.1 (104)** is live. Android 9.5.1 is build 105. Master also holds the player feedback work (see "Player feedback, controls check and missed touches"), **not released on either store**; pubspec stays at 9.5.1+105 until the owner asks for a version bump.

**1. App Store privacy answers: DONE 2026-12-29, live.** Both types below were added, and Name and Email no longer say advertising or tracking. Original task: show the owner the exact changes and get their OK before publishing. Full table and reasons: `docs/STORE_PRIVACY_FORMS_2026-12.md`.
- Add **User Content: Customer Support** (App Functionality, Analytics), linked to the user, not used for tracking. This is the "Tell us what's wrong" message, sent with the phone model.
- Add **User Content: Gameplay Content** (App Functionality), linked, not used for tracking: scores, progress and matches on our server.
- **Check "Contact Info" under "Data Used to Track You".** We don't give email addresses to ad networks, so it looks wrong. Open the answer, see what is ticked, and tell the owner before changing it.
- Compare the other answers with the app. Google Play's form was wrong for a long time ("no data collected") and was only corrected on 2026-12-26.
- The privacy policy is 2.2 since 2026-12-26 (in-app `assets/legal/PRIVACY.md`, same text on legal.pranta.dev once the owner deploys it). The legal version stays 3.0, so nobody is asked to accept again.

**2. Next iOS build (only when the owner asks; it needs a new version and build number).**
- `git pull`, `dart run build_runner build --delete-conflicting-outputs` (Drift is on v27), `flutter clean`, `flutter pub get --enforce-lockfile`.
- `device_info_plus` is new: commit the updated `Package.resolved`.
- The owner deploys the backend first. Before that, messages wait on the phone (up to 30 days) and nothing is lost.
- Simulator checks, Classic theme:
  1. Send a message from Settings → Help and from the pause sheet. The keyboard must stay open in the pause form, on iPhone and on iPad in portrait and landscape.
  2. Send one offline, then go online: it arrives on the dashboard's Feedback page, with the model as `iPhoneNN,N`.
  3. The pause link fits: under STORE · GO PRO in portrait, under the run card in landscape.
  4. The controls check ("How do the controls feel?") must NOT show: `controls_check_enabled` is off.
- Never tie the feedback form to the store rating.

**When done:** mark each part done here, then ask the owner before committing and pushing. No co-author lines and no Claude/model names in commits.

#### Windows session: READ FIRST — Android 9.5.1 needed (written 2026-12-25, macOS) — DONE: 9.5.1+105 sent to Play 2026-12-25
**Owner's call (2026-12-25): Android gets this fix too, as 9.5.1.** iOS took build 104 (`9.5.1+104`), so **Android 9.5.1 must be build 105 or higher**. Let 9.5.0+103 finish its Play review first; ask the owner before sending 9.5.1.
- **The bug (shared Dart, in 9.5.0+103):** the strip under the board overflowed in fr / es / it / pt with large system text (power-up label beside "REWIND READY" and a long "TAILLE 128 · FULGURANTE"). Fix in `lib/widgets/lb/lb_game_hud.dart` (`_FitLine`): one-line labels shrink to fit, `LEN · SPEED` takes at most half the strip. Meant to change nothing in English at normal text size; have a quick look at the strip on the A24 and the tablet in landscape.
- Tests: `test/widgets/text_scale_test.dart` now pumps every power-up in every language, phone strip and tablet landscape column.
- **Worth a look for a later version (seen on the simulator, debug build, slow Mac):** after the startup rework, Home first shows best 0 and 50 coins, then the real numbers once the cubits have read Drift. Check how long it lasts on the A24 in release.
- **Debug builds on a slow simulator can freeze on the splash:** Sentry's app-hang tracker deadlocks when `options.debug` is on. Release is not affected (debug is off there). To test, set `options.enableAppHangTracking = false` locally and don't commit it.

#### macOS session: ship iOS 9.5.0 (written 2026-12-25, Windows) — DONE as iOS 9.5.1 (104), submitted to App Review 2026-12-25 (Waiting for Review)
> **What was done (macOS, 2026-12-25):** shipped as **9.5.1 (104)** instead of 9.5.0 (owner) with the label fix above. What's New = the 9.5.0 blocks plus the "coins always show in full" bullet, 10 locales. New pt-BR and es-MX keywords set as listed below. The live lists had already changed since the "Before" lines, so the owner was asked and chose the new lists; replaced: pt-BR `cobrinha,serpente,retro,classico,offline,multijogador,torneio,1v1,pixel,neon,rapido,anos90,comer`, es-MX `culebrita,viborita,vivorita,culebra,gusano,clasico,retro,offline,sin,internet,torneo,1v1,pixel,juego`.
> **Checked on simulators** (iPhone 17e, 17 Pro Max, Air, iPad Air 13 portrait): startup, brand-new install online, themed start, French start, every power-up and hint, diet berry, mode suggestion, Store → Pro. **Not checked:** iPad landscape by eye, first launch offline, the berry sound, a real iPhone.
**State on 2026-12-25:** Android **9.5.0+103** (commit `dc54251`) was submitted for Play production review (full rollout); Android 9.4.0+102 is live. iOS is live on **9.3.0 (101)**, so the next IPA carries everything from Android 9.4.0 and 9.5.0. **Ask the owner before building, before the upload and before submitting for review.**

**Build**
1. `git pull`, `dart run build_runner build --delete-conflicting-outputs`, `flutter clean`, then `flutter pub get --enforce-lockfile` (Flutter 3.50.3, as on Windows).
2. Build number 103 is Android's. Use the next free one: check pubspec on master first, then bump only the build number (`9.5.0+103` → `9.5.0+104`), commit and push. Android then continues from the number after that.
3. `./tools/release_ios.sh` (IPA + Sentry symbols), after the checks below.

**What is new for iOS since 9.3.0 (shared Dart)**
- Gameplay round (`docs/FEATURES_PLAN_2026-12.md`, "Gameplay round"): pickups show what they did, one-line hints under the board (3 times each), first power-up at ~12 s, a power-up at each level-up, Speed Boost pays 2x, softer walls in the first 5 games, a mode suggestion on game over. New sound `assets/audio/lb/sfx/eat_berry.wav`.
- Startup rework: see the next section, its iPhone check is still open.
- Home coin count no longer clipped with larger text. More Games lists 7 games, all live on the App Store on 2026-12-24 (Screw Out has its own iOS icon).
- Pro sale label: Android only, nothing should show on iOS.

**Simulator checks (iPhone SE, a big iPhone, iPad portrait + landscape), Classic theme**
1. The startup checks in the next section.
2. Pickups: debug build with `--dart-define=LB_POWERUP_CYCLE=true` brings every power-up in turn. The hint line must be readable in full on the SE and in iPad landscape (there the length / speed readouts sit on their own line), also in a long language such as French or Polish.
3. Diet berry: the lost segments turn blue and shrink away one by one, and the berry sound plays.
4. Game over after the 5th or 6th Classic run: the mode suggestion takes the NEXT UP card's place and nothing is pushed off screen.
5. Store → Pro shows no sale strip or "40% OFF" badge.

**What's New for App Store Connect:** the 9.5.0 Play blocks in `store_listings/release_notes.md` per locale (en-US, ar, es-MX ← es-419, fr-FR, hi, it, pl, pt-BR, ru, tr); nothing in them is Android-only. You can add the "coins always show in full" bullet from `store_listings/release_notes_9.4.0.md`. Don't claim "comes back faster when you reopen it": that part is Android only.

**New keywords for this version (owner OK, 2026-12-25):** keywords can only change with a new version, so set these in ASC version 9.5.0 before submitting. First compare each with what is live in ASC: if the live list differs from the "Before" line in `store_listings/ios_metadata.md`, or the app name / subtitle already has the added words, tell the owner instead of overwriting.
- pt-BR: `cobrinha,antigo,serpente,retro,classico,offline,multijogador,torneio,1v1,pixel,casual,rapido,anos90`
- es-MX: `viborita,culebrita,culebra,clasico,retro,offline,sin,internet,torneo,1v1,pixel,casual,gratis,antiguo`
- Leave the iPhone screenshots alone: the product page test "Painted themes vs classic green" is still running (no result yet on 2026-12-25; its 90 days end about Feb 22, 2027).

**When done:** mark this section and the startup section done, commit, push. No co-author lines and no Claude/model names in commits.

#### macOS session: READ FIRST — check the new startup on an iPhone (written 2026-12-22, Windows) — DONE on simulators 2026-12-25 (offline first launch and a real iPhone still open)
Startup was reworked on 2026-12-22 (`lib/launch/`, `main.dart`, `loading_screen.dart`, `native_splash.dart`; see "Regenerating Icons and Splash"). It was tested on Android only (Galaxy A24, Tab A9+). **The iPhone version still needs a quick look before release** (owner: keep this note for iPhone and any future macOS version).
- What changes on iOS: the database opens alongside Firebase and `.env`, and the loading screen has no fixed pauses, so Home can be ready before the splash animation ends. The early launch cover and `firstScreenLeft` are Android-only (`NativeSplash.isWarmStart` is always false on iOS).
- Check on an iPhone, and on an iPad if one is around:
  1. Fully closed start: the snake splash hands over cleanly, with no logo hovering over Home and no blank flash.
  2. Brand-new install (delete the app first): straight to Home, online and in airplane mode.
  3. A non-Classic theme and a non-English language: right colours and language from the loading screen on.
  4. Home with larger system text: the coin count is not cut off (fixed 2026-12-22).
- If the logo does hover over Home on iOS, the fix belongs in `NativeSplashOverlay` in `AppDelegate.swift` (Android's version: `splashLogoGone` in `MainActivity.kt`).
- A future macOS (desktop) version needs the same four checks. It has no native splash, so make sure the first frames aren't blank.

#### macOS session: READ FIRST — ship iOS 9.3.0 (written 2026-12-17, Windows) — DONE: submitted 2026-12-17
> **Done on macOS 2026-12-17 (owner's calls):** Flutter upgraded to **3.50.3** on the Mac. iOS 9.2.0 (99) was **pulled from App Review** (owner asked to replace it, overriding "leave it alone"), the same ASC version renamed **9.3.0**, and build **9.3.0 (101)** (commit `a2044465`, symbols uploaded) **submitted 2026-12-17 (Waiting for Review)**. `pubspec.lock` kept as committed (Android's): `pub get` on 3.50.3 wanted to bump 69 packages incl. google_mobile_ads 9.2→9.3, reverted with `--enforce-lockfile`. analyze clean, 1,603 tests passed. What's New in all 10 iOS locales = the 9.3 block followed by the 9.1 bullets (iOS players are still on 9.0.0); "Christmas board" kept (ships before Jan 1). **The simulator checks below were NOT run** (owner asked for the IPA first): check them on the live build.
**Android 9.3.0+100** (master `3491326` and earlier) was sent to Play production review on 2026-12-17 (full rollout). iOS **9.2.0 (99)** is still in App Review: leave it alone, let it go live. Then ship the same Dart code on iOS as **9.3.0 (101)**: build 100 is Android's, so the iOS build number must be **101 or higher** (bump only `+100` → `+101` in pubspec on the Mac, commit, push; do not change the Android 9.3.0+100 history). Ask the owner before the upload and before submitting for review.

**What 9.3.0 adds (all shared Dart, so all apply to iOS):**
- **48 dp tap targets**: header back button, Home gear / avatar / coins / gift pill / mode arrows, pause-sheet text links, the game-over reminder X, theme preview close + tabs. Taps just outside the drawn button now hit it. Check on the smallest iPhone simulator (SE) that nothing overlaps: Home header + coins row and the mode row under PLAY.
- **Game over**: the full ~3 s reveal only in a player's first three games ever, a ~1.2 s one after (`GameOverBeatSheet(short:)`); either the "Remind me tomorrow" row or NEXT UP, never both.
- **Calmer repeats**: Home tiles animate only on the first Home of a session; resume countdown 3 × 450 ms; a bought Store card pulses once (`LBClaimPop`).
- **Motion**: skeleton rows on Ranks and Tournaments while loading; the pause sheet grows from the pause button and Settings grows from the Home gear (RTL mirrored).
- **Pro tab copy**: perks say outcomes; a "Rather pay once?" line shows only while Remove Ads is on sale. **On iOS it stays hidden** because `forced_ads_ios` is false (and the App Store Remove Ads product is off sale). The new store-rating line reads game tuning `pro_rating_android` and is **Android only by design**: no iOS rating line.
- **Themes**: no outline ring on snake segments on any theme (owner); Sleighther board lights are dimmer and off the playfield; Sleighther candy stripes are 3 segments wide and rose, not white (1-segment red/white bands strobed on a long fast snake).
- **Ads**: the spare banner is not requested while a run is on screen (it cost ~8 dropped frames at game start on the A24). With `forced_ads_ios` off iOS shows no banner anyway.
- Day-7 bonus theme asks before it goes on (TRY IT / LATER).

**Simulator checks before the IPA** (iPhone SE + a big iPhone + iPad): play 4+ games and see the short game over from game 4; Ranks / Tournaments skeleton then list; pause sheet and gear → Settings open smoothly; Store → Pro shows the new perk lines and NO rating line and NO "Rather pay once?" line; Sleighther board (theme free until Jan 1): no strands over the playfield, presents stand out, rose bands.

**What's New for App Store Connect**: use the 9.3.0 Play blocks in `store_listings/release_notes.md` per locale (en-US, ar, es-MX ← es-419, fr-FR, hi, it, pl, pt-BR, ru, tr). They mention nothing Android-only. If 9.3.0 can't reach iOS before Jan 1 2027, drop the "Christmas board" bullet (Sleighther is gone by then).

**When done:** mark this section done here and in `store_listings/release_notes.md`, commit, push. No co-author lines and no Claude/model names in commits.

#### Windows session: READ FIRST — layout changes made on macOS for 9.0.0 (written 2026-12-13)
The macOS session changed shared layout code while shipping iOS 9.0.0 (97). **Before you deploy the next Android version, check every changed screen on a phone AND a tablet (portrait, and landscape on the tablet).** What changed:
- `lib/screens/home_screen.dart`: **portrait on tablets**, PLAY and the six tiles now grow into the spare rows (tiles up to 6 cells, PLAY up to 10 rows and 18 wide) instead of leaving empty bands. Guarded by `context.isTablet`, so phones should be unchanged: confirm that. **Landscape**: the tiles fill the height (cap raised from 5 to 9 cells), PLAY grows to match the tile column, and the whole block is centred vertically under the header (a 4:3 iPad used to leave the bottom half empty). **Type on tablets:** `_tabletType()` scales Home's text 1.4x on tablets (header, YOUR BEST, mode row, hint, tile titles and subtitles; coins 1.2x because they share a row with YOUR BEST), and the best-score digits grow from 5 to 7 rows (they scale down to fit the column). Phones get 1.0.
- **Owner, 2026-12-13 (important): test Home with ads ON** (a real test banner showing, not `LB_FAKE_REMOVE_ADS`) on a phone and on a tablet in portrait and landscape: the banner must not overlap or squeeze the tiles, PLAY or the hint line. The macOS session does this on iOS before the 9.0.0 IPA; Windows does the same on Android before the next Play release.
- `lib/screens/game_over_screen.dart`: the landscape two-column layout is centred vertically instead of top-aligned.
- `lib/widgets/joystick_controls.dart`: the idle stick hint is bigger ("PUSH TO STEER" 11→15, "Slide up, down, left or right" 10→13, icon 3.4→4.4). Check it fits on a small phone and in every locale (it sits in a `FittedBox`, so it scales down).
- `lib/services/notification_service.dart`: iOS only, the launch notification prompt is removed (the Darwin request flags were hardcoded to true). No effect on Android.

**Next release (owner, 2026-12-13), not 9.0.0:** on the Level-up dialog ("NICE"), offer a rewarded ad that doubles the level's coin reward: claim the coins, or watch an ad to double them, the same pattern as the daily bonus "CLAIM 2× — WATCH AD" and the game-over "2× COINS · AD". Hidden for Pro / Remove Ads, like the others.

#### Windows session: READ FIRST — forced-ads switch per platform (written 2026-12-15, macOS) — TEST ANDROID ON A DEVICE BEFORE THE NEXT AAB
**Update 2026-12-15 evening (macOS, owner's call):** the backend migration `AddTelemetrySessionForcedAds` is **applied to production** (run from the Mac; the owner deploys the backend code himself). iOS 9.1.0 (98) was **pulled from App Review** and the same ASC version renamed **9.2.0**; build **9.2.0 (99)** (master with the forced-ads switch + iOS rating prompt) was built, its symbols uploaded, and **submitted to App Review on 2026-12-15 (Waiting for Review)** in its place; the backend is deployed (owner). Once 9.2.0 is live on iOS, the owner can flip `forced_ads_ios` off. Master is now `9.2.0+99`: **Android's next AAB must use a higher build number (100+)** and also ship as 9.2.0 or later. Step 1 below is now only "check the dashboard pages once the owner's deploy is live".
**2026-12-17 (Windows):** Android ships as **9.3.0+100** (owner: first 9.2.1, then 9.3.0 to carry the UX round), built on Flutter 3.50.3; pubspec bumped, Play notes in `store_listings/release_notes.md`. Android device test (step 2) PASSED on 9.2.1+100 (A24 + Tab A9+, 2026-12-17); the 9.3.0 UX round (design-laws review, shorter repeat game over, motion polish, Pro tab copy with the `pro_rating_android` tuning knob, Sleighther board lights, no segment outlines) was device-checked on the same two devices on 2026-12-17. AAB built 2026-12-17 and **sent to Play production review the same day** (full rollout, managed publishing off, notes in 11 languages); the dashboard row for `pro_rating_android` is pushed to backend master (deploy pending).
**What changed (app `master`, backend `3994afb`):** see "Forced ads switch per platform" below for the full rule. In short: two game-tuning switches, `forced_ads_ios` and `forced_ads_android`, both default ON, so nothing changes for anyone until the owner flips one on the dashboard. The owner's plan is to turn **iOS** off (iOS ads earned ~$1 a month); **Android stays on** (main income).
**What macOS already did:**
- App: the switch in `GameTuning` + `AdService` (banner row, interstitial, game-over ad, App Open), the Remove Ads card hides when its platform is off, GA4 user property `forced_ads`, telemetry `forced_ads`. `flutter analyze` clean, full `flutter test` passed (1,588 + the new tests).
- iPhone simulator, debug build with real test ads (`LB_FAKE_FREE`): **switch off** (`LB_FORCED_ADS_OFF`): no banner or empty strip on Home, Store (Pro tab: no Remove Ads card), Versus, Daily, Season, Ranks, Settings, Stats, Trophies, Replays, Weekly, Tournaments, Friends, How to play, the game screen (insets right) and game over (no "Short ad before your next game"); AGAIN on the second game went straight into play (no interstitial); every rewarded offer still showed (daily 2x, revive WATCH AD, +25 coins, Season +50 XP, free power-up). **Switch on:** Home, game and game over show the test banner exactly as before, plus the SHORT AD notice. The iPad was not re-run (the simulator kept crashing after a macOS update); the banner-less tablet layout is the same path Pro / Remove Ads tablets already use.
- Backend + dashboard: telemetry column + migration `20261215132757_AddTelemetrySessionForcedAds`, admin endpoint `GET /api/v1/admin/ads`, dashboard **Ads** page, both switches on the Game tuning page (Android row with a red caution). Backend tests 751 passed; dashboard check / lint / 67 tests passed. **Not deployed yet.**
- App Store Connect: the Remove Ads IAP is **removed from sale** (owner, 2026-12-15).
**What Windows must do, in order (the owner OK'd redeploying):**
1. **Deploy the backend** (`3994afb` or later) so the migration runs; then open the dashboard's Ads page and Game tuning page and check both load. The app's `forced_ads` field is ignored until this is live.
2. **Android device test BEFORE building the AAB** (A24 + Tab A9+, release-like build with test ads, `--dart-define=LB_FAKE_FREE=true` on a Pro account): with the switch ON (default), Home, game, game over, Store, Versus lobby and a few Settings screens must show banners exactly as 9.1.0 does, the game-over SHORT AD / interstitial cadence must be unchanged, and App Open must still show on resume. Then once with `--dart-define=LB_FORCED_ADS_OFF=true` (debug) to see the banner-less layouts on a phone and the tablet (portrait + landscape). **If anything about Android ads looks different with the switch ON, stop and tell the owner.**
3. Build the AAB only after step 2 passes. Never touch `forced_ads_android` without the owner.
4. GA4: nothing to do, the user-scoped custom dimension `forced_ads` was registered by the macOS session on 2026-12-15.
5. The owner flips `forced_ads_ios` to false on the dashboard **only once the next iOS build (after 9.1.0) is live**; 9.0.0 / 9.1.0 ignore it. The macOS session builds that IPA (it also carries the iOS rating-prompt change, `8b8b0c0`).

#### Windows session: READ — iOS 9.1.0 (98) submitted; Sleighther App Store event blocked on a deep link (written 2026-12-15, macOS)
- **iOS 9.1.0 (98)** was built from master (`56c3c05`) and sent to App Review on 2026-12-15 (Waiting for Review). What's New in all 10 iOS locales (`store_listings/release_notes_9.1.0_ios.md`; the perk draft is left out because it is behind the 50/50 `perk_draft_v1` experiment). Screenshots and app previews carried over from 9.0.0.
- **The App Store in-app event "Sleighther winter theme 2026" is created but NOT submitted** (owner: skip it for now). Everything is filled in: English + 9 locales, both images, Dec 17 – Jan 1 23:00 UTC, all countries, Special Event, no IAP needed. App Store Connect refuses it with **"Event deep link is required"**, and **the app handles no deep links at all**: iOS `Info.plist` has only the Google sign-in URL scheme, there are no associated domains and no Dart link handling.
- **To unblock it (next release):** add a deep link the app actually opens, e.g. a custom scheme `snakeclassic://store/themes` (iOS `CFBundleURLTypes` + Android intent filter + a Dart handler such as `app_links` that routes to Store → Themes, reusing the `nav_route: store_themes` notification routing). Universal links (`https://snakeclassic.pranta.dev/...` + `apple-app-site-association`) are the nicer option. Once a build with it is live on iOS, the macOS session sets the event's deep link and submits it. Apple reviewers open the link, so it must work in the live build; never point it at a link the app ignores.
- The Sleighther window ends Jan 1 2027. If the deep link can't ship and be approved on iOS well before that, drop the event for this year and reuse the work for the next seasonal theme.

#### macOS session: Sleighther App Store in-app event (written 2026-12-15) — BLOCKED (see the Windows note above)
The owner approved a free Christmas push on 2026-12-15. The Play promotional content event "Sleighther winter theme 2026" (Dec 17 – Jan 1, all countries) was submitted from Windows the same day.
- **Your job:** create the matching App Store in-app event in App Store Connect.
- **Where everything is:** `store_listings/app_store_events/sleighther_2026/README.md`. It has every field with Apple's character limits, plus both images (1920×1080 card, 1080×1920 details).
- **Submit only with the owner's OK.** The event goes through App Review on its own, separate from any app version.
- **Paid installs are off until the Dec 27 readout** (owner).

#### macOS session: ship iOS 9.0.0 (97) (written 2026-12-13, end of day) — DONE: submitted 2026-12-13 23:01
> **Submitted together on 2026-12-13:** iOS 9.0.0 (97) + the Remove Ads IAP (Waiting for Review), with 8 new screenshots per device in 9 locales, app previews (iPhone 6.5" + iPad 13") in all 10 locales, new en keywords and subtitle "Offline Game, Online 1v1 Duel", and the new age-rating answers (Location Sharing: No, Dating: No). The build also fixes the iOS launch notification prompt (`notification_service.dart`: the Darwin request flags were hardcoded to true) and carries the tablet layout changes listed in the Windows note above. iPadOS 26 does not allow programmatic rotation in the simulator: ask the owner to rotate it. The steps below are kept for reference.

**State on 2026-12-13:**
- **Android 9.0.0+97** (commit `16d7f8b`) was sent to Play review on 2026-12-13 at full rollout, together with a new keyword listing and localized screenshots (one submission, 88 changes).
- **Android 8.5.0+96** went live on Play 2026-12-11.
- **iOS is still on 8.4.1 (95).** iOS 8.5.0 was never built. The next IPA is **9.0.0 (97)**, built from master, and it carries everything listed below. **Master is already at 9.0.0+97:** don't bump it. Ask the owner only if ASC refuses build 97.

**Do these in order. Ask the owner before every upload, every App Review submission and every price change.**

1. **Remove Ads IAP first (iOS does NOT have it yet).**
   - Play has had it since 2026-12-11. The iOS app's code already sells it, but App Store Connect has no product.
   - Follow "macOS session: Remove Ads IAP for the App Store" below in full:
     - Non-Consumable `com.pranta.snakeclassic.remove_ads`, $2.99, plus regional prices.
     - Localization and a review screenshot of Store → Pro.
   - It is the first IAP of its kind, so it must be attached to the 9.0.0 version and submitted with it.
   - If it can't be created, remove the Remove Ads bullet from every iOS What's New.
   - Without the product, the Store → Pro card shows no price on iOS. Purchases verify once the product exists, because the backend is already deployed.
2. **Sync and build.**
   - `git pull`
   - `dart run build_runner build --delete-conflicting-outputs`
   - `flutter clean && flutter pub get`
   - `./tools/release_ios.sh`: builds the IPA and uploads Sentry symbols.
   - Commit any `Package.resolved` changes.
3. **Simulator checks.**
   - Run the 8.5.0 checks below: the Remove Ads card, My Stats, the daily bonus 2× popup, offline "Couldn't load", and the Home gear opening Settings.
   - Then the 9.0.0 items in the list after these steps.
   - Then the notification checks.
   - On an iPad simulator, check landscape.
4. **App Store Connect, version 9.0.0.**
   - **What's New:** use the 9.0.0 Play blocks in `store_listings/release_notes.md`, per locale. That file's "App Store Connect — What's New (iOS)" section says when to drop the Remove Ads bullet or the landscape claim.
   - Pick build 97, attach the Remove Ads IAP, and submit only with the owner's OK.
5. **App Store screenshots, localized (new 2026-12-13).**
   - Play now has its own screenshots in all 11 listing languages, captions translated. The App Store still shows English captions everywhere.
   - **Rendered Play files:**
     - Phone: `play_store_screenshots/<lang>/`.
     - Tablet: `tablet_play_store_screenshots/{7-inch-1080x1920,10-inch-1440x2560}/<lang>/`.
     - Languages: ar, es, fr, hi, it, pl, pt, ru, tr. The English set is in the parent folders.
   - **Do not upload those files to the App Store.** They are Android captures at Play sizes, and the App Store must not show Android UI. Use the same captions on iOS captures instead.
   - **Generator workflow:**
     - Captions per language are in `tools/store_shots/captions_2026_12.json`.
     - `make_localized_jobs.py` turns the English jobs files into `tools/store_shots/localized/jobs_*_<lang>.json`.
     - A job with a `"lang"` key has its caption drawn by headless Chrome, so Arabic is shaped right-to-left and Hindi's Devanagari renders. On macOS the generator finds `/Applications/Google Chrome.app` itself; set `CHROME` if Chrome is installed elsewhere.
   - **Steps for iOS:**
     1. Capture iPhone 6.5" (1284×2778) and iPad 13" (2064×2752) on the simulators. Use `--dart-define=LB_AUTOPILOT=true` for gameplay, on the Pro test account so there are no ads.
     2. Write iOS jobs files in the same shape as `jobs_play_2026_12_phone.json`: `ios_status_bar: false`, no crops, and **no** `STORE_SHOT_PLAY=1` (that variable is the Play 9:16 canvas).
     3. Make per-language copies the way `make_localized_jobs.py` does, with the same captions.
     4. Upload per App Store locale. App Store locales differ from Play: es-MX uses `es`, pt-BR uses `pt`, and en-GB and en-US use English.
     5. Keep the order: classic green first, painted themes from slot 4, no Sleighther.
   - Check the iPad captions fit. That canvas is wider than any Play size.
   - Screenshots can change only while a version is editable, so do this inside the 9.0.0 version before submitting. If time is short, ship 9.0.0 with the current screenshots and do this in the next version.
6. **Listing text (optional, with the owner's OK).**
   - Play's full descriptions were keyword-tuned on 2026-12-13: `store_listings/<lang>.md`, with "snake game" ≈1.5M monthly searches as the main term.
   - The App Store ranks on name, subtitle and the 100-character keyword field, not the description. Follow `store_listings/ios_metadata.md` / `ios_aso.md` and don't paste Play text into the subtitle.
   - The descriptions can borrow the new Play wording: 11 themes, the tablet line, and the Remove Ads paragraph, but only once the IAP exists.
   - Never use "Nokia" / "Xenzia".
7. **Record what you did.** Mark these steps done here and in `store_listings/release_notes.md`. Commit and push to master. No co-author lines and no Claude/model names in commits.

**New in 9.0.0 beyond the list below** (commit `7b99280`, device-tested on Android 2026-12-13; shared Dart, so it applies to iOS):
- A swipe on Home never starts a run. Only a tap on PLAY does (owner's rule). The Home snake treats PLAY as a wall (`HomeSnakeTarget.opens: false`). Check it on the simulator: swipe up across PLAY, and no game should start.
- No layout jump when the banner loads, for free or Pro players. The banner space is reserved only once entitlements are known (`PremiumState.entitlementsKnown`), and the adaptive banner size is prewarmed on the loading screen.
- Account switch clears the leaderboard cache, Home readouts, daily challenges and battle pass. Google link fallback reuses the picked credential. No GO PRO on the pause sheet for Pro. The sign-in sheet is titled "Save your progress".

What changed since 8.4.1 (commit range `c2ed3c1..master`):
- **8.5.0 (Android: in Play production review 2026-12-11):** Remove Ads one-time purchase, Tournaments → My Stats loads (fresh ID token re-mint), daily bonus 2× ad shows once ads are ready, Home gear opens Settings (menu sheet gone; Settings starts with YOUR GAME), offline screens say "Couldn't load" + TRY AGAIN instead of empty lists.
- **Game over:** the CONTINUE/REVIVE window is 11 s (was 8 s, buttons only take taps after ~2.7 s); the tile reads REVIVE · WATCH AD and greys to TIMED OUT.
- **Versus bot matches** (`c323345`): a match against the house bot is played on the phone (Dart port of the server rules) and reported at the end; opt-in 2× COINS ad after a win. Experiment `versus_rookie_v1` is live. Test on the simulator: wait 30 s in Quick Match for the bot, play it, check the win screen offers 2× COINS.
- **Controls:** new installs start on the floating stick; every control choice has a tag chip (Classic / Precise / Relaxed / gold Creator's favorite).
- **Calmer icons and type** (`2c53bb4`): line icons, mono display type, 16 dp edges, 8 dp gaps, How to play rewritten. Every screen looks different from 8.4.1: re-check the iPhone SE / mini layouts.
- **Faster startup** (`89d7126`): returning players open Home on the cached profile, one shared HTTP client, leaderboards/tournaments/friends load after Home, an offline launch retries its profile load when the network returns. Backend part (`/auth/firebase` returns the profile) is deployed. Test: cold start signed in, cold start in airplane mode then turn the network on (profile and sync should come back without a relaunch).
- **New sound set** (`3e8df32`): all 26 audio files replaced; new cues for turns, landing coins and rewarded payouts. Listen on a real iPhone with the mute switch both ways.
- **Tablet fixes** (`a561816`): landscape game (HUD moves to the control column, bigger board), two-column pause sheet, ad break no longer squeezed, banner reloads after rotation, Neon/Sleighther art moved off content. **iPad:** iPadOS honours rotation, so check landscape on the iPad simulator for Home, game (all four control layouts), pause, game over and the ad break.

Notifications to check on iOS (none of these could be tested on Windows):
- **Sleighther launch-day notification** (`EventThemeLaunchNotifier`): LOCAL, scheduled only while the app is in the background, for 18:00 local on Dec 15 2026 (or the tuning start day). On the simulator: set the Mac's clock or the tuning window so the start is today, background the app before 18:00, confirm one notification arrives, and that tapping it opens Store → Themes. It must not fire while the app is open, and only once per install.
- **Day-1 reminder** (local) and **daily reminder / win-back** (server FCM): on a real iPhone, allow notifications, check the FCM token registers (Settings debug rows in a debug build) and that a test push from the dashboard arrives and opens the app on the right screen. APNs only works on a real device, not the simulator.
- **Cold-start taps** on local notifications are routed (`getNotificationAppLaunchDetails`): kill the app, tap the notification, it must open the target screen, not stay on Home.

Store screenshots (iPhone 6.5" + iPad 13") are the macOS session's job: the Play sets refreshed on 2026-12-13 (`play_store_screenshots/`, `tablet_play_store_screenshots/`, raw captures in `screenshots/` and `tablet_screenshots/`, jobs files `tools/store_shots/jobs_play_2026_12_*.json`) show what to shoot. Capture them on the simulators with `--dart-define=LB_AUTOPILOT=true` for gameplay (a profile or debug build; the John Doe test account has Pro, so no ads), frame them with `tools/store_shots/gen_store_shots.py` (iOS captures: `ios_status_bar: false`, crop nothing), and keep the order: classic green first, painted themes from slot 4, no Sleighther (seasonal). Upload only with the owner's OK.

#### macOS session: iOS 8.5.0 (96) (written 2026-12-11) — SUPERSEDED: ship 9.0.0 (97) instead (section above); its checks still apply
Android **8.5.0+96** was built on Windows on 2026-12-11 from master and sent to Play production review the same day (full rollout). iOS is on 8.4.1 (95). Ship the same build on iOS:
1. `git pull`, then `dart run build_runner build --delete-conflicting-outputs`, then `flutter clean && flutter pub get`.
2. **Create the Remove Ads IAP first** (next section). The release's headline is Remove Ads, and a first-of-its-kind IAP must be submitted together with an app version.
3. **Simulator check:**
   - Store → Pro shows the REMOVE ADS card with a price.
   - Tournaments → My Stats loads; with no entries it shows the "No Tournament Stats" empty state, never "Couldn't load".
   - On a cold start with an unclaimed daily bonus, the popup shows "CLAIM 2× — WATCH AD" once ads are ready.
   - Turn the network off: the offline screens say "couldn't load". The Home gear opens Settings.
   - `--dart-define=LB_FAKE_REMOVE_ADS=true` (debug only) shows the owner experience: no banners, no "Short ad before your next game", while revive / 2× coins ads still work.
4. **IPA:** `./tools/release_ios.sh` builds it and uploads the Sentry symbols. Upload with Transporter only when the owner says so.
5. **ASC version 8.5.0:** What's New = the Play blocks in `store_listings/release_notes.md`, per locale. Attach the Remove Ads IAP, pick build 96, and submit for review only with the owner's OK. If the IAP can't be created, drop the Remove Ads bullet from every locale.
6. Mark this section done and push. No co-author lines and no Claude/model names in commits.

#### macOS session: Remove Ads IAP for the App Store (written 2026-12-11) — NEW, DO BEFORE THE NEXT IPA
The owner approved a one-time **Remove Ads** purchase on 2026-12-11 (see "Remove Ads (one-time purchase)" below). Android's Play product is created from Windows. App Store Connect is the macOS session's job:
1. **Create the IAP.** ASC → Snake Classic → In-App Purchases → + → **Non-Consumable**.
   - Reference name "Remove Ads", product ID `com.pranta.snakeclassic.remove_ads` (must match exactly).
   - Price: US **$2.99**. Then set the 40% / 60% regional prices for the countries in `docs/REGIONAL_PRICING_2026-12.md`, the same way as the other IAPs.
   - Availability: all countries.
2. **Localization.** English (U.S.): display name "Remove Ads", description "No banners or pop-up ads. Bonus ads stay optional." Add the other app languages if ASC offers them; the in-app strings are in `lib/l10n/app_*.arb` (`storeRemoveAdsTitle` / `storeRemoveAdsSubtitle`).
3. **Review screenshot.** Simulator: Store → Pro tab, showing the REMOVE ADS card with its price. Review notes: "One-time purchase. Removes banner, interstitial and app-open ads. Optional rewarded ads (watch to double coins, etc.) remain available by choice."
4. **First IAP of its kind.** It must be submitted with an app version: attach it to the next iOS version (the one built from master after 2026-12-11). Submit only with the owner's OK.
5. **Simulator check before the IPA.**
   - Store → Pro tab shows the card. With a sandbox account, buying it makes banners disappear at once, and the game-over screen no longer says "Short ad before your next game".
   - The "watch to double coins" buttons still work.
   - Restore purchases brings it back after a reinstall.
6. Mark this section done and push. No co-author lines and no Claude/model names in commits.

#### macOS session checklist: iPhone build + App Store Connect (written 2026-12-03) — DO THIS FIRST
**2026-12-07 (macOS):** iOS 8.4.1 (95) built and sent for review, skipping 8.4.0. The Swift `NativeSplashOverlay` compiles and the splash works in the simulator; see the iOS note in `store_listings/release_notes.md`. On a real iPhone, check that the release build leaves on "ready" and not the 5 s timeout (Console, `[SnakeSplash] leaving:`).
**Status 2026-12-03 (macOS session):**
- Steps 1–3 done. `build_runner`, clean and analyze all ran clean. IPA 8.3.3 (93) has no Liftoff/Vungle and the `Package.resolved` files are committed. Sentry symbols are uploaded.
- Simulator smoke test passed:
  - Home, the daily bonus and the banner.
  - Store: the Themes tab shows Miami Nights "Free for everyone until Dec 7".
  - The "Pick your controls" intro.
  - Game over with "Short ad before your next game". HOME goes home with no ad.
  - Background and resume.
  - The Dec 9 clock check was not done (changing the Mac's date needs admin).
- Step 4 done: version 8.3.3 What's New (8.3.2 notes, 10 locales).
- Step 5 done: all 33 IAPs plus both Pro subscriptions are priced. Details and Apple's quirks are in `docs/REGIONAL_PRICING_2026-12.md`.
- Step 6 checked: the PPO test is still collecting data, so it was left running (`docs/APP_STORE_GROWTH.md` §2).
State on 2026-12-03:
- **Android 8.3.3 (93) is LIVE on Play.**
- iOS is still on **8.3.1 (91)**. iOS 8.3.2 was never built, so the next IPA carries everything from 8.3.2 and 8.3.3.
- There is no Mac App Store app. The `macos/` folder is only a Flutter desktop target used for local testing. "macOS session" means building the iPhone app and doing App Store Connect work on the Mac.

**The macOS session owns everything on App Store Connect** (owner, 2026-12-03): the 8.3.3 version, regional prices, the product page test and IAPs. The Windows session only does Google Play. Ask the owner before every upload or App Review submission. Do the steps in order.

1. **Build iOS 8.3.3 (93) as soon as possible, ideally before Dec 8 2026.**
   - What it adds:
     - The offline Miami Nights fallback (a2df095). A free player's Miami Nights drops back to Classic at local midnight on Dec 8, even offline.
     - The Versus reconnect label fix.
     - 8.3.2's score pop-ups, no ad on the way Home, and silent Versus login.
   - Until it ships, iOS players only lose a free Miami Nights when the backend sync runs (signed in and online).
   - Steps:
     1. `git pull`.
     2. `dart run build_runner build --delete-conflicting-outputs`. `*.g.dart` is gitignored, so it's stale on the Mac.
     3. `flutter clean && flutter pub get`.
   - The build must NOT contain `LiftoffMonetizeAdapter` / `VungleAdsSDK` (Liftoff removed in 7175097). Commit the updated `Package.resolved`.
2. **Simulator smoke test:**
   - Launch, play to game over, background and resume, and check the banner.
   - Store → Themes shows Miami Nights as free (before Dec 8) or "BUY" (after).
   - On Android the fallback was device-tested offline (Tab A9+, clock set to Dec 4: kept; Dec 9: Classic). The iOS code is the same Dart. If you can, change the Mac's date to Dec 9 and relaunch the simulator app to repeat that check, then set the date back.
3. **IPA:** `./tools/release_ios.sh` builds it and uploads the Sentry symbols for that exact binary. Upload that same IPA with Transporter only when the owner says so.
4. **App Store Connect, version 8.3.3:**
   - What's New = the 8.3.2 "Smoother play" notes, per locale, from `store_listings/release_notes_8.3.2.md` (the iOS section of `store_listings/release_notes.md` says the same).
   - **Never mention Miami Nights ending**, and never name the game it nods to.
   - Pick build 93. Submit for review only with the owner's OK.
5. **App Store Connect regional prices** (owner approved 2026-12-03): the full rule, country lists and USD figures per product are in **`docs/REGIONAL_PRICING_2026-12.md`**.
   - Play is done (Windows, 2026-12-03). **All App Store Connect work belongs to the macOS session (owner's decision, 2026-12-03): set these prices yourself; the Windows session will not touch ASC.** Mark this line done when finished.
   - For each in-app purchase (Features → In-App Purchases → product → Price Schedule → Edit, keep the US base price, then set manual prices for the listed countries), choose Apple's price point nearest to 40% / 60% of the US price in local currency.
   - Do the same for both Pro subscriptions (Subscriptions → Pro → each → Subscription Prices → Edit → per-country prices). Choose **"keep current price for existing subscribers"**.
   - Skip Miami Nights (its $0.99 → $1.99 schedule is already set) and the two tournament entries.
   - Price changes don't need App Review.
6. **Check the App Store Product Page Optimization test** ("Painted themes vs classic green", started 2026-11-24): read `docs/APP_STORE_GROWTH.md` §2. Apply the winner or stop it if it has a result, and record what you did there.
7. **Miami Nights IAP:** nothing to do. The price schedule ($0.99 from Dec 8, $1.99 from Jan 8 2027) is already set in ASC. Make sure the IAP is attached to the 8.3.3 version if ASC asks for it.
8. When done:
   - Update this section (mark what's done) and `docs/AD_MEDIATION_PARTNERS.md` if adapters changed.
   - Commit and push. No co-author lines and no Claude/model names in commits.

#### macOS session: App Store growth (written 2026-11-24) — READ FIRST
**Before any iOS build on macOS, run `dart run build_runner build --delete-conflicting-outputs`.** `*.g.dart` is gitignored, so a Mac checkout keeps stale generated code: on 2026-11-28 the 8.3.1 archive failed (`controlSizeIndex` / `swipeSensitivityIndex` missing from `app_database.g.dart`) until it was regenerated. App Compliance (China mainland Security Assessment + AIGC) was answered "No" on 2026-11-28 and is Active; nothing to do there unless the app adds chat or AI features.
**iOS 8.1.0 (87) is live** (approved 2026-11-23), so the 8.0.1 section below is done. Current iOS work is in **`docs/APP_STORE_GROWTH.md`**: iOS numbers (279 downloads / 30 days, +262%, still **0 ratings**); the running **Product Page Optimization test "Painted themes vs classic green"** (submitted 2026-11-24, 50% traffic, iPhone screenshots only), with how to read and apply its result and what to do if App Review rejects it; how to capture real iOS screenshots on the simulator with `LB_ALL_THEMES` / `LB_AUTOPILOT` / `LB_PROFILE_NO_BANNER` and the generator `tools/store_shots/gen_store_shots.py`; the Mac-only **icon test** (alternate icons must ship in the binary); and Apple Ads (scrapped for now by the owner, 2026-11-24). Ask the owner before any App Review submission.

#### macOS session: 8.0.1 for the App Store (written 2026-11-21) — DONE (superseded: iOS 8.1.0 is live)
(Android shipped as **8.0.1+82**: 8.0.0+81 was refused by Play because the InMobi adapter's CHANGE_WIFI_STATE made Wi-Fi a required feature; the manifest now declares `android.hardware.wifi` optional. Build iOS as 8.0.1 too.)
**Done on macOS 2026-11-21:** steps 1, 2, 4 and 5 (results in `docs/AD_MEDIATION_PARTNERS.md`, "iOS verification on macOS (2026-11-21)"); IPA 8.0.1 (82) built with symbols uploaded. Step 3 (real iPhone) is still open. App Store Connect version 8.0.1 holds the trimmed iOS What's New (7.7.0 was already live on iOS).
**NEW, 8.0.3+84 (Android, 2026-11-22):** banners are back to the **classic anchored adaptive size everywhere** (the pre-8.0 behaviour). The large banner of 8.0.0–8.0.2 is gone: real demand filled the large slot with 320×50 creatives almost every time, and 8.0.2's inline-adaptive workaround left banners BLANK on real devices (an inline ad reports 0×0 until rendered; some mediated creatives report pixels; a warm spare could hang forever). Kept from that work: `AdService.warmBannerInFlight` now gives up after 6 s, so a spare that never answers can no longer blank every banner. 8.0.2 (83) must never ship. Plugin bug filed as googleads-mobile-flutter#1555. Shared Dart, so iOS needs it too: if 8.0.1 (82) is not yet submitted, rebuild the IPA from master as **8.0.3 (84)**; otherwise ship it in the next iOS build. **iOS: shipped in 8.1.0 (87), built on macOS 2026-11-23** (8.0.1 was live; simulator smoke test of Home, game, game over + NEXT UP, replay, More games passed).
The owner asked for this on 2026-11-21. Android 8.0.0+81 is built on Windows. It adds **three new mediation adapters**, so iOS must be checked before an IPA ships:
- **New in 8.0.0:** `gma_mediation_meta` (Meta Audience Network), `gma_mediation_mintegral` and `gma_mediation_inmobi`, next to Unity and Liftoff. Pangle was tried and removed (companies only). None of the three new networks has an AdMob mapping yet (Meta: owner's account on hold; Mintegral: account in review; InMobi: waiting for SDK-bidding access), so on iOS they must **initialise without crashing** but will not fill.
- Also in 8.0.0: HCPP is Android-only (no iOS effect). The large anchored adaptive banner and the 11 redesigned themes apply on iOS too: check the banner fits and the game screen still fits on a small iPhone (SE / mini).

Do these, in order, and report to the owner with screenshots:
1. **Sync and build** (steps 1–4 below). The built `Runner.app/Frameworks` must now also contain the Meta (`FBAudienceNetwork`, `MetaAdapter`), Mintegral (`MTGSDK*`, `MintegralAdapter`) and InMobi (`InMobiSDK`, `InMobiAdapter`) frameworks. If any adapter fails to resolve or link, stop and tell the owner; do not drop it silently.
2. **Simulator smoke test (required).** `flutter run --release` can't target the simulator, so use `flutter run -d <iPhone simulator>` (debug, Google test ads) and also `--profile` if your Xcode allows it:
   - The app **launches and reaches Home without crashing**; watch the Xcode/`flutter run` console for adapter init lines and any exception (Meta, Mintegral and InMobi especially).
   - The **banner loads** on Home and in a game (test ad), the banner fits, and the game screen isn't squeezed.
   - Play a game to game over: the game-over screen, continue offer and an interstitial or rewarded test ad all open and close cleanly. Pause → Restart shows the new confirmation dialog.
   - Background the app and come back: no crash, banner still there.
   - Open the **AdMob Ad Inspector** (temporary debug-only `MobileAds.instance.openAdInspector` call, removed afterwards) and list which adapters report **initialized**: Unity and Liftoff should; record what Meta, Mintegral and InMobi report (expected: initialized or "not configured", but never a crash). Mediation adapters often won't *fill* in the simulator; that's fine. The test is that nothing crashes and AdMob's own ads still show.
3. **Real iPhone**, if one is available: steps 5–6 below (Ad Inspector + consent). If not, say so in the report; the simulator pass is the minimum.
4. **Generate the IPA:** `./tools/release_ios.sh` (builds the IPA and uploads Sentry symbols for that exact binary). Give the owner the IPA path. Upload with Transporter only if the owner says so. The App Store "What's New" text for 8.0.0 is in `store_listings/release_notes.md` (all languages).
5. Record results in `docs/AD_MEDIATION_PARTNERS.md`, commit `Package.resolved` changes, push.

#### macOS session: verify iOS mediation before the next App Store build
Nothing below could be checked on Windows. Do every step, in order, and record results in `docs/AD_MEDIATION_PARTNERS.md`. Stop and tell the owner if any step fails instead of shipping around it.
1. **Sync:** `git pull` in both repos; `flutter --version` must match what Android built with (3.50.x); `flutter clean && flutter pub get`.
2. **Dependencies:** the iOS project uses Swift Package Manager, not CocoaPods; `flutter build ios` resolves the adapters itself. The built `Runner.app/Frameworks` must contain `UnityAdapter`, `UnityAds`, `LiftoffMonetizeAdapter` and `VungleAdsSDK` (and, from 8.0.0, the Meta, Mintegral and InMobi frameworks). Commit the updated `Package.resolved` files.
3. **SKAdNetwork IDs:** `Info.plist` holds 171 IDs (Google's + Unity's + Liftoff's + AppLovin's lists, merged 2026-11-13; Liftoff's 15 newest added on macOS the same day). Refresh before release and make sure each list is fully contained (re-download, diff, add missing ones):
   - Unity: https://skan.mz.unity3d.com/v3/partner/skadnetworks.plist.json
   - Liftoff: https://vungle-static-assets.s3.amazonaws.com/dashboard/admin/prod/skadnetworkids.xml (the XML linked from Liftoff's iOS integration docs; curl fetches it fine)
   - Google: https://developers.google.com/admob/ios/3p-skadnetworks
   Check the plist still parses: `plutil -lint ios/Runner/Info.plist`.
4. **Build:** `flutter build ios --release` must succeed with no adapter/version errors. Each adapter is built against one google_mobile_ads version (its CHANGELOG); if the build fails on an adapter, bump the adapters and google_mobile_ads together, never one alone.
5. **Device check (real iPhone, not the simulator):** run a release build on a device registered as an AdMob test device (AdMob → Settings → Test devices), open the AdMob **Ad Inspector** (shake gesture after registering, or a temporary `MobileAds.instance.openAdInspector` call in a debug-only spot; remove it afterwards). Confirm:
   - Unity Ads and Liftoff Monetize both show as **adapter initialized** (green), not "not found".
   - Per ad unit, the mediation group lists Unity Ads (bidding) and Liftoff Monetize (bidding); both were mapped for iOS on 2026-11-13 (groups `banner_ad_ios`, `interstitial_ios`, `rewarded_ad_ios`, and `app_open_ios` for Liftoff only). IDs in `docs/AD_MEDIATION_PARTNERS.md`.
   - Single-source test for Liftoff too: banner/interstitial/rewarded/App Open with "Liftoff Monetize" only (turn on test mode for the iOS app in publisher.vungle.com first, off afterwards).
   - Single-source test: load banner/interstitial/rewarded with "Unity Ads" only; each must fill (enable test mode in the Unity dashboard first and turn it off afterwards).
6. **Consent:** on a fresh install with an EU VPN or the UMP debug geography, accept and decline the consent form; ads must still load after accepting and the app must not crash after declining.
7. **Ship:** `./tools/release_ios.sh` (uploads Sentry symbols), upload that same IPA with Transporter.
8. **After a week:** AdMob → Reports → Mediation, filter iOS: Unity and Liftoff should show requests and some wins. Zero requests means a mapping or adapter problem; recheck step 5.

### Pro sales (Android, Dec 2026) (LOAD-BEARING)
**`docs/PRO_SALES.md` is the runbook: steps, tag format, normal and sale prices, the 2027 calendar and results. Read it before starting or ending a sale.**
- A sale is run from Play Console alone, no release or backend change: a lower base plan price plus a tag on the base plan (`sale-40-2701031500` = everyone, `in-40-...` = India only, `mx-0-...` = not Mexico).
- `ProSale` (`lib/services/purchases/pro_sale.dart`) reads the tags; the player's country is Play's own (`getStorefront`). The app then shows a gold strip and "40% OFF" badges on the Pro tab and Pro screen, and a gold Store tile on Home, until the end time in the tag.
- Prices older than 6 hours are fetched again on resume and when the Store opens (`catalogMaxAge`).
- **Ended 2027-01-02:** Android monthly is back at $4.99, Android yearly stays at $29.99 for good (iOS yearly is still $49.99), no tags. The "SAVE x%" badge does the selling; never show the old yearly price crossed out.
- **Owner's rule:** if the New Year sale (Dec 28, 2026 to Jan 2, 2027) brings no new subscribers, no more sales. It brought none, so **all 2027 sales are cancelled**.
- Check it without a sale: debug build with `--dart-define=LB_FAKE_PRO_SALE=sale-40-2701031500` (commas between several tags; prices stay the store's).

### Remove Ads (one-time purchase, Dec 2026) (LOAD-BEARING)
Owner approved 2026-12-11 after a 3★ review asked for a one-time way to drop ads instead of a subscription.
- **Price and value:** $2.99 base. Even the most loyal players (10+ active days a month) earned only ~$0.12 a month in ads, so one purchase covers about two years of their ad revenue.
- **Product:** `com.pranta.snakeclassic.remove_ads` (`ProductIds.removeAds`), non-consumable, on the store's Pro tab (`_buildRemoveAdsCard`, under the plan picker, also shown during a Pro promo).
- **Two ad switches in `AdService`:**
  - `adsEnabled` = any ad at all (off for Pro). It gates the opt-in rewarded ads: 2× coins, revive, free power-up, bronze entry, weekly / daily doubling.
  - `forcedAdsEnabled` = `adsEnabled && !hasRemoveAds`. It gates the ads nobody asked for: banner (+ warm spare and reserved space), interstitial, the game-over rewarded interstitial / SHORT AD, and App Open.
  - **A new forced placement must check `forcedAdsEnabled`.** A new opt-in one checks `adsEnabled`.
  - `game_over_ad` logs `remove_ads` when the slot is skipped for an owner.
- **Ownership:** `PremiumState.hasRemoveAds` = `'remove_ads'` in `ownedBundles`. It is set on purchase (`unlockBundle`, plus the `remove_ads_purchased` analytics event) and adopted from premium-content's `owned_bundles`.
  - The backend reports it from the verified, non-voided `Purchase` row (`ProductCatalog.Entitlements`), so a refund revokes it.
  - Nothing is stored in UserPremiumContent and no migration was needed.
  - Backend tests: `RemoveAdsEntitlementTests`. App tests: `test/presentation/premium/remove_ads_test.dart`.
- **Stores:**
  - Play: **DONE 2026-12-11.** Active, purchase option `com-pranta-snakeclassic-remove-ads` (Buy, backwards-compatible), 174 countries. US $2.99; the 14 low-income countries $1.20 (India ₹130); the 12 mid countries $1.79 (Brazil R$9.99).
  - Debug-only `--dart-define=LB_FAKE_REMOVE_ADS=true` makes `hasRemoveAds` true, to check the ad gating without buying.
  - App Store: the macOS section above.
  - The backend must be deployed before the app ships, or purchases verify but premium-content will not report ownership.

### Forced ads switch per platform (Dec 2026) (LOAD-BEARING)
Owner, 2026-12-15: iOS earned ~$1 a month in ads (~20 installs a week, 0 ratings), so forced ads there cost first impressions and ratings for nothing. Android ads are most of the income: **never change Android ad behaviour without the owner's explicit OK.**
- **Switches:** game tuning `forced_ads_ios` / `forced_ads_android` (bool; Android default **true** = every ad as before; iOS default **false** from the build after 9.2.0 (99), so a new iOS install starts ad-free before its first fetch; **`forced_ads_ios: false` set on the dashboard 2026-12-17, tuning v6**), on the dashboard's Game tuning page (the Android row carries a red caution). Off = no banner (and no reserved banner row), no interstitial, no game-over rewarded interstitial / SHORT AD, no App Open on that platform. **Opt-in rewarded ads stay** (2x coins, revive, free power-up, +25 coins in the store, daily bonus 2x, Season XP, level-up 2x).
- **Client:** `GameTuning.forcedAdsAllowedOn(platform)`; `AdService.forcedAdsAllowedByTuning` feeds `forcedAdsEnabled` and `shouldReserveBannerSpace` (every banner goes through `SnakeBannerAd`, so every screen follows). A string or number instead of a bool keeps ads ON (fail safe for income). Read from the cached document at launch; a fresh document applies in the same session through `AdService.onForcedAdsSettingChanged` (called from `_initGameTuning` in main.dart: once as the baseline, again after the refresh). It drops loaded forced ads or re-arms them and bumps `forcedAdsSettingListenable`, which the banner slot and the game screen both listen to, so the banner row and the game screen's top inset change together. A brand-new install sees the defaults (ads on) until its first fetch lands seconds later.
- **Store:** the Remove Ads card hides itself while the platform's switch is off (an owner still sees "Ads removed"). The App Store product `com.pranta.snakeclassic.remove_ads` was **removed from sale on 2026-12-15** (owner). Put it back on sale (ASC → In-App Purchases → Remove Ads → Availability → all countries) if `forced_ads_ios` is ever turned back on.
- **Measuring it:** GA4 user property `forced_ads` (`on` / `off`), set by `onForcedAdsSettingChanged`; **registered 2026-12-15** as a user-scoped GA4 custom dimension `forced_ads` (property snake-classic-2a376), so it collects from that day. Telemetry batches carry `forced_ads` (bool), stored per session in `telemetry_sessions.forced_ads` (backend migration `AddTelemetrySessionForcedAds`, last non-null value wins). The dashboard's **Ads** page (`/ads`, `GET /api/v1/admin/ads`) shows per-day impressions per format, rewarded completed / abandoned, revenue, and the summary split by forced ads on / off / unknown. Older builds send nothing (unknown).
- Debug-only `--dart-define=LB_FORCED_ADS_OFF=true` acts as if this platform's switch were off (compiled out of release). With `LB_FAKE_FREE=true` a Pro test account sees ads, to check both states.
- Tests: `test/services/ads/forced_ads_switch_test.dart`, the forced-ads group in `test/services/game_tuning_test.dart`.
- **Platform-scoped experiments** (after 9.2.0): an experiment may carry `platform: "android"` / `"ios"`; other platforms are skipped and store nothing. The planned Android test `forced_ads_android_v1` (10% of new Android installs without forced ads) is **RUNNING since 2026-12-19 09:29 UTC** (tuning v7, owner OK; readout 2027-01-16), written up in `docs/GAME_TUNING.md`.

### Game-over ad decisions (`game_over_ad`)
One Firebase Analytics event per game over that reaches `AdService.maybeShowGameOverAd`, param `outcome`: what the slot did, or the rule that kept it empty. It exists because the slot fires far less often than its cadence of every 2nd game over, and nothing said which rule was holding it back.
- Values (`GameOverAdReason` in `lib/services/ads/game_over_ad_gate.dart`): `ads_off` (Pro / no consent / SDK not ready), `first_game`, `cadence`, `interstitial_gap`, `fullscreen_gap` (any full-screen ad in the last 2 min, e.g. a revive watch), `not_loaded`, `told_none` (the screen promised no ad on build), `cancelled`, `show_failed`, `shown_rewarded_interstitial`, `shown_interstitial`, `short_ad` (SHORT AD on the rewarded intro, plain interstitial played), `short_ad_unavailable`.
- Per game over rather than aggregated: ~45K a month is modest, and one dimension is all a report needs.
- GA4 custom dimension `game_over_ad_outcome` (event scope, param `outcome`) registered 2026-11-14 on property snake-classic-2a376; it only collects from that date on.

### Race Your Best (10.0.0, Dec 2026) (LOAD-BEARING)
Race a see-through replay of your own earlier run. Code: `lib/game/race/`, `lib/widgets/race/`, `race_rival_painter.dart`; entry card in Run Setup, hidden in the first three games.
- **Fair by construction:** Classic, Normal difficulty, standard pace, no assist, no power-ups, revive, continue, Rewind, golden apple or diet berry. `RaceFoodOrder` gives food number N from the course seed alone. **Never change its generator, the rates or the scoring without bumping the `v1` in the storage keys**, or saved rivals ate food that no longer appears.
- **The rival is a race run**, never the normal high score. Races don't set the high score, reach the leaderboard or feed the adaptive assist (the food order can be memorised). Coins, XP and stats count as usual; ads as after any game.
- **The rival is only drawn and compared.** It can't block or kill, and must never look like food, a wall or the player: one pale translucent ribbon on every theme.
- **Time is `RaceRun.clock`** (stops on pause), not the replay recorder's wall clock.
- **Storage:** SharedPreferences, device-only, never synced (like replays): best and last run for each of three courses per board size, picked course and rival, winning streak.
- `GameCubit.stageRace()` makes the next run a race and it stays on for RACE AGAIN; every other way of starting a run must call `leaveRace()`.
- **Analytics:** `game_mode` = `race` on the run events; `race_result` (`result`: `pace` / `won` / `lost` / `tie`, `rival`: `best` / `last`, `course`, `margin`, `streak`). `rival`, `course` and `margin` need GA4 custom definitions before release.
- Test aid: `LB_AUTOPILOT=true` with `LB_AUTOPILOT_MAX_LEN=9` gives short runs that each beat the one before.

### Run, retention and push analytics (added 7.6.2, 2026-11-18)
A Nov 18 GA4 review (Oct 21 – Nov 17) found 94% of new installs start a game, but only 69% of those finish one, about 14% come back the next day, and about 3.4% after a week. These events show where the rest go:
- **`game_over.end_trigger`**: what closed the game-over continue window: `timer`, `again`, `home`, `replay`, `declined`, `background`, `new_run`, `no_offer`, `reset`, `menu`, `close`. `background` counts runs the app saved on its way out; before 7.6.2 those runs were lost (no high score, coins, stats or event). The run finalizes from `GameCubit.finalizeOnAppBackground`, called by the game-over screen's lifecycle observer. It is skipped while a continue is being paid for, because the rewarded ad itself backgrounds the app.
- **`game_abandoned`** (`reason`: `quit` / `restart`, plus `score`, `duration_seconds`, `run_number`, `game_mode`): a run left mid-play. `run_number` is lifetime, so 1 = first game ever.
- **`game_backgrounded`** (`score`, `duration_seconds`, `run_number`): the app left the foreground mid-run, once per run. It is not logged for revive / +30s ads. Started runs = `game_over` + `game_abandoned` + runs killed in the background, which carry this event.
- **`push_opened`** (`push_type` = the payload's `type`, `cold_start`, `age_minutes`): a tapped push, including the local `day_one_reminder`. Per-type open rate = these taps ÷ `success_count` per type in the backend's `notification_histories` table. GA's automatic `notification_open` has no type.
- **`daily_challenge_completed`** / **`daily_challenge_reward_claimed`**: fired from `DailyChallengeService`, so every path counts once. Completed challenges are claimed automatically by `GameEndPipeline`, because 80% of completed rewards were never claimed and expired with the day.
- A new param shows in GA reports only once it is registered as a custom definition, and only from that day on (see the ad sections above). Registered 2026-11-18, event scope: dimensions `game_end_trigger` (`end_trigger`), `run_end_reason` (`reason`), `run_number`, `push_type`, `push_cold_start` (`cold_start`), `game_mode`, `control_scheme`; metrics `push_age_minutes` (`age_minutes`), `run_duration_seconds` (`duration_seconds`, seconds), `run_score` (`score`). `score` and `duration_seconds` were already on `game_over`, so they collect from every build from that date.
- **A param registered as a GA4 custom DIMENSION must be sent as a STRING.** This property leaves int-valued dimensions empty: `run_number`, `onboarding_run` (`onboarding`) and `push_cold_start` (`cold_start`) read "(not set)" on every event until 2026-12-17, while string dimensions like `game_mode` filled normally. They are strings since the release after 9.2.0 (99) (`'$runNumber'`, `'1'` / `'0'`); older builds keep sending ints, so split by these dimensions only on installs from that build on. Metrics (`score`, `duration_seconds`, ...) stay numbers.

### Player feedback, controls check and missed touches (after 9.5.1, Dec 2026) (LOAD-BEARING)
Why: 6 of 10 one-star Play reviews carry no app version (most likely uninstalled before reviewing), and several say the controls miss touches. These let a player tell us from inside the game, and let us measure it.
- **"Tell us what's wrong"** (`lib/widgets/player_feedback_sheet.dart`): Settings → Help and the pause sheet. Topic + optional message, for everyone. **Never tie it to the store rating** (no "happy? rate us / unhappy? tell us" split: Google and Apple forbid it).
- `PlayerFeedbackService` (`lib/services/telemetry/player_feedback.dart`) saves the message in Drift `player_feedback_outbox` (v27), sends it to `POST /telemetry/player-feedback` and deletes it once accepted; offline or before the backend has the endpoint it waits up to 30 days. Read on the dashboard's **Feedback** page, which also shows the "How's the game feeling?" answers. Contract: `docs/design-metrics/CONTRACT.md`.
- **"What should we fix first?"** (10.0.0, Drift v28): one optional tap on the "How's the game feeling?" sheet (`FixFirst`, sent as `fix_first`). Everyone sees it, whatever they rate. The migration `AddDesignFeedbackFixFirst` must be on the server BEFORE the backend is deployed: the insert names the column, so without it every rating upload fails. Look without a device: `flutter test tools/render_feedback_test.dart`.
- **Controls check** (`lib/services/controls_check.dart`): "How do the controls feel?" once per install on game over, runs 3 to 8, not in tournaments or on a new best, in NEXT UP's place. Behind game tuning `controls_check_enabled`, **default off**. NOT GREAT opens the controls picker (`showControlsFixDialog`). Event `controls_check` (`stage`: `shown` / `good` / `not_great` / `switched`).
- **Missed touches:** `InputQualityTracker` (`lib/game/session/`), fed by a passive `Listener` around the solo play area. It relies on the control handling an event BEFORE the outer Listener sees it, so the controls must stay raw Listeners. One `input_quality` event per run with a touch: `touches`, `touches_missed` (on the control, no turn), `touches_outside`, `touches_cancelled`, `touches_refused`, plus `control_scheme` and `run_number`; GA adds the phone model. GA4 custom metrics for the five numbers: registered 2026-12-26 (same names as the params, event scope).
- **Game screen layout (fixed with this work):** its Scaffold keeps `resizeToAvoidBottomInset: false`. Resizing for the message form's keyboard rebuilt the board, and Flame's `GameWidget` autofocuses, so the keyboard shut at once on phones. The landscape test is made ONCE (`landscape`) for the HUD and the board; two tests drew the HUD twice on near-square windows (foldables, split screen: "Multiple widgets used the same GlobalKey"). To check: `adb shell wm size 1080x1080; wm density 200`, then `wm size reset; wm density reset`.
- **macOS:** `device_info_plus` is new, so commit the updated `Package.resolved`. On a simulator: send a message from Settings and from pause; the phone model arrives as `iPhoneNN,N`. Store privacy answers: `docs/STORE_PRIVACY_FORMS_2026-12.md` (Play sent for review 2026-12-26; App Store part still to do, ask the owner). Update both forms whenever the app or an ad network collects something new.

### Languages, sharing and Check for updates (9.5.3, Dec 2026) (LOAD-BEARING)
- **20 app languages.** Added in 9.5.3: de, tr, nl, id, ro, hu, uk, vi, cs, uz, fa. A new string goes in all 20 arbs. A new language also needs: `supported_locales.dart`, `locales_config.xml`, `CFBundleLocalizations` in Info.plist, `_supportedLangs` in `notification_service.dart`, `PushLocalizer` in the backend (deploy it, or pushes stay English) and `store_listings/<lang>.md`.
- **Capitals: use `.upper`, never `.toUpperCase()`, on text a player reads** (`lib/utils/upper_case.dart`). Turkish needs i → İ. Plain `toUpperCase` is only for codes, player names and glyph lookups.
- **Persian shows Western digits** (`AppFormats.useLatinDigits`), like the score digits the board draws.
- **Share** (`lib/services/share_service.dart`): the game (Settings → Help, About), a score (icon between WATCH REPLAY and HOME on game over), a Versus room code (room header). One link, the landing page. Never reward a share. Event `share` (`source`, `result`; both already GA4 dimensions).
- **Check for updates** (`CheckForUpdatesRow`, `lib/services/update_check.dart`): Settings → Help and About. Always asks again, ignoring the 24 h snooze. Android asks Play; iOS compares with the dashboard's App releases row, so keep that row current. A sideloaded or debug build always answers "Couldn't check".
- **Notifications are off** row in Settings when Android itself blocks them (iOS: not shown yet).
- **macOS:** `share_plus` is now a direct dependency: commit any `Package.resolved` change, and check the share sheet on an iPad (it is a popover and needs a position).

### Play updates never fail silently (9.5.3, Dec 2026) (LOAD-BEARING)
The owner's phone accepted an update twice, it stopped without a word, and nothing was recorded: `AppLogger` is silent in release builds. All in `in_app_update_service.dart` and `app_update_dialog.dart`:
- **"In progress" counts as an update** (`developerTriggeredUpdateInProgress`): that is what Play answers after an attempt that stopped. It used to be read as "nothing to do".
- **"Update now" leaves a note** (running build number). The next launch logs `installed` or `not_installed`, and the latter is offered again without waiting out a snooze.
- **Play coming back without updating shows "The update didn't finish"**: Try again (asks Play afresh), Open Google Play, Later.
- **Only an answer closes the offer.** A tap beside it does nothing (it used to snooze 24 h unread); a screen change logs `closed_unanswered` and does not snooze.
- **Asked again on a return to Home after 6 h** (`checkOnReturn`): BACK on Home keeps the process alive for days.
- **`completeFlexibleUpdate` never answers on success**: always time it out, or Home's popups wait forever.
- Real failures go to Sentry with the tag `play_update`; a failed check (offline, sideloaded) is analytics only. Event stages: `RetentionEvents.trackAppUpdate`.

### Retention analytics (8.1, November 2026 retention plan)
Plan, data and owner decisions: `docs/RETENTION_PLAN_2026-11.md`. Baseline before 8.1: D1 14.4%, D7 3.5%; day-0 runs predict D1 (1 run 9%, 4–6 runs 28%). Judge 8.1 by **install cohort by first app version** on the dashboard's `/retention` page (backend telemetry, every install including guests) and these GA4 events. New events go through the generic `AnalyticsClient.trackEvent` with typed wrappers in `lib/services/analytics/retention_events.dart`; add new ones there, not as a method per client.
- **`game_over`** gained `run_number` (lifetime), `game_mode`, `onboarding` (1 = one of the first three games).
- **`first_input`** (`run_number`, `seconds_since_run_start`, `control_scheme`): first accepted turn of an onboarding run. Pairs with the "swipe to turn" hint (`ControlsHint`).
- **`revive_offer`** (`outcome`: `ad` / `coins` / `free` / `declined`, `run_number`). `declined` includes the countdown running out. Onboarding runs get no revive and no CONTINUE (Pro excepted).
- **`next_goal_shown`** (`goals`: comma list of `daily`, `season`, `tomorrow`) / **`next_goal_tapped`** (`goal`): the game-over NEXT UP panel, from the second game on.
- **`daily_bonus_claimed`** (`day`, `streak`, `doubled`, `surface`: `popup` / `home`), **`streak_broken`** (`previous_streak`). The old `daily_bonus_collected` still fires, without params.
- **`weekly_quest_completed`** / **`weekly_quest_claimed`** (`quest_id`).
- **`notification_permission`** (`stage`: `soft_shown` / `soft_accepted` / `soft_declined` / `os_granted` / `os_denied`, `placement`: `first_best` for the game-over "Remind me tomorrow" row).
- **`day1_reminder`** (`result`: `scheduled` / `skipped_no_permission` / `skipped_pref` / `failed`). The local day-1 reminder always owns day 1 now; the server's daily reminder skips accounts younger than 48 h (`suppressedNewAccount` in its funnel log).
- **`daily_bonus_item_granted`** (`item`, `day`), **`cosmetic_trial`** (`stage`, `cosmetic_type`, `cosmetic_id`), **`xp_boost`** (`stage`): the granted bonus items and "watch 2 ads, wear it for a day".
- **`play_update`** (Android Play update funnel; named `app_update` in 8.1.0–8.2.0, which Firebase reserves and silently rejected, so those builds logged nothing): `stage` = `offered` (our dialog shown) / `accepted` / `snoozed` / `urgent` / `flexible_fallback` / `immediate_result` (`result`: `success` / `userDeniedUpdate` / `inAppUpdateFailed` / `error`) / `auto_completed` (`result`: `home`). Flow: a routine release gets our "Update now / Later" dialog as step 0 of Home's prompt queue (`showPlayUpdateOfferDialog`); "Update now" runs Play's blocking immediate flow, which restarts the app itself (players accepted flexible downloads and never tapped Restart). Finished downloads install at the next launch on Home, never on background (ads and paused runs background the app too). Policy: `lib/services/update_policy.dart`; cross-app write-up: `D:\Desktop\self-improvements\Recommendations\in-app-update-flow.md`. `stage` = `required` (`result`: `unavailable` / `downloaded` / `error`, or none when Play's flow ran) is the forced update below.
- **Forced update / emergency brake (8.1.1+, both platforms, LOAD-BEARING):** the dashboard's App Releases page sets a **minimum supported version** per platform (`GET /api/v1/app-release/{ios|android}`, anonymous, 5-min cache). A build below it gets a blocking "Update required" dialog on Home (`AppReleaseService` → `showAppUpdateDialog`); the rest of Home's prompt queue waits behind it. On Android its Update button runs Play's immediate flow (`InAppUpdateService.runRequiredUpdate`) and falls back to the Play listing (the row's store URL, else `AppReleaseService.playStoreUrl`); on iOS it opens the App Store. On Android the row's **latest version is ignored** (Play offers routine updates); on iOS it drives the optional notice. Builds before 8.1.1 never read the Android row, so this only protects players on 8.1.1 or later. **Raise the minimum only after the fixed build is 100% rolled out on Play and live on the App Store**, or players who can't get it yet are locked out. Owner asked for it 2026-11-25 so a broken build like 8.0.2 can be pulled from everyone.
- User properties: `install_week` (`2026-W48`), `onboarding_done` (0/1), `notif_permission`.
- **GA4 custom definitions: registered 2026-11-23** (before 8.1.0 went live, so they collect from its first day) on property snake-classic-2a376. Event-scope dimensions (name ← param): `onboarding_run` ← `onboarding`, `next_goals` ← `goals`, `next_goal_tapped` ← `goal`, `bonus_surface` ← `surface`, `funnel_stage` ← `stage` (shared by notification_permission, play_update, more_games, cosmetic_trial, xp_boost), `permission_placement` ← `placement`, `event_result` ← `result`, `bonus_item` ← `item`, `cosmetic_type`, `cosmetic_id`, `quest_id`, `promoted_game` ← `game`, `more_games_source` ← `source`. `outcome` was already registered as `game_over_ad_outcome`, which also covers `revive_offer`. User-scope: `install_week`, `onboarding_done`, `notif_permission`. Metrics: `first_input_seconds` ← `seconds_since_run_start` (seconds), `login_streak` ← `streak`, `previous_streak`, `bonus_day` ← `day`, `cosmetic_coin_price` ← `price`. A new param still needs its own definition.

### Versus analytics (8.2)
Added with the Versus fixes after a two-device test against production on 2026-11-26 (two phones on one Wi-Fi can't tell us how real matches go). Typed wrappers in `lib/services/analytics/versus_events.dart`, fired from `MultiplayerCubit`.
- **`versus_lobby_closed`** (`reason`: `ready_timeout` = somebody never pressed READY / `host_did_not_start` = everyone was ready, the host never pressed START; 40 s host-start deadline). Fired from `_abandonLobby`.
- **`versus_connection`** (`stage`: `reconnecting` = socket dropped mid-match / `recovered` = back in the match / `ended_away` = the match ended while offline / `lost` = gave up reconnecting). Derived from status transitions in `onChange`, so every path counts once. Recovery rate = recovered ÷ reconnecting.
- **`versus_match_quality`**, one per finished match on each device: `rtt_ms` (input round trip), `late_snapshots` (gaps > 400 ms; the server tick is ~300 ms), `max_gap_ms`, `correction_pct` (share of locally predicted steps the server corrected), `result` (`win`/`loss`/`draw`). Baseline from the device test: rtt 220–295 ms, 0–2 late snapshots on good Wi-Fi, corrections ≤ 7%.
- `reason`, `stage` and `result` reuse the registered dimensions `run_end_reason`, `funnel_stage` and `event_result`. **GA4 metrics registered 2026-11-26** (event scope, property snake-classic-2a376): `versus_rtt_ms` ← `rtt_ms` (ms), `versus_late_snapshots` ← `late_snapshots`, `versus_max_gap_ms` ← `max_gap_ms` (ms), `versus_correction_pct` ← `correction_pct`.
- **Bot matches (Dec 2026):** `versus_match_quality` also carries `local` (1 = played on the phone) and `bot_skill` (bot tier, or `human`); `versus_double_coins` (`stage` shown / tapped / rewarded / unavailable, plus `bot_skill`) tracks the opt-in win ad; user property `versus_rookie_v1` (`rookie` / `control`) marks the experiment arm. The experiment's verdict comes from the database (`snake-classic-backend/versus-rookie-readout.cs`). Full plan: `docs/VERSUS_BOT_MATCHES_2026-12.md`, "Measuring it".
- Debug-only profiling (`LB_AUTOPILOT`) also steers Versus and logs `[VS]` lines through `dart:developer` (`lib/debug/versus_autopilot.dart`); print/debugPrint don't reach logcat or the VM service in profile builds, so read them over the VM service Logging stream.

### Controls tuning (8.3, Nov 2026) (LOAD-BEARING)
Controls were the most common complaint in Play reviews (d-pad too small, swipes "laggy"). What changed:
- **Swipe input is a raw `Listener`, not a pan recognizer** (`lib/widgets/swipe_detector.dart`). A GestureDetector pan waits for the 36 px pan slop and swallows it, so a turn needed ~50 px of finger travel. Now distance counts from finger-down and a turn fires mid-drag after `SwipeSensitivity.distance` (14 px on Normal). Latest finger wins. Never move it back to a GestureDetector pan.
- **Two device-local settings** (`device_preferences` v25, never synced, survive logout): `ControlSize` (Small 0.8 / Normal 1.0 / Large 1.25 / Huge 1.5, scales the d-pad's 190 dp and turn buttons' 220 dp caps) and `SwipeSensitivity` (Low 24 / Normal 14 / High 8 px). Both enums are index-stored: never reorder.
- A bigger control raises the control zone's floor (`GameBottomBar.zoneMin`, used by solo and Versus), so on a short phone the board gives up height. Swipe and the stick keep the 150 dp floor.
- `ControlTuning` (`lib/widgets/control_tuning.dart`) is the one tuning panel, used in Settings → Controls, the Pause sheet and the intro: sensitivity for swipe, size + position for the d-pad, size for turn buttons, nothing for the stick.
- **"Pick your controls" intro** (`lib/widgets/dialogs/control_choice_dialog.dart`, `ControlsIntro`): once per install, before the player's SECOND game (never the first: play-first is load-bearing for D1), and once for existing players on their next game. SharedPreferences `controls_intro_seen_v1`.
- **The floating stick is the default for NEW installs** (owner, 2026-12-12; `GameSettingsCubit.applyNewInstallStickDefault`). Decided once per install (SharedPreferences `controls_default_stick_v1`): no game started, intro not seen, still on swipe → stick. Everyone who installed earlier keeps their controls. The intro still asks before the second game.
- **Every control choice carries a tag chip** (`LBControlChoice.tag`, one map in `LBControlChoice.tagFor`): Swipe "Classic", D-pad "Precise", Turn "Relaxed", Stick "Creator's favorite" (gold, `favorite: true`; only the stick gets it). Same in the intro, Settings and the Pause sheet. The stick's idle hint has a second line, "Slide up, down, left or right" (`gameJoystickHintDetail`), in solo and Versus (shared `FloatingJoystick`) and in the first-games `ControlsHint`.
- Tests: `test/widgets/swipe_detector_test.dart`, `control_size_test.dart`, `control_tuning_test.dart`, `test/control_settings_test.dart`, migration replay to v25.

### Tap to turn and the late-turn hold (9.5.4, Dec 2026) (LOAD-BEARING)
- **Stick players can tap the board** (`tapSteer`, `lib/game/engine/tap_steer.dart`): a tap turns the snake toward that side of its head. New players tap the board instead of pushing the stick. A tap mostly ahead, or in line with the snake, does nothing; a tap behind turns to its side, never a reversal. Solo only, stick only: swipe, d-pad and turn buttons are unchanged. It goes through `_handleSwipe`, so `input_quality` counts it as a turn.
- **The late-turn hold is short** (`LateTurnGrace.holdMs`): half a tick, 60 to 90 ms (it was a whole tick, up to 160). `beginner_wall_hold_ms` is 160 (was 450). The owner found the snake visibly stopping without a game over; don't lengthen it again without them. **Versus still holds one server tick**: that rule lives on the server and in the replay check, so changing it needs a new protocol version and a backend deploy.

### A run is saved whenever the app closes after a crash (9.5.5, Dec 2026) (LOAD-BEARING)
- Between the crash and game over (death animation, crash message, revive offer, Time Attack +30 s offer) nothing is saved yet. Closing the app there used to lose the whole run: best score, coins, XP, stats and `game_over`. `GameCubit.settleRunOnAppBackground` now ends and saves it (`end_trigger` = `background`) on `hidden` / `paused`. Coming back shows that run's game over.
- **Every ad that pays for such an offer must run inside `holdOfferWhile`**: a rewarded ad backgrounds the app itself, and without the hold the run would end behind the ad.
- Back on an offer means "no thanks" and leads to the score (`handleBackAfterRunEnd`), not to the quit dialog.
- Tests: `test/presentation/game/crash_background_test.dart` (a real `GameCubit` with stand-in services; reuse it for other run-flow tests).

### Early games and low scorers (9.5.5, Dec 2026)
Players who stop after one game leave within seconds of game over, and easier starts did not bring anyone back (`assist_v1` and `onboarding_pace_v1` were flat). So:
- **AGAIN can be pressed about 0.9 s after game over in the first three games too** (it was 2.65 s). The full reveal keeps playing above it. The 900 ms tap guard stays: AGAIN can start an ad.
- **`RunTip`** (`lib/services/run_tip.dart`): one line where the chart caption goes, after a run under 100 points in the first ten games. Stick players learn that they can tap the board.
- **Zen is suggested after Classic games 4 and 8** when a wall ended the run and the best score is under 300 (`ModeSuggestion`).
- Judge it on the dashboard's Retention page by first app version: games on day one, then D1.

### Continue your game later (Dec 2026) (LOAD-BEARING)
- A run is saved to the phone when the app leaves the screen (`SavedRunStore`, `lib/game/session/saved_run.dart`; SharedPreferences, never synced) and offered at the next launch and before a new run starts (`offerSavedRun`). It opens paused, with every clock where it stopped.
- Not saved: a run with no food yet, tournaments, races, and a run that has already crashed (that one is ended and saved, see above).
- **Every new way to start a run must call `offerSavedRun(context, startingNew: true)` first**, and every new field of `GameState` that matters mid-run must go into `SavedRun` (written and read there), or it is lost on the way back. NEW GAME counts the old run as abandoned.
- Tests: `test/presentation/game/saved_run_test.dart`.

### Mazes (Dec 2026) (LOAD-BEARING)
20 hand-made levels on a 15x15 board: eat the target, 3 lives, one star per life left. Offline and free. Code: `lib/game/maze/`, `lib/screens/mazes_screen.dart` (`/mazes`); reached from the last stop of Home's mode row and from Run Setup.
- **Stars are saved by maze number** (`GameStatistics.mazeStars`, synced, the higher count wins on both sides: `statistics_merge.dart` and the backend's `MonotonicMapFields`, one shared fixture). Never renumber or reorder; new mazes go at the end.
- A maze is Classic at its own steady pace: no levels, speed-up, power-ups, gifts, perks, golden apple, diet berry, revive, continue or replay. It never sets the high score or feeds the assist. Coins, XP and statistics count; ads as after any game.
- `GameCubit.stageMaze()` makes the next run a maze and it stays on for AGAIN; every other way of starting a run must call `leaveMaze()`. A race and a maze are never on together (`stageRace` / `stageMaze` switch the other off). It is not a `GameMode`: on analytics it is `game_mode` = `maze`, plus `maze_result` (`maze`, `result`, `stars`, `first_clear`, `eaten`; `maze` and `first_clear` need GA4 definitions).
- **A new or changed maze must pass `test/game/maze/maze_levels_test.dart`**: no dead ends, no single-square doorway, and a careful test player clears it. Corridors two squares high and shut at one end are traps.
- Look without a device: `flutter test tools/render_mazes_test.dart` (`build/mazes_*.png`).

### Step mode (Dec 2026) (LOAD-BEARING)
The snake moves one cell per swipe, tap, stick push or button, never on its own. Each apple brings a limited number of moves (shortest way + 8 to spare, down to 3). Code: `lib/game/step/`, `lib/widgets/step_mode_entry.dart`; last stop of Home's mode row and Run Setup.
- No clock: `_startGameLoop` arms nothing and `GameCubit._takeStep` plays each move. A blocked move is refused and costs nothing, so a run only ends out of moves or boxed in. An ordinary swipe or push is always one move; only a drag held past 250 ms repeats.
- Its own 10x10 board, only plain food. No high score, leaderboard, assist, power-ups, revive, continue, replay or practice. Best score is device-only (`StepBest`). Coins, XP and statistics count; ads as after any game.
- `GameCubit.stageStep()` turns it on and it stays on for AGAIN; `leaveMaze()` turns it off too. `stageRace`, `stageMaze` and `stageStep` switch each other off. On analytics it is `game_mode` = `step`, plus `step_result`.
- `GameState.isOffRecord` = maze or step: check it before anything that ranks or records a best.

### Closing the game ends the process (10.0.0, Dec 2026) (LOAD-BEARING, TEMPORARY)
Swiping the game out of recent apps crashed in the Mali graphics driver while Flutter took its engine apart ("pthread_mutex_lock called on a destroyed mutex"): most of the Android 17 crashes, and Android 16 does it too. `MainActivity.endProcessBeforeEngineTeardown` (Android 14+) ends the process first. Measured 2026-12-31 on the A24 and the Tab A9+: 8 crashes in 16 closes before, 0 in 24 after.
- Scores and coins are safe: opening recent apps pauses the game, which saves the run. It doesn't run on rotation or when Android rebuilds the activity.
- **Remove it once a stable Flutter contains flutter/flutter#196902** (commit 9424ac4a; 3.50.4 doesn't).
- The other Android 17 crash (WebView, "nullptr passed as aSurfaceControl argument") is not fixed by this.

### Daily board (10.0.0, Dec 2026) (LOAD-BEARING)
One board a day, the same start and the same food for everyone, with its own ranking (today and yesterday). Code: `lib/game/daily/`, `lib/screens/daily_board_screen.dart` (`/daily-board`), `lib/services/daily_board_service.dart`. Reached from Daily, Run Setup, Home's mode row and game over; hidden in the first three games.
- **A day is a UTC day**, like the daily challenges. The food comes from `DailyBoard.seedFor(day)` through `RaceFoodOrder` on a fixed 20x20 board. **Never change the seed, the size or the food rules** without a new version in the seed text, or two app versions play different boards in one ranking (a test pins one day's food).
- **It is a race run without a rival** (`RaceRun.dailyDay`, `state.isDailyBoard`; `state.isRace` is true too), so it has every race rule: Classic, Normal, standard pace, no power-ups, revive, continue or saved run. It never touches the high score or the normal rankings, because the food can be learned. Coins, XP and statistics count; ads as after any game.
- `GameCubit.stageDailyBoard()` turns it on and it stays on for AGAIN; `leaveRace()` and every other `stage...` turn it off. AGAIN after midnight UTC plays the new board.
- **Upload:** `GameEndPipeline` queues the run (`SyncDataType.dailyBoard`), `SyncEngine` sends the best of each day to `POST /daily-board/scores`, and the server keeps the best. Today's best is also on the phone (`DailyBoardBest`, device-only) so it shows offline. The autopilot never uploads.
- The backend part (migration `AddDailyBoardScores`) has been live since 2026-12-31.
- Analytics: `game_mode` = `daily_board`, event `daily_board` (`stage` opened / finished, `source`, `score`, `new_best`, `tries`; `tries` needs a GA4 definition).
- Look without a device: `flutter test tools/render_daily_board_test.dart` (`build/daily_board_*.png`).

### Try that again: practice (Dec 2026) (LOAD-BEARING)
Game over offers the last ~5 s before a crash as practice, as often as the player likes. Code: `lib/game/practice/`, `lib/screens/practice_screen.dart`.
- **Nothing in there counts**: no score, coins, statistics, saved run, run events or ads. It has its own `PracticeCubit` and never touches `GameCubit`, so the finished run behind it can't change.
- The button keeps its place but stays hidden while CONTINUE is open: it must never compete with the revive ad.
- Not in the first three games, tournaments, races, mazes or Step mode, nor after a run that ended without a crash.
- `PracticeRecorder` holds the snapshots in memory only and starts over whenever the snake is put somewhere else (revive, Rewind, new life).
- `FlameGameBoard(source:)` draws any `Cubit<GameCubitState>`; without it, the app's own game.
- Event `practice` (`result`: `started` / `crashed` / `made_it`, `tries`).

### First goals and the Sprout skin (Dec 2026) (LOAD-BEARING)
Six small goals for new players, one at a time, in NEXT UP's place on game over (`lib/models/first_goals.dart`, `first_goals_panel.dart`).
- **Behind game tuning `first_goals_enabled`, default off.** Turn it on with an experiment for new installs. To see it: debug build with `--dart-define=LB_FIRST_GOALS=true`.
- Read from lifetime statistics: nothing new is stored or synced. Game over opens before the run is written down, so `GameCubit.firstGoals` adds the run itself until it is.
- The run that finishes them always shows the panel, ahead of the reminder row, mode tips and the controls check.
- Finishing all six owns the Sprout skin (`PremiumState.firstGoalsDone`), worked out on the device like the Season cosmetics: **never send it upward**. It can't be bought and is not part of Pro.
- Event `first_goals` (`done`, `finished_now`, `goal`).

### Days in a row (Dec 2026)
`PlayStreak` (`lib/models/play_streak.dart`) counts days with a finished game from `dailyPlayTime`; one missed day in a row is forgiven. Shown on Daily, the daily bonus popup and once a day on game over (from 2 days). The daily bonus's own day (1 to 7) is not a streak. Event `play_streak` (`streak`).

### After a new best (Dec 2026)
Once a day, a new best is followed by a different mode under AGAIN (`ModeSuggestion.afterNewBest`: Time Attack, Power-Up Madness, Multi Food in turn), only after the reminder row has had its say. `mode_tip` stage `shown_best`.

### How fast the snake moves
`GameState.gameSpeed` (ms per square): the difficulty's start (380 / 300 / 220), minus 10 a level (15 Speed Challenge, 20 Time Attack), then up to 40% faster as it grows (0.8% a segment). Speed Boost halves it, Slow Motion is 1.5x, never under 50 ms. `test/presentation/game/snake_speed_test.dart` times the running game against it.

### Text that must fit in 20 languages (9.5.4)
- `LBFitText` (`lib/widgets/lb/lb_fit.dart`) shrinks a name until no word breaks in the middle. It uses a `LayoutBuilder`, so never put it under `IntrinsicHeight`; use a `FittedBox` there (`LBSectionLabel`, `LBChip`).
- **Arabic and Persian flip numbers joined by spaces, plus signs and x**: "562 / 700" came out as "700 / 562" and "+20 x2" as "x2 20+". Put a left-to-right mark (`\u200E`) first, or set `textDirection: TextDirection.ltr` on a text that is only numbers. `{a}/{b}` without spaces is fine.

### Versus turns carry a tick, and the Duel look (9.5.4, Dec 2026) (LOAD-BEARING)
- **A turn names the tick it happens on.** `SendTurn(roomCode, direction, tick, seq)`: the server applies it on that tick, or on the next one if it arrives late, one turn per tick. Snapshots return `turn_seq` (the last turn applied) and `held`. Before this the phone had to guess where a turn landed, and every wrong guess dragged the player's own snake sideways or back.
- **`turn_seq` in a snapshot is the only sign that the server supports it.** Without it `LocalSnakePredictor` keeps the old path, so never remove either side: old apps still send the plain turn. Bot matches run on the phone and don't use any of this.
- The rival is played back from a buffer and never predicted. After a second of silence (seen in real matches: one lost packet on a long route) both snakes pause and then **run quickly through the cells they missed** (`TickClock.rushing`, up to 6 ticks). Never go back to jumping there: it looked like a teleport.
- **The lobby keeps READY and START in view**, below the scrolling part. On a tablet's side the room sits beside the players, and the result card gets its short layout.
- **Test movement with snakes that turn**, never only straight ones: `test/game/multiplayer/turning_match_test.dart` plays two turning players over a slow link and fails on jumps, sideways slips and wrong guesses.
- **Duel look** (owner's pick): `VersusMatchHeader` paints one colour corner per player and is always left to right; the board runs nearly edge to edge with the theme's backdrop and food; solid tube snakes, no outlines. The rival's colour is `LBPalette.rival`, which switches to blue when the player's own snake is reddish.
- See the real screen without a device: `flutter test tools/render_versus_test.dart` writes `build/versus_*.png` (themes, small phone, tablet, landscape, ar, de).

### Server game tuning and adaptive assist (after 8.3, Nov 2026) (LOAD-BEARING)
Full design, data and rollout: `docs/GAME_TUNING.md`. No Firebase Remote Config (paid now): the backend serves it.
- **`GET /api/v1/game-tuning`** (anonymous, ETag, 30 s server cache), edited on the dashboard's **Game tuning** page. `TuningService` (`lib/services/tuning/`) layers: cached document (SharedPreferences) → built-in defaults → clamped by `GameTuning.fromValues`. **Defaults must equal how the game played before tuning**, so an unreachable server changes nothing. Values are read once per run in `GameCubit.startGame`, never mid-run. A new knob needs a field + clamp range in `GameTuning`, a row in the dashboard's reference table and in the doc.
- **Experiments:** variant = FNV-1a 32 of `key:installId` on cumulative weights, identical in Dart (`fnv1a32`) and C# (`GameTuningBuckets`); both pinned by the same test vectors, never change one without the other. Enrolment is sticky on the device; `audience: "new"` excludes installs that had already played.
- **Adaptive assist** (`lib/game/assist/adaptive_assist.dart`, off unless tuning turns it on): early-death share of the last 5 runs → level 0–3 → slower start (+25 ms/level) and `GameState.rampScale` (softer level and length ramps). Normal difficulty, free-play modes, no tournaments, never at best score ≥ 500. It only ever makes the game easier and is never tied to prices, rewards or ads (owner's line after the Candy Crush write-up). `rampScale` 1.0 must stay the exact old curve (test).
- `game_over` carries `difficulty`, `start_speed_ms`, `assist_level`, `tuning_version`, `exp_variant`; user property `exp_variant`. Ad cadence (`interstitial_every_n_games`, `interstitial_min_gap_s`) and `revive_coin_cost` are tunable too.

### Score badges and Versus login (after 8.3.1, Nov 2026)
- **Score badges** ("+10", "+20 x2") are drawn by `ScorePopupLayer` in a Stack directly over `FlameGameBoard` (`GameScreen._boardWithPopups`), placed from the eaten cell in board coordinates (`ScorePopupPlacement`), clipped to the board and pointer-transparent. One badge at a time, one size for every combo (11 px, pop to 1.12×). Never go back to measuring the board's screen position: the old layer did that once in global coordinates and drew in another space, so badges landed over the controls (owner, 2026-11-29). Tests: `test/widgets/score_popup_test.dart`.
- **Versus hub login** goes through `HubAuth` (`lib/services/multiplayer/hub_auth.dart`): the JWT is renewed silently from the Firebase sign-in before every negotiate and reconnect, and a 401 drops the token, re-mints it and retries once (no fallback URL, no "sign in again"). **Owner's rule: a player is never asked to sign in again because a token expired.** Tests: `test/services/hub_auth_test.dart`.

### Launch splash and event promo (8.3)
The Miami Nights launch splash (Nov 18) and the Home "try the Miami Nights theme" pop-up were removed in 8.3: the owner judged both were hurting players. The native splash is back to the Cell S splash from before 94e0c7f (solid `#0F380F` + logo; `drawable/background.png` is a 69-byte solid image again, so the nodpi rule below only matters if a full-screen `background_image` ever comes back). The Miami Nights theme itself stays in the picker (free until Dec 7, then paid).

**About is a full screen** (`lib/screens/about_screen.dart`, route `/about`) since 8.3, replacing the credits dialog: the game, what's inside (chips open each feature), the player's own stats, the developer note, feedback / website / rate / more games, thanks, and legal (privacy, terms; the open-source licenses row was removed at the owner's request on 2026-11-29). Opened from the Home menu and Settings → About. Render it without a device: `flutter test tools/render_about_test.dart` (PNGs in `build/`).

The rating prompt (`ReviewService`) asks from the 5th game on Android, with no day wait since 9.5.5 (it was 8 games / 3 days until 8.3, then 5 games / 1 day; most new players never come back for a second day). **iOS asks from the 3rd game with no day wait** (master after 9.1.0, Dec 2026): iOS had 0 ratings in every storefront, ~20 installs a week, and App Store search ranks on ratings (`docs/APP_STORE_GROWTH.md`, "iOS vs Android check"). Still only right after a new personal best or a rare achievement, and at most once per 60 days.
**From 9.5.4 it only asks on Home** (owner, 2026-12-29; it used to pop up mid-game or over the revive offer): a new best or achievement calls `noteGoodMoment` (kept 3 days), and Home asks once after the next finished run, when it is in front, has been calm for 2 s and no other popup is queued. Never call the store sheet from the game or the game-over screen.

### "More games" cross-promotion (8.1) (LOAD-BEARING)
A **MORE GAMES screen** (`lib/screens/more_games_screen.dart`, route `/more-games`) with one picture card per game (redesigned 2026-12-31: the first game gets the big "OUR PICK" card, the others a game picture, three facts and GET IT FREE; two columns on tablets) in `CrossPromo.games` (`lib/services/cross_promo.dart`), opened from the Home menu (MORE GAMES, above ABOUT) and from one Settings card with all the icons (MORE GAMES FROM US, between Help and Legal; `lib/widgets/lb_screens/settings/more_games_section.dart`). Owner, 2026-11-23: the owner's other **games** only (not the productivity apps): Space Shooter Classic (was Cosmo Strike until 2026-12-30; its analytics id stays `cosmo_strike`), Sunstone, Pourfect, Screw Out, Gridwell, Jadewell, Featherwell (added 2026-12-24), in that order. A game shows only on the store where it is live; all seven were live on both stores on 2026-12-24. **Both stores show the Google Play name, icon and look** (owner, 2026-12-31; the iOS listings follow). Icons and pictures come from `python tools/gen_more_games_art.py`, which cuts them from the other games' own folders; run it again when a game changes its look, after checking its live Play page. Space Shooter Classic's card has a live scene instead of a picture (`ShooterScene`, `lib/widgets/more_games/`, from Jadewell; still with reduce motion). Every fact (`moreGameFacts`) must be a claim of that game's own listing. Look without a device: `flutter test tools/render_more_games_test.dart` (`build/more_games_*.png`). Space Shooter Classic spec: cosmo-strike repo `marketing/cross-promo/MORE_GAMES_SPEC.md`.
- **Store-policy rules (Google Play + App Store):** no reward of any kind for installing or opening a promoted game (Play's incentivized-install ban, App Store 3.2.2); a normal list row opened only by the player's tap, never a pop-up, never at launch, during play or on game over; Android links only to Google Play and iOS only to the App Store (`PromotedGame.urlFor`, hidden on web/desktop); only the owner's own games, with the live listing's name and icon. Snake Classic is outside Designed for Families / the Kids category (Play target audience 13+, App Store 12+), which is what keeps plain store links allowed; the promoted games' own ratings (3+ to 9+) don't change that. If Snake ever targets children, Families/Kids rules need a parental gate before any store link: re-check before shipping.
- **Attribution:** Play link carries `referrer=utm_source=snake_classic&utm_medium=more_games` (Play Console → Statistics/Acquisition by utm_source); App Store link carries `ct=snake_classic_more_games` (App Store Connect → App Analytics → Campaigns).
- **Analytics:** `more_games` (`stage`: `opened` with `source` = `menu` / `settings`; `shown` when a card is built, i.e. scrolled near, once per visit; `tapped`; `open_failed`; `game`: e.g. `cosmo_strike`). Also `screen_view: moreGames`. Tap rate per game = tapped ÷ shown; installs come from the store consoles above.
- Adding a game: a new `PromotedGame` entry, its icon and picture in `tools/gen_more_games_art.py`, a `moreGames<Name>` description in all 20 arbs, and a case in `moreGameDescription` and `moreGameFacts`. Ask the owner first.

### Rewarded ads always pay (Dec 2026)
Coins for watching an ad use `CoinEarningSource.watchedAd`, which skips the daily earning cap and doesn't fill it. It used to be capped, so a player at the cap watched an ad, was told "+25" and got nothing. Never credit an ad bonus under another source.

### Coin cosmetics, Season cosmetics and temporary unlocks (8.1) (LOAD-BEARING)
- **Coin shop (Dec 2026, `docs/COIN_ECONOMY_2026-12.md` Option A):** a 15-item ladder, 300 → 6,000 (`CoinCosmeticCatalog.Items` on the backend; 8.1.0's glow 300 / neon 500 / fire 800 must keep their prices). Flagships and themes stay purchase / Pro only. **Weekly shelf** = 1 skin + 2 trails picked from the UTC ISO week alone (`WeeklyCoinShelf`, Monday 00:00 UTC), 20% off, identical for every player; the catalog's `coin_price` is the price charged now (old clients just show it), plus `base_price` / `featured` / `featured_until`. New clients send `expected_price`; a higher server price is refused with `price_changed` (nothing charged). Client: `CoinShop` (`lib/models/coin_shop.dart`) for affordable / next goal, Coins tab shelf + ladder, goal line + tab dots in the store, gold dot on Home's coins, a `coins` row in game-over NEXT UP. **None of it shows in the first three games** (`CoinShop.goalsVisible`, `isOnboardingRun`). The 2× coin ads pay at least 25 past onboarding (`AdRewardFloor`).
- **Coin-priced cosmetics** (prices only from the server: premium-content `coin_cosmetics` / `GET /cosmetics/coin-catalog`). Bought via `POST /cosmetics/buy-with-coins` (`CoinCosmeticPurchaser`). The server charges `users.coins`, which `/sync/coin-balance` overwrites last-write-wins, so the purchase runs inside `SyncEngine.runExclusive`: push the local balance, buy, then `StoreDao.adoptServerBalanceAfterCharge`. **Never queue a client `coin_transaction` for a server-charged item** or the charge doubles. Needs the backend from `feature/retention-2026-11` deployed first.
- **Season (battle-pass) cosmetics** are derived on the device (`SeasonCosmetics`) from the claimed free/premium tiers plus the built-in season table, and count as owned in `PremiumState`. The premium sync replaces owned sets with the server's list, and the server doesn't know the app's built-in season, so without this every sync stripped them. Never send the derived set upward.
- **Temporary unlocks** (1-day theme from the day-7 bonus, "watch 2 ads, wear it for a day") live in `TemporaryGrantsService` (SharedPreferences, device-only, never synced) and expire back to the previous selection. The day-5 bonus doubles Season XP for 24 h in `BattlePassCubit.bufferXP`.

### Miami Nights limited theme (added 7.6.2, 2026-11-18) (LOAD-BEARING)
A sunset-neon theme launched for the week of the big Nov 19 2026 game release. **Never name or allude to that game, its studio, its map/city names or its "Vice"/"Grand"/"Wasted" vocabulary anywhere public (store listings, What's New, push copy, product names). It is someone else's trademark and an IP strike lands on the developer account shared by ~20 apps.** The in-app announcement only nods at "the biggest game launch of the year"; keep it that vague.
- **Free window:** free for everyone until `PremiumContent.miamiNightsFreeUntil` (`DateTime(2026, 12, 8)`, local, so Dec 7 is the last free day). Change the end date there; every surface reads it.
- **After Dec 7 it is a paid theme:** sold on its own (store product `com.pranta.snakeclassic.miami_nights_theme`, `ProductIds.miamiNightsTheme`) and included with Pro. It is deliberately NOT in the "All 6 premium themes" bundle (`PremiumContent.nonBundleThemes` on the client, `ProductCatalog.BundleThemes` vs `ProductCatalog.Themes` on the backend). Anyone without it falls back to Classic when the window closes.
- **Price plan (owner, 2026-11-18):** $0.99 launch sale for one month from Dec 8, then $1.99. Play has no scheduled price change for one-time products: raise the `com-pranta-snakeclassic-miami-nights-theme` purchase option to $1.99 by hand on/after **2027-01-08**. In App Store Connect, schedule the $1.99 tier to start 2027-01-08 in the product's price schedule. Do NOT use a Play "offer" for the sale: our checkout buys the default purchase option, so a discounted offer would never apply.
- **Play product: DONE 2026-11-18**, Active, $0.99, backwards-compatible purchase option, 174 countries (same shape as crystal_theme). **App Store Connect product: DONE 2026-11-18** (Apple ID 6836344067, non-consumable, reference name "Miami Nights Theme"), price schedule already set: $0.99 from 2026-12-08, $1.99 from 2027-01-08 (nothing to change by hand on iOS).
- **Store products must exist before Dec 8:** create the non-consumable `miami_nights_theme` in **Play Console** (one-time product, same price tier as the other themes) **and App Store Connect** (non-consumable; a first IAP must be submitted with an app version, so attach it to the build that ships after 7.6.2, with a review screenshot of the theme). Until both exist, the store shows no buy price after Dec 7 on that platform. The backend change (ProductCatalog) must be deployed too, or purchases won't verify. **App Store: done.** All 175 countries, English (U.S.) "Miami Nights Theme" / "Sunset neon game theme", review screenshot from the in-game board plus notes on the free window, submitted together with 7.7.0 (77).
- **Index rule:** the selected theme is stored and synced by index, so `GameTheme` is append-only: `miamiNights` stays at index 10 and new themes go after it (`sleighther` = 11).
- **Look:** `lib/design/miami_nights_scene.dart` paints the scene (cached Picture). The board uses it at full strength (`LegacyBoardComponent`); `LBGridBackground` uses a darker version with a faint grid, a soft sun and a shaded horizon band so text keeps contrast. The game screen passes an explicit colour so the scene isn't doubled behind the board.
- **Announcement:** removed in 8.3 (the Home pop-up and the Miami launch splash; see "Launch splash and event promo"). `theme_promo` analytics no longer fires.
- **Owned-theme sync fix (same change):** the server reports owned themes as product ids (`crystal_theme`), but the client matched them against `GameTheme.name`, which is the display name ("Crystal"). Every individually bought theme dropped from state on each sync. `PremiumContent.themeProductIds` now maps them; every premium theme needs an entry (a test enforces it).

### Sleighther limited theme (8.4.0, Dec 2026) (LOAD-BEARING)
A free winter theme ("Sleighther" = sleigh + slither; the name stays "Sleighther" in every locale). Original art only: no film, brand or character IP.
- **Window:** Dec 15 2026 through Jan 1 2027, LOCAL time (`SleightherWindow`, `lib/models/sleighther_window.dart`). Hidden before (no teaser), free for everyone during, gone after. No store product, never owned, not premium, not in any bundle (`PremiumContent.limitedThemes`). The code stays after the window; the theme just stops showing.
- **Server override:** game tuning `sleighther_start` / `sleighther_end` (yyyymmdd, end inclusive) and `sleighther_enabled` (kill switch); defaults = the built-in window, so an unreachable server changes nothing. Read live through `PremiumContent.sleightherWindow` (applies on the next resume / tuning refresh, not per run).
- **One availability gate:** `PremiumContent.isThemeAvailable(theme)`. Every picker filters on it (store Themes tab: leads the free list and is the featured card in its window; Settings strip and counts), `isThemeUnlocked` is false outside the window even for Pro, and `ThemeCubit.setTheme` / `applyEquippedThemeFromBackend` refuse it.
- **Fallback when the window ends:** `ThemeCubit` remembers the theme worn before a limited theme (`theme_before_limited_v1`, SharedPreferences, device-only) and gives it back (else Classic) at cold start (before the first frame), on every resume and after a backend sync (`applyFallbackIfThemeRevoked`), on a synced choice from another device, and when a tuning refresh turns it off. Offline included. Ownership of the previous theme is re-checked by PremiumCubit.
- **Look:** `lib/design/scenes/sleighther.dart` (winter-night sky, snowy hills, snow-laden pines, red/green/gold string lights; snow falls on the board in `paintMotion`). Candy-cane body via `SnakeStyle.stripes` (bands by segment index, pre-blended opaque, so no flicker) with a red `SnakeStyle.head`. Food = a red bauble through the new `ThemeScene.paintFood` hook (normal food only; bonus/special keep the shared sprites; HUD/pause icons still show the apple sprite). Previews: `flutter test tools/render_scenes_c_test.dart` (`SCENE=sleighther`).
- **Launch-day notification:** LOCAL only (`EventThemeLaunchNotifier`, `lib/services/event_theme_launch_notifier.dart`), never a server push (older builds have no theme). 18:00 local on the effective start day, once per install, special-events toggle + OS permission respected, no permission prompt. Scheduled only while the app is in the BACKGROUND (on `paused`), cancelled on cold start / resume, so it never shows over a player. Tap → `nav_route: store_themes` (Store → Themes); `push_opened` type `event_theme_launch`. Cold-start taps on local notifications are now routed too (`getNotificationAppLaunchDetails`).
- **Older builds:** an index-11 theme synced to a pre-8.4 build clamps to 10 (Miami Nights), which that build's own fallback then drops to Classic if not owned. The backend's EntitlementRecomputer only resets catalog themes, so "Sleighther" as SelectedThemeId is left alone.
- Tests: `test/models/sleighther_window_test.dart`, `test/presentation/premium/sleighther_theme_test.dart`, `test/services/event_theme_launch_notifier_test.dart`.

### UI audit fixes and device rules (2026-11-19) (LOAD-BEARING)
- **Landscape is real on tablets.** Android 16 ignores the portrait lock on >=600dp screens for apps targeting SDK 36. Home, game, Versus, game over and the replay viewer have landscape branches (`width > height * 1.25`); any new full-screen layout needs one too. Verify on the Tab A9+ with `settings put system accelerometer_rotation 0; settings put system user_rotation 1` and restore `accelerometer_rotation 1` after.
- **60 Hz by default.** MainActivity sets `window.attributes.preferredRefreshRate = 60` on every onResume (native prefs `snake_display/cap60`); `preferredDisplayModeId` and the refresh_rate plugin's `disable()` do NOT work on Samsung (it lists only the active mode). High refresh is an opt-in in Settings, labelled with the panel's real max rate.
- **Gameplay banner jank is fixed by HCPP (2026-11-21, issue googleads-mobile-flutter#1551).** The cost came from animated/HTML5 ad creatives (e.g. a playable Pokémon GO banner): with them on screen the A24 dropped to ~43 fps with ~30% hitches; static ads, blank fills and Google's test unit ran at 60. `io.flutter.embedding.android.EnableHcpp=true` (APPLICATION-level meta-data in AndroidManifest.xml: the engine reads flags from the application, an activity-level entry is silently ignored) composites the banner in SurfaceFlinger: 58.6–59.9 fps on every window, with the same animated creative, normal and large banners alike. Flutter only enables it on Android 14+ with Impeller Vulkan and falls back to the old mode elsewhere. With HCPP the game draws into an `ImpellerSurface` layer, not the SurfaceView BLAST layer, so SurfaceFlinger `--latency` must target that layer. Profiling flags: `LB_AUTOPILOT=true`, `LB_PROFILE_NO_BANNER=true`, `LB_TEST_BANNER=true` (Google test unit in a profile build), `LB_LARGE_BANNER=true` (large anchored adaptive size). `DisableMergedPlatformUIThread` crashes on Flutter 3.50.
- **Text scale** is clamped to 0.9-1.6 (main.dart). Fixed-height surfaces use `LBFitHeight` or cap their own scale (`hudMaxTextScale` = 1.3 on the game HUD). `test/widgets/text_scale_test.dart` guards overflow at 1.6.
- **Brightness tokens:** boards are 20% toward black (not 35%), `inkMuted` .74, `inkDim` .56 (AA on small text). Don't drop them back.
- **Home gestures:** pans starting in the status-bar / gesture-bar strips are ignored, or pulling the notification shade steers the snake into Setup.
- **Miami Nights** draws a solid dusk base under outlined/muted/gold blocks and an opaque header band (LBScaffold), so the scene never sits behind text.
- **Shared test devices** (A24 RR8W901JDRL, Tab A9+ R83X309RLNR) are used by other Claude sessions (cosmo-strike, jadewell, ...): ask before taking one, check the foreground app before every tap, release with a message. Never restart adb.

### Motion system (feature/motion, 2026-11-19)
- **One rhythm:** every duration/curve comes from `LBMotion` (`lib/design/lb_motion.dart`); the spec and per-interaction table are in `docs/MOTION_SPEC.md`. Never hard-code timings. Reduce motion = `LBMotion.reduced(context)` (OS flag) -> fade or instant.
- **Building blocks:** `LBPressable` (press sink/spring, used by LBBlock), `LBStaggerIn`/`LBStaggerGroup` (screen entrances, once per screen), `LBRollingNumber` (odometer digits, text and cell font), `LBCoinFly` + `LBCoinTarget` (coins fly to a counter), `LBClaimPop`, `LBToggle` cell slide, `LBCellsBar` cell-by-cell fill, idle glow pulse on primary blocks (cached glow, opacity only).
- **Game over** is one beat sheet (`lib/widgets/lb_screens/game_over/game_over_beat_sheet.dart`): beats table at the top; tap skips; returning to the same run shows the end state; the existing TapArmGuard still gates AGAIN.
- **In-game** effects (`board_effects_component.dart`, `effect_curves.dart`) trigger only from tick events, use the game clock (freeze on pause) and a fixed slot pool. Measured on the A24 with autopilot + no banner: 60.0 fps, 0 late frames.
- **Tests:** `test/flutter_test_config.dart` turns the infinite idle glow pulse off (`LBBlock.idleGlowPulse = false`) or `pumpAndSettle` hangs. Keep it if you add your own test config.
- When testing on a release build, never tap blind during game over / ad flows: a live ad can be clicked by accident (AdMob policy risk).

### Theme scenes (feature/theme-scenes, merged 2026-11-21) (LOAD-BEARING)
Every theme has a painted scene behind the menus and the game board, not just a palette.
- **Where:** `lib/design/scenes/`, one file per theme. `theme_scene.dart` holds the `ThemeScene` interface: `paintBackdrop(menu:)`, an optional cheap `paintMotion`, `cardBase`, `headerBand`, `primaryGradient`, `SnakeStyle` and `busyBoard`. `scenes.dart` registers them (`registerThemeScenes()` in main.dart). LBGridBackground, LBScaffold (header band), LBBlock (card base, primary gradient), LegacyBoardComponent (board backdrop + motion) and the board painter (snake style) read the registry. Never add `theme == GameTheme.x` checks for scene looks.
- **Performance:** `ThemeScenes.paint` bakes each backdrop ONCE into a GPU image (`Picture.toImageSync` at device pixel ratio) and blits it every frame. Replaying the recorded Picture per frame cost Space 38 ms of raster (26 fps) on the A24. After the change all 11 themes measure raster p50 ~5 ms and 0–1.3% late frames. Keep `paintMotion` to a few dozen primitives: no blur, no saveLayer, no allocations.
- **Phone menus:** the Home score band (roughly 14–29% of the height) and the coin counter must stay clear of scene art. Put art at the edges or beside the PLAY block (see the `h > w * 1.3` branches).
- **No ring around food**, on any theme (the owner rejected it twice).
- The image cache survives hot reload: use hot restart (R) after editing a scene.
- **Debug only:** `--dart-define=LB_ALL_THEMES=true` unlocks every theme for tuning (compiled out of release builds). Preview renders: `flutter test tools/render_scenes_{a,b,c}_test.dart` (PNGs in `build/`).
- **Turn feedback:** two faint chevrons (`EffectCurves.turnDuration`, 360 ms). The board re-syncs on `lastAcceptedInputAt` (FlameGameBoard buildWhen), and the cubit keeps the stamp 400 ms. **No head stretch:** it jerked sideways mid-glide. **Rounded elbows only with snap movement:** with the glide they hopped a segment every move and flickered.
- **Smooth-glide snake (owner: it "flickers a lot", eyes watering):** bend cells get a fixed square so corners stay solid, and segment colours are pre-blended to opaque so overlaps at bends don't double up. Never flash the body: no white eat flash, brighten or wash.
- **Eating:** the game removes the food one glide before the drawn head reaches it, so the painter keeps it (`_drawEatenFood`) until the head covers it. The mouth stays wide open for the whole glide and closes only after (`EffectCurves.mouthAfterBite`). The swallow (`growRippleT`, 600 ms) starts when the glide ends: the food slips about two segments into the neck inside a small bulge and fades out. The owner wants "it went in", **not** a trip down the whole body.
- **Head eyes and mouth face the glide direction** (`_glideDirection`, previous head cell to current), never `currentDirection`. That one already holds a queued turn, so the open mouth faced the side and looked shut from the food's side.
- **`GameCubitState.copyWith` keeps `tickEvents` when the game state is unchanged.** Dropping them lost every bite whose tick shared a frame with an input emit, because the board only builds the latest state.

## In-App Purchase Setup (RTDN)

### Google Play RTDN Setup
1. Create a Google Cloud service account with Android Publisher API access
2. Download the service account JSON and place it at `snake-classic-backend/google-play-service-account.json`
3. In Google Cloud Console:
   - Enable Cloud Pub/Sub API
   - Create a Pub/Sub topic (e.g., `snake-classic-rtdn`)
   - Create a push subscription pointing to: `https://snakeclassic.pranta.dev/api/v1/purchases/webhook/google-play?token=YOUR_TOKEN`
4. In Google Play Console:
   - Go to Monetization setup > Real-time developer notifications
   - Set the topic to the Pub/Sub topic created above
5. Set environment variables in backend `.env`:
   - `GOOGLE_PLAY_SERVICE_ACCOUNT_PATH`
   - `GOOGLE_PLAY_PACKAGE_NAME=com.pranta.snakeclassic`
   - `GOOGLE_PLAY_PUBSUB_VERIFICATION_TOKEN`

### Apple App Store Server Notifications V2
1. In App Store Connect:
   - Go to App > App Information > App Store Server Notifications
   - Set Production URL: `https://snakeclassic.pranta.dev/api/v1/purchases/webhook/app-store`
   - Set Sandbox URL: same but with sandbox backend
2. Generate App Store Connect API key and set in backend `.env`:
   - `APPLE_KEY_ID`, `APPLE_ISSUER_ID`, `APPLE_PRIVATE_KEY`, `APPLE_BUNDLE_ID`

### Testing
- Use Google Play Console test tracks for subscription testing
- Use sandbox Apple ID for iOS testing
- Monitor Hangfire dashboard at `/hangfire` for background job status
- Check subscription events via `GET /api/v1/subscription/history`