Snake Classic - App Store marketing screenshots (9.0.0, 2026-12-13)
===================================================================

One folder per App Store Connect upload slot. Never mix them.

  iphone-6.5/   1284 x 2778   iPhone > 6.5" Display   (APP_IPHONE_65)
  ipad-13/      2064 x 2752   iPad   > 13" Display    (APP_IPAD_PRO_3GEN_129)

8 frames each, uploaded in filename order: 01-home, 02-combo, 03-controls,
04-themes, 05-power-ups, 06-versus, 07-uncoiled, 08-skins.

The top level of each folder is English (en-US; en-GB inherits it). The
subfolders are the localized sets: es -> es-MX, pt -> pt-BR, fr -> fr-FR,
it, pl, hi, ar -> ar-SA, tr. ru/ is rendered but the iOS listing has no
Russian locale, so it is not uploaded.

These sets show English screens under translated captions. Newer sets are in the
player's own language, have nine frames and stay out of git: see
docs/MACOS_TOOLKIT.md section 5.

Built by tools/store_shots/gen_store_shots.py from
  tools/store_shots/jobs_appstore_2026_12_iphone.json
  tools/store_shots/jobs_appstore_2026_12_ipad.json   (run with STORE_SHOT_IPAD=1)
  tools/store_shots/localized/jobs_{iphone,ipad}_<lang>.json
(make_localized_jobs.py regenerates the localized job files.)

Raw captures (debug build, LB_FAKE_REMOVE_ADS + LB_ALL_THEMES + LB_AUTOPILOT,
seeded test accounts, 9:41 status bar):
  ../ios_screenshots/          iPhone 17e,           1170 x 2532
  ../ios_tablet_screenshots/   iPad Air 13" (M4),    2048 x 2732

App previews (all 10 locales): ../app_store_previews/
  iphone65_preview.mp4   886 x 1920, 28 s    ipad129_preview.mp4  1200 x 1600, 28.8 s
  H.264 30 fps + silent stereo AAC (Apple requires an audio track).
