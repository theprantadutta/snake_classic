# Release notes — pending submission

<!-- Not named for a version on purpose. This file is the "What's new" text
     for whatever ships next, rewritten in place each release; pinning a
     number to it only guarantees the name goes stale at the next bump.
     A release that actually shipped is archived as release_notes_<v>.md. -->

Paste-ready "What's new" for Play Console. Written for **Android 9.3.0+100** (DRAFT: the 9.3.0 UX round is in progress; rewrite the notes when it lands)
(2026-12-17; owner: 9.2.1 first, then 9.3.0 with a UX round). 9.1.0+98 is the previous
Android release (live on Play since 2026-12-16). The 9.0.0 notes are archived
in `release_notes_9.0.0.md`.

What 9.3.0 changes over 9.1.0 for **Android players**: nothing visible.

- The server-controlled forced-ads switch (`forced_ads_android`, default ON,
  so Android behaves exactly like 9.1.0). Not advertised in the notes.
- Platform-scoped tuning experiments (for the planned `forced_ads_android_v1`).
- Telemetry uploads when the app is swiped away from Recents; GA4 dimension
  params (`run_number`, `onboarding`, `cold_start`) sent as strings.
- iOS-only changes (rating prompt, iOS ads default): don't apply to Android.
- Built on Flutter 3.50.3. Stability work.

So the notes are short on purpose. Never mention ads, any other game, or
anything iOS-only here. Every Play block fits the 500-character limit.

**Status:** pubspec bumped to `9.3.0+100` (Android needs >= 100: iOS 9.2.0 (99)
is in App Review). The AAB is NOT built: the
Android device test (CLAUDE.md, "forced-ads switch per platform", step 2) must
pass first.

---

## Play Console — Release notes (paste as-is)

```
<en-US>
Snake Classic 9.2: smoother under the hood.

• Stability and performance improvements.
• Small fixes across the game.
</en-US>
<ar>
Snake Classic 9.2: أداء أكثر سلاسة من الداخل.

• تحسينات في الثبات والأداء.
• إصلاحات صغيرة في أنحاء اللعبة.
</ar>
<es-419>
Snake Classic 9.2: más fluido por dentro.

• Mejoras de estabilidad y rendimiento.
• Pequeñas correcciones en todo el juego.
</es-419>
<es-ES>
Snake Classic 9.2: más fluido por dentro.

• Mejoras de estabilidad y rendimiento.
• Pequeñas correcciones en todo el juego.
</es-ES>
<fr-FR>
Snake Classic 9.2 : plus fluide sous le capot.

• Améliorations de stabilité et de performances.
• Petites corrections un peu partout dans le jeu.
</fr-FR>
<hi-IN>
Snake Classic 9.2: अंदर से और भी स्मूद।

• स्थिरता और परफ़ॉर्मेंस में सुधार।
• पूरे गेम में छोटे-छोटे सुधार।
</hi-IN>
<it-IT>
Snake Classic 9.2: più fluido sotto il cofano.

• Miglioramenti di stabilità e prestazioni.
• Piccole correzioni in tutto il gioco.
</it-IT>
<pl-PL>
Snake Classic 9.2: płynniej pod maską.

• Poprawki stabilności i wydajności.
• Drobne poprawki w całej grze.
</pl-PL>
<pt-BR>
Snake Classic 9.2: mais fluido por dentro.

• Melhorias de estabilidade e desempenho.
• Pequenas correções em todo o jogo.
</pt-BR>
<ru-RU>
Snake Classic 9.2: плавнее изнутри.

• Улучшения стабильности и производительности.
• Небольшие исправления по всей игре.
</ru-RU>
<tr-TR>
Snake Classic 9.2: arka planda daha akıcı.

• Kararlılık ve performans iyileştirmeleri.
• Oyunun genelinde küçük düzeltmeler.
</tr-TR>
```

## App Store Connect (iOS)

Nothing to do here: iOS 9.2.0 (99) was submitted to App Review on 2026-12-15
by the macOS session with its own What's New.
