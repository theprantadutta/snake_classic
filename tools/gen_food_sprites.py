"""Generate the Dec 2026 food sprites in the house style.

    python tools/gen_food_sprites.py

Writes, next to the existing sprites in assets/images/food/:
  food_golden_apple.png  the rare 100-point golden apple: food_apple.png
                         recoloured to gold, with sparkles like the gold orb.
  food_diet_berry.png    the diet berry: a blueberry with the same dark
                         outline, highlight and soft glow as the apple.

All 512x512, transparent, drawn at 4x and downsampled.
"""
from pathlib import Path
import math

from PIL import Image, ImageDraw, ImageFilter

ROOT = Path(__file__).resolve().parent.parent
FOOD = ROOT / "assets" / "images" / "food"
SIZE = 512
SS = 4  # supersampling factor
OUTLINE = (26, 27, 48, 255)  # the sprites' shared dark outline


def lerp(a, b, t):
    return tuple(round(a[i] + (b[i] - a[i]) * t) for i in range(len(a)))


def sparkle(draw, cx, cy, r, colour=(255, 255, 255, 255)):
    """A four-point sparkle, the shape on the gold orb."""
    w = r * 0.28
    pts = [
        (cx, cy - r), (cx + w, cy - w), (cx + r, cy), (cx + w, cy + w),
        (cx, cy + r), (cx - w, cy + w), (cx - r, cy), (cx - w, cy - w),
    ]
    draw.polygon(pts, fill=colour)


def golden_apple():
    src = Image.open(FOOD / "food_apple.png").convert("RGBA")
    px = src.load()
    out = Image.new("RGBA", src.size)
    po = out.load()
    gold_dark = (232, 150, 0)
    gold_mid = (255, 200, 20)
    gold_light = (255, 236, 140)
    for y in range(src.height):
        for x in range(src.width):
            r, g, b, a = px[x, y]
            if a == 0:
                continue
            if r > g + 60 and r > b + 60:
                # Body red (and its pink highlight) -> gold by brightness.
                lum = (r + g + b) / (3 * 255)
                if lum > 0.55:  # highlight
                    c = lerp(gold_mid, gold_light, min(1.0, (lum - 0.55) / 0.3))
                else:
                    c = lerp(gold_dark, gold_mid, min(1.0, lum / 0.55 + 0.25))
                po[x, y] = (*c, a)
            elif r > 200 and g > 170 and b > 170 and a < 200:
                # Soft pink glow around the apple -> warm gold glow.
                po[x, y] = (255, 214, 90, a)
            else:
                po[x, y] = (r, g, b, a)
    big = out.resize((SIZE * SS, SIZE * SS), Image.LANCZOS)
    d = ImageDraw.Draw(big)
    for (fx, fy, fr) in [(0.24, 0.30, 0.055), (0.80, 0.40, 0.04), (0.70, 0.80, 0.045)]:
        sparkle(d, fx * SIZE * SS, fy * SIZE * SS, fr * SIZE * SS)
    big.resize((SIZE, SIZE), Image.LANCZOS).save(FOOD / "food_golden_apple.png")


def diet_berry():
    S = SIZE * SS
    img = Image.new("RGBA", (S, S), (0, 0, 0, 0))

    # Soft violet glow, like the apple's pink one.
    glow = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    gd = ImageDraw.Draw(glow)
    gr = S * 0.40
    gd.ellipse((S / 2 - gr, S * 0.54 - gr, S / 2 + gr, S * 0.54 + gr), fill=(150, 120, 255, 46))
    glow = glow.filter(ImageFilter.GaussianBlur(S * 0.06))
    img.alpha_composite(glow)

    cx, cy, r = S / 2, S * 0.57, S * 0.28
    ow = S * 0.05  # outline width, matches the apple's

    # Leaf behind the berry (top right): an outlined ellipse, tilted 35°.
    lw, lh = r * 0.95, r * 0.46
    leaf = Image.new("RGBA", (int(lw + 2 * ow + 4), int(lh + 2 * ow + 4)), (0, 0, 0, 0))
    ld = ImageDraw.Draw(leaf)
    ld.ellipse((0, 0, lw + 2 * ow, lh + 2 * ow), fill=OUTLINE)
    ld.ellipse((ow, ow, lw + ow, lh + ow), fill=(84, 196, 96, 255))
    ld.line((ow * 1.6, (lh + 2 * ow) / 2, lw + ow * 0.4, (lh + 2 * ow) / 2), fill=(54, 150, 70, 255), width=int(ow * 0.35))
    leaf = leaf.rotate(35, resample=Image.BICUBIC, expand=True)
    img.alpha_composite(leaf, (int(cx + r * 0.05), int(cy - r * 1.55)))

    d = ImageDraw.Draw(img)

    # Outline, then the berry body with a vertical gradient.
    d.ellipse((cx - r - ow, cy - r - ow, cx + r + ow, cy + r + ow), fill=OUTLINE)
    top = (122, 112, 255)
    bottom = (62, 52, 196)
    body = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    bd = ImageDraw.Draw(body)
    steps = 120
    for i in range(steps):
        t = i / (steps - 1)
        y0 = cy - r + 2 * r * t
        bd.rectangle((cx - r, y0, cx + r, y0 + 2 * r / steps + 2), fill=(*lerp(top, bottom, t), 255))
    mask = Image.new("L", (S, S), 0)
    ImageDraw.Draw(mask).ellipse((cx - r, cy - r, cx + r, cy + r), fill=255)
    img.paste(body, (0, 0), mask)

    # Highlight ellipse, upper left (same placement as the apple's),
    # blended rather than drawn over (ImageDraw would replace the pixels).
    hl = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    hx, hy = cx - r * 0.42, cy - r * 0.40
    ImageDraw.Draw(hl).ellipse((hx - r * 0.20, hy - r * 0.30, hx + r * 0.20, hy + r * 0.30), fill=(255, 255, 255, 95))
    img.alpha_composite(hl)
    d = ImageDraw.Draw(img)

    # Blueberry crown: a small dark five-point star at the top.
    kx, ky, kr = cx + r * 0.05, cy - r * 0.62, r * 0.20
    pts = []
    for i in range(10):
        ang = -math.pi / 2 + i * math.pi / 5
        rr = kr if i % 2 == 0 else kr * 0.45
        pts.append((kx + rr * math.cos(ang), ky + rr * math.sin(ang)))
    d.polygon(pts, fill=OUTLINE)

    img.resize((SIZE, SIZE), Image.LANCZOS).save(FOOD / "food_diet_berry.png")


if __name__ == "__main__":
    golden_apple()
    diet_berry()
    print("wrote food_golden_apple.png, food_diet_berry.png")
