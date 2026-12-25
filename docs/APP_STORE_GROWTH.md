# App Store growth (iOS): state and next steps

Written 2026-11-24 on Windows for **future macOS sessions**. It covers what
was done for iOS store growth, what's running now, and what only a Mac can do
next. Read it before any App Store Connect (ASC) or iOS-build work.

App: **Snake Classic: Retro Arcade**, Apple ID **6779621362**, bundle
`com.pranta.snakeclassic`. ASC: https://appstoreconnect.apple.com/apps/6779621362

---

## 0. Check of 2026-12-25 (read this first)

- **The Analytics Overview tiles cover about 90 days**, even with `dateSpec=d30`
  in the URL. The "30 days" figures of 2026-11-24 and 2026-12-15 below (279 and
  262 downloads) are really ~90 days. Use Analytics → Metrics and check the
  date range shown on the page.
- **True 30 days (Nov 24 – Dec 23):** 84 first-time downloads (81 in the 30 days
  before), 8,321 impressions (11,182), 213 product page views. 64 of the 84 came
  from App Store search. Top: Mexico 12, Brazil 9, US 8. Still 0 ratings.
- **Product page test:** original 1.14% (761 unique impressions), Treatment A
  1.46% (716), confidence 0%. No winner; keep it running.
- **Search positions (iTunes search API, Dec 25; approximate):** "snake classic"
  US #6, BR #12, MX #12; "classic snake" US #24; "la viborita" MX #30; "jogo da
  cobrinha" BR #70; "snake" / "snake game" not in the top ~190 in US and BR.
- **Keywords:** pt-BR and es-MX get new lists with 9.5.0 (`cobrinha`,
  `viborita`), see `store_listings/ios_metadata.md`. Check the positions again
  about 3 weeks after 9.5.0 is live.
- **Apple Ads:** Apple's list of countries where advertisers may live does not
  include Bangladesh (ads.apple.com/app-store/countries-and-regions, read Dec 25).

## 1. Where iOS stands (2026-11-24)

- **iOS 8.1.0 (build 87) is live** (Ready for Distribution, approved
  2026-11-23). It carries the 8.1 retention release: daily bonus items, NEXT UP
  panel, coin cosmetics, More games screen, iOS rating prompt.
- **ASC Analytics, 30 days to Nov 22:** first-time downloads **279 (+262%)**,
  impressions 31.8K (+177%), product page views 651, impression → download
  conversion **1.05%** (+31%), redownloads 4. For scale: Play does ~8.5K
  installs per 28 days. Sources: App Store search ~3 page views a day, browse ~2.
- **Ratings: still 0.** This is the biggest drag on search-result taps and
  conversion. The in-app prompt is gated at 5 games / 1 day (aab9c41, 7.6.2).
  Never incentivize ratings.
- **GA4, 28 days:** iOS 96 active users (76 new) vs Android 10,041. iOS ad
  revenue $1.18 vs Android $95. iOS engagement 5m26s vs Android 12m46s.
  GA4 new users (76) < ASC downloads (279): many downloads never open the app,
  and older iOS builds logged less.
- Earlier work (2026-11-18, see memory/ios-app-store-growth): category moved
  from Board to **Casual + Action**, Settings "Rate" row fixed (needed
  appStoreId), What's New in all 10 locales.

## 2. Running now: Product Page Optimization test

**Status 2026-12-03 (macOS session):** approved, running since Nov 25 (9 days).
Conversion: original 0.99%, Treatment A 0.78% (−21.6%), and Apple still shows
"Collecting Data" (no confidence yet). Left running; check again around Dec 16–23
and stop it then if Treatment A is still behind.

**"Painted themes vs classic green"**: submitted 2026-11-24 11:41, status
**Waiting for Review** (ASC → App Review → Submissions).

- ASC link: https://appstoreconnect.apple.com/apps/6779621362/distribution/optimization/875327fb-b277-4c04-af9e-bdf739ac658a
- 1 treatment ("Treatment A"), **50% traffic**, **all 10 localizations**.
  None of the localizations has its own screenshots, so every language
  inherits the en-US set (checked: pt-BR shows the new set).
- **Hypothesis:** the live screenshots are all the same green Classic theme and
  open on the Home screen with a vague caption ("THE BOARD IS ALIVE"). None
  shows the 11 painted theme scenes added in 8.0. Leading with colorful
  gameplay and a plain "this is classic snake" caption should lift impression
  → download conversion.
- **Treatment A iPhone screenshots (6.5", 1284×2778), in order:**
  1. `CLASSIC SNAKE / REDRAWN` (Miami Nights gameplay, long snake, "×10 ON FIRE")
  2. `11 THEMES` (Space theme gameplay)
  3. `CHAIN BITES` (Ocean theme mid-combo)
  4. `8 MODES` (Home on Miami Nights)
  5–10. The live set's `RUN UNCOILED`, `1V1 LIVE`, `DAILY LOOT`,
     `147 TROPHIES`, `CLIMB THE RANKS`, `WAY MORE DRIP`

  Files 1–4: `store_listings/app_store_ppo_2026-11/`. Files 5–10 are the
  existing ASC assets (also in the owner's design artifact, below).
- **Unchanged in the treatment:** iPad screenshots (still the green set), app
  icon, header asset, text.
- **The original** (control) is the live green set: 01-home … 10-rematch.

### If App Review rejects the treatment
Read the reason in ASC → App Review. The likely risk is "screenshots must be
from an iOS device". Treatment shots 1–4 were captured on an Android phone (Galaxy A24)
with the Android status and gesture bars cropped off and an iPhone-style status bar drawn on. The
app UI is identical Flutter, so this complies with guideline 2.3.3 (show the
app in use, no other platform's UI), but if Apple objects, **re-capture
on the iOS simulator** (section 4) with the same captions and resubmit. The live
page is never affected by a rejected treatment.

### Reading the result
- ASC → Analytics → Acquisition → **Product Pages** (or the test's own page)
  shows impressions, conversion rate per treatment, and Apple's
  "improvement" with a confidence indicator.
- At ~650 page views and ~30K impressions a month, expect **3–4 weeks** before
  the result is clear. Don't call it on a few days of data.
- Decide on **impression → download conversion** (search results show
  the first screenshots, so impressions are the right denominator), not page views.
- **Treatment wins** (Apple shows it as better with high confidence): use the test's
  "Apply Treatment" to the original product page, or upload files 1–4 as the
  first four 6.5" screenshots of the next app version. Then do the same idea
  for iPad 13" (new captures at 2048×2732) and stop the test.
- **Loses or flat after ~4 weeks:** stop the test, keep the original, and try
  the next idea (section 5).
- Only one PPO test can run at a time. Stop this one before starting another.

## 3. Generator: how treatment screenshots are made

- `tools/store_shots/gen_store_shots.py` (Pillow) is a Python port of the
  Claude Design generator `tools/gen_store_shots.js`, which made the live set.
  Same layout: dark grid, brand row, pixel-cell headline (one line can be gold
  via `accent`), subtitle, the capture in a rounded device frame.
- Jobs file: `tools/store_shots/jobs_ppo_2026_11.json`, raw captures in
  `tools/store_shots/raw/`. Run:
  `python3 tools/store_shots/gen_store_shots.py tools/store_shots/jobs_ppo_2026_11.json`
- Headline glyphs exist for A–Z except J and Q, 0–9, `! . ? - /` and space. Keep
  headlines ≤ ~13 characters per line or the cells shrink.
- The four files in `store_listings/app_store_ppo_2026-11/` are the exact
  uploaded images. They used the design artifact's rounded icon for the brand
  row; the repo script uses `assets/icon/ios_icon.png` with a rounded mask, so
  a re-run differs by a few pixels in the brand row only.
- **All older store assets** (live iPhone 6.5" set, iPad 13" set, Play
  screenshots, feature graphics, App Store header/search creatives, the
  living-board kit, the original JS generators and their jobs files) are in
  the owner's Claude Design artifact:
  https://claude.ai/artifact/RirFW34gwdyBZrbB9qKLmH (paths under `project/`,
  e.g. `project/iphone-screenshots/`, `project/ipad-13-screenshots/`,
  `project/tools/gen_store_shots.js`, `project/tools/ios_jobs.json`). Read
  files with the Artifact tool's read action and `path`.

## 4. On macOS: capture real iOS screenshots (preferred for new sets)

A Mac can capture on the iOS simulator, which gives a real iPhone status bar,
so no faked bar and no App Review risk.

1. Debug build with the screenshot flags (all compile-time, debug-only for
   themes):
   ```
   flutter run -d "iPhone 16 Pro Max" \
     --dart-define=LB_ALL_THEMES=true \
     --dart-define=LB_AUTOPILOT=true \
     --dart-define=LB_PROFILE_NO_BANNER=true
   ```
   - `LB_ALL_THEMES` unlocks every theme (debug only, compiled out of release).
   - `LB_AUTOPILOT` makes the snake steer itself, so after ~60 s the snake is long and
     combos ("×N ON FIRE") show. It's a profiling aid; never ship it.
   - `LB_PROFILE_NO_BANNER` keeps the banner slot empty (no test ad in shots).
   - For believable stats/trophies/ranks, a signed-in **test** account can be
     seeded with `--dart-define=LB_SEED=true` (CLAUDE.md, "Seeding Test Data").
2. Clean status bar:
   `xcrun simctl status_bar booted override --time 9:41 --batteryState charged --batteryLevel 100 --cellularBars 4 --wifiBars 3`
3. Pick a theme: Store → THEMES → APPLY (or Settings). Strongest scenes:
   Miami Nights, Space, Ocean, Cyberpunk, Crystal.
4. Capture: `xcrun simctl io booted screenshot raw/<name>.png`
   (6.9" sim → 1320×2868; 6.5" → 1284×2778. The generator scales any size.)
5. In the jobs file set `"ios_status_bar": false` and no crops for simulator
   captures, then run the generator.
6. iPad: same on an iPad Pro 13" simulator; the output canvas must be
   2048×2732 (the JS generator's `ipad` kind; port it if needed).
7. `xcrun simctl status_bar booted clear` afterwards.

## 5. Next ideas, in order

1. **Ratings.** Check ASC → Ratings and Reviews weekly. If still 0 after 8.1.0
   has been live ~2 weeks, check the iOS prompt fires (5 games / 1 day gate,
   `in_app_review`). On a device, StoreKit shows at most 3 prompts a year and
   never in TestFlight/debug the way it does in production.
2. **Icon test (Mac only, needs an app build).** PPO icon treatments must
   use alternate icons **inside the submitted binary**. Steps:
   - Add each alternate as its own `.appiconset` in
     `ios/Runner/Assets.xcassets` (e.g. `AppIcon-Neon`), NOT inside
     `AppIcon.appiconset`: `dart run flutter_launcher_icons` owns that set.
   - In Xcode, Runner target build settings: **Include All App Icon Assets** =
     Yes (`ASSETCATALOG_COMPILER_INCLUDE_ALL_APPICON_ASSETS`), or list them in
     **Alternate App Icon Sets**.
   - Ship that build (`./tools/release_ios.sh`). Then ASC → PPO → new test →
     treatment icon picker lists the alternates.
   - Candidates: the current pixel-S on green vs a colorful theme-scene icon.
     Ask the owner before designing icons.
3. **iPad treatment** with painted themes (after the iPhone result).
4. **Custom Product Pages** (free): e.g. a "Classic Snake" page and a
   "Multiplayer 1v1" page. Only useful with a link that sends traffic there
   (ads or cross-promo); low priority without paid traffic.
5. **In-App Events** (free): the Miami Nights free window (to Dec 7) or a
   season start can be an App Store In-App Event card, which shows in search and
   browse. Needs a 1920×1080 event image and ASC review.
6. **Apple Ads: scrapped for now (owner, 2026-11-24).** No Apple Ads account
   exists (ads.apple.com shows the sign-up). An iOS user brings ~1–2 cents of ad
   revenue a month; a game install via Apple Ads usually costs $0.50–$2, so
   it can't pay back. If the owner revisits it: Advanced, exact-match "snake",
   "snake game", "classic snake", "retro snake" + a discovery group; cheaper
   storefronts first (Brazil, Mexico, Türkiye); $3–5/day for 2 weeks, max CPT
   ~$0.20–0.30. Account creation, payment details and any spend are the
   owner's to do or approve.

## 6. Notes for the agent

- Every ASC submission (PPO test, new version, IAP) goes through App Review:
  ask the owner before pressing Start Test / Submit for Review.
- ASC in Chrome: if screenshots time out and `window.innerWidth` is 0, the
  window is minimized. Ask the owner, then reload. Native `<select>`s need a
  click, then Down/Return keys (form_input doesn't trigger ASC's React state).
- The shared Android test devices (A24 / Tab A9+) belong to several sessions;
  ask before using them and hand them back with a message (CLAUDE.md).
- Never name or allude to the big game the Miami Nights theme nods to in any
  store text or caption.

---

## iOS vs Android check (2026-12-15, macOS)

Owner's question: Android has 600+ users a day, why does iOS have almost none?

- **Installs, not retention.** Dashboard `/retention?platform=ios`: 165 iOS installs from Oct 21 to Dec 15 (~20 a week) vs ~1,900 a week on Android. iOS D1 is 17.2% (Android 14.2%); first-session minutes and finish rate match Android.
- **The App Store page converts normally.** ASC, 30 days to Dec 13: 28.1K impressions, 648 product page views, 262 first-time downloads, 1.14% conversion. Benchmarks (Casual, freemium) put 1.21% between the 25th and 50th percentile (median ~1.23%).
- **Visibility is the problem.** ~940 impressions a day, ~95% from search. In the US, India and Brazil the app is not in the top ~190 results for "snake" or "snake game"; it ranks only for "snake classic" (#6 US, #17 IN, #13 BR). Top results have 3K–837K ratings.
- **0 ratings in every storefront** checked (US, IN, BR, MX, GB, TR) after nearly two months live. The prompt (`ReviewService`) waits for 5 games AND a day since first play, so only D1 returners (~3 a week on iOS) can ever reach it, and Apple decides on its own whether to show it.
- No sign of a broken app: Apple's analytics report 0 crashes, AdMob's iOS app is Ready with 5 active units, all 175 territories are available. ASC counts 262 downloads but only ~85 installs reported to the backend in that month: many downloads are never opened (or open offline-only and never upload).
- Sentry was not signed in in the browser and the local token can only upload symbols, so Sentry's iOS issues were not re-checked.
