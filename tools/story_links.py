"""python tools/story_links.py: lists every name link the lore window makes in the stories.

One line per linked text and target, with the stories it appears in, so wrong links are easy to spot.
Needs: pip install lupa
"""
import collections
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tests"))
from test_portrait import load  # noqa: E402

sys.stdout.reconfigure(encoding="utf-8")
lua = load()
for name in ("Data.lua", "Memorials.lua"):
    src = (ROOT / "WarcraftLore" / name).read_text(encoding="utf-8-sig")
    lua.execute(f"local fn = assert(loadstring({src!r}, {name!r})); fn('WarcraftLore', ns)")
lua.execute("ns.UI.ResetLinkIndex()")
npcs, memorials = lua.eval("ns.NPCS"), lua.eval("ns.MEMORIALS")
linkify = lua.eval("ns.UI.LinkifyStory")

links = collections.defaultdict(list)
stories = [(e.name, linkify(e.story, i, None)) for i, e in npcs.items()]
stories += [(e.name, linkify(e.story, None, k)) for k, e in memorials.items()]
for owner, text in stories:
    for kind, key, shown in re.findall(r"\|Hwcl:(\w+):([^|]+)\|h\|c\w{8}([^|]+)\|r", text or ""):
        target = npcs[int(key)].name if kind == "npc" else "memorial: " + memorials[key].name
        links[(shown, target)].append(owner)
for (shown, target), owners in sorted(links.items()):
    print(f'"{shown}" -> {target}  [in: {", ".join(sorted(set(owners)))}]')
