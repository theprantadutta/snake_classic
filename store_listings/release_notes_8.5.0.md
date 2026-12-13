# Release notes — pending submission

<!-- Not named for a version on purpose. This file is the "What's new" text
     for whatever ships next, rewritten in place each release; pinning a
     number to it only guarantees the name goes stale at the next bump.
     A release that actually shipped is archived as release_notes_<v>.md. -->

Paste-ready "What's new" for Play Console / App Store Connect. Written for
**8.5.0+96** (2026-12-11). **Play: sent for production review 2026-12-11**
(full rollout, all countries, managed publishing off, so it goes live on
approval; notes below entered for all 11 languages). 8.4.1+95 is the previous release (archived in
release_notes_8.4.1.md).

What 8.5.0 changes over 8.4.1 (device-tested on the A24, debug build against prod):

- **Remove Ads**, a $2.99 one-time purchase (`com.pranta.snakeclassic.remove_ads`)
  on the store's Pro tab. Turns off banners, interstitials, the game-over ad and
  App Open; opt-in rewarded ads stay. Play product is live with regional prices;
  backend 624fb19 is deployed. Promised to a 3★ Play reviewer on 2026-12-11.
- **Tournaments → My Stats** is filled from the server (backend ef8e680, deployed),
  and an expired cached Firebase token no longer leaves the app without a backend
  session.
- **Daily bonus:** the "CLAIM 2× — WATCH AD" option appears once ads are ready
  (it was missing on most cold starts).
- Offline screens say "couldn't load" instead of looking empty; the Home gear
  opens Settings.

Sleighther (Dec 15 to Jan 1) already shipped in 8.4.1. Every Play block fits the
500-character limit.

---

## Play Console — Release notes (paste as-is)

```
<en-US>
Remove ads, your way.

• New: Remove Ads, a one-time purchase. No subscription. Banners and pop-up ads are gone for good, and bonus ads stay optional.
• Tournaments: the My Stats tab now shows your entries, attempts and best score.
• Daily bonus: the 2× option now shows up every time.
• Clearer messages when you're offline.
• Coming Dec 15: Sleighther, a free winter theme.
</en-US>
<ar>
أزل الإعلانات على طريقتك.

• جديد: إزالة الإعلانات بشراء لمرة واحدة، دون اشتراك. تختفي اللافتات والإعلانات المنبثقة نهائيًا، وتبقى الإعلانات الإضافية اختيارية.
• البطولات: تبويب إحصائياتي يعرض الآن مشاركاتك ومحاولاتك وأفضل نتيجة.
• المكافأة اليومية: خيار المضاعفة 2× يظهر الآن في كل مرة.
• رسائل أوضح عند عدم الاتصال.
• قريبًا في 15 ديسمبر: Sleighther، ثيم شتوي مجاني.
</ar>
<es-419>
Quita los anuncios a tu manera.

• Nuevo: Quitar anuncios, una compra única. Sin suscripción. Los banners y anuncios emergentes desaparecen para siempre; los anuncios de bonificación siguen siendo opcionales.
• Torneos: la pestaña Mis estadísticas ahora muestra tus participaciones, intentos y mejor puntuación.
• Bono diario: la opción 2× ahora aparece siempre.
• Mensajes más claros sin conexión.
• Desde el 15 de dic.: Sleighther, un tema de invierno gratis.
</es-419>
<es-ES>
Quita los anuncios a tu manera.

• Nuevo: Quitar anuncios, una compra única. Sin suscripción. Los banners y anuncios emergentes desaparecen para siempre; los anuncios de bonificación siguen siendo opcionales.
• Torneos: la pestaña Mis estadísticas ya muestra tus participaciones, intentos y mejor puntuación.
• Bono diario: la opción 2× ya aparece siempre.
• Mensajes más claros sin conexión.
• Desde el 15 de dic.: Sleighther, un tema de invierno gratis.
</es-ES>
<fr-FR>
Retirez les pubs, à votre façon.

• Nouveau : Supprimer les pubs, un achat unique. Sans abonnement. Les bannières et pubs plein écran disparaissent pour de bon ; les pubs bonus restent facultatives.
• Tournois : l'onglet Mes stats affiche vos participations, tentatives et meilleur score.
• Bonus quotidien : l'option 2× s'affiche maintenant à chaque fois.
• Messages plus clairs hors ligne.
• Dès le 15 déc. : Sleighther, un thème d'hiver gratuit.
</fr-FR>
<hi-IN>
विज्ञापन हटाएँ, अपने तरीके से।

• नया: विज्ञापन हटाएँ, एक बार की खरीद। कोई सदस्यता नहीं। बैनर और पॉप-अप विज्ञापन हमेशा के लिए हट जाते हैं, बोनस विज्ञापन आपकी मर्ज़ी पर रहते हैं।
• टूर्नामेंट: मेरे आँकड़े टैब अब आपकी एंट्री, प्रयास और सर्वश्रेष्ठ स्कोर दिखाता है।
• दैनिक बोनस: 2× विकल्प अब हर बार दिखता है।
• ऑफ़लाइन होने पर साफ़ संदेश।
• 15 दिसंबर से: Sleighther, एक मुफ़्त सर्दियों की थीम।
</hi-IN>
<it-IT>
Togli le pubblicità, a modo tuo.

• Novità: Rimuovi pubblicità, un acquisto unico. Nessun abbonamento. Banner e pubblicità a schermo intero spariscono per sempre; le pubblicità bonus restano facoltative.
• Tornei: la scheda Le mie statistiche ora mostra iscrizioni, tentativi e miglior punteggio.
• Bonus giornaliero: l'opzione 2× ora appare sempre.
• Messaggi più chiari offline.
• Dal 15 dic.: Sleighther, un tema invernale gratuito.
</it-IT>
<pl-PL>
Usuń reklamy po swojemu.

• Nowość: Usuń reklamy, jednorazowy zakup. Bez subskrypcji. Banery i reklamy pełnoekranowe znikają na dobre, a reklamy z bonusem pozostają opcjonalne.
• Turnieje: karta Moje statystyki pokazuje teraz udziały, próby i najlepszy wynik.
• Bonus dzienny: opcja 2× pojawia się teraz zawsze.
• Czytelniejsze komunikaty offline.
• Od 15 grudnia: Sleighther, darmowy zimowy motyw.
</pl-PL>
<pt-BR>
Tire os anúncios do seu jeito.

• Novo: Remover anúncios, uma compra única. Sem assinatura. Banners e anúncios de tela cheia somem de vez; os anúncios de bônus continuam opcionais.
• Torneios: a aba Minhas estatísticas agora mostra suas participações, tentativas e melhor pontuação.
• Bônus diário: a opção 2× agora aparece sempre.
• Mensagens mais claras quando offline.
• A partir de 15 de dez.: Sleighther, um tema de inverno grátis.
</pt-BR>
<ru-RU>
Уберите рекламу, как удобно вам.

• Новое: «Убрать рекламу» — разовая покупка без подписки. Баннеры и полноэкранная реклама исчезают навсегда, бонусная реклама остаётся по желанию.
• Турниры: вкладка «Моя статистика» теперь показывает участия, попытки и лучший счёт.
• Ежедневный бонус: вариант 2× теперь появляется всегда.
• Понятные сообщения без сети.
• С 15 декабря: Sleighther, бесплатная зимняя тема.
</ru-RU>
<tr-TR>
Reklamları dilediğin gibi kaldır.

• Yeni: Reklamları Kaldır, tek seferlik satın alma. Abonelik yok. Banner ve tam ekran reklamlar tamamen kalkar; bonus reklamlar isteğe bağlı kalır.
• Turnuvalar: İstatistiklerim sekmesi artık katılımlarını, denemelerini ve en iyi skorunu gösteriyor.
• Günlük bonus: 2× seçeneği artık her seferinde görünüyor.
• Çevrimdışıyken daha net mesajlar.
• 15 Aralık'ta: Sleighther, ücretsiz kış teması.
</tr-TR>
```

## App Store Connect — What's New (iOS)

iOS is on **8.4.1 (95)** (entered in ASC 2026-12-07). The Mac session ships
**8.5.0 (96)** with the Play blocks above, verbatim, in all 10 App Store locales,
BUT only after the Remove Ads IAP exists in App Store Connect and is attached to
this version (CLAUDE.md, "macOS session: Remove Ads IAP for the App Store").
If the IAP can't be created in time, drop the first bullet from every locale
rather than promise something iOS players can't buy.
