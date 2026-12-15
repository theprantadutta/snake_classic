# App Store in-app event: Sleighther (Dec 2026) — for the macOS session

Owner approved 2026-12-15. The Play twin was submitted the same day: Play Console → Promotional content, event "Sleighther winter theme 2026", Dec 17 – Jan 1, all countries.

**iOS prerequisite:**
- The live iOS build must contain Sleighther. It shipped in 8.4.1 (95).
- 9.0.0 (97) is in review and carries it too.
- Apple refuses events for content the app doesn't have.

## Where

App Store Connect → Snake Classic → In-App Events → +. Submit only with the owner's OK. Events go through App Review on their own, usually within a day.

## Fields (stay inside Apple's character limits)

| Field | Limit | Value |
|---|---|---|
| Reference name | 64 | Sleighther winter theme 2026 |
| Event name | 30 | Sleighther: Free Winter Theme |
| Short description | 50 | Snowfall, string lights and a candy-cane snake |
| Long description | 120 | A snowy night, gift boxes to chase and a candy-cane snake. Free for everyone until New Year's Day. |
| Event badge | | Special Event |
| Deep link | | none (opens the app). The theme is in Store → Themes. |
| Purpose | | Appropriate for all users |
| Primary category | | Board / Arcade, whichever ASC shows for the app |
| Priority | | Normal |
| Event start | | Dec 17 2026 (or as soon as approved) |
| Event end | | Jan 1 2027, 23:00 |
| Publish (promotion) start | | as soon as approved; Apple allows up to 14 days before the start |
| Countries | | all |

Apple wants the long description to say what the player gets and when. Don't mention Christmas brands or characters. The name "Sleighther" stays the same in every locale.

## Media (no text on the art, per Apple's guidelines)

- Event card, 16:9, 1920×1080: `promo_sleighther_1920x1080.png`.
- Event details page, 9:16, 1080×1920: `promo_sleighther_1080x1920.png`.

Both are rendered from the game's own Sleighther scene: `flutter test tools/render_promo_sleighther_test.dart` writes them to `build/`.

## Localizations (optional)

Add the 10 app locales if time allows. "Sleighther" itself is never translated.
