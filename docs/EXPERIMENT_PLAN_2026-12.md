# Experiment plan (December 2026 – January 2027)

Written 2026-12-05. The goal is more new players coming back the next day
(D1), tested one change at a time with the `/game-tuning` experiments
(server-side, no app release needed). Design and knobs: `GAME_TUNING.md`.

## Rules for every test

- **One verdict metric: D1** (a new install is active on the day after its
  first day), from backend telemetry, by variant (recompute groups with
  `GameTuningBuckets.VariantFor`).
- **Mechanism check: the "60-second share"**, meaning the share of new installs whose
  average run on their first day is 60 s or longer. It tells us whether the
  change did what it was meant to (longer runs), not whether it worked.
- **Sample size is fixed before the start and the test is read once.** No
  calling it early because it "looks clear": the assist test looked like
  −1.9 pts on day 4 and was noise.
- **Decision rule at the readout:** D1 up with |z| > 1.96 → ship to
  everyone. Clearly down → turn off. Anything else → keep the current
  behaviour; an inconclusive change does not ship.
- **Guardrails** (any one blocks shipping): day-0 games per install down,
  share of installs finishing a run down, crash rate up.
- **Audience `new`** for anything judged by D1, so existing players are
  never moved.
- Assist only ever makes the game easier; nothing is tied to prices or ads
  per player (see `GAME_TUNING.md`).

## Traffic and sample sizes

Android installs on tuning-aware builds (8.3.1+), first seen since
2026-11-28: **~250 a day**, so ~125 per group per day at 50/50.

Baseline (1,710 installs, Nov 28 – Dec 5):
- D1: **15.0%**.
- 60-second share: **31.5%**.
- D1 is 26.1% for installs that hit 60 s and 9.7% for those that didn't.

Installs needed per group (80% power, two-sided 5%):

| Lift to detect | D1 (from 15%) | 60-second share (from 31.5%) |
|---|---|---|
| +3 pts | 2,400 | 3,850 |
| +4 pts | 1,380 | 2,180 |
| +5 pts | 910 | 1,410 |

So a D1 test sized for +3 pts needs about **19 days of installs plus one
day for D1 to be known**: about 3 weeks per test. That means one result a month,
not a weekly loop. The 60-second share is not a shortcut: it needs as many
players or more.

Experiments with different keys get independent splits (the hash includes
the key), so two can run at once without halving each other's traffic.

## Test 1 — `assist_v1` (ENDED 2026-12-19, flat; ran from 2026-11-28 10:49 UTC)

Adaptive assist for players who keep dying early (control vs assist, 50/50).

Day-7 check (2026-12-05, not a readout):

| | Installs | 60-second share | D1 (known) |
|---|---|---|---|
| control | 857 | 29.9% | 15.0% (718) |
| assist | 853 | 33.1% | 14.9% (716) |

- The 60-second share is up 3.2 pts (z = 1.42, not yet significant).
- D1 is flat (z = −0.05).
- Early sign that longer runs alone may not bring players back; the readout
  decides.

**Readout: ~2026-12-19** (2,400 installs per group with D1 known). One read.

### Result (read once, 2026-12-19): FLAT, does not ship

Android installs first seen since the start on 8.3.1 or later:

| | Installs | D1 (known) | Finished a run | 60-second share | Runs on day 0 |
|---|---|---|---|---|---|
| control | 2,747 | 16.07% (2,557) | 69.1% | 35.9% | 2.42 |
| assist | 2,731 | 16.22% (2,546) | 71.2% | 39.1% | 2.38 |

- D1 +0.15 pts, 95% CI -1.9 to +2.2, z = 0.14.
- Assist did its job (60-second share z = 2.48), but longer first runs did not
  bring more players back. No guardrail failed.
- Decision rule: inconclusive does not ship, so assist was turned off
  (tuning version 7, 2026-12-19 09:29 UTC).

## Test 2 — `onboarding_pace_v1` (2026-12-05 to 2026-12-27, FLAT, off)

Started in parallel with test 1 (owner's decision). Saved on the dashboard
as tuning document version 3. Analysis cohort: Android installs first
seen on/after 2026-12-05 04:05 UTC with first app version 8.3.1 or later;
group = FNV-1a of `"onboarding_pace_v1:<installId>"` mod 100 < 50 → control.

**Change:** the first three games start slower: `onboarding_start_speed_ms`
420 instead of 380 (Normal difficulty, non-tournament; the existing
first-three-games pace, now for everyone in the variant).

**Why:** the first day is where players are lost (first-day runs under 15 s →
8% D1, 60 s+ → 30%), and the onboarding pace touches every new player,
not only the ones who die repeatedly (that is assist).

```json
{ "key": "onboarding_pace_v1", "audience": "new", "enabled": true,
  "variants": [
    { "name": "control", "weight": 50, "values": {} },
    { "name": "slow",    "weight": 50, "values": { "onboarding_start_speed_ms": 420 } } ] }
```

**Overlap with assist:** during the first three games an assisted player
starts at the slower of the two (assist tops out at 375 ms, so 420 wins);
assist's gentler speed-up still applies. Check the 2×2 at readout.

**Size:** 2,400 per group → **readout ~2026-12-27**. One read.

**READ 2026-12-27: FLAT, does not ship.** Android installs first seen
2026-12-05 04:05 to 2026-12-25 08:50 UTC (before 9.5.0 changed the first
games), first version 8.3.1 to 9.4.0:

| | control (380 ms) | slow (420 ms) | z |
|---|---|---|---|
| installs | 2,668 | 2,756 | 1.19 (split is fine) |
| D1 | 15.87% | 16.58% | 0.71 |
| 60-second share | 40.70% | 41.40% | 0.52 |
| finished a run on day 0 | 75.94% | 73.26% | **-2.27** (guardrail) |
| runs per install | 2.44 | 2.49 | 0.34 |

D1 difference +0.72 pts, 95% CI -1.25 to +2.68. Fewer players finished a
run in the slow group, so a guardrail fails too. With assist off the D1
difference was zero (17.1% vs 16.9%). Turned off 2026-12-27 03:33 UTC (tuning
version 9, owner OK).

## Test 3 — depends on test 1

- **Assist wins:** ship it (move `assist_enabled: true` into base values,
  drop the experiment), then test a stronger version: `assist_early_death_s`
  25 instead of 15, so it helps players dying at 15–25 s too.
- **Assist loses or is flat:** turn it off, then test the next idea.
  **Owner approved (2026-12-05):** fewer interstitials for new players,
  `interstitial_every_n_games` 3 instead of 2. This costs ad revenue
  during the test, and the app doesn't log ad revenue per player, so the
  cost can only be estimated from impression counts. Earlier data showed
  no D1 harm from day-0 interstitials.
- **2026-12-19 (owner):** assist was flat, but the interstitial test was
  skipped: only ~30 interstitials show a day across ~550 players, too few to
  move D1. `forced_ads_android_v1` started instead (see `GAME_TUNING.md`).

## How to read a test

1. Export per-install rows on the server, read-only
   (`docker exec -i -e PGOPTIONS="-c default_transaction_read_only=on"
   postgres psql ...`): installs first seen after the test started, first
   app version on a tuning-aware build, day-0 runs and run time, D1 known,
   D1.
2. Bucket installs with FNV-1a of `"<experiment key>:<installId>"` mod 100
   (same function as the app and `GameTuningBuckets`).
3. Compare D1 and the 60-second share between groups with a two-proportion z-test;
   check the guardrails.
4. Write the result into this file and act on the decision rule.
