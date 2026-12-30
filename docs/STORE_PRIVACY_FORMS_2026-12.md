# Store privacy forms (2026-12-26)

**Status: Google Play form filled in from this page and sent for review 2026-12-26 (owner OK). App Store answers changed and live since 2026-12-29 (owner OK): both rows below added; Name and Email no longer used for advertising or tracking.**

## What was wrong

- **Google Play:** the public page says "The developer says that this app doesn't collect or share any user data". That is not true: we store accounts, scores and purchases, and AdMob shares advertising IDs.
  Cause: the form ticks Name, Email, Crash logs, Diagnostics, Other app performance data and Device IDs, but Email is answered "processed ephemerally" (held in memory only), which Google hides from the listing. The preview shows nothing at all, so the other five must be answered the same way (only Email was opened).
- **App Store:** mostly right. It is missing the player messages and the game progress we store.
- Sources: Google's AdMob disclosure page, the Firebase disclosure page, our code, and the public listings.

## Google Play: Data safety

Step 2: collects data = Yes, encrypted in transit = Yes, account deletion link = the current form. Changed: "user data is automatically deleted within 90 days" was not true, now **No** (owner).

Every row below: **Collected = yes, processed ephemerally = No.**

| Data type | Shared | Required or optional | Purposes |
|---|---|---|---|
| Approximate location (from the IP address, by the ads SDKs) | Yes | Required | App functionality, Advertising, Analytics, Fraud prevention |
| Name | No | Optional (sign-in) | App functionality, Account management |
| Email address | No | Optional (sign-in) | App functionality, Account management |
| User IDs | Yes (Unity: App functionality) | Required | App functionality, Analytics, Account management |
| Purchase history | Yes (Unity: Advertising, Analytics) | Required | App functionality, Analytics, Advertising, Fraud prevention |
| Photos (Google profile picture; owner OK) | No | Optional | Account management |
| App interactions | Yes (ads) | Required | App functionality, Analytics, Advertising, Fraud prevention |
| Other user-generated content (**new: player messages**; also usernames and friend requests) | No | Optional | App functionality, Analytics |
| Other actions (scores, progress, touch counts) | Yes (Unity: app usage times) | Required | App functionality, Analytics, Advertising, Fraud prevention |
| Crash logs | Yes (ads) | Required | Analytics, Advertising, Fraud prevention |
| Diagnostics | Yes (ads) | Required | App functionality, Analytics, Advertising, Fraud prevention |
| Other app performance data | No | Required | Analytics |
| Device or other IDs (advertising ID, install ID, push token) | Yes (ads) | Required | App functionality, Analytics, Advertising, Fraud prevention |

"Shared" follows Google's AdMob page. Firebase and Sentry work for us as service providers, which Google does not count as sharing. Unity's disclosure page was read and merged in (docs.unity.com, "Google Play data safety section for Unity Ads"). **Meta, Mintegral and InMobi: no readable disclosure page found.** None of them had an AdMob mapping when last recorded; check their disclosures before turning any of them on.

## App Store: App Privacy (macOS session, or the owner)

Keep what is there and add, all "linked to the user", not used for tracking:

| Data type | Purpose | Why |
|---|---|---|
| User Content: Customer Support | App Functionality, Analytics | **New:** "Tell us what's wrong" messages with the phone model |
| User Content: Gameplay Content | App Functionality | Scores, progress and matches kept on our server |

Look at one existing answer: the page says **Contact Info is used to track you**. We don't give email addresses to ad networks, so that looks wrong. Check the detail in App Store Connect before changing it.
