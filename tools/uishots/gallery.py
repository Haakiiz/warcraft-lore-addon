"""python tools/uishots/gallery.py: rebuilds the CurseForge gallery images that show stories or counts.

Renders the scenarios with shoot.py and writes media/screenshots/NN-*.png. 05 and 08 are made by hand.
09 keeps its chat panel and only gets a fresh lore window.
"""
import os, subprocess, sys
from PIL import Image, ImageDraw
from fonts import get_font

H = os.path.dirname(os.path.abspath(__file__))
SHOTS = os.path.join(H, "shots")
OUT = os.path.normpath(os.path.join(H, "..", "..", "media", "screenshots"))
BG = (62, 68, 56)
COPIES = {
    "m_both": "01-veterans-list-and-lore-window",
    "m_journal": "02-lore-journal-achievements",
    "m_memorials": "03-memorials",
    "m_tip": "04-met-counter-tooltip",
    "m_classic": "07-classic-look",
}
FRAME = (24, 24, 484, 604)  # the lore window inside a 508x628 shot


def shot(name):
    return Image.open(os.path.join(SHOTS, name + ".png")).convert("RGB")


def save(im, name):
    im.save(os.path.join(OUT, name + ".png"))
    print("wrote", name, im.size)


names = list(COPIES) + ["gal_thrall", "gal_thrall_classic", "gal_link_from", "gal_link_to"]
if subprocess.run([sys.executable, os.path.join(H, "shoot.py"), *names]).returncode:
    sys.exit("shoot.py failed")

for scen, name in COPIES.items():
    save(shot(scen), name)

# 06: both looks side by side
im = Image.new("RGB", (992, 628), BG)
im.paste(shot("gal_thrall"), (0, 0))
im.paste(shot("gal_thrall_classic").crop((12, 0, 508, 628)), (496, 0))
save(im, "06-warcraft-ii-look-vs-classic-look")

# 09: fresh lore window next to the chat panel
im = Image.open(os.path.join(OUT, "09-veteran-links-in-chat.png")).convert("RGB")
im.paste(shot("gal_thrall").crop(FRAME), (534, 24))
save(im, "09-veteran-links-in-chat")

# 10: click a name in a story, go back with the Back button
im = Image.new("RGB", (1056, 672), BG)
im.paste(shot("gal_link_from"), (0, 0))
im.paste(shot("gal_link_to"), (548, 0))
d = ImageDraw.Draw(im)
GOLD, CREAM = (246, 208, 96), (232, 226, 206)
d.rounded_rectangle((183, 376, 221, 393), 4, outline=(178, 34, 24), width=2)  # "Thrall" in the story
d.line([(202, 394), (202, 410), (528, 410)], fill=(178, 34, 24), width=3)
d.polygon([(528, 402), (528, 418), (546, 410)], fill=(178, 34, 24))
d.rounded_rectangle((596, 44, 657, 70), 5, outline=GOLD, width=2)  # the Back button
f = get_font("body", 16)
d.text((254, 640), "Click a name in the story ...", font=f, fill=CREAM, anchor="mm")
d.text((802, 640), "... read theirs, and press Back to return.", font=f, fill=CREAM, anchor="mm")
save(im, "10-clickable-names-and-back")
