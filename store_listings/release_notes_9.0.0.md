# Release notes — pending submission

<!-- Not named for a version on purpose. This file is the "What's new" text
     for whatever ships next, rewritten in place each release; pinning a
     number to it only guarantees the name goes stale at the next bump.
     A release that actually shipped is archived as release_notes_<v>.md. -->

Paste-ready "What's new" for Play Console / App Store Connect. Written for
**9.0.0+97** (2026-12-13), a major version at the owner's request. 8.5.0+96 is
the previous release (live on Play, archived in release_notes_8.5.0.md).

What 9.0.0 changes over 8.5.0 (`d4fb4c5..master`):

- **Calmer look** (`2c53bb4`): line icons, mono display type, 16 dp edges and
  8 dp gaps everywhere, How to play rewritten.
- **New sound set** (`3e8df32`): all 26 music and effect files replaced.
- **Versus bot matches on the phone** (`c323345`) and an opt-in 2× coins ad
  after a win; `versus_rookie_v1` experiment running.
- **Revive window** 11 s (was 8 s), REVIVE · WATCH AD tile.
- **New installs start on the floating stick**; tag chips on every control.
- **Faster, offline-safe startup** (`89d7126`).
- **Tablets** (`a561816`): landscape game, two-column pause, ad break, banner
  after rotation.
- **Fixes** (`7b99280`, device-tested on the A24 and Tab A9+): a swipe on Home
  can't start a run (only a tap on PLAY), no banner layout shift for Pro or
  free players, one Google picker when a guest signs in to an existing account,
  no leftover rank / Versus rating / daily challenges / Season tier after an
  account switch, no GO PRO on a Pro player's pause sheet, sign-in sheet title.

Every Play block fits the 500-character limit.

**Status:** Play was sent for review on 2026-12-13: release 97 at full rollout,
these notes in 11 locales, and the new listing text and localized screenshots,
all in one submission. iOS is not built yet (see the section at the end).
Archive this file as `release_notes_9.0.0.md` once both stores have shipped it.

---

## Play Console — Release notes (paste as-is)

```
<en-US>
Snake Classic 9.0: a fresh coat.

• New look: calmer icons, cleaner text and more room to breathe.
• All-new music and sound effects.
• Versus: smoother matches, plus optional 2× coins after a win.
• More time to revive after a crash.
• Faster start, even offline.
• Tablets: play in landscape.
• Fixes: a swipe on Home no longer starts a game, and the screen no longer jumps when a banner loads.
</en-US>
<ar>
Snake Classic 9.0: حُلّة جديدة.

• شكل جديد: أيقونات أهدأ ونصوص أوضح ومساحة أكبر.
• موسيقى ومؤثرات صوتية جديدة بالكامل.
• المواجهات: مباريات أكثر سلاسة، مع مضاعفة العملات 2× اختياريًا بعد الفوز.
• وقت أطول للإنعاش بعد الاصطدام.
• تشغيل أسرع، حتى دون اتصال.
• الأجهزة اللوحية: العب بالوضع الأفقي.
• إصلاحات: السحب في الشاشة الرئيسية لم يعد يبدأ لعبة، والشاشة لم تعد تقفز عند تحميل اللافتة.
</ar>
<es-419>
Snake Classic 9.0: una nueva cara.

• Nuevo diseño: íconos más tranquilos, texto más claro y más espacio.
• Música y efectos de sonido totalmente nuevos.
• Versus: partidas más fluidas y monedas 2× opcionales al ganar.
• Más tiempo para revivir tras un choque.
• Inicio más rápido, incluso sin conexión.
• Tablets: juega en horizontal.
• Correcciones: deslizar en Inicio ya no empieza una partida y la pantalla ya no salta al cargar un banner.
</es-419>
<es-ES>
Snake Classic 9.0: una nueva cara.

• Nuevo diseño: iconos más tranquilos, texto más claro y más espacio.
• Música y efectos de sonido totalmente nuevos.
• Versus: partidas más fluidas y monedas 2× opcionales al ganar.
• Más tiempo para revivir tras un choque.
• Inicio más rápido, incluso sin conexión.
• Tablets: juega en horizontal.
• Correcciones: deslizar en Inicio ya no empieza una partida y la pantalla ya no salta al cargar un banner.
</es-ES>
<fr-FR>
Snake Classic 9.0 : un coup de neuf.

• Nouveau look : icônes plus sobres, texte plus net et plus d'espace.
• Musique et effets sonores entièrement nouveaux.
• Versus : matchs plus fluides, et pièces ×2 en option après une victoire.
• Plus de temps pour revivre après un crash.
• Démarrage plus rapide, même hors ligne.
• Tablettes : jouez en paysage.
• Corrections : glisser sur l'accueil ne lance plus de partie, et l'écran ne saute plus au chargement d'une bannière.
</fr-FR>
<hi-IN>
Snake Classic 9.0: नया रूप।

• नया डिज़ाइन: शांत आइकन, साफ़ अक्षर और ज़्यादा खुली जगह।
• पूरी तरह नया संगीत और साउंड इफ़ेक्ट।
• वर्सस: ज़्यादा स्मूद मैच, और जीत के बाद वैकल्पिक 2× सिक्के।
• टक्कर के बाद रिवाइव के लिए ज़्यादा समय।
• तेज़ शुरुआत, ऑफ़लाइन भी।
• टैबलेट: लैंडस्केप में खेलें।
• सुधार: होम पर स्वाइप करने से अब गेम शुरू नहीं होता, और बैनर लोड होने पर स्क्रीन नहीं खिसकती।
</hi-IN>
<it-IT>
Snake Classic 9.0: una rinfrescata.

• Nuovo look: icone più sobrie, testo più pulito e più spazio.
• Musica ed effetti sonori tutti nuovi.
• Versus: partite più fluide e monete 2× facoltative dopo una vittoria.
• Più tempo per rianimarti dopo uno schianto.
• Avvio più rapido, anche offline.
• Tablet: gioca in orizzontale.
• Correzioni: uno swipe nella Home non avvia più una partita e lo schermo non salta più quando si carica un banner.
</it-IT>
<pl-PL>
Snake Classic 9.0: odświeżona odsłona.

• Nowy wygląd: spokojniejsze ikony, czytelniejszy tekst i więcej przestrzeni.
• Zupełnie nowa muzyka i efekty dźwiękowe.
• Versus: płynniejsze mecze i opcjonalne 2× monet po wygranej.
• Więcej czasu na wskrzeszenie po zderzeniu.
• Szybszy start, także offline.
• Tablety: graj w poziomie.
• Poprawki: przesunięcie palcem na ekranie głównym nie rozpoczyna już gry, a ekran nie skacze przy ładowaniu banera.
</pl-PL>
<pt-BR>
Snake Classic 9.0: cara nova.

• Novo visual: ícones mais calmos, texto mais limpo e mais espaço.
• Músicas e efeitos sonoros totalmente novos.
• Versus: partidas mais fluidas e moedas 2× opcionais após vencer.
• Mais tempo para reviver depois de uma batida.
• Abertura mais rápida, até offline.
• Tablets: jogue na horizontal.
• Correções: deslizar no Início não começa mais uma partida, e a tela não pula mais quando um banner carrega.
</pt-BR>
<ru-RU>
Snake Classic 9.0: новый облик.

• Новый вид: спокойные иконки, чёткий текст и больше простора.
• Полностью новая музыка и звуки.
• Versus: более плавные матчи и монеты ×2 по желанию после победы.
• Больше времени на возрождение после столкновения.
• Быстрый запуск, даже без сети.
• Планшеты: играйте в альбомной ориентации.
• Исправления: свайп на главном экране больше не запускает игру, а экран не прыгает при загрузке баннера.
</ru-RU>
<tr-TR>
Snake Classic 9.0: yepyeni bir görünüm.

• Yeni tasarım: daha sade simgeler, daha net yazılar ve daha ferah ekranlar.
• Tamamen yeni müzik ve ses efektleri.
• Versus: daha akıcı maçlar ve kazandıktan sonra isteğe bağlı 2× jeton.
• Çarpışmadan sonra canlanmak için daha fazla süre.
• Daha hızlı açılış, çevrimdışı bile.
• Tabletler: yatay modda oyna.
• Düzeltmeler: Ana ekranda kaydırmak artık oyunu başlatmıyor ve banner yüklenirken ekran kaymıyor.
</tr-TR>
```

## App Store Connect — What's New (iOS)

iOS is on **8.4.1 (95)**; 8.5.0 (96) was never built for iOS. The Mac session
ships **9.0.0 (97)** (or the next build number the owner gives) from master with
the Play blocks above, verbatim, in all 10 App Store locales, and adds Remove
Ads as the first bullet in every locale ONLY if the Remove Ads IAP exists in App
Store Connect and is attached to the version (CLAUDE.md, "macOS session: Remove
Ads IAP for the App Store"). Drop the tablet bullet's "landscape" claim on iOS
only if iPad landscape was not checked on the simulator.

- **Remove Ads bullet text:** the Play 9.0.0 notes above don't mention Remove
  Ads, because Android already shipped it in 8.5.0. Take the per-locale
  wording from the Remove Ads line in `release_notes_8.5.0.md`.
- **Fitting under Apple's limit:** What's New allows 4,000 characters, so
  there's room to put that bullet first.
- **Locale mapping:** App Store es-MX uses the `es-419` block and pt-BR uses
  the `pt-BR` block. en-GB uses the `en-US` text.
- **8.5.0 features:** iOS users never got 8.5.0, so What's New may also
  mention its other features: My Stats, the Home gear opening Settings, and
  the offline "Couldn't load" screens.
