# macOS toolkit: autopilot, seeding, screenshots, keywords

Written 2026-12-29 on Windows for any macOS session. How to make the app play by itself, fill it with believable data, take App Store screenshots in every language and choose keywords.
**This repo is public.** Plans, dates, numbers and the keyword findings are in the private backend repo, `docs/private/`.

## 1. Before anything
1. `git pull` in both repos, **`dart tools/sync_sounds.dart`** (the sounds are not in this repo any more, and the first pull after 2027-01-02 deletes them from your folder), `dart run build_runner build --delete-conflicting-outputs`, `flutter pub get --enforce-lockfile`.
2. A debug build talks to the PC's dev server, which a Mac can't reach. Always add `--dart-define=API_BASE_URL=https://snakeclassic.pranta.dev`. That is the **live** server, so use test accounts only.
3. The owner signs in and types passwords. Never tap real ads or purchase buttons.
4. Ask the owner before a build for the store, an upload, a review submission or a push.

## 2. Test switches
Pass as `--dart-define=NAME=value`. They are fixed at build time, so changing one needs a new `flutter run`, not a hot reload. **Never ship a build made with any of them:** store builds go through `./tools/release_ios.sh`.

| Switch | What it does | Works in |
|---|---|---|
| `LB_AUTOPILOT=true` | The snake steers itself, solo and Versus. Logs frame times. | any build |
| `LB_AUTOPILOT_MAX_LEN=12` | Stops steering at that length so the run ends by itself; each run gets 4 more. | any build |
| `LB_PROFILE_NO_BANNER=true` | No banner. | any build |
| `LB_ALL_THEMES=true` | Every theme unlocked. | debug |
| `LB_FAKE_REMOVE_ADS=true` | No forced ads, as if Remove Ads was bought. | debug |
| `LB_FAKE_FREE=true` | Shows ads to a Pro test account. | debug |
| `LB_FORCED_ADS_OFF=true` | As if this platform's forced-ads switch were off. | debug |
| `LB_DEBUG_ROUTE=/settings` | Opens that screen once Home is up. | debug |
| `LB_SEED=true` | Fills a test account with history (section 4). | debug |
| `LB_POWERUP_CYCLE=true` | Every power-up in turn. | debug, profile |
| `LB_FOOD_TEST=true` | The new foods, often. | debug, profile |
| `LB_POWERUP_TEST=true`, `LB_PERK_TEST=true`, `LB_FORCE_LEVEL_UP=true` | Magnet power-ups, perk picks at levels 2 to 4, the level-up dialog. | debug |
| `LB_FAKE_PRO_SALE=sale-40-2701031500` | Pretends a Pro sale is on. Sales are Android only. | debug |

`DEMO_AUTOPILOT` is an older one for the Play video: it also turns off ads and unlock pop-ups. Use `LB_AUTOPILOT`.

## 3. Autopilot
- `lib/debug/autopilot.dart` (solo), `lib/debug/versus_autopilot.dart` (Versus). It goes through the same entry point as a real swipe.
- It eats until the snake is long; after about a minute there are combos to photograph. It takes power-ups first.
- It only steers. You still tap PLAY, close pop-ups and end the run.
- **Versus needs two devices** with two test accounts: one makes a room, the other joins with the code, both press READY. Two simulators work. Or wait about 30 s in Quick Match for the bot.
- Versus logs come through `dart:developer` with the name `VS`: read them in DevTools, Logging.
- For speed, measure on a real iPhone in profile mode. Simulator frame rates mean nothing.

## 4. Seeding a test account
```
flutter run -d <simulator> --dart-define=API_BASE_URL=https://snakeclassic.pranta.dev --dart-define=LB_SEED=true
```
- **Sign in first**, then start again with the switch. It does nothing for a guest.
- It plays 40 pretend runs through the real end-of-game path, so stats, coins, XP, trophies, daily and weekly progress, Season and ranks all agree.
- Once per install. `LB_SEED_FORCE=true` adds another batch; `LB_SEED_RUNS` and `LB_SEED_BEST` (40 and 3840) change the size.
- **It syncs to the live server and the live ranks.** Only the two test accounts named in `lib/debug/dev_data_seeder.dart`, never a real one, and keep the best score modest.
- It makes no replays. Let the autopilot play a few games for those.
- For no ads use `LB_FAKE_REMOVE_ADS`. Giving an account Pro (`grant-pro-to-user.cs`, backend repo) writes to the live database: ask the owner first.

## 5. App Store screenshots in the player's language
The owner's rule (2026-12-28): the game itself must be in that language. **Never a translated caption over an English screen.** Captures exist for 18 languages on both devices (all but Persian and Uzbek, which the App Store doesn't have).

**The nine captures:** `01-home`, `02-gameplay-combo`, `03-controls`, then themes, power-ups, Versus, game over, skins, `09-race-your-best`. The exact file names are the `src` lines in `tools/store_shots/jobs_appstore_2026_12_{iphone,ipad}.json`. The page order is the order of the `out` names. Classic green comes first, painted themes after it.

1. **Start** the app on an iPhone and an iPad simulator, on a seeded test account:
   ```
   flutter run -d <simulator> \
     --dart-define=API_BASE_URL=https://snakeclassic.pranta.dev \
     --dart-define=LB_AUTOPILOT=true --dart-define=LB_ALL_THEMES=true \
     --dart-define=LB_FAKE_REMOVE_ADS=true
   ```
   Last time: iPhone 17e (1170×2532) and iPad Air 13" (2048×2732). The generator scales.
2. **Clean status bar:** `xcrun simctl status_bar booted override --time 9:41 --batteryState charged --batteryLevel 100 --cellularBars 4 --wifiBars 3`. Afterwards: `xcrun simctl status_bar booted clear`.
3. **Collect the daily bonus once** so its pop-up doesn't come back.
4. **Go through the languages on one screen** instead of the screens in one language: open a screen, then change the language in Settings → Language, or relaunch in that language:
   ```
   xcrun simctl terminate booted com.pranta.snakeclassic
   xcrun simctl launch booted com.pranta.snakeclassic -AppleLanguages "(de)" -AppleLocale de_DE
   ```
   The relaunch works, but only while the game's own language setting is on the system language.
   **Faster, used on 2026-12-29: freeze one moment and switch the language on it.** A temporary debug hook (never committed) polls a file on the Mac and obeys `lang de`, `theme 4`, `go /setup`, `freeze`, `thaw`. One good moment then gives 18 pictures in about 20 seconds. Freeze every clock: the game loop, the Versus connection check and the rival's clock in a race. An open sheet keeps the language it was opened in, so reopen it per language.
   After a simulator restart `idb` taps can fail with "dtuhidd connection ... invalidated": stop your own `idb_companion` for that device and connect again.
5. **Save** with `xcrun simctl io booted screenshot ios_screenshots/<lang>/<name>.png` (iPad: `ios_tablet_screenshots/<lang>/`). With two simulators running, use the device id instead of `booted`.
6. **Write the jobs** into a folder outside git. It stops if a capture is missing. The race caption is the game's own text from `lib/l10n`.
   ```
   export STORE_SHOT_DEST=~/Desktop/<folder>
   python3 tools/store_shots/make_localized_jobs.py
   ```
7. **Render** (about a second per picture with three at a time):
   ```
   python3 tools/store_shots/gen_store_shots.py $STORE_SHOT_DEST/jobs/jobs_iphone_de.json
   STORE_SHOT_IPAD=1 python3 tools/store_shots/gen_store_shots.py $STORE_SHOT_DEST/jobs/jobs_ipad_de.json
   ```
   Captions are in `tools/store_shots/captions_2026_12.json`. They need Google Chrome (`CHROME=<path>` if it isn't in Applications). Never set `STORE_SHOT_PLAY` for the App Store.
8. **Look at every picture:** right language, nothing cut, no ad, no debug label, Arabic from right to left.
9. **Upload** inside an editable version, one folder per slot (`app_store_screenshots/README.txt`). Order: 01 to 09. Submit only with the owner's yes.

Good to know:
- The translated sets are big. Keep them out of git, in a folder the owner can open, and say where.
- The product page test in `APP_STORE_GROWTH.md` section 2 uses the current screenshots. Check its state before replacing any.
- Not every game language exists on the App Store. Go by the language list in App Store Connect; Persian and Uzbek are the likely gaps.
- Screens can be rendered without a device too: `flutter test tools/render_<name>_test.dart` writes PNGs to `build/` (Versus, themes, About, dialogs). Good for checking a layout, not for the store.

## 6. Choosing keywords
**The two stores work differently.** Play reads the name, the short and the full description. The App Store reads only the name (30), the subtitle (30) and the keyword field (100), per language. Never paste Play text into the App Store. Background: `store_listings/ios_aso.md`; texts and refused names: `store_listings/ios_metadata.md`.

**Finding the words** (free, in the browser):
1. AppTweak Keyword Suggest, https://www.apptweak.com/en/free-tools/keyword-auto-suggestions: real suggestions per country and language. Wait 30 s between searches. "No suggestions" is often wrong: ask again later.
2. AppBrain, https://www.appbrain.com/keyword-search?q=WORD&country=CC: who ranks and related searches. Google Play only.
3. For the App Store, type the word on an iPhone set to that country's store and note what it suggests, or use Apple's own numbers if the owner opens them.
4. Neither tool gives search volumes. A suggestion means people type it, not how often.

**Picking them:**
- Search in the player's language and country. Don't translate the English word: Brazil types "cobrinha", not "cobra"; Indonesia types "game ular jadul", not "retro".
- Try the endings people add: old, classic, offline, without internet.
- Check that the top results are the same kind of game. "Víbora" alone leads to padel clubs.
- The strongest word goes in the name, the next in the subtitle, the rest in the keyword field.
- **App Store: never repeat a word** across name, subtitle and keywords; Apple combines them. Commas without spaces, no plurals of a word you already have.
- True claims only: the free game has ads, so never "no ads" or "original". No other game, no phone maker.
- Someone who speaks the language should read it first. Hindi and Persian are still waiting for that.
- Count characters with Python `len()`.

**Changing them on the App Store:** only with a new version. Compare with what is live first; if it differs from the file, tell the owner instead of overwriting. Names can be refused as taken. Add a new language's name and subtitle under App Information before its version texts, or they are lost.

The findings per language are in the private backend repo: `docs/private/KEYWORDS_2026-12.md`.
