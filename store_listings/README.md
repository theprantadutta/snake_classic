# Localized Play Store listings

Draft listing copy for the 9 launch locales, ready to paste into Play Console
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
- **AI asset declaration.** The owner's choice is "Don't label assets". Ask
  the owner every time; never choose it for them.
