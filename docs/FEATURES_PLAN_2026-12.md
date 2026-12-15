# New features plan (December 2026)

Owner, 2026-12-15: "basically this is an all you can eat buffet, I am open to anything here".
All four tracks below are approved. Work starts after the Dec 15 checklist.

## Ground rules (owner)

- **Test everything on the Tab A9+ (R83X309RLNR) AND the A24 (RR8W901JDRL) before production.** Check phone and tablet layouts, tablet landscape too, and play every new feature by hand, not only in unit tests.
- Commit only when the owner says so. Ask before every push, AAB and version bump.
- Old clients stay compatible. Backend changes are additive. An older app must never crash on an achievement ID, food type or power-up it doesn't know.
- Every new player-facing string goes in all 9 arb files.
- New knobs go through game tuning (server-side, defaults = no change), so a feature can be dialed down without a release.

## What exists today (baseline)

- Food: `FoodType` normal 10, bonus 25, special 50.
- Power-ups: `PowerUpType` speedBoost, invincibility, scoreMultiplier, slowMotion.
- Modes: 8 (classic, zen, speedChallenge, multiFood, survival, timeAttack, powerUpMadness, perfectGame).
- Levels: score thresholds (`GameState.getTargetScoreForLevel`). A level only raises speed, plus a short level-up beat and 2× coins on the dialog (next release).
- Achievements: 147 in `lib/models/achievement.dart`, last expanded 2026-07-31. None for Versus, the coin shop, Season, limited themes or late-turn saves.

## Track 1: Achievements refresh (~25 new)

Ideas (final list and tiers decided when built):
- **Versus:** first win; 10 and 50 wins; beat each bot tier (rookie → expert); win by 50+ points; win a match against a human.
- **Close calls** (late-turn grace, `bc18301`): saved by a late turn 1 / 25 / 100 times; two saves in one run.
- **Collection:** own 3 and 6 themes; wear a limited theme (Sleighther / Miami Nights); wear a skin and a trail together; buy from the weekly coin shelf.
- **Season / quests:** Season tier 10 and 30; finish a full weekly quest set.
- **Seasonal:** play on Christmas Day; play on New Year's Day.

**Built 2026-12-15 (uncommitted): 20 new rows, catalog 147 → 167** (app and backend seed, same ids, parity checked).
- Versus: `versus_first_win`, `versus_wins_10`, `versus_wins_50`, `versus_house_5` (beat the house snake 5 times), `versus_beat_expert` (bot tier `expert`, "at full strength"), `versus_human_win`, `versus_blowout` (win by 50+). Bot tier names are not shown in the app, so there is no row per tier.
- Close calls: `close_call`, `close_call_25`, `close_call_100` (lifetime saves), `double_escape` (2 in one run). A save = a held fatal move followed by a tick that moves (`GameCubit._lateTurnSavesThisGame`).
- Collection: `theme_collector_3` / `_6` (bought or Season themes; Pro access does not count), `dressed_up` (skin + trail), `seasonal_style` (limited theme). The weekly-shelf purchase row was dropped: purchases are server-charged and not observable at game end.
- Season / quests: `season_tier_10`, `season_tier_30`, `quest_sweep`.
- Holidays: `christmas_run`, `new_year_run` (local date at game end).

How it works:
- One evaluator, `AchievementService.checkExtraAchievements`. It is called from `GameEndPipeline.evaluateLocalUnlocks` (solo, before game over shows) and `GameEndPipeline.recordVersusAchievements` (from `MultiplayerCubit._handleMatchEnd`, once per match id).
- Counters live in each row's own `currentProgress`, which syncs with MAX. So there is no new statistics field and no backend column.
- All 20 rows are type `special` in the app and `Count` + `Special` on the backend, so `AchievementAutoEvaluator` never touches them.
- Old clients ignore the unknown ids.
- **Deploy the backend seed before the app ships.** Sync skips slugs the server doesn't know, and the outbox won't re-send unchanged rows.
- Strings are in all 9 arbs.
- Tests: `test/services/extra_achievements_test.dart`.

## Track 2: New food

- **Golden apple:** rare (~1 in 40 spawns, tunable), gone after ~5 s, worth 100 points plus a few coins. Sparkle art per theme scene.
- **Diet berry:** makes the snake 3 segments shorter (never below 3). Its points are small.
- **Chili** (optional): 8 s of speed with double points.
- No poison food (punishes casual players).

Open questions:
- `FoodType` is an enum: check every place that stores it by index or name (replays in Drift, sync, statistics `all_food_types`) before appending.
- Old replays must still load.
- Spawn rates go in game tuning.

## Track 3: Level-up perk draft (experiment first)

At levels 5, 10 and 15, the game pauses briefly and the player picks 1 of 3 perks:
- one-time crash shield;
- slower speed for 20 s;
- +50% food points for the rest of the level;
- magnet (pulls food from 2 cells away) for 20 s.

Plan:
- Ship it behind a game-tuning experiment (`perk_draft_v1`, new installs, 50/50).
- Measure run length, runs per day and D1.
- Never in tournaments, Versus or daily-challenge scoring unless decided otherwise.
- Lighter add-ons: a stronger level-up beat on the board. An "Arena" mode where an obstacle block appears every 5 levels (Classic stays pure).

## Track 4: New power-ups

- **Magnet:** pulls food from 2 cells away for N seconds.
- **Rewind:** once per run, undoes the last ~2 s (snapshot ring of GameState). Pairs with the late-turn grace.

Open questions:
- `PowerUpType` is an enum: same index/name storage check as for food.
- Power-up Madness mode weights.

## Order

1. Dec 15 checklist (calendar event "Snake Classic: plan Christmas promo").
2. Track 1, achievements: cheapest, and it rewards what players already do.
3. Track 2, food: golden apple and diet berry.
4. Track 4, power-ups: magnet and rewind. Magnet's code is shared with the perk.
5. Track 3, perk draft experiment.

Each track: build → unit tests → A24 + tablet hand test → report → commit when the owner says so.

## Status

| Track | Status |
|---|---|
| Dec 15 checklist | done 2026-12-15 (GA4 checks moved to Dec 19) |
| 1 Achievements | built + unit-tested 2026-12-15; hand-tested on A24 + tablet 2026-12-15 (Close Call, Double Escape, Seasonal Style, Rival Rattled, Worthy Opponent unlock; a Versus loss counts nothing); not committed. Backend seed must deploy before the app ships |
| 2 Food | planned |
| 3 Perk draft | planned |
| 4 Power-ups | planned |
