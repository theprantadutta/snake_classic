"""Icons and pictures of the More games screen (assets/images/cross_promo).

    python tools/gen_more_games_art.py [folder with the other games' repos]

Cuts them from the store art in the other games' own folders, next to this
workspace. Run it again when a game changes its look, after comparing with its
live Google Play page. Every picture is real game art: no words in it, so it
works in all languages (the Space Shooter banner carries only the game's name).
"""
import sys
from pathlib import Path
from PIL import Image

ROOT = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parents[3]
OUT = Path(__file__).resolve().parents[1] / "assets/images/cross_promo"

SHOOTER = "cosmo-strike/cosmo_strike_flutter_app"
ICONS = {
    "space_shooter": f"{SHOOTER}/assets/branding/icon-512.png",
    "sunstone": "Sunstone/sunstone-game/store/icon-512.png",
    "pourfect": "Pourfect/pourfect_flutter_app/generated/store/play_store_icon_512.png",
    "screw_out": "screw-out/screw_out_flutter_app/assets/brand/app-icon-512.png",
    "gridwell": "Gridwell/gridwell_flutter_app/store_graphics/play-upload/v300-icon-512.png",
    "jadewell": "Jadewell/jadewell_flutter_app/docs/store/play-store-icon-512.png",
    "featherwell": "Featherwell/featherwell_flutter_app/docs/store/google-play-icon-512.png",
}

# name: (source, top of the full-width 2:1 cut)
ART = {
    "sunstone": ("Sunstone/sunstone-game/store/raw/en-US/phone/03_flare.png", 900),
    "pourfect": ("Pourfect/pourfect_flutter_app/screenshots/03_win_moment.png", 505),
    "screw_out": ("screw-out/screw_out_flutter_app/ios_screenshots/02_gameplay.png", 850),
    "gridwell": ("Gridwell/gridwell_flutter_app/store_graphics/play-upload/v300-en-US-phone-01-reveal.jpg", 640),
    "jadewell": ("Jadewell/Koi-Garden-Implementation/screens/04_full_light.png", 215),
    "featherwell": ("Featherwell/featherwell_flutter_app/screenshots/03-flock-song.png", 700),
}

SHOTS = ["04_close_call", "03_boss"]


def save(im, name, quality=82):
    im.save(OUT / f"{name}.webp", "WEBP", quality=quality, method=6)


for name, src in ICONS.items():
    im = Image.open(ROOT / src).convert("RGBA")
    flat = Image.new("RGBA", im.size, im.getpixel((6, im.height // 4)))
    flat.alpha_composite(im)
    flat.convert("RGB").resize((192, 192), Image.LANCZOS).save(OUT / f"{name}.png", optimize=True)

for name, (src, top) in ART.items():
    im = Image.open(ROOT / src).convert("RGB")
    im = im.crop((0, top, im.width, top + im.width // 2))
    save(im.resize((960, 480), Image.LANCZOS), f"{name}_art")

banner = Image.open(ROOT / SHOOTER / "play-store-screenshots/feature-graphic-1024x500.png")
save(banner.convert("RGB"), "space_shooter_art", 86)
for i, shot in enumerate(SHOTS, 1):
    im = Image.open(ROOT / SHOOTER / f"android_phone_screenshots/{shot}.png").convert("RGB")
    save(im.resize((702, 324), Image.LANCZOS), f"space_shooter_shot{i}")
