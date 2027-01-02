"""Google Ads app campaign pictures: a rendered game board plus short text.

    flutter test tools/render_ad_boards_test.dart     # draws the boards
    python tools/ad_images/gen_ad_images.py es        # adds the text (es, en, hi, pt, plain)

Writes store_listings/google_ads/<lang>/<n>-<name>-<ratio>.png in the three
sizes Google takes: 1200x1200, 1200x628 and 1200x1500. Text is set by headless
Chrome from the bundled fonts, like tools/store_shots.
"""
import html
import os
import pathlib
import subprocess
import sys
import tempfile

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parent.parent
CHROME = os.environ.get('CHROME', {
    'win32': r'C:\Program Files\Google\Chrome\Application\chrome.exe',
    'darwin': '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome',
}.get(sys.platform, 'google-chrome'))

# name, board theme, headline lines, small line, accent colour, background
COPY = {
    'es': [
        ('clasico', 'classic', ['La viborita', 'de siempre'], 'Come, crece y no choques.', '#aedc10', '#08160b'),
        ('temas', 'space', ['Llévala', 'al espacio'], '11 temas para tu víbora.', '#c79bff', '#0b0820'),
        ('offline', 'ocean', ['Juega sin', 'internet'], 'En el camión, en la fila, donde sea.', '#4fe3d0', '#04182a'),
        ('modos', 'neon', ['8 modos', 'de juego'], 'Zen, Supervivencia y más.', '#ffffff', '#0a0716'),
    ],
    # India, iPhone (English + Hindi). Green only (owner, 2027-01-02): people
    # recognise the classic look, other themes need explaining.
    'en': [
        ('classic', 'classic', ['The snake you', 'grew up with'], "Eat, grow, don't crash.", '#aedc10', '#08160b'),
        ('challenge', 'challenge', ['How long', 'can you get?'], "One wrong turn and it's over.", '#aedc10', '#08160b'),
        ('offline', 'green2', ['Play without', 'internet'], 'On the metro, in a queue, anywhere.', '#aedc10', '#08160b'),
        ('modes', 'green3', ['8 game', 'modes'], 'Zen, Survival and more.', '#aedc10', '#08160b'),
    ],
    'hi': [
        ('classic', 'classic', ['बचपन वाला', 'सांप गेम'], 'खाएँ, बढ़ें, टकराएँ नहीं।', '#aedc10', '#08160b'),
        ('challenge', 'challenge', ['कितना लंबा', 'बना पाएँगे?'], 'एक ग़लत मोड़ और खेल ख़त्म।', '#aedc10', '#08160b'),
        ('offline', 'green2', ['बिना इंटरनेट', 'के खेलें'], 'मेट्रो में, लाइन में, कहीं भी।', '#aedc10', '#08160b'),
        ('modes', 'green3', ['8 गेम', 'मोड'], 'ज़ेन, सर्वाइवल और भी बहुत कुछ।', '#aedc10', '#08160b'),
    ],
    # Brazil, iPhone.
    'pt': [
        ('classico', 'classic', ['A cobrinha', 'de sempre'], 'Coma, cresça e não bata.', '#aedc10', '#08160b'),
        ('desafio', 'challenge', ['Até onde', 'você chega?'], 'Uma curva errada e acabou.', '#aedc10', '#08160b'),
        ('offline', 'green2', ['Jogue sem', 'internet'], 'No ônibus, na fila, onde quiser.', '#aedc10', '#08160b'),
        ('modos', 'green3', ['8 modos', 'de jogo'], 'Zen, Sobrevivência e mais.', '#aedc10', '#08160b'),
    ],
}
CROP_TOP = {'challenge': 120, 'green2': 240, 'green3': 180, 'classic': 270, 'space': 60, 'ocean': 180, 'neon': 0}
# Languages JetBrains Mono can't draw: headline font, small-line font.
FONTS = {'hi': ('NotoSansDevanagari-Bold.ttf', 'NotoSansDevanagari-Regular.ttf')}
# Noto Devanagari sits wider lines apart and must not be letter-spaced.
EXTRA_CSS = {'hi': '.h{letter-spacing:0;line-height:1.22}.s{margin-top:8px}'}
SIZES = {'1x1': (1200, 1200), '191x1': (1200, 628), '4x5': (1200, 1500)}


def page(lang, ratio, w, h, board, theme, head, sub, accent, bg):
    bold, regular = FONTS.get(lang, ('JetBrainsMono-ExtraBold.ttf', 'JetBrainsMono-SemiBold.ttf'))
    uri = lambda *p: ROOT.joinpath(*p).as_uri()
    lines = '<br>'.join(html.escape(l) for l in head)
    wide = ratio == '191x1'
    # The wide text column is 500 px: a 13-letter line needs a smaller size.
    size = min(70, int(500 / (max(map(len, head)) * 0.58))) if wide else (76 if lang == 'hi' else 86)
    # Wide: text left, whole board right. Tall/square: text over the board.
    if wide:
        layout = f""".b{{right:0;top:0;width:628px;height:628px}}
.t{{left:56px;top:0;width:500px;height:628px;justify-content:center}}
.h{{font-size:{size}px}}.s{{font-size:27px;margin-top:22px}}.r{{margin-bottom:34px}}"""
    else:
        # Square crops the board to 1200x900 around the snake (CROP_TOP).
        bh, th = (1200, 300) if ratio == '4x5' else (900, 300)
        top = 0 if ratio == '4x5' else CROP_TOP[theme]
        layout = f""".b{{left:0;bottom:0;width:1200px;height:{bh}px;background-size:1200px 1200px;background-position:0 -{top}px}}
.t{{left:64px;top:0;width:1080px;height:{th}px;justify-content:center}}
.h{{font-size:{size}px}}.s{{font-size:35px;margin-top:16px}}.r{{position:absolute;right:8px;top:48px}}.r span{{display:none}}.r img{{width:120px;height:120px;border-radius:27px}}"""
    return f"""<!DOCTYPE html><meta charset="utf-8"><style>
@font-face{{font-family:X;src:url('{uri('assets', 'fonts', bold)}')}}
@font-face{{font-family:B;src:url('{uri('assets', 'fonts', 'JetBrainsMono-ExtraBold.ttf')}')}}
@font-face{{font-family:S;src:url('{uri('assets', 'fonts', regular)}')}}
html,body{{margin:0;width:{w}px;height:{h}px;background:{bg};overflow:hidden}}
.b{{position:absolute;background:url('{board.as_uri()}') center/cover}}
.t{{position:absolute;display:flex;flex-direction:column}}
.h{{font-family:X;line-height:1.08;color:{accent};letter-spacing:-2px}}
.s{{font-family:S;color:#eef3e4;line-height:1.35}}
.r{{display:flex;align-items:center;gap:16px;font-family:B;font-size:24px;color:#eef3e4}}
.r img{{width:58px;height:58px;border-radius:14px}}
{layout}{EXTRA_CSS.get(lang, '')}</style>
<div class="b"></div><div class="t"><div class="r"><img src="{uri('assets', 'icon', 'ios_icon.png')}"><span>Snake Classic</span></div>
<div class="h">{lines}</div><div class="s">{html.escape(sub)}</div></div>"""


def main(lang):
    out = ROOT / 'store_listings' / 'google_ads' / lang
    out.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory() as tmp:
        for n, (name, theme, head, sub, accent, bg) in enumerate(COPY[lang], 1):
            board = ROOT / 'build' / f'ad_board_{theme}.png'
            assert board.exists(), f'run render_ad_boards_test.dart first: {board}'
            for ratio, (w, h) in SIZES.items():
                src = pathlib.Path(tmp, 'p.html')
                src.write_text(page(lang, ratio, w, h, board, theme, head, sub, accent, bg), encoding='utf-8')
                dst = out / f'{n}-{name}-{ratio}.png'
                subprocess.run([CHROME, '--headless=new', '--disable-gpu', '--hide-scrollbars',
                                '--allow-file-access-from-files', f'--user-data-dir={tmp}/profile',
                                f'--window-size={w},{h}', '--virtual-time-budget=2000',
                                f'--screenshot={dst}', src.as_uri()], check=True, capture_output=True)
                print(dst.relative_to(ROOT), dst.stat().st_size // 1024, 'KB')


def plain():
    """Gameplay without text, for any language: <n>-<name>-<ratio>.png in plain/."""
    from PIL import Image
    out = ROOT / 'store_listings' / 'google_ads' / 'plain'
    out.mkdir(parents=True, exist_ok=True)
    for n, (name, top) in enumerate((('classic', 406), ('challenge', 270)), 1):
        board = Image.open(ROOT / 'build' / f'ad_board_{name}.png').convert('RGB')
        board.save(out / f'{n}-{name}-1x1.png')
        board.crop((0, top, 1200, top + 628)).save(out / f'{n}-{name}-191x1.png')
        # 4:5 keeps the full height and trims 120 px from each side.
        board.crop((120, 0, 1080, 1200)).resize((1200, 1500), Image.LANCZOS).save(out / f'{n}-{name}-4x5.png')


if __name__ == '__main__':
    lang = sys.argv[1] if len(sys.argv) > 1 else 'es'
    plain() if lang == 'plain' else main(lang)
