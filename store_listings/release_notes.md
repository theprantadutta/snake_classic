# Release notes — pending submission

<!-- Not named for a version on purpose. This file is the "What's new" text
     for whatever ships next, rewritten in place each release; pinning a
     number to it only guarantees the name goes stale at the next bump.
     A release that actually shipped is archived as release_notes_<v>.md. -->

Paste-ready "What's new" for Play Console / App Store Connect. Written for
**8.4.0+94** (2026-12-06). 8.3.3+93 is the previous Play release (archived in
release_notes_8.3.3.md).

What 8.4.0 changes over 8.3.3 (all device-tested on the A24 + Tab A9+):

- **Faster start + native animated splash** (Kotlin / Swift; flutter_native_splash
  removed). Firebase init overlaps Sentry, audio off the critical path, AdMob
  init after the splash. BACK on Home moves the app to the background (no
  HCPP teardown crash; relaunch is a hot start).
- **Coin shop** (needs the backend deployed 2026-12-05, done): 15-item coin
  ladder, weekly picks at 20% off, "affordable now" goals, 25-coin floor on 2×
  coin ads.
- **Offline:** cached coin prices, weekly quests cached + difficulty/mode stored
  (Drift v26), store offline notice + "≈ $" fallback prices + clear offline buy
  message.
- **Notifications:** no reminders over the game; the day-1 reminder never fires
  while the app is open.
- Tablet landscape store layout; weekly/daily reset countdowns use UTC; swipe
  crash after game over fixed.

Every Play block fits the 500-character limit.

---

## Play Console — Release notes (paste as-is)

```
<en-US>
Faster and smoother.

• New animated launch screen, and the game opens faster.
• Coin shop: more skins and trails to buy with coins, plus weekly picks on sale.
• Works better offline: weekly quests, coin prices and clearer store messages.
• Fewer, better-timed notifications.
• Bigger store layout on tablets.
• Bug fixes, including a crash when leaving the app.
</en-US>
<ar>
أسرع وأكثر سلاسة.

• شاشة بدء متحركة جديدة، واللعبة تفتح أسرع.
• متجر العملات: أشكال ومسارات أكثر للشراء بالعملات، مع عروض أسبوعية مخفّضة.
• يعمل أفضل دون اتصال: المهام الأسبوعية وأسعار العملات ورسائل أوضح في المتجر.
• إشعارات أقل وفي توقيت أفضل.
• تصميم أوسع للمتجر على الأجهزة اللوحية.
• إصلاح الأخطاء، ومنها تعطّل عند الخروج من التطبيق.
</ar>
<es-419>
Más rápido y fluido.

• Nueva pantalla de inicio animada y el juego abre más rápido.
• Tienda de monedas: más skins y estelas para comprar con monedas, y ofertas semanales.
• Funciona mejor sin conexión: misiones semanales, precios en monedas y mensajes más claros en la tienda.
• Menos notificaciones y mejor programadas.
• Tienda más amplia en tabletas.
• Corrección de errores, incluido un cierre al salir de la app.
</es-419>
<es-ES>
Más rápido y fluido.

• Nueva pantalla de inicio animada y el juego se abre más rápido.
• Tienda de monedas: más aspectos y estelas para comprar con monedas, y ofertas semanales.
• Funciona mejor sin conexión: misiones semanales, precios en monedas y mensajes más claros en la tienda.
• Menos notificaciones y mejor programadas.
• Tienda más amplia en tabletas.
• Corrección de errores, incluido un cierre al salir de la app.
</es-ES>
<fr-FR>
Plus rapide et plus fluide.

• Nouvel écran de lancement animé, et le jeu s'ouvre plus vite.
• Boutique de pièces : plus de skins et de traînées à acheter avec des pièces, et des promos chaque semaine.
• Fonctionne mieux hors ligne : quêtes hebdo, prix en pièces et messages plus clairs dans la boutique.
• Moins de notifications, mieux programmées.
• Boutique plus spacieuse sur tablette.
• Corrections de bugs, dont un plantage en quittant l'appli.
</fr-FR>
<hi-IN>
तेज़ और ज़्यादा स्मूद।

• नई एनिमेटेड लॉन्च स्क्रीन, और गेम अब तेज़ी से खुलता है।
• कॉइन शॉप: कॉइन से खरीदने के लिए ज़्यादा स्किन और ट्रेल, साथ में हर हफ़्ते सेल।
• ऑफ़लाइन बेहतर: साप्ताहिक क्वेस्ट, कॉइन कीमतें और स्टोर में साफ़ संदेश।
• कम और सही समय पर सूचनाएँ।
• टैबलेट पर बड़ा स्टोर लेआउट।
• बग सुधार, जिसमें ऐप बंद करते समय का क्रैश भी शामिल है।
</hi-IN>
<it-IT>
Più veloce e fluido.

• Nuova schermata di avvio animata e il gioco si apre più in fretta.
• Negozio monete: più skin e scie da comprare con le monete, più offerte settimanali.
• Funziona meglio offline: missioni settimanali, prezzi in monete e messaggi più chiari nel negozio.
• Meno notifiche, inviate al momento giusto.
• Negozio più ampio sui tablet.
• Correzioni di bug, tra cui un arresto all'uscita dall'app.
</it-IT>
<pl-PL>
Szybciej i płynniej.

• Nowy animowany ekran startowy, a gra uruchamia się szybciej.
• Sklep za monety: więcej skórek i śladów do kupienia za monety oraz cotygodniowe promocje.
• Lepsze działanie offline: zadania tygodniowe, ceny w monetach i jaśniejsze komunikaty w sklepie.
• Mniej powiadomień, wysyłanych w lepszym czasie.
• Większy układ sklepu na tabletach.
• Poprawki błędów, w tym awarii przy wychodzeniu z aplikacji.
</pl-PL>
<pt-BR>
Mais rápido e suave.

• Nova tela de abertura animada, e o jogo abre mais rápido.
• Loja de moedas: mais skins e rastros para comprar com moedas, e ofertas toda semana.
• Funciona melhor offline: missões semanais, preços em moedas e mensagens mais claras na loja.
• Menos notificações, no momento certo.
• Loja maior em tablets.
• Correções de bugs, incluindo um travamento ao sair do app.
</pt-BR>
<ru-RU>
Быстрее и плавнее.

• Новая анимированная заставка, и игра запускается быстрее.
• Магазин за монеты: больше скинов и следов за монеты, плюс скидки недели.
• Лучше работает без сети: недельные задания, цены в монетах и понятные сообщения в магазине.
• Меньше уведомлений, и приходят они вовремя.
• Просторный магазин на планшетах.
• Исправления ошибок, включая сбой при выходе из приложения.
</ru-RU>
<tr-TR>
Daha hızlı ve akıcı.

• Yeni animasyonlu açılış ekranı; oyun daha hızlı açılıyor.
• Jeton mağazası: jetonla alınacak daha fazla görünüm ve iz, her hafta indirimler.
• Çevrimdışı daha iyi: haftalık görevler, jeton fiyatları ve mağazada daha net mesajlar.
• Daha az ve doğru zamanda bildirim.
• Tabletlerde daha geniş mağaza düzeni.
• Hata düzeltmeleri, uygulamadan çıkarken yaşanan çökme dahil.
</tr-TR>
```

## App Store Connect — What's New (iOS)

iOS is still on 8.3.1 (91) live / 8.3.3 (93) entered in ASC. If 8.3.3 hasn't
been submitted yet, the Mac session can skip it and ship **8.4.0 (94)** with the
notes above (same text per locale). The iOS build must first compile the new
Swift splash (`NativeSplashOverlay` in AppDelegate.swift) and pass a simulator
check: see the splash section of CLAUDE.md.
