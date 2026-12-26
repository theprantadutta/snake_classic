# Store privacy forms: draft (2026-12-26)

**Status: DRAFT. Nothing was changed or submitted. The owner checks this first.**

## What is wrong today

- **Google Play:** the public page says "The developer says that this app doesn't collect or share any user data". That is not true: we store accounts, scores and purchases, and AdMob shares advertising IDs.
  Cause: the form ticks Name, Email, Crash logs, Diagnostics, Other app performance data and Device IDs, but Email is answered "processed ephemerally" (held in memory only), which Google hides from the listing. The preview shows nothing at all, so the other five must be answered the same way (only Email was opened).
- **App Store:** mostly right. It is missing the player messages and the game progress we store.
- Sources: Google's AdMob disclosure page, the Firebase disclosure page, our code, and the public listings.

## Google Play: Data safety

Step 2, unchanged: collects data = Yes, encrypted in transit = Yes, account deletion link = the current form.

Every row below: **Collected = yes, processed ephemerally = No.**

| Data type | Shared | Required or optional | Purposes |
|---|---|---|---|
| Approximate location (from the IP address, by the ads SDKs) | Yes | Required | Advertising, Analytics, Fraud prevention |
| Name | No | Optional (sign-in) | App functionality, Account management |
| Email address | No | Optional (sign-in) | App functionality, Account management |
| User IDs | No | Required | App functionality, Analytics, Account management |
| Purchase history | No | Optional | App functionality, Fraud prevention |
| Photos (Google profile picture; see question 1) | No | Optional | Account management |
| App interactions | Yes (ads) | Required | App functionality, Analytics, Advertising, Fraud prevention |
| Other user-generated content (**new: player messages**; also usernames and friend requests) | No | Optional | App functionality, Analytics |
| Other actions (scores, progress, touch counts) | No | Required | App functionality, Analytics |
| Crash logs | Yes (ads) | Required | Analytics, Advertising, Fraud prevention |
| Diagnostics | Yes (ads) | Required | Analytics, Advertising, Fraud prevention |
| Other app performance data | No | Required | Analytics |
| Device or other IDs (advertising ID, install ID, push token) | Yes (ads) | Required | App functionality, Analytics, Advertising, Fraud prevention |

"Shared" follows Google's AdMob page. Firebase and Sentry work for us as service providers, which Google does not count as sharing. Before submitting, compare with the Unity, Meta, Mintegral and InMobi disclosure pages (not read yet).

## App Store: App Privacy (macOS session, or the owner)

Keep what is there and add, all "linked to the user", not used for tracking:

| Data type | Purpose | Why |
|---|---|---|
| User Content: Customer Support | App Functionality, Analytics | **New:** "Tell us what's wrong" messages with the phone model |
| User Content: Gameplay Content | App Functionality | Scores, progress and matches kept on our server |

Look at one existing answer: the page says **Contact Info is used to track you**. We don't give email addresses to ad networks, so that looks wrong. Check the detail in App Store Connect before changing it.

## Questions for the owner

1. The server stores the link to a player's Google profile picture. Declaring it under Photos is the careful choice. OK?
2. When to submit: the Play correction is needed now, whatever version is live. The message rows are only true once a build with the form ships, but declaring them early does no harm.
