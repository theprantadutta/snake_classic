"""Generates the Magnet and Rewind power-up tokens (Dec 2026).

Same build as the original four in assets/images/powerups/: a soft glow in
the type colour, a coloured rim, a two-tone navy disc with a highlight arc,
and the icon in the middle. 512 px, drawn at 4x and downsampled.

    python tools/gen_powerup_sprites.py
"""
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter

OUT = Path(__file__).resolve().parent.parent / 'assets' / 'images' / 'powerups'
SIZE = 512
S = 4  # supersampling
C = SIZE * S // 2

OUTER_DISC = (26, 26, 46, 255)
INNER_DISC = (22, 33, 62, 255)
HIGHLIGHT = (90, 90, 105, 255)
WHITE = (255, 255, 255, 255)


def circle(draw, r, fill):
    draw.ellipse((C - r, C - r, C + r, C + r), fill=fill)


def token(rim, glow):
    """The shared disc, returned as (image, draw) at 4x."""
    img = Image.new('RGBA', (SIZE * S, SIZE * S), (0, 0, 0, 0))
    halo = Image.new('RGBA', img.size, (0, 0, 0, 0))
    hd = ImageDraw.Draw(halo)
    circle(hd, 228 * S, glow + (40,))
    halo = halo.filter(ImageFilter.GaussianBlur(26 * S))
    img.alpha_composite(halo)
    d = ImageDraw.Draw(img)
    circle(d, 194 * S, rim + (255,))
    circle(d, 182 * S, OUTER_DISC)
    circle(d, 158 * S, INNER_DISC)
    # Highlight arc, top right, like the originals.
    r = 160 * S
    d.arc((C - r, C - r, C + r, C + r), start=-80, end=-25, fill=HIGHLIGHT,
          width=7 * S)
    return img, d


def magnet():
    red = (235, 60, 70)
    img, d = token(rim=red, glow=(255, 80, 90))
    outline = (40, 12, 20, 255)
    # A horseshoe opening downward: an upper half ring plus two legs.
    ro, ri = 92 * S, 44 * S
    top = C - 30 * S
    leg_bottom = C + 92 * S
    tip = 34 * S  # silver tip length

    def horseshoe(grow, colour):
        o, i = ro + grow, ri - grow
        d.pieslice((C - o, top - o, C + o, top + o), 180, 360, fill=colour)
        d.rectangle((C - o, top, C - i, leg_bottom + grow), fill=colour)
        d.rectangle((C + i, top, C + o, leg_bottom + grow), fill=colour)

    horseshoe(9 * S, outline)
    horseshoe(0, red + (255,))
    # Cut the hole back out (the outline pass filled it).
    d.pieslice((C - ri + 9 * S, top - ri + 9 * S, C + ri - 9 * S,
                top + ri - 9 * S), 180, 360, fill=INNER_DISC)
    d.rectangle((C - ri + 9 * S, top, C + ri - 9 * S, leg_bottom + 9 * S),
                fill=INNER_DISC)
    # Silver tips.
    silver = (226, 230, 240, 255)
    d.rectangle((C - ro, leg_bottom - tip, C - ri, leg_bottom), fill=silver)
    d.rectangle((C + ri, leg_bottom - tip, C + ro, leg_bottom), fill=silver)
    d.line((C - ro, leg_bottom - tip, C - ri, leg_bottom - tip),
           fill=outline, width=5 * S)
    d.line((C + ri, leg_bottom - tip, C + ro, leg_bottom - tip),
           fill=outline, width=5 * S)
    # Shine on the left of the arc.
    r = 70 * S
    d.arc((C - r, top - r, C + r, top + r), start=200, end=245,
          fill=(255, 160, 165, 255), width=9 * S)
    return img


def rewind():
    blue = (64, 180, 255)
    img, d = token(rim=blue, glow=(64, 180, 255))
    outline = (10, 26, 50, 255)
    h = 74 * S  # half height of each triangle
    w = 88 * S  # width of each triangle
    gap = 6 * S
    for grow, colour in ((10 * S, outline), (0, blue + (255,))):
        for k in (0, 1):
            # Two left-pointing triangles side by side (⏪), centred.
            right = C + w - k * (w - gap) + 6 * S
            left = right - w
            d.polygon([(left - grow, C), (right + grow * .6, C - h - grow),
                       (right + grow * .6, C + h + grow)], fill=colour)
    # A small white glint on the front triangle.
    d.line((C - w + 34 * S, C - 18 * S, C - w + 58 * S, C - 40 * S),
           fill=WHITE, width=9 * S)
    return img


def save(img, name):
    img = img.resize((SIZE, SIZE), Image.LANCZOS)
    img.save(OUT / name, optimize=True)
    print('wrote', OUT / name)


if __name__ == '__main__':
    save(magnet(), 'powerup_magnet.png')
    save(rewind(), 'powerup_rewind.png')
