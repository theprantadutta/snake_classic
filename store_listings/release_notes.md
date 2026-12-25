# Release notes — pending submission

<!-- Not named for a version on purpose. This file is the "What's new" text
     for whatever ships next, rewritten in place each release; pinning a
     number to it only guarantees the name goes stale at the next bump.
     A release that actually shipped is archived as release_notes_<v>.md. -->

Paste-ready "What's new" for Play Console. Written for **Android 9.5.1+105**
(2026-12-25). 9.5.0+103 was sent for Play review earlier the same day; 9.5.1 is
the same release plus one fix, so the 9.5 text below is reused. 9.4.0+102 was live before it; its notes are in
`release_notes_9.4.0.md`. iOS is on 9.3.0 (101).

What 9.5.0 changes over 9.4.0 for **Android players** (details in
`docs/FEATURES_PLAN_2026-12.md`, "Gameplay round"):

- Every pickup shows what it did (diet berry shrinks the snake segment by
  segment, and so on), with a one-line hint the first 3 times.
- First power-up after about 12 seconds; every level-up drops one.
- Speed Boost pays double points.
- Softer walls in a new player's first 5 games.
- Not advertised: mode suggestion on game over after some Classic runs.
- 9.5.1: power-up labels in the game strip shrink to fit in long languages with
  large text (made on macOS).

Never mention ads, prices, any other game, or anything iOS-only here. Every
Play block fits the 500-character limit.

**Status:** pubspec `9.5.1+105` (104 is the iOS build). Gameplay round checked by hand on the A24 +
Tab A9+ on 2026-12-25.

---

## Play Console — Release notes (paste as-is)

```
<en-US>
Snake Classic 9.5: power-ups you can understand.

• Every pickup now shows what it did. Eat a blue berry and watch your snake shrink.
• Your first power-up comes sooner, and each new level brings another.
• Speed Boost now pays double points.
• Walls are more forgiving in your first games.
</en-US>
<ar>
Snake Classic 9.5: قوى خاصة سهلة الفهم.

• كل عنصر تلتقطه يوضح الآن ما فعله. كُل التوتة الزرقاء وشاهد ثعبانك يقصر.
• أول قوة خاصة تظهر أسرع، وكل مستوى جديد يجلب واحدة أخرى.
• تعزيز السرعة يمنحك الآن نقاطًا مضاعفة.
• الجدران أكثر تسامحًا في ألعابك الأولى.
</ar>
<es-419>
Snake Classic 9.5: potenciadores fáciles de entender.

• Cada objeto ahora muestra lo que hizo. Come una baya azul y mira cómo se acorta tu serpiente.
• El primer potenciador llega antes, y cada nivel nuevo trae otro.
• El impulso de velocidad ahora da el doble de puntos.
• Las paredes perdonan más en tus primeras partidas.
</es-419>
<es-ES>
Snake Classic 9.5: potenciadores fáciles de entender.

• Cada objeto ahora muestra lo que ha hecho. Come una baya azul y mira cómo se acorta tu serpiente.
• El primer potenciador llega antes, y cada nivel nuevo trae otro.
• El impulso de velocidad ahora da el doble de puntos.
• Las paredes perdonan más en tus primeras partidas.
</es-ES>
<fr-FR>
Snake Classic 9.5 : des bonus faciles à comprendre.

• Chaque objet montre maintenant son effet. Mangez une baie bleue et regardez votre serpent raccourcir.
• Le premier bonus arrive plus tôt, et chaque nouveau niveau en apporte un autre.
• Le boost de vitesse rapporte maintenant le double de points.
• Les murs pardonnent plus lors de vos premières parties.
</fr-FR>
<hi-IN>
Snake Classic 9.5: पावर-अप अब समझना आसान।

• हर चीज़ अब दिखाती है कि उसने क्या किया। नीली बेरी खाएँ और अपने साँप को छोटा होते देखें।
• पहला पावर-अप जल्दी मिलता है, और हर नए लेवल पर एक और।
• स्पीड बूस्ट अब दोगुने पॉइंट देता है।
• शुरुआती गेम में दीवारें अब थोड़ी आसान हैं।
</hi-IN>
<it-IT>
Snake Classic 9.5: potenziamenti facili da capire.

• Ogni oggetto ora mostra cosa ha fatto. Mangia una bacca blu e guarda il serpente accorciarsi.
• Il primo potenziamento arriva prima, e ogni nuovo livello ne porta un altro.
• Lo scatto di velocità ora vale il doppio dei punti.
• I muri perdonano di più nelle prime partite.
</it-IT>
<pl-PL>
Snake Classic 9.5: ulepszenia, które łatwo zrozumieć.

• Każda zdobycz pokazuje teraz, co zrobiła. Zjedz niebieską jagodę i patrz, jak wąż się skraca.
• Pierwsze ulepszenie pojawia się szybciej, a każdy nowy poziom daje kolejne.
• Przyspieszenie daje teraz podwójne punkty.
• Ściany wybaczają więcej w pierwszych grach.
</pl-PL>
<pt-BR>
Snake Classic 9.5: poderes fáceis de entender.

• Cada item agora mostra o que fez. Coma uma frutinha azul e veja sua cobra encolher.
• O primeiro poder chega mais cedo, e cada novo nível traz outro.
• O impulso de velocidade agora vale o dobro de pontos.
• As paredes perdoam mais nas suas primeiras partidas.
</pt-BR>
<ru-RU>
Snake Classic 9.5: понятные бонусы.

• Каждый предмет теперь показывает, что он сделал. Съешьте синюю ягоду и смотрите, как змейка укорачивается.
• Первый бонус появляется раньше, а каждый новый уровень приносит ещё один.
• Ускорение теперь даёт двойные очки.
• Стены прощают больше в первых играх.
</ru-RU>
<tr-TR>
Snake Classic 9.5: anlaşılması kolay güçler.

• Aldığın her şey artık ne yaptığını gösteriyor. Mavi meyveyi ye ve yılanının kısalmasını izle.
• İlk güç daha erken geliyor ve her yeni seviye bir tane daha getiriyor.
• Hız takviyesi artık iki kat puan veriyor.
• İlk oyunlarında duvarlar daha bağışlayıcı.
</tr-TR>
```

## App Store Connect (iOS)

**iOS 9.5.1 (104)**, submitted to App Review 2026-12-25 (Waiting for Review). What's New = the 9.5.0 blocks above
plus the "coins always show in full" bullet from `release_notes_9.4.0.md`, per
locale (es-MX uses es-419). iOS 9.5.0 was never built. Android's 9.5.1 needs
build 105 or higher (CLAUDE.md, "Windows session: READ FIRST"). The sale label
never shows on iOS.
