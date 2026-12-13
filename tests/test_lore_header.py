"""Lore window (UI.lua) via lupa, using test_portrait's stubs: the MET IN line (missions in release
order and game colors, campaign when no mission, "+N more below", book titles for book-only
characters), readable source names, and Share.ShowLink's copy box.

Usage: python tests/test_lore_header.py   (needs: pip install lupa)
"""

import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from test_portrait import load  # noqa: E402


def plain(s):
    return re.sub(r"\|c[0-9a-fA-F]{8}|\|r", "", s or "")


def check(name, cond, detail=""):
    print(("ok   " if cond else "FAIL ") + name + (f"  ({detail})" if detail and not cond else ""))
    return bool(cond)


def main():
    lua = load()
    met_in = lua.eval("function(e) return ns.UI.MetIn(e) end")
    label = lua.eval("function(u) return ns.UI.SourceLabel(u) end")
    r = []

    lbl, line = met_in(lua.eval("""{ appearances = {
        { game = "TFT", missions = { "To Tame a Land" } },
        { game = "WC3", missions = { "Landfall", "The Long March" } },
        { game = "WC3", campaign = "Exodus", missions = {} },
        { game = "BOOK", campaign = "Rise of the Horde" } } }"""))
    r.append(check("MET IN: label", lbl == "MET IN", lbl))
    r.append(check("MET IN: release order, campaign stands in for no missions, books left out",
                   plain(line) == "Landfall · The Long March · Exodus · To Tame a Land", plain(line)))
    r.append(check("MET IN: each name in its game's color", "|cfff0a24aLandfall" in line and "|cff7cc7efTo Tame a Land" in line, line))

    lbl, line = met_in(lua.eval("""{ appearances = { { game = "WC3",
        missions = { "A", "B", "C", "D", "E", "F", "A" } } } }"""))
    r.append(check("MET IN: four names, then '+2 more below' (duplicates counted once)",
                   plain(line) == "A · B · C · D  +2 more below", plain(line)))

    lbl, line = met_in(lua.eval("""{ appearances = { { game = "BOOK", campaign = "Day of the Dragon" },
        { game = "BOOK", campaign = "Tides of Darkness" } } }"""))
    r.append(check("book-only: READ ABOUT IN with the titles",
                   lbl == "READ ABOUT IN" and plain(line) == "Day of the Dragon · Tides of Darkness", (lbl, line)))
    r.append(check("nothing to name: no line", met_in(lua.eval("{ appearances = {} }")) is None))

    cases = {
        "https://warcraft.wiki.gg/wiki/To_Tame_a_Land": "warcraft.wiki.gg · To Tame a Land",
        "https://warcraft.wiki.gg/wiki/Thrall%27s_Vision_(WC3_demo)": "warcraft.wiki.gg · Thrall's Vision (WC3 demo)",
        "https://www.wowhead.com/classic/npc=4949/thrall": "Wowhead · NPC 4949",
        "https://www.wowhead.com/classic/item=5080": "Wowhead · item 5080",
        "https://example.org/books/day-of-the-dragon/": "example.org · day-of-the-dragon",
        "not a url": "not a url",
    }
    for url, want in cases.items():
        got = label(url)
        r.append(check(f"source name: {want}", got == want, got))

    # Every source in the real data gets a short name (no raw "https://").
    data = (Path(__file__).resolve().parent.parent / "WarcraftLore" / "Data.lua").read_text(encoding="utf-8")
    urls = set(re.findall(r'"(https?://[^"]+)"', data))
    bad = [u for u in urls if "://" in label(u) or len(label(u)) > 70]
    r.append(check(f"all {len(urls)} source addresses in Data.lua get a short name", not bad, bad[:5]))

    print(f"\n{sum(r)}/{len(r)} passed")
    return 0 if all(r) else 1


if __name__ == "__main__":
    sys.exit(main())
