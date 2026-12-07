# Release notes — pending submission

<!-- Not named for a version on purpose. This file is the "What's new" text
     for whatever ships next, rewritten in place each release; pinning a
     number to it only guarantees the name goes stale at the next bump.
     A release that actually shipped is archived as release_notes_<v>.md. -->

Paste-ready "What's new" for Play Console / App Store Connect. Written for
**8.4.1+95** (2026-12-06; 8.4.0+94 was built but never uploaded). 8.3.3+93 is the previous Play release (archived in
release_notes_8.3.3.md).

What 8.4.1 changes over 8.3.3 (all device-tested on the A24 + Tab A9+):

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
- **Controls:** the swipe-layout compass (the default for new players) looked like
  a d-pad but ignored taps; presses now steer on touch-down and light while held
  (solo + Versus). Joystick hint, turn-button tutorial, dismissible controls intro.
- **Sleighther** limited free winter theme, Dec 15 to Jan 1 (hidden before), with a
  launch-day local notification and a one-time invitation from Dec 16.
- Tablet landscape store layout; weekly/daily reset countdowns use UTC; swipe
  crash after game over fixed.

Every Play block fits the 500-character limit.

---

## Play Console — Release notes (paste as-is)

```
<en-US>
Faster and smoother.

• The arrows under the board now respond to taps and light up when pressed.
• Coming Dec 15: Sleighther, a free winter theme with snow, lights and a snowman.
• New animated launch screen, and the game opens faster.
• Coin shop: more skins and trails to buy with coins, plus weekly picks on sale.
• Works better offline: weekly quests, coin prices and clearer store messages.
• Bug fixes, including a crash when leaving the app.
</en-US>
<ar>
أسرع وأكثر سلاسة.

• الأسهم أسفل اللوحة تستجيب الآن للنقر وتضيء عند الضغط.
• قريبًا في 15 ديسمبر: Sleighther، ثيم شتوي مجاني بالثلج والأضواء ورجل الثلج.
• شاشة بدء متحركة جديدة، واللعبة تفتح أسرع.
• متجر العملات: أشكال ومسارات أكثر للشراء بالعملات، مع عروض أسبوعية مخفّضة.
• يعمل أفضل دون اتصال: المهام الأسبوعية وأسعار العملات ورسائل أوضح في المتجر.
• إصلاح الأخطاء، ومنها تعطّل عند الخروج من التطبيق.
</ar>
<es-419>
Más rápido y fluido.

• Las flechas bajo el tablero ahora responden al toque y se iluminan al presionarlas.
• Desde el 15 de dic.: Sleighther, un tema de invierno gratis con nieve, luces y un muñeco de nieve.
• Nueva pantalla de inicio animada y el juego abre más rápido.
• Tienda de monedas: más skins y estelas para comprar con monedas, y ofertas semanales.
• Funciona mejor sin conexión.
• Corrección de errores, incluido un cierre al salir de la app.
</es-419>
<es-ES>
Más rápido y fluido.

• Las flechas bajo el tablero ahora responden al toque y se iluminan al pulsarlas.
• Desde el 15 de dic.: Sleighther, un tema de invierno gratis con nieve, luces y un muñeco de nieve.
• Nueva pantalla de inicio animada y el juego se abre más rápido.
• Tienda de monedas: más aspectos y estelas para comprar con monedas, y ofertas semanales.
• Funciona mejor sin conexión.
• Corrección de errores, incluido un cierre al salir de la app.
</es-ES>
<fr-FR>
Plus rapide et plus fluide.

• Les flèches sous le plateau réagissent au toucher et s'allument.
• Dès le 15 déc. : Sleighther, un thème d'hiver gratuit avec neige, guirlandes et bonhomme de neige.
• Nouvel écran de lancement animé, et le jeu s'ouvre plus vite.
• Boutique de pièces : plus de skins et de traînées à acheter avec des pièces, et des promos chaque semaine.
• Fonctionne mieux hors ligne.
• Corrections de bugs, dont un plantage en quittant l'appli.
</fr-FR>
<hi-IN>
तेज़ और ज़्यादा स्मूद।

• बोर्ड के नीचे के तीर अब टैप पर काम करते हैं और दबाने पर चमकते हैं।
• 15 दिसंबर से: Sleighther, बर्फ़, रोशनी और स्नोमैन वाली मुफ़्त सर्दियों की थीम।
• नई एनिमेटेड लॉन्च स्क्रीन, और गेम अब तेज़ी से खुलता है।
• कॉइन शॉप: कॉइन से खरीदने के लिए ज़्यादा स्किन और ट्रेल, साथ में हर हफ़्ते सेल।
• ऑफ़लाइन बेहतर: साप्ताहिक क्वेस्ट, कॉइन कीमतें और स्टोर में साफ़ संदेश।
• बग सुधार, जिसमें ऐप बंद करते समय का क्रैश भी शामिल है।
</hi-IN>
<it-IT>
Più veloce e fluido.

• Le frecce sotto il tabellone ora rispondono al tocco e si illuminano.
• Dal 15 dic.: Sleighther, un tema invernale gratis con neve, luci e pupazzo di neve.
• Nuova schermata di avvio animata e il gioco si apre più in fretta.
• Negozio monete: più skin e scie da comprare con le monete, più offerte settimanali.
• Funziona meglio offline.
• Correzioni di bug, tra cui un arresto all'uscita dall'app.
</it-IT>
<pl-PL>
Szybciej i płynniej.

• Strzałki pod planszą reagują teraz na dotyk i podświetlają się.
• Od 15 grudnia: Sleighther, darmowy zimowy motyw ze śniegiem, lampkami i bałwanem.
• Nowy animowany ekran startowy, a gra uruchamia się szybciej.
• Sklep za monety: więcej skórek i śladów do kupienia za monety oraz cotygodniowe promocje.
• Lepsze działanie offline.
• Poprawki błędów, w tym awarii przy wychodzeniu z aplikacji.
</pl-PL>
<pt-BR>
Mais rápido e suave.

• As setas abaixo do tabuleiro agora respondem ao toque e acendem ao pressionar.
• A partir de 15/12: Sleighther, um tema de inverno grátis com neve, luzes e boneco de neve.
• Nova tela de abertura animada, e o jogo abre mais rápido.
• Loja de moedas: mais skins e rastros para comprar com moedas, e ofertas toda semana.
• Funciona melhor offline.
• Correções de bugs, incluindo um travamento ao sair do app.
</pt-BR>
<ru-RU>
Быстрее и плавнее.

• Стрелки под полем теперь реагируют на нажатия и подсвечиваются.
• С 15 декабря: Sleighther — бесплатная зимняя тема со снегом, гирляндами и снеговиком.
• Новая анимированная заставка, и игра запускается быстрее.
• Магазин за монеты: больше скинов и следов за монеты, плюс скидки недели.
• Лучше работает без сети.
• Исправления ошибок, включая сбой при выходе из приложения.
</ru-RU>
<tr-TR>
Daha hızlı ve akıcı.

• Tahtanın altındaki oklar artık dokunmaya yanıt veriyor ve basınca yanıyor.
• 15 Aralık'tan itibaren: Sleighther, kar, ışıklar ve kardan adamlı ücretsiz kış teması.
• Yeni animasyonlu açılış ekranı; oyun daha hızlı açılıyor.
• Jeton mağazası: jetonla alınacak daha fazla görünüm ve iz, her hafta indirimler.
• Çevrimdışı daha iyi çalışıyor.
• Hata düzeltmeleri, uygulamadan çıkarken yaşanan çökme dahil.
</tr-TR>
```

## App Store Connect — What's New (iOS)

iOS is still on 8.3.1 (91) live / 8.3.3 (93) entered in ASC. If 8.3.3 hasn't
been submitted yet, the Mac session can skip it and ship **8.4.1 (95)** with the
notes above (same text per locale). The iOS build must first compile the new
Swift splash (`NativeSplashOverlay` in AppDelegate.swift) and pass a simulator
check: see the splash section of CLAUDE.md.

Entered in App Store Connect on 2026-12-07 for **8.4.1 (95)**, over the live
8.3.3 (93): the Play blocks above, verbatim, in all 10 App Store locales.
macOS checks: the Swift splash compiles. In the simulator (debug) the launch
storyboard shows, the snake draws into the S, and the hand-off to the loading
screen is clean. The tappable compass arrows steer. No crashes. In debug the
overlay leaves on its 5 s timeout ("[SnakeSplash] leaving: timeout") because
JIT Dart reaches `main()` about 3.8 s after the engine starts. Release (AOT)
starts Dart far earlier, so this can't be checked on the simulator (no release
builds there).
