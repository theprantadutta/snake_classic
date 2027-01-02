# Regional pricing (December 2026)

The owner approved this on 2026-12-03. Until then every store price was a plain
currency conversion of the US price, so a $1.99 theme cost ₹210 in India and
৳290 in Bangladesh. India (14%) and Brazil (11.5%) are the biggest player
markets; the US is 5.4% (Play installed audience, Dec 1).

Purchase volume is far too low for a price A/B test (8 verified purchases in
the 90 days before the change). So this is a one-time change, judged by the
4 weeks before against the 4 weeks after.

## The rule

The US price of each product stays the same. Two groups of countries get a
share of it:

| Group | Countries | Price |
|---|---|---|
| Low (40%) | India, Bangladesh, Pakistan, Egypt, Indonesia, Philippines, Vietnam, Nigeria, Kenya, Sri Lanka, Nepal, Algeria, Morocco, Ghana | US price × 0.40 |
| Mid (60%) | Brazil, Mexico, Türkiye, South Africa, Colombia, Argentina, Chile, Peru, Malaysia, Thailand, Ukraine, Kazakhstan | US price × 0.60 |
| Everyone else | | unchanged |

Enter the result as a USD amount for the selected countries and let the store
convert it and round it to a local price point ("charm" it).

**Left out on purpose:**
- **Miami Nights:** $0.99 launch sale from Dec 8 2026, $1.99 from Jan 8 2027.
- **`tournament_gold` / `tournament_silver`:** no longer sold in the app.
- **Russia:** Google Play billing doesn't work there.

## Products (US price → low / mid USD)

| Product | US | Low (40%) | Mid (60%) |
|---|---|---|---|
| crystal / forest / desert / ocean / space / cyberpunk theme | 1.99 | 0.80 | 1.19 |
| premium_themes_bundle (all 6) | 7.99 | 3.20 | 4.79 |
| coin_pack_small | 0.99 | 0.40 | 0.59 |
| coin_pack_medium | 4.99 | 2.00 | 2.99 |
| coin_pack_large | 9.99 | 4.00 | 5.99 |
| coin_pack_mega | 19.99 | 8.00 | 11.99 |
| skin_golden / fire / ice / electric | 1.99 | 0.80 | 1.19 |
| skin_rainbow / neon / shadow | 2.99 | 1.20 | 1.79 |
| skin_galaxy / crystal / cosmic | 3.99 | 1.60 | 2.39 |
| skin_dragon | 4.99 | 2.00 | 2.99 |
| trail_particle / glow | 0.99 | 0.40 | 0.59 |
| trail_rainbow / neon / shadow | 1.99 | 0.80 | 1.19 |
| trail_fire / electric / star | 2.99 | 1.20 | 1.79 |
| trail_cosmic / crystal / dragon | 3.99 | 1.60 | 2.39 |
| pro_monthly (subscription) | 4.99 | 2.00 | 2.99 |
| pro_yearly (subscription), iOS | 49.99 | 20.00 | 29.99 |
| pro_yearly (subscription), Android since 2027-01-02 | 29.99 | 11.99 | 17.99 |

Examples after charming on Play: theme India ₹90 (was ₹210), Bangladesh ৳120
(was ৳290), Brazil R$6.49 (was R$9.99); Pro monthly India ₹220 (was ₹520),
Bangladesh ৳290 (was ৳700), Brazil R$16.99 (was R$25.99).

## Status

- **Google Play: DONE 2026-12-03.** All 33 one-time products and both Pro base
  plans. Nepal isn't offered on the subscription base plans. Subscription
  prices apply to new subscribers only, and existing subscribers were not
  migrated. One-time prices are live on save and need no review.
- **App Store Connect: DONE 2026-12-03 (macOS session).**
  - **In-app purchases:** all 33 have a new price schedule. The US base price is
    unchanged, plus manual prices in 25 countries. For each, Apple's own
    equalization of the US price point nearest the 40% / 60% figure was used.
    The prices are live on save. Miami Nights and the two tournament entries
    were not touched. Examples: theme India ₹99 (was ~₹249), Brazil R$7.90,
    Pakistan Rs 200, Türkiye ₺69.99; bundle India ₹299.
  - **Bangladesh is not an App Store territory,** so it was skipped (25
    countries on iOS, not 26).
  - **Countries priced in USD** (Ghana, Kenya, Nepal, Morocco, Algeria, Sri
    Lanka, Argentina, Ukraine) come out slightly above the bare figure, for
    example $0.99 instead of $0.79. Apple's equalization includes local tax
    there, the same way the old prices did, so the ratio still holds.
  - **Pro Monthly:** new prices in the same 25 countries, **starting
    2026-12-04**. Apple only accepts a price change on an approved
    subscription from tomorrow on. Examples: India ₹199 (was ₹499), Brazil
    R$19.90.
  - **Pro Yearly:** new prices starting 2026-12-04, upfront and the "Monthly
    with a 12-Month Commitment" plan together. Apple requires 12 × the
    monthly installment to be between 1× and 1.5× the upfront price, so the
    installment was moved too (≈ $2.00 / $2.99, about 1.2× the upfront).
    Kenya, Nepal, Morocco and Ghana use a $2.49 installment against their $25
    upfront. Example: India ₹1,999 upfront / ₹199 a month (was ₹4,999 / ₹499).
  - **Existing subscribers:** "keep current price for existing subscribers"
    only exists on Apple for price **increases**. On a decrease, Apple renews
    existing subscribers in those countries at the lower price automatically.
  - **How:** through App Store Connect's own web API (`/iris/v1/...`) from a
    signed-in tab: `inAppPurchasePriceSchedules` POST per product, and a
    `subscriptions/{id}` PATCH with `UPFRONT` + `MONTHLY` prices for the
    yearly. A plain POST to `subscriptionPrices` fails on the yearly because
    of the commitment rule.

## How it was done on Play (for next time)

Google removed pricing templates, so each product is edited on its own.
1. One-time products → product → purchase option → Set prices → **Bulk edit
   pricing**: tick countries, Continue, enter USD, Apply. Repeat for the second
   group, then **Save changes**.
2. Subscriptions → base plan → Set prices (a plain button here) → tick
   countries → **Set price** → enter USD → Update. Save shows a dialog,
   "applies to new subscribers only": confirm Save.
3. Play's checkboxes ignore a bare `element.click()`. A full
   pointerdown/mousedown/pointerup/mouseup/click sequence works.

## Judging it (step 4)

Baseline: Play Console showed **$54.80 in-app revenue for the 28 days to
Dec 2** (Dashboard → Revenue). From the backend, count verified purchases
before and after:

```sql
select date_trunc('week', purchase_timestamp) wk, platform, count(*)
from purchases where is_verified and voided_at is null
  and purchase_timestamp > '2026-11-05' group by 1,2 order by 1,2;
```

Compare Nov 5 – Dec 3 with Dec 4 – Dec 31 (Play Console → Statistics →
Orders/Revenue by country too). Miami Nights' Dec 8 sale adds purchases that
have nothing to do with this change: count it separately.
