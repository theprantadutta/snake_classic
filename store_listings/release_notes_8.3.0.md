# Release notes — pending submission

<!-- Not named for a version on purpose. This file is the "What's new" text
     for whatever ships next, rewritten in place each release; pinning a
     number to it only guarantees the name goes stale at the next bump.
     A release that actually shipped is archived as release_notes_<v>.md. -->

Paste-ready "What's new" for Play Console / App Store Connect. Written for
**8.3.0+90** (2026-11-28), the controls release. 8.2.1+89 is the previous
release (same notes as 8.2.0, archived in release_notes_8.2.0.md).

**8.3.1+91** (2026-11-28, Android) ships with these same notes. It adds
server game tuning and the adaptive assist A/B (docs/GAME_TUNING.md), all
off until the experiment is started on the dashboard, so there is nothing
new for players to read about. Users updating from 8.2.x still see the
controls notes. iOS can go straight to 8.3.1 with the same text.

What 8.3.0 adds over 8.2.1 (controls were the top complaint in Play reviews):

- **Faster swipes:** raw pointer input; a turn fires mid-swipe after ~14 px
  instead of ~50 px.
- **Button size** (Small / Normal / Large / Huge) for the d-pad and turn
  buttons, and **swipe sensitivity** (Low / Normal / High), in Settings and
  the pause menu.
- **"Pick your controls"** intro, once, before the second game.
- **About** is a full screen.
- Original launch splash back; the Miami Nights pop-up on Home removed.
- Rating prompt after 5 games / 1 day on Android too.
- No backend change required.

Every Play block fits the 500-character limit.

---

## Play Console — Release notes (paste as-is)

```
<en-US>
Better controls, your way.

• Swipes respond faster: the snake turns the moment you swipe.
• Make the d-pad and turn buttons bigger (up to Huge) in Settings or the pause menu.
• Choose how sensitive swipes are: Low, Normal or High.
• Pick swipe, d-pad, turn buttons or a stick, with a quick guide to help you choose.
• A new About page.
</en-US>
<ar>
تحكم أفضل، على طريقتك.

• السحب أسرع استجابة: يلتف الثعبان لحظة السحب.
• كبّر أزرار الاتجاهات وأزرار الانعطاف (حتى "ضخم") من الإعدادات أو قائمة الإيقاف المؤقت.
• اختر حساسية السحب: منخفضة أو عادية أو عالية.
• اختر السحب أو أزرار الاتجاهات أو أزرار الانعطاف أو العصا، مع دليل سريع يساعدك.
• صفحة "حول" جديدة.
</ar>
<es-419>
Mejores controles, a tu manera.

• Deslizar responde más rápido: la serpiente gira en cuanto deslizas.
• Agranda la cruceta y los botones de giro (hasta Enorme) en Ajustes o en el menú de pausa.
• Elige la sensibilidad del deslizamiento: Baja, Normal o Alta.
• Elige deslizar, cruceta, botones de giro o palanca, con una guía rápida.
• Nueva página Acerca de.
</es-419>
<es-ES>
Mejores controles, a tu manera.

• Deslizar responde más rápido: la serpiente gira en cuanto deslizas.
• Agranda la cruceta y los botones de giro (hasta Enorme) en Ajustes o en el menú de pausa.
• Elige la sensibilidad del deslizamiento: Baja, Normal o Alta.
• Elige deslizar, cruceta, botones de giro o palanca, con una guía rápida.
• Nueva página Acerca de.
</es-ES>
<fr-FR>
De meilleures commandes, à ta façon.

• Le glissement répond plus vite : le serpent tourne dès que tu glisses.
• Agrandis la croix et les boutons de virage (jusqu'à Énorme) dans les Réglages ou le menu pause.
• Choisis la sensibilité du glissement : Faible, Normale ou Élevée.
• Choisis glisser, croix, boutons de virage ou joystick, avec un guide rapide.
• Une nouvelle page À propos.
</fr-FR>
<hi-IN>
बेहतर कंट्रोल, आपके अंदाज़ में।

• स्वाइप अब तेज़ी से काम करता है: स्वाइप करते ही सांप मुड़ जाता है।
• सेटिंग्स या पॉज़ मेन्यू से डी-पैड और मोड़ बटन बड़े करें (बहुत बड़ा तक)।
• स्वाइप संवेदनशीलता चुनें: कम, सामान्य या ज़्यादा।
• स्वाइप, डी-पैड, मोड़ बटन या स्टिक चुनें, एक छोटी गाइड के साथ।
• नया परिचय पेज।
</hi-IN>
<it-IT>
Comandi migliori, a modo tuo.

• Lo swipe risponde più in fretta: il serpente gira appena scorri.
• Ingrandisci la croce e i pulsanti di svolta (fino a Enorme) nelle Impostazioni o nel menu di pausa.
• Scegli la sensibilità dello swipe: Bassa, Normale o Alta.
• Scegli swipe, croce, pulsanti di svolta o levetta, con una guida rapida.
• Una nuova pagina Informazioni.
</it-IT>
<pl-PL>
Lepsze sterowanie, po twojemu.

• Przesuwanie reaguje szybciej: wąż skręca, gdy tylko przesuniesz palec.
• Powiększ krzyżak i przyciski skrętu (aż do Ogromny) w Ustawieniach lub menu pauzy.
• Wybierz czułość przesunięcia: Niska, Normalna lub Wysoka.
• Wybierz przesuwanie, krzyżak, przyciski skrętu lub gałkę, z krótkim przewodnikiem.
• Nowa strona O grze.
</pl-PL>
<pt-BR>
Controles melhores, do seu jeito.

• O deslize responde mais rápido: a cobrinha vira assim que você desliza.
• Aumente o direcional e os botões de virar (até Enorme) nas Configurações ou no menu de pausa.
• Escolha a sensibilidade do deslize: Baixa, Normal ou Alta.
• Escolha deslizar, direcional, botões de virar ou alavanca, com um guia rápido.
• Nova página Sobre.
</pt-BR>
<ru-RU>
Удобное управление, как вам нравится.

• Свайпы срабатывают быстрее: змейка поворачивает сразу.
• Увеличьте крестовину и кнопки поворота (до «Огромный») в Настройках или меню паузы.
• Выберите чувствительность свайпа: низкую, обычную или высокую.
• Выберите свайпы, крестовину, кнопки поворота или стик, с короткой подсказкой.
• Новая страница «Об игре».
</ru-RU>
<tr-TR>
Daha iyi kontroller, senin tarzında.

• Kaydırma daha hızlı tepki veriyor: yılan kaydırdığın anda dönüyor.
• Ayarlar'dan veya duraklatma menüsünden yön tuşlarını ve dönüş düğmelerini büyüt (Dev boyuta kadar).
• Kaydırma hassasiyetini seç: Düşük, Normal veya Yüksek.
• Kaydırma, yön tuşları, dönüş düğmeleri veya çubuk seç; kısa bir rehber yardım eder.
• Yeni bir Hakkında sayfası.
</tr-TR>
```

## App Store Connect — What's New (iOS)

```
Better controls, your way.

• Swipes respond faster: the snake turns the moment you swipe.
• Make the d-pad and turn buttons bigger (up to Huge) in Settings or the pause menu.
• Choose how sensitive swipes are: Low, Normal or High.
• Pick swipe, d-pad, turn buttons or a stick, with a quick guide to help you choose.
• A new About page.
```

Entered in App Store Connect on 2026-11-28 for **8.3.1 (91)**, over the live
8.2.1 (89): the Play blocks above, verbatim, in all 10 App Store locales
(en-US/en-GB, ar, es-MX = es-419, fr-FR, hi, it, pl, pt-BR, tr). Promotional
Text unchanged. Same day: App Compliance → China mainland Security Assessment
and AIGC declaration both answered "No" (no chat/messaging, no AI features),
both Active.
