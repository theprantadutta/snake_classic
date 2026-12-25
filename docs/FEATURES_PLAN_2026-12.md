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

**Built 2026-12-15: golden apple + diet berry** (chili not built).
- `FoodType.goldenApple` (100 points, gone after 6 s, pulses fastest) and `FoodType.dietBerry` (5 points, snake 3 shorter, never below 3; only spawns once the snake is 6+ long). Both appended to the enum; everything stores food by name, and replays store only the food's position, so old replays and stats are unaffected.
- Spawn: rolled first on their own die in `Food.generateRandom`, so the old special / bonus / normal split is unchanged when they're off. Rates are tuning knobs `golden_apple_chance` (default 0.025, max 0.1) and `diet_berry_chance` (0.05, max 0.15); 0 turns one off. The dashboard's Game tuning table lists both.
- Not in tournaments (ranked, so the classic three only) and not in the first three (onboarding) games.
- A berry is still a bite: it keeps the combo going and counts in food totals. The shrink happens after the collision checks, so it can't save a move that was already fatal.
- Sprites: `food_golden_apple.png`, `food_diet_berry.png`, generated by `tools/gen_food_sprites.py` in the house style. How to play lists both; the replay chip names them.
- "Gourmet" (`all_food_types`, "eat all 3 types") now requires the three ORIGINAL foods, so the new ones don't make it easier.
- Points only, no extra coins: coins already follow score.
- Backend anti-cheat unchanged on purpose: the check is `score ≤ foodsEaten × 300 + slack` across the whole run, and at 2.5% golden apples the average per food stays far below 300.
- Debug-only `--dart-define=LB_FOOD_TEST=true` makes both foods 30% of spawns for hand tests. **Don't finish a run in that mode on a real account:** the inflated score would reach the prod leaderboard. Force-stop the app instead.
- Tests: `test/game/engine/new_foods_test.dart`.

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

**Built 2026-12-15:**
- `lib/game/perks/perk_draft.dart` (`Perk`, `PerkDraft`): levels 5/10/15, three different perks in random order. **Second wind** = a held Rewind (the shield; reuses Track 4's rewind, so a crash goes back 2 s instead of ending the run). **Slow down**, **Double points**, **Magnet**: the existing power-up for 20 s (replaces the same one if running). Changed from the plan: "+50% points for the rest of the level" became the existing 2× multiplier for 20 s, so the HUD, combos and anti-cheat need nothing new.
- Second wind is left out while a Rewind is already held and in PerfectGame. A bite over several thresholds opens one draft (the highest).
- `GameCubit`: the level-up tick marks the draft, the end of the tick pauses and emits `perkChoices`; `choosePerk` applies it, plays the power-up sound, gives the 600 ms ready beat and resumes. `resumeGame` refuses while a draft is open (pause button, lifecycle resume and the Back dialog's Cancel all go through it). `startGame` / `resetGame` / `backToMenu` clear the choices, so a quit mid-draft can't freeze the next run.
- `PerkDraftOverlay` replaces the pause sheet while open: no timer, no skip, a pick is the only way on. TapArmGuard so a swipe in flight can't pick.
- Off in tournaments and the first 3 games (same gate as the new foods). Versus has its own cubit and never sees it. Daily challenges still count runs that had perks.
- Tuning `perk_draft_enabled` (default **false**). Experiment `perk_draft_v1` (new installs, 50/50, variants `control` / `draft` = `perk_draft_enabled: true`) **started 2026-12-15 10:53 UTC** (tuning document version 5, owner's OK), before any build with the draft shipped. Installs on 9.0.0 or older get enrolled but see nothing, so **read it only on installs whose first version has the draft** (the next release after 9.0.0). Read it on `game_over` by `exp_variant`: run length, runs per day, D1.
- Analytics `perk_draft` (`stage` shown / picked, `level`, `perk`, `run_number`). `stage` already maps to the `funnel_stage` dimension. GA4 custom dimensions registered 2026-12-15 (event scope, property snake-classic-2a376): `perk_pick` ← `perk`, `perk_draft_level` ← `level`.
- Strings: `perkLevelReached`, `perkPickTitle`, `perkShield(Desc)`, `perkSlow(Desc)`, `perkDouble(Desc)`, `perkMagnetDesc` in all 9 arbs.
- Debug-only `--dart-define=LB_PERK_TEST=true`: the draft at levels 2/3/4, whatever the tuning says.
- Tests: `test/game/perks/perk_draft_test.dart`.

## Track 4: New power-ups

- **Magnet:** pulls food from 2 cells away for N seconds.
- **Rewind:** once per run, undoes the last ~2 s (snapshot ring of GameState). Pairs with the late-turn grace.

**Built 2026-12-15:**
- `PowerUpType.magnet` and `PowerUpType.rewind`, appended. Stats, analytics and replays key power-ups by the display name (`'Magnet'`, `'Rewind'`); `localizedPowerUpStatName` knows both. The store and armed loadout are unchanged: neither is sold.
- **Magnet** (10 s, rarity 2): each tick, the nearest food within 2 cells (diagonals count) of the cell the head is about to enter jumps into that cell, so the move eats it. Only onto a free, in-bounds cell, so a fatal move stays fatal. `FoodEatenEvent.pulledFrom` says where it came from.
- **Rewind** (rarity 1): held, not timed (`GameState.rewindReady`, HUD "REWIND READY"). On a crash, after the late-turn grace is spent, the snake goes back to where it was about 2 s ago (`SnakeSimulation.rewindTarget`, a 16-tick history). Score, combo, food eaten and timers stay; only the snake moves. Food the old snake lies on is moved. A 600 ms ready beat and the revive sound follow. One per run: none spawns once one is held or spent, Survival respawns included.
- Spawn: `PowerUp.generateRandom(types:)`; `SnakeSimulation.spawnableTypes`. The classic four keep their weights relative to each other. Power-up Madness uses the same pool.
- Off in tournaments, the first three games and PerfectGame (a rewind there would only replay the crash). Kill switch: tuning `new_power_ups_enabled` (default true).
- Variety Pack ("each of the 4") counts only the four original power-ups.
- Sprites: `powerup_magnet.png`, `powerup_rewind.png` from `tools/gen_powerup_sprites.py`.
- Debug-only `--dart-define=LB_POWERUP_TEST=true` spawns only Magnet and Rewind.
- Tests: `test/game/engine/new_power_ups_test.dart`.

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
| 1 Achievements | built + unit-tested 2026-12-15; hand-tested on A24 + tablet 2026-12-15 (Close Call, Double Escape, Seasonal Style, Rival Rattled, Worthy Opponent unlock; a Versus loss counts nothing); committed (app 2ab6148, backend c21b1c6 deployed) |
| 2 Food | golden apple + diet berry built, unit-tested and hand-tested on tablet + A24 2026-12-15 (also in Sleighther); committed (app 7266612, backend 662015f) |
| 3 Perk draft | built, unit-tested and hand-tested on A24 + tablet 2026-12-15 (drafts at test levels 2/3/4, no Second wind while holding one, picks apply, pause can't skip, Back → Cancel keeps it, quit mid-draft → next run clean); experiment `perk_draft_v1` STARTED 2026-12-15 10:53 UTC (tuning v5) |
| 4 Power-ups | magnet + rewind built, unit-tested and hand-tested on tablet + A24 2026-12-15 (magnet pulls, tokens render, rewind 19→12 then a normal crash; HUD rebuild fix for REWIND READY); committed (app 0f22ae5, backend 3c7ea40) |

## Gameplay round (built 2026-12-24, after 9.4.0)

Why: 37% of Classic runs end at level 1 and 64% by level 2; 72% of crashes are walls; 47% of players never picked up a power-up; the diet berry looked and sounded exactly like an apple.

- **Pickups explain themselves.** Diet berry: the 3 lost segments turn blue and shrink away one by one (`lib/game/effects/tail_shed.dart`, draw-only; the simulation still removes them at once), badge "3 SHORTER", own sound `eat_berry`. Golden apple: a gold band down the body and a bigger badge. Shield: breathes back to the snake's colour in its last 2 s. Magnet: the food slides to the mouth. Slow Motion: icy snake. Speed Boost: streaks. Double points: gold badge with the full factor. Rewind: badge on the neck.
- **First-time hints** (`lib/services/pickup_hints.dart`): one line under the board, 3 times per pickup, per device.
- **First power-up for certain** after `first_power_up_s` (12) seconds; no Speed Boost in the first 3 games.
- **Speed Boost pays 2x** (`speed_boost_double_points`); never on top of Score Multiplier.
- **Level gift** (`level_gift_enabled`): a level-up drops a power-up on the board.
- **Softer walls** (`beginner_wall_hold_ms`, 450): first 5 games started on the device.
- **Earlier perks** (`perk_draft_first_level`): default 5 = unchanged. Needs a NEW experiment after `perk_draft_v1`.
- **Mode suggestion** (`lib/services/mode_suggestion.dart`): on game over after Classic runs 5-6 (Power-Up Madness) and 10-11 (Multi Food), never for a mode already played. Analytics `mode_tip` (`shown` / `picked`).
- None of the rule changes apply in tournaments (ranked against older builds) or Versus.
- Owed power-ups are placed BEFORE the tick's emit: a second emit in the same turn drops that tick's events.
- Debug-only `--dart-define=LB_POWERUP_CYCLE=true`: every power-up in turn, 3 s apart.
- Tests: `test/game/tail_shed_test.dart`, `test/game/gameplay_round_test.dart`.
