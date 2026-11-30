# Release notes — pending submission

<!-- Not named for a version on purpose. This file is the "What's new" text
     for whatever ships next, rewritten in place each release; pinning a
     number to it only guarantees the name goes stale at the next bump.
     A release that actually shipped is archived as release_notes_<v>.md. -->

Paste-ready "What's new" for Play Console / App Store Connect. Written for
**8.3.2+92** (2026-11-30). 8.3.1+91 is the previous release (same notes as
8.3.0, archived in release_notes_8.3.0.md).

What 8.3.2 changes over 8.3.1 (all checked on the Tab A9+ and the A24):

- **Score pop-ups** ("+10", "+20 x2") are small, sit on the food and stay
  inside the board; they used to land in random places, even over the
  controls, and grew huge on combos.
- **No ad on the way Home** from game over; the ad comes before the next game
  (AGAIN) instead.
- **Versus** renews its login silently on connect and reconnect (no sign-in
  prompt, fewer "can't reach the server" failures).
- About: open-source licenses row removed. Liftoff Monetize adapter removed
  (no player-visible change).
- Backend 2121113 (deployed): a late disconnect from a replaced socket no
  longer evicts a reconnected player. Not tied to this app version.

Every Play block fits the 500-character limit.

---

## Play Console — Release notes (paste as-is)

```
<en-US>
Smoother play.

• Score pop-ups are smaller and stay on the board, right where you ate.
• No ad when you head back to the menu after a game.
• Versus reconnects more reliably.
• Small fixes.
</en-US>
<ar>
لعب أكثر سلاسة.

• نوافذ النقاط أصغر وتبقى على اللوحة، في مكان الأكل تمامًا.
• لا إعلان عند العودة إلى القائمة بعد اللعبة.
• إعادة الاتصال في وضع المواجهة أكثر ثباتًا.
• إصلاحات صغيرة.
</ar>
<es-419>
Juego más fluido.

• Los puntos que aparecen son más pequeños y se quedan en el tablero, justo donde comiste.
• Sin anuncio al volver al menú después de una partida.
• Versus se reconecta de forma más fiable.
• Pequeñas correcciones.
</es-419>
<es-ES>
Juego más fluido.

• Los puntos que aparecen son más pequeños y se quedan en el tablero, justo donde comiste.
• Sin anuncio al volver al menú después de una partida.
• Versus se reconecta de forma más fiable.
• Pequeñas correcciones.
</es-ES>
<fr-FR>
Un jeu plus fluide.

• Les points affichés sont plus petits et restent sur le plateau, là où tu as mangé.
• Plus de pub quand tu reviens au menu après une partie.
• Le mode Versus se reconnecte de façon plus fiable.
• Petites corrections.
</fr-FR>
<hi-IN>
और सहज खेल।

• स्कोर पॉप-अप अब छोटे हैं और बोर्ड पर वहीं रहते हैं जहाँ आपने खाया।
• गेम के बाद मेन्यू पर लौटते समय कोई विज्ञापन नहीं।
• वर्सस अब ज़्यादा भरोसेमंद तरीके से फिर से जुड़ता है।
• छोटे सुधार।
</hi-IN>
<it-IT>
Gioco più fluido.

• I punti che compaiono sono più piccoli e restano sul tabellone, proprio dove hai mangiato.
• Nessun annuncio quando torni al menu dopo una partita.
• Versus si riconnette in modo più affidabile.
• Piccole correzioni.
</it-IT>
<pl-PL>
Płynniejsza gra.

• Wyskakujące punkty są mniejsze i zostają na planszy, tam gdzie zjadłeś.
• Bez reklamy przy powrocie do menu po grze.
• Tryb Versus łączy się ponownie bardziej niezawodnie.
• Drobne poprawki.
</pl-PL>
<pt-BR>
Jogo mais suave.

• Os pontos que aparecem estão menores e ficam no tabuleiro, bem onde você comeu.
• Sem anúncio ao voltar para o menu depois de uma partida.
• O Versus reconecta de forma mais confiável.
• Pequenas correções.
</pt-BR>
<ru-RU>
Игра стала плавнее.

• Всплывающие очки стали меньше и остаются на поле, там, где вы съели еду.
• Без рекламы при возврате в меню после игры.
• Режим «Против» надёжнее переподключается.
• Небольшие исправления.
</ru-RU>
<tr-TR>
Daha akıcı oyun.

• Skor bildirimleri artık daha küçük ve tam yediğin yerde, tahtanın üzerinde kalıyor.
• Oyundan sonra menüye dönerken reklam yok.
• Versus daha güvenilir şekilde yeniden bağlanıyor.
• Küçük düzeltmeler.
</tr-TR>
```

## App Store Connect — What's New (iOS)

iOS has not had 8.3.x yet, so it gets the controls notes plus these fixes:

```
Better controls, your way.

• Swipes respond faster: the snake turns the moment you swipe.
• Make the d-pad and turn buttons bigger (up to Huge) in Settings or the pause menu.
• Choose how sensitive swipes are: Low, Normal or High.
• Score pop-ups are smaller and stay on the board.
• No ad when you head back to the menu after a game.
• A new About page.
```

Entered in App Store Connect on 2026-11-28 for **8.3.1 (91)**, over the live
8.2.1 (89): the Play blocks above, verbatim, in all 10 App Store locales
(en-US/en-GB, ar, es-MX = es-419, fr-FR, hi, it, pl, pt-BR, tr). Promotional
Text unchanged. Same day: App Compliance → China mainland Security Assessment
and AIGC declaration both answered "No" (no chat/messaging, no AI features),
both Active.
