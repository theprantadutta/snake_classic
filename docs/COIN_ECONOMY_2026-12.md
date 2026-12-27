# Coin economy review, December 2026

Written 2026-12-05. This is analysis only: nothing in the game was changed. Production data comes from read-only queries against `snake_classic` (rolling 30 days to 2026-12-05). The dashboard uses "start of today minus 29 days", so its totals (788.6K minted, 102.7K spent) differ slightly from the 30-day figures here (814K, 102.7K).

**Hard limits on every option below (owner):** nothing pay-to-win and nothing aimed at a player's moment of desperation. Assist and difficulty are never tied to money. Pro keeps 2× coins. Every player pays the same price. No revive or continue in the first three games. Revive cost and anything in the first three games stay untouched for now, because A/B tests are running on the early game.

---

## TL;DR

1. **The 7.7 : 1 mint-to-spend ratio is mostly coins handed to players who then leave.**
   - 45% of the 30-day mint lands on a player's **first day**, mostly from achievements. 74% lands in the first week.
   - Two thirds of the players who earned coins this month were gone again within 7 days, and they took half of the mint with them.
   - Those coins are not "piling up" in anyone's hands that matter. 66% of all coins sit in accounts inactive for 30+ days.
2. **Most active players are not rich, they are broke.**
   - Median balance of the 9,043 accounts active in the last 30 days: **20 coins**. p90 is 338, p99 is 1,738.
   - 89% hold under 300 coins, which is the price of the cheapest item for sale.
3. **Only a small group is rich, and it has nothing to buy.**
   - 600 active players have 500+ coins and 122 have 1,500+.
   - Players active this week with 800+ coins: 168. Only 26 of them have ever spent a coin.
   - A non-Pro player who wants cosmetics can buy everything sold for coins (3 items, 1,600 coins in total) in about 11 capped days.
4. **The sinks are few, and almost nobody uses them.**
   - Only 53 of 5,776 earners (0.9%) spent coins this month.
   - 83% of the coins spent went on revive / continue at 1,500 each.
   - 1,025 active players can afford `trail_glow` (300) today. 4 have bought it since it launched on Nov 27.
5. **Coin packs are dead.** There have been 8 coin-pack purchases ever, the last in May 2026, and none in 90 days. A $0.99 pack is 100 coins, which is less than one day of free earnings.
6. **Rewarded ads:** the ledger does **not** support "players are too rich to need ad rewards".
   - The optional rewarded ads that pay coins were already nearly unused in early November (single digits per week).
   - The drop AdMob shows is most likely in the non-coin placements (revive, continue, free power-up, Season XP, tournament entry), plus fewer players.
   - Coin rewards are worth little because coins have no reachable target, not because players have too many.
7. **Recommendation: Option A, a real coin shop.**
   - Put the mid-tier skins and trails on a coin price ladder, add a weekly rotating featured shelf (the same for everyone), and show "you can afford this" where players already look.
   - Fold in Option C's cheap parts: re-price coin packs, and make the coin-paying ad rewards worth tapping.
   - Option B (rerolls, flair) is the follow-up.

---

## 1. Where coins come from (code)

Every client grant goes through `CoinsCubit.earnCoins` (`lib/presentation/bloc/coins/coins_cubit.dart`):
- The amount is multiplied: Pro 2.0×, Pro + Battle Pass 2.25×, Battle Pass only 1.25×, free 1.0×.
- It is then held to a **daily cap**: 150 free, 250 Battle Pass, 300 Pro (`coins_state.dart`).
- The daily login bonus, IAP coin packs and Versus rewards skip both the cap and, for Versus, the multiplier.

| Source (ledger `source`) | Amount (base, before multiplier) | Where in code |
|---|---|---|
| `achievementUnlocked` | 149 achievements, 5 to 125 each, **11,708 in total** | `models/achievement.dart`, `AchievementService._claimUnclaimedRewards` |
| `levelUp`, in a run | 3 per level reached during a run | `GameEndPipeline.flushLevelUpCoins` |
| `levelUp`, player level | 50 per player level, 200 every 10th | `PlayerLevel.coinRewardForLevel`, `ProgressionService` |
| `gameCompleted` | 1 + score/200, capped at 10 | `GameEndPipeline.awardCompletionCoins` |
| `perfectGame` / `longSurvival` | 5 / 3 (a run over 5 minutes) | same |
| `dailyChallenge` | Challenge rewards, seen at 8 / 15 / 30. Weekly quests are logged under this source too | `daily_challenges_screen.dart`, `WeeklyQuestService` |
| `dailyLogin` | Days 1 to 7: 2, 3, 4, 5, 6, 7, 10. Items on days 3, 5 and 7 | `DailyLoginBonus.getWeeklyBonuses` |
| `watchedAd` | 25 per "watch for coins". 2× top-ups (see §4) | `AdService.freeCoinsPerAd` |
| `multiplayer` | 25 per Versus result (server-declared) | `GameEndPipeline` |
| `battlePassReward` | Season tier coin rewards | `BattlePassCubit` |
| `purchase` | Coin packs: 100 / 550 / 1,400 / 3,000 for $0.99 / $4.99 / $9.99 / $19.99 | `ProductCatalog.CoinPacks` |
| Server-side, **not in the ledger** | Server claim handlers (achievement, Battle Pass, daily bonus, daily challenge, weekly quest), tournament prizes and IAP verify do `UPDATE users SET coins = coins + N` with no ledger row | backend `*CommandHandler.cs` |

The ledger is therefore a **lower bound** on the mint. All-time ledger net is 3.15M, against 3.75M in balances.

## 2. Where coins can be spent (code)

| Sink | Price | Kind | Notes |
|---|---|---|---|
| Revive (`extraLives` "Revive") | **1,500**, then ×2, ×3 within a run | Repeatable | `GameCubit.reviveCoinCost`, tunable as `revive_coin_cost`. The rewarded ad is the alternative. **Out of scope.** |
| Game-over CONTINUE (`extraLives` "Continue") | Same as the current revive cost | Repeatable | `game_over_continue_sheet.dart`. **Out of scope.** |
| Power-ups (single) | Speed Boost 500, Slow Motion 500, Score ×2 750, Invincibility 1,000 | Consumable | Store → Power-Ups. Score ×2 and Invincibility change scores, which is a leaderboard concern (see §6). |
| Mega Power Pack | 8,000 (4 mega power-ups) | Consumable | `ProductCatalog.PowerUpBundles` |
| Coin cosmetics | `trail_glow` 300, `trail_neon` 500, skin `fire` 800 | One-time | `CoinCosmeticCatalog`, server-charged. Live since Nov 27 (8.1.0). |
| Tournament entry fee | 100 / 250 on 52 of 364 tournaments (the rest are free) | Repeatable | `JoinTournamentCommandHandler` |

Every other cosmetic (11 skins, 11 trails, 7 themes) is IAP or Pro only. Those sold in the last 90 days: **1 theme, 1 skin**.

## 3. Production data

### 3.1 Mint and spend by source, 30 days

| Source | Coins | Share | Rows | Players |
|---|---:|---:|---:|---:|
| achievementUnlocked | 499,894 | 61% | 37,152 | 5,256 |
| levelUp | 133,977 | 16% | 32,532 | 3,313 |
| gameCompleted | 64,585 | 8% | 26,528 | 5,455 |
| dailyChallenge (incl. weekly quests) | 52,760 | 6% | 3,673 | 1,170 |
| watchedAd | 28,987 | 4% | 1,222 | 655 |
| multiplayer | 20,400 | 3% | 816 | 125 |
| dailyLogin | 8,390 | 1% | 2,622 | 1,001 |
| longSurvival / perfectGame / BP / backfill | 5,372 | <1% | | |
| **Minted** | **814,365** | | | **5,776** |

| Spent on | Coins | Rows | Players |
|---|---:|---:|---:|
| Revive | 85,500 | 57 | 44 |
| Continue | 4,500 | 3 | 3 |
| Mega Power Pack | 8,000 | 1 | 1 |
| Power-ups (Score ×2 ×2, Invincibility, Speed) | 3,000 | 4 | 4 |
| Coin cosmetics (glow ×4, neon ×1) | 1,700 | 5 | 5 |
| **Spent** | **102,700** | | **53** |

All-time spend: revive / continue 265,650 (108 players), power-ups 76,750 (35), cosmetics 1,700 (5).

### 3.2 Who receives the mint

- **By player age, at the moment of the grant:**
  - Day 0: 367K (45%), of which 289K came from achievements.
  - Days 1 to 6: 237K (29%).
  - Days 7 to 29: 159K (19%).
  - Day 30 and later: 51K (6%).
- **Per earner over 30 days:** median 52, p90 309, p99 1,529, max 5,992. The top 10% of earners took 56% of the mint (444K).
- **Earners who were inactive in the last 7 days:** 3,800 of 5,776 (66%), who received 411K (50%).
- **Daily cap:** 23% of earner-days (2,377 of 10,222) hit 150+ in capped sources. Most of these are first-day achievement bursts.
- **Re-granted achievements (old bug, now mostly fixed):** 806 rows, 16K coins in 30 days (2%), down from a peak of 2,193 rows in August. Not a driver any more.

### 3.3 Balances

| Group | Players | Median | p75 | p90 | p99 | Max | Total |
|---|---:|---:|---:|---:|---:|---:|---:|
| Active in 30 days | 9,043 | 20 | 150 | 338 | 1,738 | 23,155 | 1.31M |
| Active in 7 days | 2,470 | 67 | 176 | 551 | 2,231 | 23,155 | 0.57M |
| All accounts | 45,390 | 6 | 70 | 183 | 1,142 | 63,866 | 3.89M |

Active-30 buckets:

| Balance | Players |
|---|---:|
| under 300 | 8,016 (89%) |
| 300 to 499 | 428 |
| 500 to 799 | 248 |
| 800 to 1,499 | 229 |
| 1,500 to 2,999 | 99 |
| 3,000 to 7,999 | 21 |
| 8,000 or more | 2 |

### 3.4 Could buy it today, hasn't (active in 30 days)

| Item | Price | Can afford and doesn't own | Bought ever |
|---|---:|---:|---:|
| trail_glow | 300 | 1,025 | 4 |
| trail_neon | 500 | 598 | 1 |
| skin fire | 800 | 350 | 0 |
| All three coin cosmetics | 1,600 | 107 | 0 |
| A 500 power-up / a 1,000 power-up | | 599 / 262 | |
| A revive | 1,500 | 122 | |
| Mega Power Pack | 8,000 | 2 | 1 |

The coin cosmetics have been live for about 9 days on a release that is still rolling out, so part of the low uptake is age and visibility. Even so, 1,025 people who can afford an item against 5 sales shows the shop is not where players look.

### 3.5 Weekly trend (ledger, weeks start Monday)

| Week | Minted | Spent | Players in ledger |
|---|---:|---:|---:|
| Oct 26 | 178K | 12.5K | 1,559 |
| Nov 2 | 217K | 26.0K | 1,803 |
| Nov 9 | 202K | 18.0K | 1,653 |
| Nov 16 | 171K | 30.0K | 1,446 |
| Nov 23 | 182K | 28.4K | 1,650 |
| Nov 30 (partial, to Dec 5) | 139K | 11.4K | 1,322 |

## 4. Rewarded ads and coins

AdMob (Android): players watched clearly fewer optional rewarded ads in early December than in early November, and rewarded interstitials fell too, while the price per ad held.

### 4.1 Every rewarded placement and what it gives

| Placement | Where | Reward | Coins? |
|---|---|---|---|
| `game_over` (rewarded interstitial) | Game-over ad slot with intro | **25 coins** ("Game over bonus") | Coins |
| `double_coins` | Game over, 2× button | The run's coins again (usually **1–3 coins**) | Coins |
| `challenge_2x` | Daily challenges claim | That day's claimed challenge coins again (8–30) | Coins |
| `weekly_quest_2x` | Weekly quest claim | That quest's coins again | Coins |
| `daily_bonus_2x` | Home daily bonus | That day's bonus again (**2–10 coins**) | Coins |
| `store_free_coins` / `store_balance_pill` / `free_coins` | Store, coin pill | **25 coins** | Coins |
| `free_powerup` | Home button, Store | 1 Speed Boost | Something coins buy (500) |
| `revive` | In-run revive offer | Revive | Something coins buy (1,500). **Out of scope** |
| `game_over_continue` | Game-over CONTINUE | Continue | Something coins buy (1,500). **Out of scope** |
| `time_bonus` | Time Attack | +time | No coin equivalent |
| `bp_xp` | Season screen | 50 Season XP | No coin equivalent |
| `tournament_entry` | Tournament detail | Bronze entry | Some tournaments charge 100–250 coins |
| `cosmetic_trial` | Store, "try for a day" (2 ads) | Premium cosmetic for 24 h | Partly (3 coin cosmetics) |

### 4.2 What the ledger says about the coin-paying placements

Weekly rows. These count only accounts whose device syncs, so they sit below AdMob's numbers, but the trend is usable.

| Week | Game over bonus (25) | Game coins 2× | Store "watch for coins" | Daily bonus 2× |
|---|---:|---:|---:|---:|
| Oct 26 | 286 | 3 | 5 | 3 |
| Nov 2 | 286 | 5 | 0 | 2 |
| Nov 9 | 267 | 5 | 4 | 3 |
| Nov 16 | 229 | 6 | 3 | 1 |
| Nov 23 | 301 | 3 | 2 | 3 |
| Nov 30 (5.5 days) | 206 (≈260/week pace) | 7 | 2 | 1 |

What the table shows:
- The optional coin ads (2×, store) were **already negligible before the drop**. They cannot explain a fall of 70–125 views a day.
- The game-over bonus fell only about 10–15%, roughly in line with the number of players in the ledger.
- The drop has to be mostly in **non-coin placements** (revive, continue, free power-up, Season XP, tournament, trial), together with fewer players. DAU fell 19% from Nov 16 (the end of the Play Explore boost) and ledger players fell about 20–27%.
- **Coin revives are not eating ad revives.** They run at 6–20 a week, and 89% of players could not afford one anyway.

**How to check:** in GA4, run `rewarded_ad_completed` by `placement`. The `placement` param is already registered as the custom dimension `permission_placement`, so it collects for this event too. Compare Nov 5–7 with Dec 2–4, and also look at it per active user.

### 4.3 Why a healthier sink still matters for ad views

The coin-paying ads are ignored because their payouts are trivial against what coins can buy:
- The game-over 2× doubles 1–3 coins.
- The daily bonus 2× doubles 2–10 coins.
- The 25-coin ad is 1/12 of the cheapest item and 1/60 of a revive.

For 89% of players nothing in reach is worth 25 coins. For the rich few, nothing is left to buy. A shop with items every 300–500 coins, and something new each week, gives every coin a target:
- "Watch for 25" becomes a visible step toward a specific item ("120 more for Neon Trail").
- The 2× buttons become worth tapping once their base amounts matter.

This lifts coin-paying ad views directly. It does not touch the revive and continue ads.

## 5. Options

### Option A: Coin shop with a price ladder and weekly rotation (recommended)

**What:**
- **Ladder:** move the mid-tier cosmetics onto coin prices, keeping their IAP prices too. Candidates:
  - Skins: golden, ice, electric, rainbow, neon, shadow.
  - Trails: particle, rainbow, shadow, fire, electric, star.
  - Flagships stay IAP / Pro only: dragon, galaxy, crystal, cosmic, and event themes.
  - Example ladder: 300 / 500 / 800 (today's items), then 1,200 / 2,000 / 3,500 / 6,000. The total is about 25–30K coins, which is months of capped play for a free player and keeps the top decile busy.
- **Weekly featured shelf:**
  - 3–4 coin cosmetics, chosen server-side from the date, so every player sees the same shelf and the same price.
  - An optional fixed "featured" discount that is identical for everyone.
- **Visibility:** an "Affordable now" badge on the Store tab and the coin counter, plus a "N coins to <item>" line in the game-over NEXT UP panel. That panel shows from the second game on, so do not add this line to the first three games until the A/B tests end.

**Expected effect:**
- Spending starts among the 1,025 players who can already afford an item, and the rich group gets real targets.
- Rough estimate: if 10% of affordable players buy one item a month at about 600 coins, and the 168 weekly-active rich players buy about 2,000 coins each a month, that adds about 400K a month. The 30-day sink would rise from 13% to roughly 35–50%.
- It also gives the coin-paying ad placements a reason to exist again (§4.3).
- Coin packs become meaningful (see C).

**Effort:**
- Backend: add entries to `CoinCosmeticCatalog`. Prices already come from the server and the client buys through `CoinCosmeticPurchaser`.
- Rotation: a small server endpoint (or a field in `coin-catalog`) plus one Store section.
- Badge and NEXT UP line: client UI.
- About 2–4 days, plus one app release for the rotation and badge UI. The ladder entries alone may need no release if the client already renders every catalog item; check this first.

**Risks:**
- Cannibalising cosmetic IAP. In practice this is close to nil: 1 skin and 1 theme sold in 90 days.
- Pro's value: Pro already includes cosmetics. Keep flagships IAP / Pro only so Pro still has an exclusive.
- The rotation needs content to stay fresh: 12 items cover about a quarter before repeats.
- None of it touches scores, assist or the early game.

### Option B: Cheap repeatable sinks that never affect scores

**What:**
- **Daily challenge reroll:** swap one of today's challenges, about 100 coins, once a day.
- **Profile and leaderboard flair:** name colour, frame, Versus emote, at 200–1,000. Seen by other players, so it carries social value.
- **Season cosmetic catch-up:** buy a past season's cosmetic for coins after the season ends, at a fixed price.

**Explicitly excluded:**
- A "streak freeze" sold at the moment a streak breaks. That is the per-player-desperation pattern.
- Selling coin versions of ad rewards (the 1-day theme trial, bronze entries) cheaply. That would cut rewarded views.
- More score-affecting power-ups.

**Expected effect:**
- Small but steady spend from regulars (rerolls), and a long-term sink for the top decile (flair).
- It reaches players who don't care about snake skins.

**Effort:** a reroll needs client logic plus a server claim check, about 2–3 days. Flair needs new art, display surfaces and sync, about a week or more.

**Risks:**
- A reroll could feed challenge-reward farming. Cap it at one a day.
- Flair needs moderation thinking: colours only, no free text.

### Option C: Make coins worth something to buy and to earn (cheap, pairs with A)

**What:**
- **Coin packs:** re-price them so a pack buys an item. For example $0.99 → 400, $4.99 → 2,500, $9.99 → 6,000, $19.99 → 15,000. This is the same for every player, and there have been 0 pack sales in 90 days, so nothing is lost. Pairs with Option A's ladder, because packs are pointless without things to buy.
- **Coin-paying ad rewards:** set a floor so the game-over 2× pays at least 25, the same as the store ad, and the daily bonus 2× pays at least 25. Ad revenue per view stays the same. Only the reward becomes worth a tap.
- **Leave the faucet alone for now.** The big faucet (first-day achievements) is first-three-games territory, which is off limits during the A/B tests. Its coins mostly leave with churned players and never reach the economy. Revisit after the tests: moving some early achievement coins to day 2–7 rewards would put coins where retention is decided.

**Expected effect:**
- Ad top-ups: some recovery in `double_coins` / `daily_bonus_2x` views. They start from a tiny base, so this alone won't restore 100 views a day.
- Packs: a few sales once Option A exists. Without A, nothing.

**Effort:**
- Packs: price and amount changes in Play Console, ASC and `ProductCatalog.CoinPacks` / `CoinPurchaseOption`. Change the server and the client together, or verify grants the wrong amount.
- Ad floors: one-line client changes. About a day overall, plus a release.

**Risks:**
- More coins enter through the 2× floors, about +25 per tap. This is fine only if A exists to absorb them.
- Re-pricing packs means a store listing update.
- Keep revive at 1,500. Do not let the bigger packs be framed as "revive money" at game over (desperation).

### Not recommended

- **Raising revive or continue prices:** out of scope, and it targets the moment of loss.
- **Cutting the daily cap or the base rewards:** punishes the broke majority to fix a problem that sits with the rich minority, and makes the ads worth even less.
- **Pushing power-ups harder:** Score ×2 and Invincibility change leaderboard scores. Combined with real-money coin packs, that tilts toward pay-to-win. Keep them as they are and don't build the economy around them.

## 6. Recommendation and how to judge it

1. **Ship Option A**: ladder, weekly shelf and "Affordable now" visibility. Bundle in **Option C**: pack re-price and the 25-coin floor on the 2× ad rewards.
2. **Then Option B's reroll**, if the 30-day sink rate is still below about 30% four weeks after A.
3. **Measure:**
   - Dashboard sink rate. The all-time figure is fixed as of this change, and the 30-day figure is the one to watch: target 30%+.
   - Coin spenders per active player (0.6% → 5%).
   - Coin-cosmetic purchases per week.
   - GA4 `rewarded_ad_completed` per DAU for `game_over`, `double_coins`, `daily_bonus_2x` and `store_free_coins`.
   - Coin-pack sales.
4. **Before anything else:** run the GA4 placement breakdown in §4.2. If revive and continue account for most of the lost views, that is an early-game / A/B-test question, not an economy one, and it should go to whoever owns those tests.

## 7. What was built (2026-12-05, uncommitted at time of writing)

The owner chose Option A on 2026-12-05.

**Ladder** (backend `CoinCosmeticCatalog.Items`; ~29.7K coins in all):

| Coins | Trails | Skins |
|---:|---|---|
| 300 | glow (8.1.0) | |
| 400 | particle | |
| 500 | neon (8.1.0) | |
| 800 | shadow | fire (8.1.0) |
| 1,200 | rainbow | ice |
| 1,500 | fire | |
| 2,000 | electric | golden |
| 2,500 | star | electric |
| 3,500 | | shadow |
| 4,500 | | neon |
| 6,000 | | rainbow |

Coin prices follow the real-money tier, so a pricier store item never costs fewer coins. IAP prices and products are untouched. Still purchase / Pro only: skins dragon, galaxy, crystal, cosmic; trails cosmic, crystal, dragon; every theme.

**Weekly shelf** (`WeeklyCoinShelf`): 1 skin + 2 trails, 20% off (rounded down to 10), chosen from the UTC ISO week alone, so every player sees the same shelf and prices. Each type is walked in a fixed price-mixed order; nothing repeats until every item has been on, and never two weeks running. Week of Dec 7 2026: Ice Snake, Rainbow Trail, Particle Trail.

**Visibility:** Coins tab = this week's picks, packs, then "More for coins" (the rest of the ladder). Goal line under the store balance, gold dots on store tabs and on Home's coin counter, a coin row in game-over NEXT UP. All hidden in the first three games, for guests (coin buys need the server) and for Pro.

**Option C, cheap parts:** the four 2× coin ads (game over, daily bonus, daily challenges, weekly quest) pay at least 25 coins, from the fourth game on.

**Coin packs were NOT re-priced.** The client credits a pack's coins itself (`CoinsCubit`, `PremiumCubit` from `CoinPurchaseOption`) and the coin balance syncs last-write-wins, so the amounts must change in the app and the server together; installed older builds would keep crediting the old amounts. Proposal for the owner (same prices, more coins, no product-id change): $0.99 → 400, $4.99 → 2,500, $9.99 → 6,000, $19.99 → 15,000. That needs an app release that changes `CoinPurchaseOption.availableOptions` with `ProductCatalog.CoinPacks`, deployed together, and any Play Console / App Store Connect descriptions that state a coin amount updated.

## Appendix: queries

The read-only queries used are kept in the session scratchpad (`q1.sql` to `q7.sql`). They are plain `SELECT`s over `user_coin_transactions`, `user_coin_balances`, `users`, `user_premium_contents`, `user_unlocked_items`, `purchases` and `tournaments`, run with `default_transaction_read_only=on`.
