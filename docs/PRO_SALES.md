# Pro sales (Google Play)

How to run a sale on Snake Classic Pro, and when. Approved by the owner on
2026-12-24. Android only: on iPhone a price cut also lowers what current
subscribers pay, and Apple has no tag the app could read.

**Owner's rule: if a sale brings no new subscribers, there is no point in
another.** If the New Year sale brings none, cancel everything below.

**Since 2027-01-02 (owner's decision), Android only:** the New Year sale ended a
day early. Monthly went back to its old price. **Yearly keeps the sale price for
good**, and both tags are gone. The app's "SAVE x%" badge (yearly against 12
monthly payments) now shows 47 to 55% in every country. Never show the old
yearly price crossed out: nobody pays it any more, so that discount isn't real.

**All 2027 sales are cancelled** (owner, 2027-01-02): the New Year sale brought
no new subscribers. Don't start or suggest one. The rest of this file is kept
only as a record of how the sale label works.

## The sale tag

The app shows a sale only when the Play base plan carries a tag:
`<who>-<percent>-<end>`, with the end as `yyMMddHHmm` in **UTC** (Dhaka minus
6 hours).

- `sale-40-2701031500`: everyone, until Jan 3 2027, 21:00 Dhaka.
- `in-40-2711011830`: only players whose Play country is India. Wins over `sale-`.
- `mx-0-2711300800`: no sale in Mexico while `sale-` runs elsewhere.

Rules:
- Play allows 20 tags per plan and 20 characters per tag.
- Play sends every tag to every country, whatever the price there. Lowering
  the price in some countries only? Use country tags, never `sale-`.
- The percent must be true in every country the tag covers, after Play's
  rounding. Fix the price or lower the percent if it isn't.
- Each plan has its own tags. Same tags on both = one "PRO SALE" strip.
- The label needs 9.4.0 or newer. Older versions show only the
  lower price. Nothing here needs an app update after that.

## Starting a sale

1. Check the last sale's result (below). None = stop and ask the owner.
2. Play Console → Snake Classic → Subscriptions → Pro monthly → its base plan
   → Set prices. Tick the countries, Set price, enter USD, Update.
   Write down the prices you replace if they differ from the table.
3. Add the tag to the same base plan, then Save ("applies to new subscribers
   only").
4. Do the same for Pro yearly.
5. Open the Store in the live app and check price, badge and end date.

Use the **base plan price**, not a discount offer: 9.3.0 and older ignore
offers and would charge full price. People who join in the sale keep that
price when it renews. Start a few hours early: an open app can show prices up
to 6 hours old.

## Ending a sale

At the end time the label goes by itself, the price does not. Put the normal
prices back on both plans, remove the tags, save, then fill in the results.

## Prices (USD)

Until 2027-01-02. Now the normal yearly price is the sale column.

| Group | Monthly | Sale (40%) | Yearly | Sale (40%) |
|---|---|---|---|---|
| US and everyone else | 4.99 | 2.99 | 49.99 | 29.99 |
| Mid: Brazil, Mexico, Türkiye, South Africa, Colombia, Argentina, Chile, Peru, Malaysia, Thailand, Ukraine, Kazakhstan | 2.99 | 1.79 | 29.99 | 17.99 |
| Low: India, Bangladesh, Pakistan, Egypt, Indonesia, Philippines, Vietnam, Nigeria, Kenya, Sri Lanka, Algeria, Morocco, Ghana | 2.00 | 1.19 | 20.00 | 11.99 |

Nepal is a low-group country too, but Play doesn't offer it on subscriptions.

## Calendar (CANCELLED 2027-01-02, none of these run)

Every sale is 40%. At most 4 a year in any country, 3 to 10 days each, about 4
weeks apart. No pushes without the owner's OK. The name of the festival is not
shown.

| Sale | Dates | Who | Tags |
|---|---|---|---|
| New Year | Dec 28 2026 – Jan 3 2027 | everyone | `sale-` |
| Eid al-Fitr | ~Mar 8 – 13 2027 (moon: confirm the week before) | Bangladesh, Pakistan, Indonesia, Egypt, Algeria, Morocco, Türkiye, Malaysia, Kazakhstan | `bd` `pk` `id` `eg` `dz` `ma` `tr` `my` `kz` |
| Consumer Day | Mar 13 – 15 2027 | Brazil | `br` |
| Mid-year (not "summer": it's winter in the south) | Jun 25 – Jul 1 2027 | everyone | `sale-` |
| Diwali | Oct 27 – Nov 1 2027 | India | `in` |
| El Buen Fin | mid-November 2027 (check the dates in October) | Mexico | `mx` |
| Black Friday | Nov 26 – 29 2027 | everyone but Mexico | `sale-` and `mx-0-` |
| Christmas to New Year | Dec 24 2027 – Jan 2 2028 (shorter if Black Friday sold well) | everyone | `sale-` |

Left out on purpose: Holi, Eid al-Adha, Lunar New Year, Children's Day. Too
many sales teach players to wait for the next one.

## Results

New Pro subscribers during the sale against the same number of days before,
per country. A sale that brings none is dropped for 2028.

| Sale | New before | New during | Notes |
|---|---|---|---|
| New Year 2026/27 | 1 (yearly trial, Dec 26) | 0 by Jan 2 | Ended a day early; yearly kept the sale price |
