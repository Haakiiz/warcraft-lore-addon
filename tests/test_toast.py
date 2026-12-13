"""The alert pill (Toast.lua) in Lua 5.1 via lupa with a fake client: a click on the pill always
opens the named veteran, the "+N more" button opens (never toggles) the Veterans list for the
current zone, and SetMore also reaches a pill that is still waiting in the queue.

Usage: python tests/test_toast.py   (needs: pip install lupa)
"""

from pathlib import Path

import lupa.lua51 as lupa

ADDON = Path(__file__).resolve().parent.parent / "WarcraftLore"

STUBS = """
local noop = function() end
local function newObj(kind)
    local o = { kind = kind, scripts = {}, shown = true, children = {} }
    local methods = {
        SetScript = function(self, n, f) self.scripts[n] = f end,
        Show = function(self) self.shown = true end,
        Hide = function(self) self.shown = false end,
        IsShown = function(self) return self.shown end,
        SetText = function(self, t) self.text = t end,
        IsMouseOver = function() return false end,
        GetPoint = function() return "TOP", nil, "TOP", 0, 0 end,
        CreateTexture = function(self) return newObj("Texture") end,
        CreateFontString = function(self) return newObj("FontString") end,
    }
    return setmetatable(o, { __index = function(_, k) return methods[k] or (k:match("^%u") and noop or nil) end })
end
frames = {}
CreateFrame = function(kind, name, parent)
    local f = newObj(kind)
    frames[#frames + 1] = f
    return f
end
UIParent = newObj("Frame")
WarcraftLoreDB = {}
opened, browserCalls, guardErrors = {}, {}, {}
zoneName = "Orgrimmar"
local Style = { COL = setmetatable({}, { __index = function() return { 1, 1, 1 } end }),
    text = function() return newObj("FontString") end,
    outline = function() return { newObj("Texture") } end }
ns = {
    L = setmetatable({}, { __index = function(_, k) return k end }), 
    Style = Style,
    FeatureOff = function() return false end,
    Guard = function(key, label, fn)
        return function(...)
            local ok, err = pcall(fn, ...)
            if not ok then guardErrors[#guardErrors + 1] = tostring(err) end
        end
    end,
    GamesLabel = function() return "WC3" end,
    GamesInOrder = function() return { "WC3" } end,
    GameRGB = function() return 1, 1, 1 end,
    UI = { ShowEntry = function(id) opened[#opened + 1] = id end },
    Browser = {
        Toggle = function() browserCalls[#browserCalls + 1] = "toggle" end,
        ShowZone = function(z) browserCalls[#browserCalls + 1] = "zone:" .. tostring(z) end,
    },
}
ns.Compat = {
    FONT_TITLE = "t", FONT_BODY = "b",
    RegisterClicks = function(b) b.clicksRegistered = true end, ApplyCircleMask = noop, SetBlendMode = noop, SetUnitPortrait = function() return false end,
    CreatePulse = function() return { Play = noop, Stop = noop } end,
    Now = function() return 1000 end,
    IsShiftDown = function() return false end,
    GetZoneName = function() return zoneName end,
}
"""


def check(name, cond, detail=""):
    print(("ok   " if cond else "FAIL ") + name + (f"  ({detail})" if detail and not cond else ""))
    return cond


def main():
    lua = lupa.LuaRuntime(unpack_returned_tuples=True)
    lua.execute(STUBS)
    lua.eval("function(src) assert(loadstring(src, 'Toast.lua'))('WarcraftLore', ns) end")(
        (ADDON / "Toast.lua").read_text(encoding="utf-8"))
    ev = lua.eval
    lua.execute("E = function(n) return { name = 'V' .. n } end")
    r = []

    # Pill with "+N more": the pill opens the named veteran; the +N button opens the zone list.
    lua.execute("ns.Toast.Show(101, E(101), 'Alpha', nil, 2)")
    lua.execute("""
        pill, more = nil, nil
        for _, f in ipairs(frames) do
            if f.kind == 'Button' and f.scripts.OnClick then
                if f.scripts.OnUpdate then pill = f else more = more or f end
            end
        end
    """)
    r.append(check("pill and +N button exist", ev("pill ~= nil and more ~= nil")))
    # Without RegisterClicks, OnClick never fires in the Forever client.
    r.append(check("every clickable button registers for clicks", ev("""(function()
        for _, f in ipairs(frames) do
            if f.kind == 'Button' and f.scripts.OnClick and not f.clicksRegistered then return false end
        end
        return true
    end)()""") is True))
    r.append(check("+N button shown with a count", ev("more.shown") is True and ev("pill.moreText.text") == "+2 more"))
    lua.execute("markedMet = {}; ns.MarkMet = function(id) markedMet[#markedMet + 1] = id end")
    lua.execute("pill.scripts.OnClick(pill, 'LeftButton')")
    r.append(check("pill click opens the named veteran even with +N more",
                   ev("#opened") == 1 and ev("opened[1]") == 101 and ev("#browserCalls") == 0))
    r.append(check("left-click on the pill marks the veteran as met",
                   ev("#markedMet") == 1 and ev("markedMet[1]") == 101))

    lua.execute("ns.Toast.Show(102, E(102), 'Beta', nil, 3)")
    lua.execute("""
        browserCalls = {}
        more.scripts.OnClick(more, 'LeftButton')
        more.scripts.OnClick(more, 'LeftButton')
    """)
    r.append(check("+N button opens the list for the current zone, twice (never toggles)",
                   ev("#browserCalls") == 2 and ev("browserCalls[1]") == "zone:Orgrimmar"
                   and ev("browserCalls[2]") == "zone:Orgrimmar"))
    lua.execute("browserCalls = {}; zoneName = nil; more.scripts.OnClick(more, 'LeftButton')")
    r.append(check("unknown zone still opens the list", ev("browserCalls[1]") == "zone:nil"))

    # SetMore on a pill that is still waiting in the queue (3 pills on screen at most).
    lua.execute("""
        for i = 201, 204 do ns.Toast.Show(i, E(i), 'N' .. i) end
        ns.Toast.SetMore(204, 5)
        ns.Toast.SetMore(201, 1)
    """)
    lua.execute("""
        moreTexts = {}
        for _, f in ipairs(frames) do
            if f.moreText and f.moreText.text then moreTexts[#moreTexts + 1] = f.moreText.text end
        end
    """)
    lua.execute("""
        waiting = nil
        for _, f in ipairs(frames) do
            if f.npcID == 204 then waiting = f end
        end
    """)
    r.append(check("queued pill is not on screen yet", ev("waiting") is None))
    lua.execute("""
        for _, f in ipairs(frames) do
            if f.npcID == 201 or f.npcID == 202 then f.scripts.OnClick(f, 'RightButton') end
        end
        for _, f in ipairs(frames) do
            if f.npcID == 204 and not f.pool then waiting = f end
        end
    """)
    r.append(check("right-click (dismiss) marks the veteran as met too",
                   ev("markedMet[2]") == 201 and ev("markedMet[3]") == 202))
    r.append(check("queued pill shows +5 more once it appears",
                   ev("waiting ~= nil") and ev("waiting.moreText.text") == "+5 more" and ev("waiting.moreBtn.shown") is True))

    # Click handlers run inside ns.Guard: an error in the lore window or the list never escapes.
    lua.execute("""
        ns.UI.ShowEntry = function() error("boom") end
        ns.Browser.ShowZone = function() error("boom") end
        guardErrors = {}
    """)
    r.append(check("pill click error is caught by the guard",
                   ev("pcall(pill.scripts.OnClick, pill, 'LeftButton')") is True and ev("#guardErrors") == 1))
    r.append(check("+N click error is caught by the guard",
                   ev("pcall(more.scripts.OnClick, more, 'LeftButton')") is True and ev("#guardErrors") == 2))

    # Achievement banner: left-click opens the Lore Journal and hides the banner, right-click only hides it.
    lua.execute("""
        journalShown = 0
        ns.Journal = { Show = function() journalShown = journalShown + 1 end }
        ns.Toast.ShowAchievement('First Contact', 1)
        banner = nil
        for _, f in ipairs(frames) do if f.kind == 'Button' and f.scripts.OnUpdate then banner = f end end
    """)
    r.append(check("achievement banner is shown", ev("banner ~= nil and banner.shown == true")))
    lua.execute("banner.scripts.OnClick(banner, 'RightButton')")
    r.append(check("banner right-click hides it without opening the journal",
                   ev("banner.shown") is False and ev("journalShown") == 0))
    lua.execute("ns.Toast.ShowAchievement('First Contact', 1); banner.scripts.OnClick(banner, 'LeftButton')")
    r.append(check("banner left-click opens the journal and hides the banner",
                   ev("journalShown") == 1 and ev("banner.shown") is False))

    print(f"\n{sum(r)}/{len(r)} passed")
    raise SystemExit(0 if all(r) else 1)


if __name__ == "__main__":
    main()
