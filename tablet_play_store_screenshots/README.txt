Snake Classic - Google Play tablet screenshots (refreshed 2026-12-13, 8.5.x look)
===============================================================================

Play asks for tablet screenshots in two slots, one set each:

  7-inch-1080x1920/    -> Store listing > 7-inch tablet screenshots
  10-inch-1440x2560/   -> Store listing > 10-inch tablet screenshots

8 PNG files per set, 9:16 portrait, 24-bit (no alpha). Both sets show the
same eight screens; only the resolution differs.

Listing order (filenames are already numbered), same as the phone set:
  01  Home        - Eat. Grow.
  02  Combo       - Chain bites.
  03  Controls    - 4 ways to steer.
  04  Themes      - 11 themes. (Space)
  05  Power-ups   - Power-ups. (Ocean)
  06  Versus      - Live 1v1.
  07  Uncoiled    - Run uncoiled.
  08  Skins       - Way more drip.

Built with (from tools/store_shots/):
  STORE_SHOT_PLAY=1 python gen_store_shots.py jobs_play_2026_12_tablet7.json
  STORE_SHOT_PLAY=1 STORE_SHOT_OUT=1440x2560 python gen_store_shots.py jobs_play_2026_12_tablet10.json
Raw captures: ../tablet_screenshots/ (Tab A9+, portrait). Phone set: ../play_store_screenshots/
