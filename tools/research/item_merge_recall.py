"""Writes checked item lines from .kritikk/ITEMS/<G>_checked.lua into Data.lua (recall round 2026-11-29).
Usage: python tools/research/item_merge_recall.py R1 R2
Skips an id already listed under the same veteran; reports blurbs over 120 chars.
"""
import re, sys
W, p = ".kritikk/ITEMS/", "WarcraftLore/Data.lua"
s = open(p, encoding="utf-8").read()
HEAD = re.compile(r"^--\s*\[(\d+)\]")
add = {}
for g in sys.argv[1:]:
    npc = None
    for l in open(W + g + "_checked.lua", encoding="utf-8"):
        m = HEAD.match(l)
        if m:
            npc = m.group(1)
        elif l.strip().startswith("{ id") and npc:
            b = re.search(r'blurb = "([^"]*)"', l).group(1)
            assert len(b) <= 120, (g, l[:80])
            assert re.search(r"gear = (true|false) \},?\s*$", l), l
            add.setdefault(npc, []).append("            " + l.strip().rstrip(",") + ",")
n = 0
for npc, lines in add.items():
    m0 = re.search(r"\n    \[" + npc + r"\] = \{\n", s)
    assert m0, npc
    a, e = m0.end(), s.index("\n    },\n", m0.end())
    body = s[a:e]
    have = set(re.findall(r"\{ id = (\d+),", body))
    new = [l for l in lines if re.search(r"id = (\d+),", l).group(1) not in have]
    n += len(new)
    empty = re.search(r"\n        items = \{\},", body)
    full = re.search(r"\n        items = \{\n(.*?)\n        \},", body, re.S)
    if empty:
        body = body[:empty.start()] + "\n        items = {\n" + "\n".join(new) + "\n        }," + body[empty.end():]
    elif full:
        body = body[:full.end() - len("\n        },")] + "\n" + "\n".join(new) + body[full.end() - len("\n        },"):]
    else:
        i = body.index("\n        sources = {")
        body = body[:i] + "\n        items = {\n" + "\n".join(new) + "\n        }," + body[i:]
    s = s[:a] + body + s[e:]
open(p, "w", encoding="utf-8", newline="").write(s)
print("added", n, "items for", len(add), "veterans")
