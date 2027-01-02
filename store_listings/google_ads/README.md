# Google Ads texts and pictures

Published 2027-01-02 for iPhone: Brazil (Portuguese) and India (English). Both use the
`plain/` pictures too. The Hindi and Spanish ones are not in use.

Limits: headlines 30 characters, descriptions 90. No emoji, no capitals for emphasis,
no repeated punctuation. Don't promise "real players" (Versus can use bots) and don't
show Miami Nights (paid) or Sleighther (ends Jan 1).

# English (iPhone, India)

Approved by the owner 2026-12-26.

| Headline | Length |
|---|---|
| The snake you grew up with | 26 |
| Play without internet | 21 |
| Eat, grow, don't crash | 22 |
| 8 game modes | 12 |
| Beat your own high score | 24 |

| Description | Length |
|---|---|
| The classic from your first phone, now with 11 themes and combos. | 65 |
| A quick game on the metro or in a queue. No Wi-Fi needed. | 57 |
| Swipe, or use the D-pad, buttons or joystick. You choose how to turn. | 69 |
| Chain apples, build your combo and multiply your points. | 56 |
| Free to download. Includes ads and optional purchases. | 54 |

# Hindi (iPhone, India)

Approved by the owner 2026-12-26. Have a Hindi speaker read it before it runs.

| Headline | Meaning | Length |
|---|---|---|
| बचपन वाला सांप गेम | The snake game from childhood | 18 |
| बिना इंटरनेट के खेलें | Play without internet | 21 |
| खाएँ, बढ़ें, टकराएँ नहीं | Eat, grow, don't crash | 24 |
| 8 गेम मोड | 8 game modes | 9 |
| अपना ही रिकॉर्ड तोड़ें | Break your own record | 22 |

| Description | Meaning | Length |
|---|---|---|
| आपके पहले फ़ोन वाला क्लासिक गेम, अब 11 थीम और कॉम्बो के साथ। | The classic from your first phone, now with 11 themes and combos. | 60 |
| मेट्रो में या लाइन में, एक छोटा सा गेम। Wi-Fi की ज़रूरत नहीं। | A quick game on the metro or in a queue. No Wi-Fi needed. | 61 |
| स्वाइप करें, या डी-पैड, बटन या जॉयस्टिक चुनें। जैसे चाहें, वैसे मुड़ें। | Swipe, or pick the D-pad, buttons or joystick. Turn the way you like. | 71 |
| एक के बाद एक सेब खाएँ, कॉम्बो बढ़ाएँ और ज़्यादा अंक पाएँ। | Eat apple after apple, raise your combo and get more points. | 57 |
| मुफ़्त डाउनलोड करें। विज्ञापन और वैकल्पिक ख़रीदारी शामिल हैं। | Free to download. Includes ads and optional purchases. | 61 |

# Spanish (iPhone, Mexico)

Approved by the owner 2026-12-26. The campaign was dropped for now the same day; keep the files.

## Headlines

| Spanish | Meaning | Length |
|---|---|---|
| La viborita de siempre | The little snake you always knew | 22 |
| Juega sin internet | Play without internet | 18 |
| Come, crece y no choques | Eat, grow and don't crash | 24 |
| 8 modos de juego | 8 game modes | 16 |
| Rompe tu propio récord | Break your own record | 22 |

## Descriptions

| Spanish | Meaning | Length |
|---|---|---|
| El clásico de tu primer celular, ahora con 11 temas y combos. | The classic from your first phone, now with 11 themes and combos. | 61 |
| Una partida rápida en el camión o en la fila. No necesitas Wi-Fi. | A quick game on the bus or in line. You don't need Wi-Fi. | 65 |
| Desliza, usa la cruceta, los botones o el joystick. Tú eliges cómo girar. | Swipe, or use the D-pad, buttons or joystick. You choose how to turn. | 73 |
| Encadena manzanas, sube tu combo y multiplica tus puntos. | Chain apples, raise your combo and multiply your points. | 57 |
| Descarga gratis. Incluye anuncios y compras opcionales. | Free download. Includes ads and optional purchases. | 55 |

# Portuguese (iPhone, Brazil)

Published 2027-01-02. The owner approved the pictures.

| Headline | Meaning | Length |
|---|---|---|
| A cobrinha de sempre | The little snake you always knew | 20 |
| Jogue sem internet | Play without internet | 18 |
| Coma, cresça e não bata | Eat, grow and don't crash | 23 |
| 8 modos de jogo | 8 game modes | 15 |
| Bata o seu próprio recorde | Beat your own record | 26 |

| Description | Meaning | Length |
|---|---|---|
| O clássico do seu primeiro celular, agora com 11 temas e combos. | The classic from your first phone, now with 11 themes and combos. | 64 |
| Uma partida rápida no ônibus ou na fila. Não precisa de Wi-Fi. | A quick game on the bus or in line. No Wi-Fi needed. | 62 |
| Deslize ou use o D-pad, os botões ou o joystick. Você escolhe como virar. | Swipe, or use the D-pad, buttons or joystick. You choose how to turn. | 73 |
| Coma uma maçã atrás da outra, aumente o combo e multiplique seus pontos. | Eat apple after apple, raise your combo and multiply your points. | 72 |
| Baixe grátis. Inclui anúncios e compras opcionais. | Free download. Includes ads and optional purchases. | 50 |

# Pictures

`en/`, `hi/` and `pt/`: 4 designs x 3 sizes each, all in the green classic look since
2027-01-02 (owner: people recognise it, other themes need explaining). The challenge
design (long snake) is new. Its texts:

| Language | Headline | Small line |
|---|---|---|
| English | How long can you get? | One wrong turn and it's over. |
| Hindi | कितना लंबा बना पाएँगे? | एक ग़लत मोड़ और खेल ख़त्म। |
| Portuguese | Até onde você chega? | Uma curva errada e acabou. |

`plain/`: gameplay without text for any language, plus `gameplay-9x16.mp4`, cut without
captions or sound from `../play-store-video/snake-classic-promo.mp4`. Google Ads takes
videos from YouTube only. `es/` still has the older four-theme pictures.

Rebuild:

    flutter test tools/render_ad_boards_test.dart
    python tools/ad_images/gen_ad_images.py pt   # or en, hi, plain
