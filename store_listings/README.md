# Localized Play Store listings

Listing copy for every Play locale (20 listings, English included), ready to paste into Play Console
(Store presence → Main store listing → Manage translations).

- `title` — max 30 chars. "Snake Classic" stays untranslated (brand).
- `short` — max 80 chars.
- `full` — max 4000 chars.

These were drafted from the current feature set (July 2026: 8 game modes,
1v1 online multiplayer, tournaments, battle pass, 107 achievements, daily
challenges, skins/trails/themes, offline-first cloud sync, Pro). The English
file is the source — if the live Play listing differs, update `en.md` first
and keep translations in sync.

App Store (iOS) has its own keyword-first metadata in `ios_metadata.md` and
`ios_aso.md` (title 30 / subtitle 30 / keywords 100 / description 4000). Don't
paste Play text into the subtitle.

## Live on Play since the 9.0.0 submission (sent 2026-12-13)

- **Text.** `en.md` short and full descriptions were keyword-tuned on
  2026-12-13 with keywordtool.io. "snake game" is the main term, at about 1.5M
  monthly searches. The other `<lang>.md` files got three updates: 11 themes,
  a tablet bullet and a Remove Ads paragraph. Each file matches what is in
  Play. `es.md` serves both es-419 and es-ES. Play flagged "bonus" in the
  French short description as promotional, so it was removed. Never use
  "Nokia" or "Xenzia".
- **Screenshots.** Every listing language has its own phone, 7-inch and
  10-inch set (8 each, same order as English), with translated captions.
  - The English sets are in `play_store_screenshots/` and
    `tablet_play_store_screenshots/`. Each other language is in a `<lang>/`
    subfolder.
  - Captions are in `tools/store_shots/captions_2026_12.json`.
  - To regenerate:
    1. Run `python tools/store_shots/make_localized_jobs.py`.
    2. For each localized jobs file, run
       `STORE_SHOT_PLAY=1 python tools/store_shots/gen_store_shots.py tools/store_shots/localized/<jobs file>`.
  - Localized captions need Chrome. See the generator's docstring.
- **Play asset library.** Uploaded files are named
  `<lang>-p-NN-*.png`, `<lang>-t7-NN-*.png` and `<lang>-t10-NN-*.png`.
  Attaching files puts them in random order. To get 01→08, remove them from
  the slot, tick them in order, then use "Attach to listing".
- **Custom listing.** `snake_search` inherits the default listing's assets.
- **AI asset declaration.** Always "Don't label assets" (owner, 2026-12-28).
  No need to ask.

## Screenshots in the player's own language (sent to Play 2026-12-29)

All 19 non-English listings (es serves both es-ES and es-419) show the game
itself in that language, not English screens under translated captions. Uzbek is
in the app but Play has no Uzbek listing.

- **The pictures are not in this repo** (about 1 GB). They are on the Windows PC in
  `G:\Personal\MyProjects\snake-classic\store_images\play_2026-12-29`, same folder
  names. Copy them back here to render again. The translated sets still in the
  repo are the older ones from December 13.
- **Raw captures** are `screenshots/<lang>/` (phone) and
  `tablet_screenshots/<lang>/`, taken on the A24 and Tab A9+ in the Classic
  theme with `adb shell cmd locale set-app-locales`.
- **Render** as above. The generator waits for the caption font before it
  measures; without that, long headlines lost their last letter.
- **Look at every picture** before uploading: right language, nothing cut.
- **Upload in Play Console:** JPG copies named `<lang>-<p|t7|t10>-<1..8>.jpg`,
  at most 8 files at a time (more are silently dropped). They land in random
  order, so clear the slot, tick 1 to 8 in the library and use
  "Attach to listing". Save as draft after each language.
- Play may warn about a running listing experiment when the last one is long
  over. Check Store listings, Experiments.
- The App Store screenshots still show English screens.
