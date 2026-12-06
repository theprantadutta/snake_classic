# Release notes — pending submission

<!-- Not named for a version on purpose. This file is the "What's new" text
     for whatever ships next, rewritten in place each release; pinning a
     number to it only guarantees the name goes stale at the next bump.
     A release that actually shipped is archived as release_notes_<v>.md. -->

Paste-ready "What's new" for Play Console / App Store Connect. Written for
**8.3.3+93** (2026-12-03). 8.3.2+92 is the previous Play release (archived in
release_notes_8.3.2.md).

What 8.3.3 changes over 8.3.2:

- **Event themes end on time, offline too.** Miami Nights is free until
  Dec 8 2026; a player who doesn't own it drops back to Classic at local
  midnight, at startup and on resume, with no network needed. Before, only
  the backend sync did this, so guests and offline players would have kept
  it. Checked on the Tab A9+ offline (guest, clock set to Dec 4: kept; Dec 9:
  back to Classic, store shows BUY).
- **Versus lobby after a reconnect** shows WAITING/READY (not "Playing") and
  keeps the room's mode. Checked on the Tab A9+ against production.
- The Miami change is deliberately NOT in the player notes.

Every Play block fits the 500-character limit.

---

## Play Console — Release notes (paste as-is)

```
<en-US>
Bug fixes.

• Versus: the lobby shows the right status after you reconnect.
• Small fixes and stability improvements.
</en-US>
<ar>
إصلاح الأخطاء.

• وضع المواجهة: تعرض الردهة الحالة الصحيحة بعد إعادة الاتصال.
• إصلاحات صغيرة وتحسينات في الثبات.
</ar>
<es-419>
Corrección de errores.

• Versus: la sala muestra el estado correcto después de reconectarte.
• Pequeñas correcciones y mejoras de estabilidad.
</es-419>
<es-ES>
Corrección de errores.

• Versus: la sala muestra el estado correcto después de reconectarte.
• Pequeñas correcciones y mejoras de estabilidad.
</es-ES>
<fr-FR>
Corrections de bugs.

• Versus : le salon affiche le bon statut après une reconnexion.
• Petites corrections et meilleure stabilité.
</fr-FR>
<hi-IN>
बग सुधार।

• वर्सस: फिर से जुड़ने के बाद लॉबी सही स्थिति दिखाती है।
• छोटे सुधार और बेहतर स्थिरता।
</hi-IN>
<it-IT>
Correzioni di bug.

• Versus: la sala mostra lo stato corretto dopo la riconnessione.
• Piccole correzioni e maggiore stabilità.
</it-IT>
<pl-PL>
Poprawki błędów.

• Versus: poczekalnia pokazuje właściwy status po ponownym połączeniu.
• Drobne poprawki i większa stabilność.
</pl-PL>
<pt-BR>
Correções de bugs.

• Versus: a sala mostra o status certo depois que você reconecta.
• Pequenas correções e mais estabilidade.
</pt-BR>
<ru-RU>
Исправления ошибок.

• Режим «Против»: после переподключения лобби показывает верный статус.
• Небольшие исправления и повышение стабильности.
</ru-RU>
<tr-TR>
Hata düzeltmeleri.

• Versus: yeniden bağlandıktan sonra lobi doğru durumu gösteriyor.
• Küçük düzeltmeler ve kararlılık iyileştirmeleri.
</tr-TR>
```

## App Store Connect — What's New (iOS)

iOS last shipped 8.3.1 (91); 8.3.2 never went to the App Store. The next iOS
build (8.3.3 from master, on the Mac) carries everything from 8.3.2 too, so
it uses the 8.3.2 notes (per locale from release_notes_8.3.2.md):

```
Smoother play.

• Score pop-ups are smaller and stay on the board, right where you ate.
• No ad when you head back to the menu after a game.
• Versus reconnects more reliably.
• Small fixes.
```

Entered in App Store Connect on 2026-12-03 for **8.3.3 (93)**, over the live
8.3.1 (91): the 8.3.2 Play blocks (release_notes_8.3.2.md), verbatim, in all 10
App Store locales. Nothing about Miami Nights ending.
