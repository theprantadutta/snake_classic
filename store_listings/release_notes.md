# Release notes — pending submission

<!-- Not named for a version on purpose. This file is the "What's new" text
     for whatever ships next, rewritten in place each release; pinning a
     number to it only guarantees the name goes stale at the next bump.
     A release that actually shipped is archived as release_notes_<v>.md. -->

Paste-ready "What's new" for Play Console. Written for **Android 9.3.0+100**
(2026-12-17; owner: 9.2.1 first, then 9.3.0 with a UX round). 9.1.0+98 is the
previous Android release (live on Play since 2026-12-16). The 9.0.0 notes are
archived in `release_notes_9.0.0.md`.

What 9.3.0 changes over 9.1.0 for **Android players**:

- 48 dp tap targets (header back, Home gear/avatar/coins/gift pill/mode row,
  pause links, game-over reminder X, theme preview), guarded power-up bundle buy.
- Game over: the full reveal only in the first three games ever, a ~1.2 s one
  after; reminder ask OR NEXT UP, never both. Home tiles animate once a session;
  resume countdown 3x450 ms; a bought Store card pulses once.
- Skeleton rows on Ranks / Tournaments; pause sheet and Settings grow from the
  control that opened them.
- Pro tab: outcome wording, a "Rather pay once?" line, and the Play rating from
  game tuning (`pro_rating_android`, shown only at 4.3+).
- Sleighther board: no light strands over the playfield; no outline ring on
  snake segments on any theme.
- Day-7 bonus theme asks before it goes on (TRY IT / LATER).
- Not advertised: forced-ads switch (`forced_ads_android`, default ON), platform-
  scoped experiments, telemetry on swipe-away, GA4 string dimensions, Flutter 3.50.3.

Never mention ads, any other game, or anything iOS-only here. Every Play block
fits the 500-character limit.

**Status:** pubspec `9.3.0+100`. Device-checked on the A24 + Tab A9+ on
2026-12-17. AAB built 2026-12-17 (`release_android.sh --force`, symbols uploaded) and SENT to Play production review 2026-12-17, full rollout, these notes in all 11 languages.

---

## Play Console — Release notes (paste as-is)

```
<en-US>
Snake Classic 9.3: smoother and easier to tap.

• Buttons and links are easier to hit.
• After your first games, the game-over screen gets out of the way faster.
• Christmas board: presents now stand out from the lights.
• A cleaner snake on every theme.
• A theme won from the daily bonus asks before it goes on.
</en-US>
<ar>
Snake Classic 9.3: أسلس وأسهل في اللمس.

• الأزرار والروابط أسهل في الضغط.
• بعد أولى ألعابك، تختفي شاشة نهاية اللعبة أسرع.
• لوحة الكريسماس: الهدايا تظهر بوضوح بين الأضواء.
• ثعبان أنظف في كل السمات.
• السمة التي تربحها من المكافأة اليومية تسألك قبل تفعيلها.
</ar>
<es-419>
Snake Classic 9.3: más fluido y fácil de tocar.

• Botones y enlaces más fáciles de pulsar.
• Tras tus primeras partidas, la pantalla de fin de partida se aparta más rápido.
• Tablero navideño: los regalos ya resaltan entre las luces.
• Una serpiente más limpia en todos los temas.
• Un tema ganado en el bono diario pregunta antes de ponerse.
</es-419>
<es-ES>
Snake Classic 9.3: más fluido y fácil de tocar.

• Botones y enlaces más fáciles de pulsar.
• Tras tus primeras partidas, la pantalla de fin de partida se aparta más rápido.
• Tablero navideño: los regalos ya resaltan entre las luces.
• Una serpiente más limpia en todos los temas.
• Un tema ganado en el bono diario pregunta antes de ponerse.
</es-ES>
<fr-FR>
Snake Classic 9.3 : plus fluide, plus facile à toucher.

• Boutons et liens plus faciles à toucher.
• Après vos premières parties, l’écran de fin s’efface plus vite.
• Plateau de Noël : les cadeaux ressortent enfin parmi les lumières.
• Un serpent plus net sur tous les thèmes.
• Un thème gagné avec le bonus quotidien demande avant de s’appliquer.
</fr-FR>
<hi-IN>
Snake Classic 9.3: ज़्यादा स्मूद, छूने में आसान।

• बटन और लिंक दबाना आसान।
• पहले कुछ गेम के बाद, गेम-ओवर स्क्रीन जल्दी हटती है।
• क्रिसमस बोर्ड: अब तोहफ़े लाइटों के बीच साफ़ दिखते हैं।
• हर थीम पर ज़्यादा साफ़ साँप।
• डेली बोनस से मिली थीम लगाने से पहले पूछती है।
</hi-IN>
<it-IT>
Snake Classic 9.3: più fluido e più facile da toccare.

• Pulsanti e link più facili da toccare.
• Dopo le prime partite, la schermata di fine partita si toglie di mezzo prima.
• Tabellone natalizio: i regali ora spiccano tra le luci.
• Un serpente più pulito con ogni tema.
• Un tema vinto col bonus giornaliero chiede prima di attivarsi.
</it-IT>
<pl-PL>
Snake Classic 9.3: płynniej i łatwiej trafić.

• Przyciski i linki łatwiej trafić.
• Po pierwszych grach ekran końca gry znika szybciej.
• Świąteczna plansza: prezenty wyróżniają się teraz wśród lampek.
• Czystszy wąż w każdym motywie.
• Motyw wygrany w dziennym bonusie pyta przed założeniem.
</pl-PL>
<pt-BR>
Snake Classic 9.3: mais fluido e fácil de tocar.

• Botões e links mais fáceis de acertar.
• Depois das primeiras partidas, a tela de fim de jogo sai do caminho mais rápido.
• Tabuleiro de Natal: os presentes agora se destacam das luzes.
• Uma cobra mais limpa em todos os temas.
• Um tema ganho no bônus diário pergunta antes de ser aplicado.
</pt-BR>
<ru-RU>
Snake Classic 9.3: плавнее и проще нажимать.

• Кнопки и ссылки проще нажать.
• После первых игр экран окончания игры исчезает быстрее.
• Новогоднее поле: подарки теперь заметны среди огоньков.
• Змейка аккуратнее во всех темах.
• Тема из ежедневного бонуса спрашивает, прежде чем включиться.
</ru-RU>
<tr-TR>
Snake Classic 9.3: daha akıcı, dokunması daha kolay.

• Düğmelere ve bağlantılara dokunmak daha kolay.
• İlk oyunlarından sonra oyun sonu ekranı daha hızlı çekiliyor.
• Noel tahtası: hediyeler artık ışıklar arasında belli oluyor.
• Her temada daha temiz bir yılan.
• Günlük bonustan kazanılan tema takılmadan önce soruyor.
</tr-TR>
```

## App Store Connect (iOS)

**DONE 2026-12-17 (macOS):** 9.2.0 (99) was pulled from review and replaced by
**9.3.0 (101)**, submitted 2026-12-17 (Waiting for Review). What's New = the 9.3
block + the 9.1 bullets per locale. Previously: iOS 9.2.0 (99) was submitted to
App Review on 2026-12-15 by the macOS session with its own What's New. **Next iOS version: 9.3.0 (101)**, built from master
after 9.2.0 is live. Its What's New = the Play blocks above, per locale
(es-MX uses es-419). Full checklist: CLAUDE.md, "macOS session: READ FIRST —
ship iOS 9.3.0". Drop the "Christmas board" bullet if it ships after Jan 1 2027.
