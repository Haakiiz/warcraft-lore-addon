"""v1.3 (Lua 5.1 via lupa, with WoW stubs):
- the target pill (/wcl auto) only comes the first time a never-met veteran is targeted;
- chat links: plain "[Warcraft Lore: Name]" text is sent, known names become a link for players with
  the addon, unknown names and secret messages are left alone, and a click opens the story.

Usage: python tests/test_v13.py   (needs: pip install lupa)
"""

import sys
from pathlib import Path

import lupa.lua51 as lupa

sys.path.insert(0, str(Path(__file__).resolve().parent))
from test_alerts2 import ADDON, check, runtime  # noqa: E402


def target(lua, npc):
    lua.execute(f'guids.target = "Creature-{npc}"; fire("PLAYER_TARGET_CHANGED"); runTimers()')
    return lua.eval("#toasts")


def chat_runtime():
    lua = lupa.LuaRuntime(unpack_returned_tuples=True)
    lua.execute("""
        inserted, filters, hook, shown, shift, secret = {}, {}, nil, {}, false, false
        ns = { L = setmetatable({}, { __index = function(_, k) return k end }),
            NPCS = { [10] = { name = "Thrall" }, [11] = { name = "Thrall" }, [20] = { name = "Gazlowe" } },
            FeatureOff = function() return false end,
            Guard = function(_, _, fn) return fn end,
            UI = { ShowEntry = function(id) shown[#shown + 1] = id end } }
        ns.Compat = {
            IsSecret = function() return secret end,
            IsShiftDown = function() return shift end,
            InsertChatText = function(t) inserted[#inserted + 1] = t return true end,
            AddChatFilter = function(events, fn) filters.events = events; filters.fn = fn return true end,
            HookLinkClick = function(fn) hook = fn return true end,
        }
    """)
    run = lua.eval("function(src) assert(loadstring(src, 'ChatLinks.lua'))('WarcraftLore', ns) end")
    run((ADDON / "ChatLinks.lua").read_text(encoding="utf-8"))
    lua.execute("ns.ChatLinks.Init()")
    return lua


def main():
    r = []

    # --- Target pill
    lua = runtime()
    lua.execute("WarcraftLoreDB.auto = true; WarcraftLoreDB.alert = false")
    r.append(check("pill: first target of a new veteran shows it", target(lua, 900002) == 1))
    lua.execute('guids.target = nil; fire("PLAYER_TARGET_CHANGED")')
    r.append(check("pill: targeting it again this session does not", target(lua, 900002) == 1))

    lua = runtime()
    lua.execute("WarcraftLoreDB.auto = true; WarcraftLoreDB.met = { [900002] = { first = 1000, count = 4 } }")
    r.append(check("pill: a veteran met in an earlier session gives none", target(lua, 900002) == 0))
    r.append(check("pill: ... but the meeting is still counted",
                   lua.eval("WarcraftLoreDB.met[900002].count") == 5))

    lua = runtime()
    lua.execute('WarcraftLoreDB.auto = true; WarcraftLoreDB.alert = false; '
                'guids.mouseover = "Creature-900002"; hoverUnit("mouseover"); runTimers()')
    r.append(check("pill: hovered first (alerts off), then targeted: one pill", target(lua, 900002) == 1))

    lua = runtime()
    lua.execute('WarcraftLoreDB.auto = true; WarcraftLoreDB.alert = true; '
                'guids.mouseover = "Creature-900002"; hoverUnit("mouseover"); runTimers()')
    n = lua.eval("#toasts")
    r.append(check("pill: hovered first (alerts on), then targeted: no second pill", n == 1 and target(lua, 900002) == 1))

    # --- Chat links
    lua = chat_runtime()
    lua.execute("ns.ChatLinks.Insert(ns.NPCS[20])")
    r.append(check("link: plain text is put in the chat box", lua.eval("inserted[1]") == "[Warcraft Lore: Gazlowe]"))
    r.append(check("link: the filter is on guild, say, whisper and channels",
                   all(e in list(lua.eval("filters.events").values())
                       for e in ("CHAT_MSG_GUILD", "CHAT_MSG_SAY", "CHAT_MSG_WHISPER", "CHAT_MSG_CHANNEL"))))
    hide, new = lua.eval('filters.fn(nil, "CHAT_MSG_GUILD", "look: [Warcraft Lore: thrall] and [Warcraft Lore: Nobody]", "Bob")')[:2]
    r.append(check("link: filter never hides the message", hide is False))
    r.append(check("link: a known name (any case) becomes a link",
                   "|Hgarrmission:wcl|h[Warcraft Lore: thrall]|h" in str(new), new))
    r.append(check("link: an unknown name stays plain", "[Warcraft Lore: Nobody]" in str(new)
                   and "|h[Warcraft Lore: Nobody]" not in str(new)))
    res = lua.eval('{ filters.fn(nil, "CHAT_MSG_SAY", "hello", "Bob") }')
    r.append(check("link: a normal line passes unchanged", len(res) == 1 and res[1] is False))
    lua.execute("secret = true")
    res = lua.eval('{ filters.fn(nil, "CHAT_MSG_SAY", "[Warcraft Lore: Thrall]", "Bob") }')
    r.append(check("link: a secret message is left alone", len(res) == 1))
    lua.execute('secret = false; hook("garrmission:wcl", "|cff8b6cd6|Hgarrmission:wcl|h[Warcraft Lore: Thrall]|h|r")')
    r.append(check("link: click opens the story (lowest NPC ID)", lua.eval("shown[1]") == 10))
    lua.execute('hook("garrmission:12:34", "x"); hook("item:1", "[Warcraft Lore: Thrall]")')
    r.append(check("link: other links are ignored", lua.eval("#shown") == 1))
    lua.execute('shift = true; hook("garrmission:wcl", "|Hgarrmission:wcl|h[Warcraft Lore: Gazlowe]|h")')
    r.append(check("link: shift-click passes it on", lua.eval("inserted[2]") == "[Warcraft Lore: Gazlowe]"))

    # --- Both TOCs load the file
    for toc in ("WarcraftLore.toc", "WarcraftLore_Vanilla.toc"):
        r.append(check(f"{toc} lists ChatLinks.lua", "ChatLinks.lua" in (ADDON / toc).read_text(encoding="utf-8")))

    print(f"\n{sum(r)}/{len(r)} passed")
    return 0 if all(r) else 1


if __name__ == "__main__":
    sys.exit(main())
