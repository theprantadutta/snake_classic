"""Generates the native launch-splash assets from one geometry.

    python tools/gen_native_splash.py

Writes:
  android/app/src/main/res/drawable/splash_cell_s.xml      static Cell S mark
      (Android 7-11 via androidx core-splashscreen)
  android/app/src/main/res/drawable-v31/splash_cell_s.xml  animated vector
      (Android 12+ system splash: the snake draws itself)
  ios/Runner/Assets.xcassets/LaunchImage.imageset/LaunchImage{,@2x,@3x}.png
      the FIRST frame of the animation (dim board + apple), used by
      LaunchScreen.storyboard and as the base layer of the Swift overlay

The mark is the "Cell S" logo of lib/widgets/lb/lb_cell_s_mark.dart (unframed):
a 7x7 board, the snake curled into an S from the tail at (1,5) to the head at
(5,1), the apple at (6,1). Colours are the LB tokens.

The animation timeline below is mirrored by hand in
ios/Runner/AppDelegate.swift (NativeSplashOverlay). Change both together.

Everything here is a vector except the iOS PNGs, which live in an asset
catalog (scale-qualified by name), never in an Android drawable folder.
"""

from __future__ import annotations

import os
import sys

from PIL import Image, ImageDraw, ImageFilter

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

# ---- Geometry (dp on Android, pt on iOS) -----------------------------------
CELL = 18.0                 # one board cell
BOARD = 7 * CELL            # 126: fits the 192 dp splash-icon circle (diag 178)
GAP = CELL * 0.12 / 2       # lbCellRect inset per side
RADIUS = CELL * 0.22        # lbCellRect corner radius

ANDROID_VIEWPORT = 288.0    # splash icon box without an icon background
ANDROID_ORIGIN = (ANDROID_VIEWPORT - BOARD) / 2   # 81

IOS_CANVAS = 160.0          # LaunchImage size in points
IOS_ORIGIN = (IOS_CANVAS - BOARD) / 2             # 17

BODY = [
    (1, 5), (2, 5), (3, 5), (4, 5), (5, 5),
    (5, 4),
    (5, 3), (4, 3), (3, 3), (2, 3), (1, 3),
    (1, 2),
    (1, 1), (2, 1), (3, 1), (4, 1),
]
HEAD = (5, 1)
APPLE = (6, 1)

# ---- Colours (LB tokens) -----------------------------------------------------
TAIL = (0x6E, 0x9A, 0x12)
LIME = (0xAE, 0xDC, 0x10)
HEAD_C = (0xD4, 0xF2, 0x5A)
APPLE_C = (0xE8, 0x43, 0x3A)
APPLE_HI = (0xFF, 0x9A, 0x8C)
EYE = (0x0B, 0x1A, 0x0B)
DIM_ALPHA = 0x1A            # board cells: lime at 10 %

# ---- Timeline (ms) -----------------------------------------------------------
TOTAL = 760                 # windowSplashScreenAnimationDuration
START = 60                  # first body cell
STEP = 32                   # between body cells
POP = 160                   # scale 0.4 -> 1 per cell
FADE = 80                   # alpha 0 -> 1 per cell
FLASH = 200                 # head-coloured flash fading off each new cell
HEAD_AT = START + len(BODY) * STEP          # 572
GLOW_END = 740
SCALE_FROM = 0.4


def body_color(i: int) -> tuple[int, int, int]:
    t = i / (len(BODY) - 1)
    return tuple(round(a + (b - a) * t) for a, b in zip(TAIL, LIME))


def hex_rgb(c, alpha=0xFF) -> str:
    return "#%02X%02X%02X%02X" % (alpha, *c)


def f(v: float) -> str:
    s = ("%.3f" % v).rstrip("0").rstrip(".")
    return s if s else "0"


# ---- Android ---------------------------------------------------------------
def cell_origin(p, origin):
    return origin + p[0] * CELL, origin + p[1] * CELL


def rrect_path(x: float, y: float) -> str:
    x0, y0, x1, y1, r = x + GAP, y + GAP, x + CELL - GAP, y + CELL - GAP, RADIUS
    return (
        f"M{f(x0 + r)},{f(y0)}H{f(x1 - r)}A{f(r)},{f(r)} 0 0 1 {f(x1)},{f(y0 + r)}"
        f"V{f(y1 - r)}A{f(r)},{f(r)} 0 0 1 {f(x1 - r)},{f(y1)}"
        f"H{f(x0 + r)}A{f(r)},{f(r)} 0 0 1 {f(x0)},{f(y1 - r)}"
        f"V{f(y0 + r)}A{f(r)},{f(r)} 0 0 1 {f(x0 + r)},{f(y0)}Z"
    )


def circle_path(cx: float, cy: float, r: float) -> str:
    return (
        f"M{f(cx - r)},{f(cy)}a{f(r)},{f(r)} 0 1 0 {f(2 * r)},0"
        f"a{f(r)},{f(r)} 0 1 0 {f(-2 * r)},0Z"
    )


def radial(cx, cy, r, stops, indent) -> str:
    items = "".join(
        f'{indent}    <item android:offset="{f(o)}" android:color="{hex_rgb(c, a)}"/>\n'
        for o, c, a in stops
    )
    return (
        f'{indent}<aapt:attr name="android:fillColor">\n'
        f'{indent}  <gradient android:type="radial" android:centerX="{f(cx)}" '
        f'android:centerY="{f(cy)}" android:gradientRadius="{f(r)}">\n'
        f"{items}"
        f"{indent}  </gradient>\n"
        f"{indent}</aapt:attr>\n"
    )


def vector_body(animated: bool, indent: str) -> str:
    o = ANDROID_ORIGIN
    out = []
    dim = "".join(rrect_path(o + c * CELL, o + r * CELL) for r in range(7) for c in range(7))
    out.append(f'{indent}<path android:fillColor="{hex_rgb(LIME, DIM_ALPHA)}" android:pathData="{dim}"/>\n')

    # Apple (present from the first frame) with its glow.
    ax, ay = cell_origin(APPLE, o)
    acx, acy = ax + CELL / 2, ay + CELL / 2
    glow_r = CELL * 0.84
    out.append(f'{indent}<path android:pathData="{circle_path(acx, acy, glow_r)}">\n')
    out.append(radial(acx, acy, glow_r, [(0, APPLE_C, 0x80), (0.4, APPLE_C, 0x70), (1, APPLE_C, 0)], indent + "  "))
    out.append(f"{indent}</path>\n")
    ar = CELL * 0.28
    out.append(f'{indent}<path android:pathData="{circle_path(acx, acy, ar)}">\n')
    out.append(radial(acx - 0.4 * ar, acy - 0.4 * ar, ar, [(0, APPLE_HI, 0xFF), (1, APPLE_C, 0xFF)], indent + "  "))
    out.append(f"{indent}</path>\n")

    for i, p in enumerate(BODY):
        x, y = cell_origin(p, o)
        path = rrect_path(x, y)
        if animated:
            out.append(
                f'{indent}<group android:name="c{i}" android:pivotX="{f(x + CELL / 2)}" '
                f'android:pivotY="{f(y + CELL / 2)}" android:scaleX="{SCALE_FROM}" android:scaleY="{SCALE_FROM}">\n'
                f'{indent}  <path android:name="c{i}f" android:fillAlpha="0" android:fillColor="{hex_rgb(body_color(i))}" android:pathData="{path}"/>\n'
                f'{indent}  <path android:name="c{i}h" android:fillAlpha="0" android:fillColor="{hex_rgb(HEAD_C)}" android:pathData="{path}"/>\n'
                f"{indent}</group>\n"
            )
        else:
            out.append(f'{indent}<path android:fillColor="{hex_rgb(body_color(i))}" android:pathData="{path}"/>\n')

    hx, hy = cell_origin(HEAD, o)
    hcx, hcy = hx + CELL / 2, hy + CELL / 2
    hg = CELL * 1.25
    name = ' android:name="headGlow" android:fillAlpha="0"' if animated else ""
    out.append(f'{indent}<path{name} android:pathData="{circle_path(hcx, hcy, hg)}">\n')
    out.append(radial(hcx, hcy, hg, [(0, HEAD_C, 0x73), (0.45, HEAD_C, 0x52), (1, HEAD_C, 0)], indent + "  "))
    out.append(f"{indent}</path>\n")

    eyes = circle_path(hx + CELL * 0.62, hy + CELL * 0.33, CELL * 0.08) + circle_path(
        hx + CELL * 0.62, hy + CELL * 0.67, CELL * 0.08
    )
    if animated:
        out.append(
            f'{indent}<group android:name="head" android:pivotX="{f(hcx)}" android:pivotY="{f(hcy)}" '
            f'android:scaleX="{SCALE_FROM}" android:scaleY="{SCALE_FROM}">\n'
            f'{indent}  <path android:name="headFill" android:fillAlpha="0" android:fillColor="{hex_rgb(HEAD_C)}" android:pathData="{rrect_path(hx, hy)}"/>\n'
            f'{indent}  <path android:name="headEyes" android:fillAlpha="0" android:fillColor="{hex_rgb(EYE)}" android:pathData="{eyes}"/>\n'
            f"{indent}</group>\n"
        )
    else:
        out.append(f'{indent}<path android:fillColor="{hex_rgb(HEAD_C)}" android:pathData="{rrect_path(hx, hy)}"/>\n')
        out.append(f'{indent}<path android:fillColor="{hex_rgb(EYE)}" android:pathData="{eyes}"/>\n')
    return "".join(out)


VECTOR_OPEN = (
    'android:width="288dp" android:height="288dp" '
    'android:viewportWidth="288" android:viewportHeight="288"'
)

HEADER = """<?xml version="1.0" encoding="utf-8"?>
<!-- GENERATED by tools/gen_native_splash.py. Do not edit by hand. -->
"""


def write_static() -> str:
    return (
        HEADER
        + "<!-- Static Cell S mark: the launch splash icon on Android 7-11 (androidx\n"
        "     core-splashscreen draws it in a 288 dp box, masked to a 192 dp circle).\n"
        "     Android 12+ uses the animated drawable-v31 version. -->\n"
        '<vector xmlns:android="http://schemas.android.com/apk/res/android"\n'
        '    xmlns:aapt="http://schemas.android.com/aapt"\n'
        f"    {VECTOR_OPEN}>\n" + vector_body(False, "    ") + "</vector>\n"
    )


def keyframes(prop: str, frames: list[tuple[float, float, bool]], indent: str) -> str:
    rows = []
    for t, v, decel in frames:
        interp = ' android:interpolator="@android:interpolator/decelerate_cubic"' if decel else ""
        rows.append(f'{indent}  <keyframe android:fraction="{f(t / TOTAL)}" android:value="{f(v)}"{interp}/>\n')
    return (
        f'{indent}<propertyValuesHolder android:propertyName="{prop}" android:valueType="floatType">\n'
        + "".join(rows)
        + f"{indent}</propertyValuesHolder>\n"
    )


def target(name: str, holders: list[str]) -> str:
    return (
        f'    <target android:name="{name}">\n'
        '        <aapt:attr name="android:animation">\n'
        f'            <objectAnimator android:duration="{TOTAL}">\n'
        + "".join(holders)
        + "            </objectAnimator>\n"
        "        </aapt:attr>\n"
        "    </target>\n"
    )


def pop_scale(s: int) -> list[str]:
    frames = [(0, SCALE_FROM, False), (s, SCALE_FROM, False), (s + POP, 1, True), (TOTAL, 1, False)]
    ind = " " * 16
    return [keyframes("scaleX", frames, ind), keyframes("scaleY", frames, ind)]


def fade_in(s: int, prop="fillAlpha", end=None) -> list[str]:
    end = end if end is not None else s + FADE
    frames = [(0, 0, False), (s, 0, False), (end, 1, False), (TOTAL, 1, False)]
    return [keyframes(prop, frames, " " * 16)]


def flash(s: int) -> list[str]:
    frames = [(0, 0, False), (s, 0, False), (s + 30, 1, False), (s + FLASH, 0, True), (TOTAL, 0, False)]
    return [keyframes("fillAlpha", frames, " " * 16)]


def write_animated() -> str:
    targets = []
    for i in range(len(BODY)):
        s = START + i * STEP
        targets.append(target(f"c{i}", pop_scale(s)))
        targets.append(target(f"c{i}f", fade_in(s)))
        targets.append(target(f"c{i}h", flash(s)))
    targets.append(target("head", pop_scale(HEAD_AT)))
    targets.append(target("headFill", fade_in(HEAD_AT)))
    targets.append(target("headEyes", fade_in(HEAD_AT)))
    targets.append(target("headGlow", fade_in(HEAD_AT, end=GLOW_END)))
    return (
        HEADER
        + "<!-- Animated Cell S mark for the Android 12+ system splash\n"
        f"     (windowSplashScreenAnimatedIcon, {TOTAL} ms). Frame 0 is the dim board and\n"
        "     the apple; the snake then pops in cell by cell from the tail, each new\n"
        "     cell flashing head-green, and the head lands with its glow. -->\n"
        '<animated-vector xmlns:android="http://schemas.android.com/apk/res/android"\n'
        '    xmlns:aapt="http://schemas.android.com/aapt">\n'
        '    <aapt:attr name="android:drawable">\n'
        f"        <vector {VECTOR_OPEN}>\n"
        + vector_body(True, " " * 12)
        + "        </vector>\n"
        "    </aapt:attr>\n" + "".join(targets) + "</animated-vector>\n"
    )


# ---- iOS first frame -----------------------------------------------------------
def render_first_frame(scale: int) -> Image.Image:
    ss = 4
    k = scale * ss
    size = round(IOS_CANVAS * k)
    img = Image.new("RGBA", (size, size), (0, 0, 0, 0))

    def rect(p):
        x, y = IOS_ORIGIN + p[0] * CELL, IOS_ORIGIN + p[1] * CELL
        return [(x + GAP) * k, (y + GAP) * k, (x + CELL - GAP) * k, (y + CELL - GAP) * k]

    board = Image.new("RGBA", img.size, (*LIME, 0))
    d = ImageDraw.Draw(board)
    for r in range(7):
        for c in range(7):
            d.rounded_rectangle(rect((c, r)), radius=RADIUS * k, fill=(*LIME, 255))
    board.putalpha(board.getchannel("A").point(lambda a: a * DIM_ALPHA // 255))
    img = Image.alpha_composite(img, board)

    ax = (IOS_ORIGIN + APPLE[0] * CELL + CELL / 2) * k
    ay = (IOS_ORIGIN + APPLE[1] * CELL + CELL / 2) * k
    # Glow: the apple disc blurred (MaskFilter.blur sigma .25 cell, alpha .5).
    glow = Image.new("RGBA", img.size, (*APPLE_C, 0))
    gr = CELL * 0.34 * k
    ImageDraw.Draw(glow).ellipse([ax - gr, ay - gr, ax + gr, ay + gr], fill=(*APPLE_C, 128))
    glow = glow.filter(ImageFilter.GaussianBlur(CELL * 0.25 * k))
    img = Image.alpha_composite(img, glow)

    # Disc with the radial highlight, centre offset (-.4, -.4) of the radius.
    ar = CELL * 0.28 * k
    # Transparent pixels carry the apple colour so resampling can't pull in
    # black, and the rings reach 1.8 r: the far edge is 1.57 r from the
    # offset centre.
    disc = Image.new("RGBA", img.size, (*APPLE_C, 0))
    dd = ImageDraw.Draw(disc)
    gx, gy = ax - 0.4 * ar, ay - 0.4 * ar
    steps = int(ar * 1.8)
    for n in range(steps, 0, -1):
        rr = ar * 1.8 * n / steps
        t = min(1.0, rr / ar)
        col = tuple(round(h + (a - h) * t) for h, a in zip(APPLE_HI, APPLE_C))
        dd.ellipse([gx - rr, gy - rr, gx + rr, gy + rr], fill=(*col, 255))
    mask = Image.new("L", img.size, 0)
    ImageDraw.Draw(mask).ellipse([ax - ar, ay - ar, ax + ar, ay + ar], fill=255)
    disc.putalpha(mask)
    img = Image.alpha_composite(img, disc)

    # Resample premultiplied so transparent edges never darken.
    out = img.convert("RGBa").resize((round(IOS_CANVAS * scale),) * 2, Image.LANCZOS)
    return out.convert("RGBA")


def main() -> int:
    res = os.path.join(ROOT, "android", "app", "src", "main", "res")
    for folder, content in (("drawable", write_static()), ("drawable-v31", write_animated())):
        os.makedirs(os.path.join(res, folder), exist_ok=True)
        with open(os.path.join(res, folder, "splash_cell_s.xml"), "w", newline="\n", encoding="utf-8") as fh:
            fh.write(content)
    imageset = os.path.join(ROOT, "ios", "Runner", "Assets.xcassets", "LaunchImage.imageset")
    for scale, suffix in ((1, ""), (2, "@2x"), (3, "@3x")):
        render_first_frame(scale).save(os.path.join(imageset, f"LaunchImage{suffix}.png"), optimize=True)
    print("native splash assets written")
    return 0


if __name__ == "__main__":
    sys.exit(main())
