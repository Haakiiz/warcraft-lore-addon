"""Turn Nano Banana PNGs in design/nano/textures/ into WoW textures (TGA) in WarcraftLore/Textures/.

Assets on a pure green background get the green keyed out (with despill), are trimmed to their
content and fitted into a power-of-two canvas. Tiles are scaled to fill the canvas.
Run: python tools/textures/convert.py [name ...]
"""
import sys
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "design" / "nano" / "textures"
DST = ROOT / "WarcraftLore" / "Textures"

# source name -> (output name, width, height, keyed)
ASSETS = {
    "corner": ("Wc2Corner", 128, 128, True),
    "stone_edge": ("Wc2StoneEdge", 256, 32, True),
    "banner": ("Wc2Banner", 512, 128, True),
    "ornament": ("Wc2Ornament", 256, 32, True),
    "divider": ("Wc2Divider", 256, 64, True),
    "portrait_ring": ("Wc2PortraitRing", 256, 256, True),
    "tag_button": ("Wc2Tag", 128, 64, True),
    "tab": ("Wc2Tab", 128, 64, True),
    "bar_frame": ("Wc2BarFrame", 256, 32, True),
    "inset": ("Wc2Inset", 256, 64, True),
    "shield": ("Wc2Shield", 256, 128, True),
    "lion": ("Wc2Lion", 64, 64, True),
    "stone_tile": ("Wc2StoneTile", 256, 256, False),
    "parchment_tile": ("Wc2Parchment", 256, 256, False),
}


def key_green(img: Image.Image) -> Image.Image:
    """Make green-screen pixels transparent and remove green spill from the edges."""
    img = img.convert("RGBA")
    px = img.load()
    w, h = img.size
    for y in range(h):
        for x in range(w):
            r, g, b, _ = px[x, y]
            spill = g - max(r, b)
            if spill > 90:
                px[x, y] = (0, 0, 0, 0)
            elif spill > 25:
                # soft edge: fade out and pull green down to the other channels
                a = int(255 * (1 - (spill - 25) / 65))
                px[x, y] = (r, max(r, b), b, a)
            elif spill > 0:
                px[x, y] = (r, max(r, b), b, 255)
    return img


def fit(img: Image.Image, w: int, h: int) -> Image.Image:
    bbox = img.getbbox()
    if bbox:
        img = img.crop(bbox)
    scale = min(w / img.width, h / img.height)
    img = img.resize((max(1, round(img.width * scale)), max(1, round(img.height * scale))), Image.LANCZOS)
    canvas = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    canvas.paste(img, ((w - img.width) // 2, (h - img.height) // 2), img)
    return canvas


def convert(name: str) -> Path | None:
    src = SRC / f"{name}.png"
    if not src.exists():
        return None
    out, w, h, keyed = ASSETS[name]
    img = Image.open(src)
    if keyed:
        img = fit(key_green(img), w, h)
    else:
        img = img.convert("RGBA").resize((w, h), Image.LANCZOS)
    dst = DST / f"{out}.tga"
    img.save(dst, compression=None)
    return dst


def main(names: list[str]) -> None:
    for name in names or ASSETS:
        if name not in ASSETS:
            print(f"unknown: {name}")
            continue
        dst = convert(name)
        print(f"{name:15} -> {dst.relative_to(ROOT) if dst else 'missing, skipped'}")


if __name__ == "__main__":
    main(sys.argv[1:])
