"""Story cross-links and Back button navigation history in UI.lua via lupa.

Usage: python tests/test_story_links.py   (needs: pip install lupa)
"""

import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from test_portrait import load  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent / "WarcraftLore"


def check(name, cond, detail=""):
    print(("ok   " if cond else "FAIL ") + name + (f"  ({detail})" if detail and not cond else ""))
    return bool(cond)


def main():
    lua = load()
    # Load real Data.lua and Memorials.lua into ns so we test real names like Drek'Thar and Orgrim Doomhammer.
    for fname in ("Data.lua", "Memorials.lua"):
        src = (ROOT / fname).read_text(encoding="utf-8-sig")
        lua.execute(f"local fn = assert(loadstring({src!r}, {fname!r})); fn('WarcraftLore', ns)")
    # Minimal ns.MemorialOf / ns.MemorialHonors / ns.VeteranOf helpers matching Core.lua.
    lua.execute("""
        function ns.MemorialOf(key)
            local e = ns.MEMORIALS and ns.MEMORIALS[key]
            if not e then return nil end
            local codes, seen = {}, {}
            for _, a in ipairs(e.appearances or {}) do
                if a.game and not seen[a.game] then seen[a.game] = true; codes[#codes + 1] = a.game end
            end
            return { key = key, entry = e, codes = codes }
        end
        function ns.MemorialHonors(entry)
            return table.concat(entry.honors or {}, ", ")
        end
        function ns.IsVisited() return false end
        ns.UI.ResetLinkIndex()
    """)

    r = []

    # 1) Drek'Thar's real story: links Thrall, Rexxar, Orgrim Doomhammer, but NOT Drek'Thar itself.
    drek_linked = lua.eval("ns.UI.LinkifyStory(ns.NPCS[11946].story, 11946, nil)")
    r.append(check("Drek'Thar links Thrall to NPC 4949", "|Hwcl:npc:4949|h" in drek_linked, drek_linked))
    r.append(check("Drek'Thar links Rexxar to NPC 10182", "|Hwcl:npc:10182|h" in drek_linked, drek_linked))
    m_doom = re.search(r"\|Hwcl:mem:([^|]+)\|h\|cff[0-9a-fA-F]{6}Orgrim Doomhammer\|r\|h", drek_linked)
    r.append(check("Drek'Thar links Orgrim Doomhammer to a memorial", m_doom is not None, drek_linked))
    r.append(check("Drek'Thar does not link to itself", "|Hwcl:npc:11946|h" not in drek_linked, drek_linked))

    # 2) Word boundaries & possessives & longest-match-first.
    sample = lua.eval('ns.UI.LinkifyStory("Thrall\'s capital Orgrimmar honors Anduin Lothar and Anduin Wrynn.", nil, nil)')
    r.append(check("possessive Thrall's links Thrall and keeps 's",
                   re.search(r"\|Hwcl:npc:4949\|h\|cff[0-9a-fA-F]{6}Thrall\|r\|h's", sample) is not None, sample))
    r.append(check("Orgrimmar is not matched as Orgrim", "Orgrimmar" in re.sub(r"\|H[^|]+\|h|\|h|\|c[0-9a-fA-F]{8}|\|r", "", sample)
                   and "|hOrgrim|r" not in sample, sample))
    r.append(check("Anduin Lothar links to memorial (longest match beats Anduin Wrynn)",
                   re.search(r"\|Hwcl:mem:[^|]+\|h\|cff[0-9a-fA-F]{6}Anduin Lothar\|r\|h", sample) is not None, sample))
    r.append(check("Anduin Wrynn links to NPC 1747",
                   re.search(r"\|Hwcl:npc:1747\|h\|cff[0-9a-fA-F]{6}Anduin Wrynn\|r\|h", sample) is not None, sample))

    # 3) Navigation history and Back button flow: Drek'Thar -> Orgrim Doomhammer memorial -> Thrall -> Back -> Back.
    doom_key = m_doom.group(1) if m_doom else "book_rise"
    lua.execute(f"""
        ns.UI.ShowEntry(11946, ns.NPCS[11946])
    """)
    r.append(check("fresh open has 0 history", lua.eval("ns.UI.HistoryDepth()") == 0))
    r.append(check("showing Drek'Thar", lua.eval("ns.UI.GetShownNPC()") == 11946))

    lua.execute(f'ns.UI.NavigateTo({{ kind = "memorial", key = {doom_key!r} }})')
    r.append(check("navigated to Orgrim Doomhammer memorial", lua.eval("ns.UI.GetShownMemorial()") == doom_key))
    r.append(check("history depth is 1", lua.eval("ns.UI.HistoryDepth()") == 1))

    lua.execute('ns.UI.NavigateTo({ kind = "npc", id = 4949 })')
    r.append(check("navigated to Thrall", lua.eval("ns.UI.GetShownNPC()") == 4949))
    r.append(check("history depth is 2", lua.eval("ns.UI.HistoryDepth()") == 2))

    r.append(check("GoBack 1 returns true", bool(lua.eval("ns.UI.GoBack()"))))
    r.append(check("back on memorial", lua.eval("ns.UI.GetShownMemorial()") == doom_key))
    r.append(check("history depth is 1", lua.eval("ns.UI.HistoryDepth()") == 1))

    r.append(check("GoBack 2 returns true", bool(lua.eval("ns.UI.GoBack()"))))
    r.append(check("back on Drek'Thar", lua.eval("ns.UI.GetShownNPC()") == 11946))
    r.append(check("history depth is 0", lua.eval("ns.UI.HistoryDepth()") == 0))
    r.append(check("GoBack on empty history returns false", not bool(lua.eval("ns.UI.GoBack()"))))

    # Fresh ShowEntry from outside clears history.
    lua.execute('ns.UI.NavigateTo({ kind = "npc", id = 4949 })')
    r.append(check("history depth 1 before fresh open", lua.eval("ns.UI.HistoryDepth()") == 1))
    lua.execute('ns.UI.ShowEntry(3230, ns.NPCS[3230])')
    r.append(check("fresh ShowEntry clears history", lua.eval("ns.UI.HistoryDepth()") == 0))

    print(f"\n{sum(r)}/{len(r)} passed")
    return 0 if all(r) else 1


if __name__ == "__main__":
    sys.exit(main())
