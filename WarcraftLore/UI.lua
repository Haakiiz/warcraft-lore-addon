-- UI.lua – the lore window: violet frame with turquoise vines, a round portrait
-- with a glow in the game's color (a live 3D model of the NPC), and "Through the ages" with one row per game.

local ADDON_NAME, ns = ...
local C = ns.Compat
local L = ns.L

local UI = {}
ns.UI = UI

local TEX = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Textures\\"
local PORTRAITS = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Portraits\\"
local QUESTION_MARK = "Interface\\Icons\\INV_Misc_QuestionMark"

local S = ns.Style
local COL, solid, text, box, badge = S.COL, S.solid, S.text, S.box, S.badge
local BAND, PAD, HEADER = S.BAND, S.PAD, S.HEADER
local END = S.END

local W, H = 460, 580      -- window size
local RING = 96            -- portrait ring size
local MODEL = 60           -- 3D model size (the cover texture rounds it off)
local INNER_W = W - 2 * BAND
local CONTENT_W = INNER_W - 2 * PAD

-------------------------------------------------------------------- the window
local frame, nameText, placeText, idText, metBadge, portrait, portraitRing, portraitModel, portraitCover
local expectedNPC         -- NPC the 3D model was asked for; a load event for any other NPC is ignored
local shownEntry          -- data entry behind shownNPC
local shownNPC            -- NPC ID the lore window currently shows (nil for messages)
local shownMemorial       -- memorial key the window shows (nil unless ShowMemorial opened it)
local ringParts = {}
local headerBadges = {}
local badgeCount = 0       -- game badges currently shown (the MET badge follows them)
local function notifyBrowser()   -- tells the veterans list which row to highlight
    if ns.Browser then
        ns.Browser.RefreshSelection()
    end
end
local docked = false       -- true while the window sits next to the browser instead of at its saved spot
local scroll, content
local gameBoxes, sections = {}, {}
local relatedBlock         -- "Related" section with one clickable row per related veteran
local agesHeader, booksHeader   -- "Through the ages" / "In the books" headings
local booksBlock
local sourcesBlock        -- "Sources": one clickable row per address (click: copy box)
local bookRows = {}      -- compact one-line rows, one per book appearance
local navHistory = {}    -- stack of { kind = "npc"|"memorial", id = ..., key = ..., name = ... }
local MAX_HISTORY = 30
local backButton, headerTitle, innerFrame

local function savePosition()
    local point, _, relativePoint, x, y = frame:GetPoint(1)
    WarcraftLoreDB.pos = { point = point, relativePoint = relativePoint, x = x, y = y }
    docked = false -- dragged by hand: this is its own spot now
end

local function applyPosition()
    frame:ClearAllPoints()
    docked = false
    local pos = WarcraftLoreDB.pos
    if type(pos) == "table" and pos.point then
        frame:SetPoint(pos.point, UIParent, pos.relativePoint or pos.point, pos.x or 0, pos.y or 0)
    else
        frame:SetPoint("CENTER", UIParent, "CENTER", 0, 40)
    end
end

function UI.ResetPosition()
    WarcraftLoreDB.pos = nil
    if frame then
        applyPosition()
    end
end

local function buildPortrait(inner)
    local holder = CreateFrame("Frame", nil, inner)
    holder:SetSize(RING, RING)
    holder:SetPoint("TOPLEFT", PAD - 6, -(HEADER + 8))

    -- Shift-click on the portrait links the shown veteran in chat.
    holder:EnableMouse(true)
    holder:SetScript("OnMouseUp", function()
        if shownNPC and ns.ChatLinks and C.IsShiftDown() then
            ns.ChatLinks.Insert(ns.NPCS[shownNPC])
        end
    end)
    -- Taking the mouse must not stop the window being dragged by its portrait.
    holder:RegisterForDrag("LeftButton")
    holder:SetScript("OnDragStart", function() frame:StartMoving() end)
    holder:SetScript("OnDragStop", function()
        frame:StopMovingOrSizing()
        savePosition()
    end)

    portrait = holder:CreateTexture(nil, "ARTWORK")
    portrait:SetSize(58, 58)
    portrait:SetPoint("CENTER")
    C.ApplyCircleMask(portrait, TEX .. "CircleMask")

    -- Live 3D model of the NPC, framed on the face. Models cannot be masked, so a cover frame
    -- above it (a square in the window color with a round hole) gives the round crop.
    portraitModel = C.CreateCreatureModel(holder, function(model)
        -- the model is ready: the flat portrait behind it turns into a dark disc
        if not (expectedNPC and model and model.wclNPC == expectedNPC) then
            return
        end
        portrait:SetTexCoord(0, 1, 0, 1)
        portrait:SetColorTexture(COL.inner[1], COL.inner[2], COL.inner[3], 1)
    end)
    local coverFrame = CreateFrame("Frame", nil, holder)
    coverFrame:SetAllPoints()
    coverFrame:SetFrameLevel(holder:GetFrameLevel() + 2)
    portraitCover = coverFrame:CreateTexture(nil, "ARTWORK")
    portraitCover:SetTexture(TEX .. "PortraitCover")
    portraitCover:SetVertexColor(COL.inner[1], COL.inner[2], COL.inner[3])   -- the texture is white
    portraitCover:SetSize(64, 64)
    portraitCover:SetPoint("CENTER")
    portraitCover:Hide()
    if portraitModel then
        portraitModel:SetSize(MODEL, MODEL)
        portraitModel:SetPoint("CENTER")
        portraitModel:SetFrameLevel(holder:GetFrameLevel() + 1)
        portraitModel:Hide()
    end

    -- The ring and its glow sit on the top frame, above the cover.
    local ringFrame = CreateFrame("Frame", nil, holder)
    ringFrame:SetAllPoints()
    ringFrame:SetFrameLevel(holder:GetFrameLevel() + 3)
    for i = 1, 4 do
        local t = ringFrame:CreateTexture(nil, "BORDER")
        t:SetTexture(TEX .. "RingGlow")
        ringParts[i] = t
    end
    portraitRing = ringFrame:CreateTexture(nil, "OVERLAY")
    portraitRing:SetPoint("CENTER")
    if S.IsWC2() then -- the riveted gold ring; its hole is about 73 % of its width
        portraitRing:SetTexture(TEX .. "Wc2PortraitRing")
        portraitRing:SetSize(80, 80)
    else
        portraitRing:SetTexture(TEX .. "RingThin")
        portraitRing:SetSize(66, 66)
        portraitRing:SetVertexColor(COL.violet[1], COL.violet[2], COL.violet[3])
    end

    local x0 = PAD - 6 + RING + 8
    local wText = INNER_W - x0 - PAD
    nameText = text(inner, C.FONT_TITLE, 22, COL.title)
    nameText:SetPoint("TOPLEFT", x0, -(HEADER + 18))
    nameText:SetWidth(wText)
    nameText:SetWordWrap(false)
    placeText = text(inner, C.FONT_BODY, 11, COL.text)
    placeText:SetPoint("TOPLEFT", nameText, "BOTTOMLEFT", 0, -6)
    placeText:SetWidth(wText)
    idText = text(inner, C.FONT_BODY, 11, COL.muted)
    idText:SetPoint("TOPLEFT", placeText, "BOTTOMLEFT", 0, -3)
    -- Green "MET" badge after the game badges: a small filled square and the word.
    metBadge = box(inner)
    metBadge:SetHeight(16)
    metBadge.square = solid(metBadge, "ARTWORK", COL.met)
    metBadge.square:SetSize(5, 5)
    metBadge.square:SetPoint("LEFT", 8, 0)
    metBadge.label = text(metBadge, C.FONT_BODY, 10, COL.met)
    metBadge.label:SetPoint("LEFT", 18, 0)
    metBadge.label:SetJustifyV("MIDDLE")
    metBadge.label:SetText(L["MET"])
    metBadge:SetColors(COL.met, 0.12, COL.met, 1)
    metBadge:EnableMouse(true)
    metBadge:SetScript("OnEnter", function(self)
        local summary = shownMemorial and ns.VisitSummary and ns.VisitSummary(shownMemorial)
            or (ns.MetSummary and shownNPC and ns.MetSummary(shownNPC))
        if summary then
            C.ShowTooltip(self, "ANCHOR_BOTTOM", { { summary, 1, 1, 1, true } })
        end
    end)
    metBadge:SetScript("OnLeave", function() C.HideTooltip() end)
    metBadge:SetWidth(math.floor(18 + metBadge.label:GetStringWidth() + 8))
    metBadge:Hide()

    for i = 1, 6 do
        local b = badge(inner)
        if i == 1 then
            b:SetPoint("TOPLEFT", idText, "BOTTOMLEFT", 0, -6)
        else
            b:SetPoint("LEFT", headerBadges[i - 1], "RIGHT", 6, 0)
        end
        b:Hide()
        headerBadges[i] = b
    end
end

-- Splits the ring between the games: whole ring for one, halves for two, quarters for more.
local function setRing(colors, alpha)
    for _, t in ipairs(ringParts) do
        t:ClearAllPoints()
        t:Hide()
    end
    local n = #colors
    local h = RING / 2
    local layout
    if n <= 1 then
        layout = { { "TOPLEFT", RING, RING, 0, 1, 0, 1 } }
    elseif n == 2 then
        layout = { { "TOPLEFT", h, RING, 0, 0.5, 0, 1 }, { "TOPRIGHT", h, RING, 0.5, 1, 0, 1 } }
    else
        layout = { { "TOPLEFT", h, h, 0, 0.5, 0, 0.5 }, { "TOPRIGHT", h, h, 0.5, 1, 0, 0.5 },
                   { "BOTTOMRIGHT", h, h, 0.5, 1, 0.5, 1 }, { "BOTTOMLEFT", h, h, 0, 0.5, 0.5, 1 } }
    end
    for i, L in ipairs(layout) do
        local t = ringParts[i]
        local c = colors[((i - 1) % math.max(n, 1)) + 1] or COL.dim
        t:SetPoint(L[1])
        t:SetSize(L[2], L[3])
        t:SetTexCoord(L[4], L[5], L[6], L[7])
        t:SetVertexColor(c[1], c[2], c[3], alpha or 1)
        t:Show()
    end
end

-- The 2D portrait is always set first; it stays as the fallback and is only replaced by a dark
-- disc once the 3D model really loaded. Models that never load (unknown creature, API missing
-- or erroring) leave the 2D portrait visible.
local function setPortrait(entry, unit, npcID)
    portrait:SetTexCoord(0, 1, 0, 1)
    local custom = entry and entry.portrait and entry.portrait ~= ""
    if custom then
        portrait:SetTexture(PORTRAITS .. entry.portrait)
    elseif unit and C.SetUnitPortrait(portrait, unit) then
        -- WoW's own portrait of the NPC
    else
        portrait:SetTexture(QUESTION_MARK)
        portrait:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    end
    expectedNPC = nil
    if not portraitModel then
        return
    end
    if not npcID or custom then -- a portrait the player added wins over the 3D model
        portraitModel:Hide()
        portraitCover:Hide()
        return
    end
    expectedNPC = npcID
    portraitModel:Show()
    portraitCover:Show()
    if C.SetCreatureModel(portraitModel, npcID, unit) then
        portrait:SetTexCoord(0, 1, 0, 1)
        portrait:SetColorTexture(COL.inner[1], COL.inner[2], COL.inner[3], 1)
    end
end

-------------------------------------------------------------------- scrolling content
-- WC2: sections are a centered title between gold lines over a parchment panel with dark ink;
-- the title band is taller than the classic label line, and rows of the Related and Sources
-- blocks start under it.
local SECTION_TOP = 22     -- classic; UI.Init sets the WC2 value
local PANEL_PAD = 10       -- text inset inside a parchment panel

local function gameBox(i)
    if gameBoxes[i] then
        return gameBoxes[i]
    end
    local wc2 = S.IsWC2()
    local b = wc2 and S.parchment(content) or box(content)
    b:SetWidth(CONTENT_W)
    b.bar = solid(b, "ARTWORK", COL.violet)
    b.bar:SetPoint("TOPLEFT", wc2 and 3 or 0, wc2 and -3 or 0)
    b.bar:SetPoint("BOTTOMLEFT", wc2 and 3 or 0, wc2 and 3 or 0)
    b.bar:SetWidth(4)
    b.badge = badge(b)
    b.badge:SetPoint("TOPLEFT", 12, -8)
    b.icon = b:CreateTexture(nil, "ARTWORK")
    b.icon:SetSize(18, 18)
    b.icon:SetPoint("TOPRIGHT", -8, -9)
    b.title = text(b, C.FONT_BODY, 12)
    b.title:SetPoint("LEFT", b.badge, "RIGHT", 8, 0)
    b.title:SetPoint("RIGHT", b.icon, "LEFT", -6, 0)
    b.title:SetJustifyV("MIDDLE")
    b.title:SetWordWrap(false)
    b.body = text(b, C.FONT_BODY, 11, COL.text)
    b.body:SetPoint("TOPLEFT", 12, -30)
    b.body:SetWidth(CONTENT_W - 22)
    b.body:SetSpacing(2)
    gameBoxes[i] = b
    return b
end

local onStoryLinkClick, onStoryLinkEnter, onStoryLinkLeave

local function newSection()
    local s = CreateFrame("Frame", nil, content)
    s:SetWidth(CONTENT_W)
    if S.IsWC2() then
        s.label = S.sectionTitle(s, -4, 14)
        s.panel = S.parchment(s)
        s.panel:SetPoint("TOPLEFT", 0, -SECTION_TOP)
        s.panel:SetPoint("BOTTOMRIGHT", 0, 0)
        s.panel:Hide()
        s.body = text(s.panel, C.FONT_BODY, 12, S.INK)
        s.body:SetPoint("TOPLEFT", PANEL_PAD + 2, -PANEL_PAD)
        s.body:SetWidth(CONTENT_W - 2 * PANEL_PAD - 4)
        s.body:SetSpacing(3)
        C.EnableHyperlinks(s.panel, onStoryLinkClick, onStoryLinkEnter, onStoryLinkLeave)
        return s
    end
    s.line = solid(s, "BORDER", COL.divider)
    s.line:SetPoint("TOPLEFT"); s.line:SetPoint("TOPRIGHT"); s.line:SetHeight(1)
    s.label = text(s, C.FONT_BODY, 10, COL.violet)
    s.label:SetPoint("TOPLEFT", 0, -8)
    s.body = text(s, C.FONT_BODY, 11, COL.text)
    s.body:SetPoint("TOPLEFT", 0, -24)
    s.body:SetWidth(CONTENT_W)
    s.body:SetSpacing(2)
    C.EnableHyperlinks(s, onStoryLinkClick, onStoryLinkEnter, onStoryLinkLeave)
    return s
end

-- Sets a section's title; in WC2 the gold lines are sized to the text.
local function setLabel(s, label)
    if s.label.lines then
        S.setSectionTitle(s.label, label, CONTENT_W)
    else
        s.label:SetText(label)
    end
end

local function section(i)
    if not sections[i] then
        sections[i] = newSection()
    end
    return sections[i]
end

local ROW_H = 20

-- One row in the Related block: name, game codes and zone; click to open that veteran.
local function relatedRow(i)
    local rows = relatedBlock.rows
    if rows[i] then
        return rows[i]
    end
    local r = CreateFrame("Button", nil, relatedBlock)
    r:SetSize(CONTENT_W, ROW_H)
    r:SetPoint("TOPLEFT", 0, -(SECTION_TOP + (i - 1) * ROW_H))
    r.hl = solid(r, "BACKGROUND", COL.violet, 0.14)
    r.hl:SetAllPoints()
    r.hl:Hide()
    r.label = text(r, C.FONT_BODY, 11, COL.text)
    r.label:SetPoint("LEFT", 6, 0)
    r.label:SetPoint("RIGHT", -6, 0)
    r.label:SetJustifyV("MIDDLE")
    r.label:SetWordWrap(false)
    C.RegisterClicks(r)
    r:SetScript("OnEnter", function(self) self.hl:Show() end)
    r:SetScript("OnLeave", function(self) self.hl:Hide() end)
    r:SetScript("OnClick", ns.Guard("window", L["the lore window"], function(self)
        UI.NavigateTo({ kind = "npc", id = self.group.id, entry = self.group.entry })
    end))
    rows[i] = r
    return r
end

local function fillRelated(groups)
    if not relatedBlock then
        relatedBlock = newSection()
        relatedBlock.body:Hide()
        relatedBlock.rows = {}
        setLabel(relatedBlock, L["RELATED"])
    end
    for _, r in ipairs(relatedBlock.rows) do r:Hide() end
    for i, g in ipairs(groups) do
        local r = relatedRow(i)
        r.group = g
        local line = S.HEX_TITLE .. (g.entry.name or "?") .. END .. "  " .. ns.CodesLabel(g.codes)
            .. "  " .. S.HEX_MUTED .. (g.entry.zone or "") .. END
        if ns.GroupMet(g) then
            line = line .. "  " .. S.HEX_MET .. L["met"] .. END
        end
        r.label:SetText(line)
        r:Show()
    end
    relatedBlock:SetHeight(SECTION_TOP + #groups * ROW_H + 2)
    return relatedBlock
end

-------------------------------------------------------------------- Met in / Sources
-- "%XX" -> the character, "_" -> space (for wiki page names in addresses).
local function unescape(s)
    s = s:gsub("_", " ")
    return (s:gsub("%%(%x%x)", function(h) return string.char(tonumber(h, 16)) end))
end

-- A short, readable name for a source address: "warcraft.wiki.gg · To Tame a Land",
-- "Wowhead · NPC 4949". Anything else shows its host and last path part.
function UI.SourceLabel(url)
    if type(url) ~= "string" then
        return "?"
    end
    local host, path = url:match("^%a+://([^/]+)/?(.*)$")
    if not host then
        return url
    end
    host = host:gsub("^www%.", "")
    local page = path:match("^wiki/(.+)$")
    if page then
        return host .. " · " .. unescape(page)
    end
    if host == "wowhead.com" then
        local kind, id = path:match("(%a+)=(%d+)")
        local names = { npc = "NPC", item = L["item"], quest = L["quest"], object = L["object"], spell = L["spell"] }
        if kind and id then
            return "Wowhead · " .. (names[kind] or kind) .. " " .. id
        end
        return "Wowhead"
    end
    local last = path:match("([^/]+)/?$")
    return last and (host .. " · " .. unescape(last)) or host
end

local MET_IN_MAX = 4

-- One line naming where the player met this character: the missions of every game appearance
-- (or the campaign when no mission is stored) in release order, each in its game's color, up to
-- MET_IN_MAX and then "+N more below". Book-only characters get their book titles. Returns the
-- label and the text, or nil when there is nothing to name.
function UI.MetIn(entry)
    local names, seen, bookNames = {}, {}, {}
    local function addName(list, name, code)
        if type(name) == "string" and name ~= "" and not seen[name] then
            seen[name] = true
            list[#list + 1] = "|cff" .. (ns.GAME_COLOR[code] or "e8dcb5") .. name .. END
        end
    end
    for _, app in ipairs(UI.Timeline(entry)) do
        if app.game == "BOOK" then
            addName(bookNames, app.campaign, "BOOK")
        elseif app.missions and #app.missions > 0 then
            for _, m in ipairs(app.missions) do addName(names, m, app.game) end
        else
            addName(names, app.campaign, app.game)
        end
    end
    local label = L["MET IN"]
    if #names == 0 then
        names, label = bookNames, L["READ ABOUT IN"]
    end
    if #names == 0 then
        return nil
    end
    local shown = {}
    for i = 1, math.min(#names, MET_IN_MAX) do shown[i] = names[i] end
    local line = table.concat(shown, S.HEX_MUTED .. " · " .. END)
    if #names > MET_IN_MAX then
        line = line .. "  " .. S.HEX_MUTED .. L["+%d more below"]:format(#names - MET_IN_MAX) .. END
    end
    return label, line
end

local SOURCE_ROW_H = 18

local function sourceRow(i)
    local rows = sourcesBlock.rows
    if rows[i] then
        return rows[i]
    end
    local r = CreateFrame("Button", nil, sourcesBlock)
    r:SetSize(CONTENT_W, SOURCE_ROW_H)
    r:SetPoint("TOPLEFT", 0, -(SECTION_TOP + (i - 1) * SOURCE_ROW_H))
    r.hl = solid(r, "BACKGROUND", COL.violet, 0.14)
    r.hl:SetAllPoints()
    r.hl:Hide()
    r.label = text(r, C.FONT_BODY, 11, COL.muted)
    r.label:SetPoint("LEFT", 4, 0)
    r.label:SetPoint("RIGHT", -4, 0)
    r.label:SetJustifyV("MIDDLE")
    r.label:SetWordWrap(false)
    C.RegisterClicks(r)
    r:SetScript("OnEnter", function(self)
        self.hl:Show()
        self.label:SetTextColor(COL.title[1], COL.title[2], COL.title[3])
    end)
    r:SetScript("OnLeave", function(self)
        self.hl:Hide()
        self.label:SetTextColor(COL.muted[1], COL.muted[2], COL.muted[3])
    end)
    -- Addons cannot open a web browser, so a click shows the address ready to copy.
    r:SetScript("OnClick", ns.Guard("window", L["the lore window"], function(self)
        if ns.Share and ns.Share.ShowLink then
            ns.Share.ShowLink(self.url)
        end
    end))
    rows[i] = r
    return r
end

local function fillSources(list)
    if not sourcesBlock then
        sourcesBlock = newSection()
        sourcesBlock.body:Hide()
        sourcesBlock.rows = {}
        setLabel(sourcesBlock, L["SOURCES"])
    end
    for _, r in ipairs(sourcesBlock.rows) do r:Hide() end
    for i, url in ipairs(list) do
        local r = sourceRow(i)
        r.url = url
        r.label:SetText(UI.SourceLabel(url))
        r:Show()
    end
    sourcesBlock:SetHeight(SECTION_TOP + #list * SOURCE_ROW_H + 2)
    return sourcesBlock
end

local function clearContent()
    for _, b in ipairs(gameBoxes) do b:Hide() end
    for _, s in ipairs(sections) do s:Hide() end
    if relatedBlock then relatedBlock:Hide() end
    if agesHeader then agesHeader:Hide() end
    if booksHeader then booksHeader:Hide() end
    if booksBlock then booksBlock:Hide() end
    if sourcesBlock then sourcesBlock:Hide() end
end

local function layout(blocks)
    local y = 0
    for _, blk in ipairs(blocks) do
        blk:ClearAllPoints()
        blk:SetPoint("TOPLEFT", content, "TOPLEFT", 0, -y)
        blk:Show()
        y = y + blk:GetHeight() + 10
    end
    content:SetHeight(math.max(10, y))
    scroll:SetVerticalScroll(0)
end

-- Year each game came out; books and Forsaken Kingdom (release year not confirmed) show none.
local GAME_YEAR = { WC1 = 1994, WC2 = 1995, BTDP = 1996, WC3 = 2002, TFT = 2003 }

-- WoW icon per kind of role; C.SetIconTexture falls back to the question mark when missing.
local ROLE_ICONS = {
    { "mention", "INV_Misc_Note_01" }, { "hero", "INV_Sword_27" }, { "playable", "INV_Sword_27" },
    { "quest", "INV_Scroll_03" }, { "cutscene", "INV_Misc_Map_01" },
}

local function roleIcon(app)
    if app.game == "BOOK" then
        return "INV_Misc_Book_09"
    end
    local role = (app.role or ""):lower()
    for _, r in ipairs(ROLE_ICONS) do
        if role:find(r[1], 1, true) then
            return r[2]
        end
    end
    return "INV_Misc_Map_01"
end

UI.GAME_YEAR = GAME_YEAR
UI.RoleIcon = roleIcon

-- The entry's appearances in release order (WC1 first, books last); ties keep data order.
function UI.Timeline(entry)
    local rank = {}
    for i, code in ipairs(ns.GAME_ORDER) do rank[code] = i end
    local list = {}
    for i, app in ipairs(entry.appearances or {}) do
        list[#list + 1] = { app = app, rank = rank[app.game] or 99, i = i }
    end
    table.sort(list, function(a, b)
        if a.rank ~= b.rank then return a.rank < b.rank end
        return a.i < b.i
    end)
    local out = {}
    for _, t in ipairs(list) do out[#out + 1] = t.app end
    return out
end

-- One row of "Through the ages": game badge and name, year, a role icon, the role and details.
-- Folded into the per-game boxes (instead of a summary on top of them) so each game says it once.
local function fillGameBox(b, app)
    local c = { ns.GameRGB(app.game) }
    local wc2 = S.IsWC2()
    local ink = wc2 and S.ink(c) or c
    if b.SetColors then
        b:SetColors(c, 0.07, c, 0.45)
    end
    b.bar:SetColorTexture(ink[1], ink[2], ink[3], 1)
    b.badge:Set(ns.GAME_SHORT[app.game] or app.game, c)
    local year = GAME_YEAR[app.game]
    local title = (ns.GAME_LONG[app.game] or app.game) .. (year and ("  " .. S.HEX_MUTED .. year .. END) or "")
    b.title:SetText(wc2 and S.Inkify(title) or title)
    b.title:SetTextColor(ink[1], ink[2], ink[3])
    if wc2 then
        b.body:SetTextColor(S.INK[1], S.INK[2], S.INK[3])
    end
    C.SetIconTexture(b.icon, "Interface\\Icons\\" .. roleIcon(app), QUESTION_MARK)
    local lines = {}
    if app.role and app.role ~= "" then
        lines[#lines + 1] = app.role
    end
    if app.campaign and app.campaign ~= "" then
        lines[#lines + 1] = S.HEX_MUTED .. L["Campaign"] .. END .. "  " .. app.campaign
    end
    if app.missions and #app.missions > 0 then
        local label = #app.missions == 1 and L["Mission"] or L["Missions"]
        lines[#lines + 1] = S.HEX_MUTED .. label .. END .. "  " .. table.concat(app.missions, ", ")
    end
    local body = table.concat(lines, "\n")
    b.body:SetText(wc2 and S.Inkify(body) or body)
    b:SetHeight(30 + b.body:GetStringHeight() + 10)
end

-------------------------------------------------------------------- story cross-links & back history
local LINK_COLOR_WC2 = "|cff183d73"      -- deep royal-blue ink on parchment
local LINK_COLOR_CLASSIC = "|cffc4a8ff"  -- light violet on dark background

local TITLE_PREFIXES = {
    "High Overlord ", "High Priestess ", "High Tinker ", "High Explorer ", "High Inquisitor ",
    "High Priest ", "Grand Crusader ", "Scarlet Commander ", "Master Apothecary ", "Fleet Master ",
    "Ranger Lord ", "Arch Druid ", "Archdruid ", "Archmage ", "Archbishop ", "Highlord ",
    "Warchief ", "Princess ", "General ", "Marshal ", "Magistrate ", "Executor ", "Innkeeper ",
    "Apothecary ", "Craftsman ", "Wharfmaster ", "Mekgineer ", "Watcher ", "Brother ", "Advisor ",
    "Huntress ", "Keeper ", "Doctor ", "Master ", "Prince ", "Major ", "Count ", "Chief ",
    "Baron ", "Grunt ", "Lady ", "Lord ", "King ", "Sir ",
}

local STOP_FIRST = {
    storm = true, black = true, green = true, silver = true, shadow = true, blood = true,
    frost = true, light = true, stone = true, iron = true, night = true, grand = true,
    elder = true, first = true, watch = true, scout = true, guard = true, image = true,
    shade = true, scarlet = true, dark = true, young = true, great = true,
}

local linkIndex -- { byFirst = { [word] = { { lower, len, target }, ... } } }

function UI.ResetLinkIndex()
    linkIndex = nil
end

local function stripTitle(name)
    for _, pre in ipairs(TITLE_PREFIXES) do
        if name:sub(1, #pre) == pre and #name - #pre >= 4 then
            return name:sub(#pre + 1)
        end
    end
    return nil
end

local function buildLinkIndex()
    if linkIndex then
        return linkIndex
    end
    local exact = {}        -- lower phrase -> { target, prio }
    local firstCounts = {}  -- lower first word -> count across distinct targets
    local firstOwner = {}   -- lower first word -> { target, prio }

    local function register(phrase, target, prio)
        if type(phrase) ~= "string" or #phrase < 4 then
            return
        end
        local low = phrase:lower()
        local cur = exact[low]
        if not cur or prio < cur.prio then
            exact[low] = { target = target, prio = prio }
        end
    end

    local function noteFirst(phrase, target, prio)
        local w = phrase:match("^([%a']+)")
        if not w or #w < 5 then
            return
        end
        local low = w:lower()
        if STOP_FIRST[low] then
            return
        end
        local prev = firstOwner[low]
        if not prev then
            firstOwner[low] = { target = target, prio = prio }
            firstCounts[low] = 1
        elseif prev.target.kind ~= target.kind or prev.target.id ~= target.id or prev.target.key ~= target.key then
            firstCounts[low] = (firstCounts[low] or 1) + 1
        end
    end

    -- 1) Veterans (lowest npcID wins for determinism, matching ChatLinks).
    local npcIDs = {}
    for id in pairs(ns.NPCS or {}) do npcIDs[#npcIDs + 1] = id end
    table.sort(npcIDs)
    for _, id in ipairs(npcIDs) do
        local e = ns.NPCS[id]
        if type(e) == "table" and type(e.name) == "string" and e.name ~= "" then
            local target = { kind = "npc", id = id }
            register(e.name, target, 1)
            local stripped = stripTitle(e.name)
            if stripped then
                register(stripped, target, 1)
                noteFirst(stripped, target, 1)
            else
                noteFirst(e.name, target, 1)
            end
        end
    end

    -- 2) Memorials: single-person memorials (prio 2) before History of Warcraft books (prio 3).
    local memKeys = {}
    for k in pairs(ns.MEMORIALS or {}) do memKeys[#memKeys + 1] = k end
    table.sort(memKeys, function(a, b)
        local ea, eb = ns.MEMORIALS[a], ns.MEMORIALS[b]
        local oa, ob = (ea and ea.order) or 999, (eb and eb.order) or 999
        if oa ~= ob then return oa < ob end
        return a < b
    end)
    for _, k in ipairs(memKeys) do
        local e = ns.MEMORIALS[k]
        if type(e) == "table" and type(e.honors) == "table" then
            local prio = (e.kind ~= "book" or #e.honors == 1) and 2 or 3
            local target = { kind = "memorial", key = k }
            for _, h in ipairs(e.honors) do
                if type(h) == "string" and h ~= "" then
                    register(h, target, prio)
                    local stripped = stripTitle(h)
                    if stripped then
                        register(stripped, target, prio)
                        noteFirst(stripped, target, prio)
                    else
                        noteFirst(h, target, prio)
                    end
                end
            end
        end
    end

    -- Add unique first names (e.g. "Sylvanas", "Tyrande", "Arthas", "Uther") when unambiguous.
    for low, count in pairs(firstCounts) do
        if count == 1 and not exact[low] then
            local info = firstOwner[low]
            exact[low] = { target = info.target, prio = info.prio + 3 }
        end
    end

    local byFirst = {}
    for low, info in pairs(exact) do
        local fw = low:match("^([%a']+)")
        if fw then
            local list = byFirst[fw]
            if not list then
                list = {}
                byFirst[fw] = list
            end
            list[#list + 1] = { lower = low, len = #low, target = info.target }
        end
    end
    for _, list in pairs(byFirst) do
        table.sort(list, function(a, b) return a.len > b.len end)
    end
    linkIndex = { byFirst = byFirst }
    return linkIndex
end

local function isSelfTarget(target, selfNPC, selfMemorial)
    if target.kind == "npc" and selfNPC then
        if target.id == selfNPC then
            return true
        end
        local g = ns.VeteranOf and ns.VeteranOf(selfNPC)
        if g and g.idSet and g.idSet[target.id] then
            return true
        end
    elseif target.kind == "memorial" and selfMemorial and target.key == selfMemorial then
        return true
    end
    return false
end

-- Turns names of other known veterans and memorials inside a story into clickable WoW hyperlinks.
function UI.LinkifyStory(story, selfNPC, selfMemorial)
    if type(story) ~= "string" or story == "" then
        return story
    end
    local byFirst = buildLinkIndex().byFirst
    local lowStory = story:lower()
    local color = S.IsWC2() and LINK_COLOR_WC2 or LINK_COLOR_CLASSIC
    local out, i, n = {}, 1, #story
    while i <= n do
        local ws, we = lowStory:find("[%a']+", i)
        if not ws then
            out[#out + 1] = story:sub(i)
            break
        end
        if ws > i then
            out[#out + 1] = story:sub(i, ws - 1)
        end
        local word = lowStory:sub(ws, we)
        local cands = byFirst[word]
        -- Also try stripping possessive "'s" from the first word (e.g. "Thrall's").
        if not cands and word:sub(-2) == "'s" then
            cands = byFirst[word:sub(1, -3)]
        end
        local matched
        if cands then
            for _, c in ipairs(cands) do
                local endPos = ws + c.len - 1
                if endPos <= n and lowStory:sub(ws, endPos) == c.lower then
                    local nextCh = endPos < n and lowStory:sub(endPos + 1, endPos + 1) or ""
                    if not nextCh:match("%a") then
                        matched = c
                        break
                    end
                end
            end
        end
        if matched then
            local raw = story:sub(ws, ws + matched.len - 1)
            if isSelfTarget(matched.target, selfNPC, selfMemorial) then
                out[#out + 1] = raw
            else
                local link = matched.target.kind == "npc"
                    and ("wcl:npc:" .. tostring(matched.target.id))
                    or ("wcl:mem:" .. tostring(matched.target.key))
                out[#out + 1] = ("|H%s|h%s%s|r|h"):format(link, color, raw)
            end
            i = ws + matched.len
        else
            out[#out + 1] = story:sub(ws, we)
            i = we + 1
        end
    end
    return table.concat(out)
end

local function parseStoryLink(link)
    if type(link) ~= "string" then
        return nil
    end
    local kind, val = link:match("^wcl:(%a+):(.+)$")
    if kind == "npc" then
        local id = tonumber(val)
        local e = id and ns.NPCS and ns.NPCS[id]
        if e then return { kind = "npc", id = id, entry = e } end
    elseif kind == "mem" then
        local item = ns.MemorialOf and ns.MemorialOf(val)
        if item then return { kind = "memorial", key = val, item = item } end
    end
    return nil
end

local function currentNav()
    if shownNPC and shownEntry then
        return { kind = "npc", id = shownNPC, entry = shownEntry, name = shownEntry.name }
    elseif shownMemorial then
        local item = ns.MemorialOf and ns.MemorialOf(shownMemorial)
        return { kind = "memorial", key = shownMemorial, name = item and item.entry and item.entry.name or shownMemorial }
    end
    return nil
end

local function updateBackButton()
    if not backButton then
        return
    end
    if #navHistory > 0 then
        backButton:Show()
        if not S.IsWC2() and headerTitle then
            headerTitle:ClearAllPoints()
            headerTitle:SetPoint("LEFT", backButton, "RIGHT", 8, 0)
        end
    else
        backButton:Hide()
        if not S.IsWC2() and headerTitle and innerFrame then
            headerTitle:ClearAllPoints()
            headerTitle:SetPoint("LEFT", innerFrame, "TOPLEFT", PAD, -HEADER / 2)
        end
    end
end

local function clearHistory()
    for i = #navHistory, 1, -1 do
        navHistory[i] = nil
    end
    updateBackButton()
end

local navInProgress = false

function UI.NavigateTo(target)
    if not target then
        return
    end
    local cur = currentNav()
    if cur and (cur.kind ~= target.kind or cur.id ~= target.id or cur.key ~= target.key) then
        navHistory[#navHistory + 1] = cur
        if #navHistory > MAX_HISTORY then
            table.remove(navHistory, 1)
        end
    end
    navInProgress = true
    if target.kind == "npc" then
        local entry = target.entry or (ns.NPCS and ns.NPCS[target.id])
        if entry then
            UI.ShowEntry(target.id, entry, nil, nil, true)
        end
    elseif target.kind == "memorial" then
        UI.ShowMemorial(target.key, nil, true)
    end
    navInProgress = false
    updateBackButton()
end

function UI.GoBack()
    local prev = table.remove(navHistory)
    if not prev then
        updateBackButton()
        return false
    end
    navInProgress = true
    if prev.kind == "npc" then
        local entry = prev.entry or (ns.NPCS and ns.NPCS[prev.id])
        if entry then
            UI.ShowEntry(prev.id, entry, nil, nil, true)
        end
    elseif prev.kind == "memorial" then
        UI.ShowMemorial(prev.key, nil, true)
    end
    navInProgress = false
    updateBackButton()
    return true
end

function UI.HistoryDepth()
    return #navHistory
end

onStoryLinkClick = ns.Guard("window", L["the lore window"], function(_, link)
    local target = parseStoryLink(link)
    if target then
        UI.NavigateTo(target)
    end
end)

onStoryLinkEnter = function(self, link)
    local target = parseStoryLink(link)
    if not target then
        return
    end
    if target.kind == "npc" then
        local zone = target.entry.zone or ""
        local sub = zone ~= "" and (zone .. " · " .. L["Click to view"]) or L["Click to view"]
        C.ShowTooltip(self, "ANCHOR_CURSOR", { { target.entry.name, 1, 0.9, 0.6 }, { sub, 0.8, 0.8, 0.8 } })
    elseif target.kind == "memorial" then
        local entry = target.item.entry
        local honors = entry.kind == "book" and L["Tells of %s"] or L["Honors %s"]
        C.ShowTooltip(self, "ANCHOR_CURSOR", {
            { entry.name, 1, 0.9, 0.6 },
            { honors:format(ns.MemorialHonors(entry)), 0.8, 0.8, 0.8, true },
            { L["Click to view"], 0.6, 0.85, 1 },
        })
    end
end

onStoryLinkLeave = function()
    C.HideTooltip()
end

local function fillSection(s, label, body, color, linkSelf)
    setLabel(s, label)
    if s.panel then -- WC2: dark ink on parchment
        local rendered = S.Inkify(body)
        if linkSelf then
            rendered = UI.LinkifyStory(rendered, linkSelf.npc, linkSelf.memorial)
        end
        s.body:SetText(rendered)
        local c = color and S.ink(color) or S.INK
        s.body:SetTextColor(c[1], c[2], c[3])
        s.panel:Show()
        s:SetHeight(SECTION_TOP + PANEL_PAD + s.body:GetStringHeight() + PANEL_PAD + 2)
        return
    end
    local rendered = linkSelf and UI.LinkifyStory(body, linkSelf.npc, linkSelf.memorial) or body
    s.body:SetText(rendered)
    local c = color or COL.text
    s.body:SetTextColor(c[1], c[2], c[3])
    s:SetHeight(24 + s.body:GetStringHeight() + 2)
end

local function heading(label)
    local h = newSection()
    h.body:Hide()
    setLabel(h, label)
    h:SetHeight(h.panel and SECTION_TOP or 24)
    return h
end

local BOOK_ROW_H = 20

-- One block with a compact one-line row per book: icon, title and the role (cut off at the edge;
-- hover for the full text).
local function fillBooks(books)
    if not booksBlock then
        booksBlock = CreateFrame("Frame", nil, content)
        booksBlock:SetWidth(CONTENT_W)
    end
    for _, r in ipairs(bookRows) do r:Hide() end
    for i, app in ipairs(books) do
        local r = bookRows[i]
        if not r then
            r = CreateFrame("Frame", nil, booksBlock)
            r:SetSize(CONTENT_W, BOOK_ROW_H)
            r:SetPoint("TOPLEFT", 0, -(i - 1) * BOOK_ROW_H)
            r:EnableMouse(true)
            r.hl = solid(r, "BACKGROUND", COL.violet, 0.14)
            r.hl:SetAllPoints()
            r.hl:Hide()
            r.icon = r:CreateTexture(nil, "ARTWORK")
            r.icon:SetSize(14, 14)
            r.icon:SetPoint("LEFT", 4, 0)
            r.label = text(r, C.FONT_BODY, 11, COL.text)
            r.label:SetPoint("LEFT", r.icon, "RIGHT", 6, 0)
            r.label:SetPoint("RIGHT", -4, 0)
            r.label:SetJustifyV("MIDDLE")
            r.label:SetWordWrap(false)
            r:SetScript("OnEnter", function(self)
                self.hl:Show()
                if self.tip then
                    C.ShowTooltip(self, "ANCHOR_TOP", self.tip)
                end
            end)
            r:SetScript("OnLeave", function(self) self.hl:Hide(); C.HideTooltip() end)
            bookRows[i] = r
        end
        C.SetIconTexture(r.icon, "Interface\\Icons\\" .. roleIcon(app), QUESTION_MARK)
        local title = (app.campaign and app.campaign ~= "") and app.campaign or L["Book"]
        local role = app.role or ""
        r.label:SetText(S.HEX_TITLE .. title .. END .. (role ~= "" and ("  " .. S.HEX_MUTED .. role .. END) or ""))
        r.tip = { { title, 1, 1, 1 } }
        if role ~= "" then
            r.tip[2] = { role, 0.8, 0.8, 0.8, true }
        end
        if app.missions and #app.missions > 0 then
            r.tip[#r.tip + 1] = { (#app.missions == 1 and L["Chapter: %s"] or L["Chapters: %s"]):format(table.concat(app.missions, ", ")), 0.6, 0.6, 0.6, true }
        end
        r:Show()
    end
    booksBlock:SetHeight(#books * BOOK_ROW_H)
    return booksBlock
end

local function buildBackButton(inner)
    local b, enter, leave
    local labelText = "< " .. L["Back"]
    if S.IsWC2() then
        b = S.redButton(inner, 62, 18, labelText, 10)
        enter, leave = b:GetScript("OnEnter"), b:GetScript("OnLeave")
    else
        b = CreateFrame("Button", nil, inner)
        b:SetSize(62, 18)
        local edges = S.outline(b, 0, 1, COL.headerLine, "BORDER")
        local lbl = text(b, C.FONT_BODY, 10, COL.violet)
        lbl:SetPoint("CENTER", 0, 0)
        lbl:SetText(labelText)
        b.label = lbl
        enter = function()
            lbl:SetTextColor(COL.title[1], COL.title[2], COL.title[3])
            for _, e in ipairs(edges) do e:SetColorTexture(COL.violet[1], COL.violet[2], COL.violet[3], 1) end
        end
        leave = function()
            lbl:SetTextColor(COL.violet[1], COL.violet[2], COL.violet[3])
            for _, e in ipairs(edges) do e:SetColorTexture(COL.headerLine[1], COL.headerLine[2], COL.headerLine[3], 1) end
        end
        C.RegisterClicks(b)
    end
    local w = b.label and math.max(54, math.floor(b.label:GetStringWidth() + 16)) or 62
    b:SetWidth(w)
    b:SetPoint("LEFT", inner, "TOPLEFT", PAD - 4, -HEADER / 2)
    b:SetScript("OnClick", ns.Guard("window", L["the lore window"], function()
        UI.GoBack()
    end))
    b:SetScript("OnEnter", function(self)
        if enter then enter(self) end
        local prev = navHistory[#navHistory]
        if prev and prev.name then
            C.ShowTooltip(self, "ANCHOR_TOP", { { L["Back to %s"]:format(prev.name), 1, 1, 1 } })
        end
    end)
    b:SetScript("OnLeave", function(self)
        if leave then leave(self) end
        C.HideTooltip()
    end)
    b:Hide()
    return b
end

-------------------------------------------------------------------- init
function UI.Init()
    if frame then
        return
    end
    frame = CreateFrame("Frame", "WarcraftLoreFrame", UIParent)
    frame:SetSize(W, H)
    frame:SetFrameStrata("DIALOG")
    frame:SetClampedToScreen(true)
    frame:SetMovable(true)
    frame:EnableMouse(true)
    frame:RegisterForDrag("LeftButton")
    frame:SetScript("OnDragStart", frame.StartMoving)
    frame:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        savePosition()
    end)
    frame:SetScript("OnHide", function()
        clearHistory()
        notifyBrowser()
    end)
    frame:Hide()
    C.RegisterEscapeClose(frame)

    S.buildFrameArt(frame, W, H)
    local inner = S.buildInner(frame)
    innerFrame = inner
    local _, title = S.buildHeader(inner, L["Warcraft Lore"], function() frame:Hide() end)
    headerTitle = title
    backButton = buildBackButton(inner)
    buildPortrait(inner)
    if S.IsWC2() then
        SECTION_TOP = 28
        S.goldDivider(inner, -(HEADER + 8 + RING + 3))
    end

    scroll = CreateFrame("ScrollFrame", nil, inner)
    scroll:SetPoint("TOPLEFT", PAD, -(HEADER + 8 + RING + 6))
    scroll:SetPoint("BOTTOMRIGHT", -PAD, PAD)
    scroll:EnableMouseWheel(true)
    scroll:SetScript("OnMouseWheel", function(self, delta)
        local new = self:GetVerticalScroll() - delta * 30
        new = math.max(0, math.min(new, self:GetVerticalScrollRange()))
        self:SetVerticalScroll(new)
    end)
    content = CreateFrame("Frame", nil, scroll)
    content:SetSize(CONTENT_W, 10)
    scroll:SetScrollChild(content)

    applyPosition()
end

-- The green MET badge after the last game badge. Only for database entries you have met;
-- not met shows nothing.
local function setBadgeLabel(label)
    metBadge.label:SetText(label)
    metBadge:SetWidth(math.floor(18 + metBadge.label:GetStringWidth() + 8))
end

local function setMetBadge(npcID)
    local group = npcID and ns.VeteranOf(npcID)
    if not (group and ns.GroupMet(group)) then
        metBadge:Hide()
        return
    end
    setBadgeLabel(L["MET"])
    metBadge:ClearAllPoints()
    if badgeCount > 0 then
        metBadge:SetPoint("LEFT", headerBadges[badgeCount], "RIGHT", 6, 0)
    else
        metBadge:SetPoint("TOPLEFT", idText, "BOTTOMLEFT", 0, -6)
    end
    metBadge:Show()
end

-- Called when a veteran is met while the lore window already shows it.
function UI.RefreshMet(npcID)
    local group = ns.VeteranOf(npcID)
    if frame and frame:IsShown() and shownNPC and group and group.idSet[shownNPC] then
        npcID = shownNPC
        setMetBadge(npcID)
    end
end

-- The green badge of a memorial you have visited (same place as MET).
local function setVisitedBadge(key)
    if not ns.IsVisited(key) then
        metBadge:Hide()
        return
    end
    setBadgeLabel(L["VISITED"])
    metBadge:ClearAllPoints()
    if badgeCount > 0 then
        metBadge:SetPoint("LEFT", headerBadges[badgeCount], "RIGHT", 6, 0)
    else
        metBadge:SetPoint("TOPLEFT", idText, "BOTTOMLEFT", 0, -6)
    end
    metBadge:Show()
end

-- Called when a memorial is visited while the lore window already shows it.
function UI.RefreshVisited(key)
    if frame and frame:IsShown() and shownMemorial and shownMemorial == key then
        setVisitedBadge(key)
    end
end

-- The memorial the lore window shows right now (nil when closed or showing something else).
function UI.GetShownMemorial()
    if frame and frame:IsShown() then
        return shownMemorial
    end
    return nil
end

-- The NPC the lore window shows right now (nil when closed or showing a message).
function UI.GetShownNPC()
    if frame and frame:IsShown() then
        return shownNPC
    end
    return nil
end

-- Draws the open lore window again (e.g. after an import changed who is met). Does nothing
-- when the window is closed or shows a message.
function UI.RefreshOpen()
    if frame and frame:IsShown() and shownNPC and shownEntry then
        UI.ShowEntry(shownNPC, shownEntry, nil, nil, true)
    elseif frame and frame:IsShown() and shownMemorial then
        UI.ShowMemorial(shownMemorial, nil, true)
    end
end

-- The world map closed: a window raised above it goes back to the normal level.
-- DIALOG is the window's normal level, so it is set without reading the current one first
-- (Forever 1.60.1 can return GetFrameStrata as a secret value, which cannot be compared).
function UI.LowerWindow()
    if frame then
        frame:SetFrameStrata("DIALOG")
    end
end

function UI.IsShown()
    return frame ~= nil and frame:IsShown()
end

-- Places the window next to `dock` (8 px to its right, or to its left when there is no room).
-- The spot is not saved: opening the window any other way goes back to the saved position.
local function dockTo(dock)
    frame:ClearAllPoints()
    local right = dock:GetRight() or 0
    if right + 8 + W > UIParent:GetWidth() and (dock:GetLeft() or 0) - 8 - W >= 0 then
        frame:SetPoint("TOPRIGHT", dock, "TOPLEFT", -8, 0)
    else
        frame:SetPoint("TOPLEFT", dock, "TOPRIGHT", 8, 0)
    end
    docked = true
end

local function showHeader(name, place, npcID, badges)
    shownNPC = nil
    shownEntry = nil
    shownMemorial = nil
    metBadge:Hide()
    C.SetFont(nameText, C.FONT_TITLE, 22)
    nameText:SetText(name or "")
    placeText:SetText(place or "")
    idText:SetText(npcID and L["NPC ID %s"]:format(npcID) or "")
    badgeCount = math.min(#badges, #headerBadges)
    for i, b in ipairs(headerBadges) do
        local spec = badges[i]
        if spec then
            b:Set(spec[1], spec[2])
        else
            b:Hide()
        end
    end
end

-- The "Items in WoW" lines. Items that share a note (all of a boss's drops, say) become one line:
-- the names separated by commas, then the note with the count. An item with its own note keeps
-- its name, item ID and note. The groups keep the order of their first item.
function UI.ItemLines(list)
    local groups, byNote = {}, {}
    for _, item in ipairs(list or {}) do
        local note = item.note or ""
        local g = note ~= "" and byNote[note]
        if not g then
            g = { note = note }
            groups[#groups + 1] = g
            if note ~= "" then
                byNote[note] = g
            end
        end
        g[#g + 1] = item
    end
    local lines = {}
    for _, g in ipairs(groups) do
        if #g == 1 then
            local item = g[1]
            local line = S.HEX_TITLE .. (item.name or "?") .. END .. S.HEX_MUTED .. " · "
                .. L["item ID %s"]:format(tostring(item.id)) .. END
            if g.note ~= "" then
                line = line .. "\n" .. S.HEX_MUTED .. g.note .. END
            end
            lines[#lines + 1] = line
        else
            local names = {}
            for i, item in ipairs(g) do
                names[i] = item.name or "?"
            end
            lines[#lines + 1] = S.HEX_TITLE .. table.concat(names, ", ") .. END .. "\n"
                .. S.HEX_MUTED .. g.note .. " (" .. #g .. ")" .. END
        end
    end
    return lines
end

-------------------------------------------------------------------- public
-- dock = optional frame to sit next to (the veterans list); nil = the saved position.
-- keepPlace = true leaves the window where it is (used by the Related links).
-- raised = true lifts the window above the world map (FULLSCREEN_DIALOG); a keepPlace call
-- (Related link) keeps whatever level it has, any other open goes back to DIALOG.
function UI.ShowEntry(npcID, entry, unit, dock, keepPlace, raised)
    UI.Init()
    if not navInProgress and not keepPlace then
        clearHistory()
    end
    if raised then
        frame:SetFrameStrata("FULLSCREEN_DIALOG")
    elseif not keepPlace then
        frame:SetFrameStrata("DIALOG")
    end
    local games = ns.GamesInOrder(entry)
    local ringColors, badges = {}, {}
    for _, g in ipairs(games) do
        local c = { ns.GameRGB(g) }
        ringColors[#ringColors + 1] = c
        badges[#badges + 1] = { ns.GAME_SHORT[g], c }
    end
    local place = entry.zone or ""
    if entry.coords and entry.coords ~= "" then
        place = place .. " · " .. entry.coords
    end
    if entry.alsoIn and #entry.alsoIn > 0 then
        place = place .. "\n" .. S.HEX_MUTED .. L["Also in %s"]:format(table.concat(entry.alsoIn, ", ")) .. END
    end
    showHeader(entry.name, place, npcID, badges)
    shownNPC = npcID
    shownEntry = entry
    setMetBadge(npcID)
    setRing(ringColors, 1)
    setPortrait(entry, unit, npcID)

    clearContent()
    local blocks = {}
    local n = 0
    local function add(label, body, color, linkSelf)
        n = n + 1
        local s = section(n)
        fillSection(s, label, body, color, linkSelf)
        blocks[#blocks + 1] = s
    end
    local metLabel, metLine = UI.MetIn(entry)
    if metLine then
        add(metLabel, metLine)
    end
    if entry.story and entry.story ~= "" then
        add(L["STORY"], entry.story, nil, { npc = npcID })
    end
    local games, books = {}, {}
    for _, app in ipairs(UI.Timeline(entry)) do
        local list = app.game == "BOOK" and books or games
        list[#list + 1] = app
    end
    if #games > 0 then
        agesHeader = agesHeader or heading(L["THROUGH THE AGES"])
        blocks[#blocks + 1] = agesHeader
        for i, app in ipairs(games) do
            local b = gameBox(i)
            fillGameBox(b, app)
            blocks[#blocks + 1] = b
        end
    end
    if #books > 0 then
        booksHeader = booksHeader or heading(L["IN THE BOOKS"])
        local block = fillBooks(books)
        blocks[#blocks + 1] = booksHeader
        blocks[#blocks + 1] = block
    end
    local related = ns.Related(npcID)
    if #related > 0 then
        blocks[#blocks + 1] = fillRelated(related)
    end
    local items = UI.ItemLines(entry.items)
    if #items > 0 then
        add(L["ITEMS IN WOW"], table.concat(items, "\n"))
    end
    if entry.sources and #entry.sources > 0 then
        blocks[#blocks + 1] = fillSources(entry.sources)
    end
    layout(blocks)
    if dock then
        dockTo(dock)
    elseif docked and not keepPlace then
        applyPosition()
    end
    updateBackButton()
    frame:Show()
    notifyBrowser()
end

function UI.ShowUnknown(name, npcID, unit)
    UI.Init()
    clearHistory()
    showHeader(name or L["Unknown NPC"], "", npcID, {})
    setRing({ COL.dim }, 0.6)
    setPortrait(nil, unit, npcID)
    clearContent()
    local s = section(1)
    fillSection(s, L["NO RECORD YET"],
        L["No known Warcraft history recorded for %s (NPC ID %d) yet."]:format(name or L["this NPC"], npcID))
    layout({ s })
    if docked then
        applyPosition()
    end
    frame:Show()
    notifyBrowser()
end

function UI.ShowMessage(msg)
    UI.Init()
    clearHistory()
    showHeader(L["Warcraft Lore"], "", nil, {})
    setRing({ COL.dim }, 0.6)
    setPortrait(nil, nil)
    clearContent()
    local s = section(1)
    fillSection(s, L["NOTICE"], msg)
    layout({ s })
    if docked then
        applyPosition()
    end
    frame:Show()
    notifyBrowser()
end

-- The lore window for a memorial (Memorials.lua): an icon in the portrait ring instead of a 3D model,
-- the object's name as the title, who it honors, then Story, Through the ages and Sources.
-- dock, keepPlace and raised work as in ShowEntry.
local MEMORIAL_ICON = {
    plaque = "INV_Misc_Note_02", tomb = "INV_Misc_Bone_HumanSkull_01", monument = "INV_Misc_Statue_04",
    book = "INV_Misc_Book_09",
}

function UI.ShowMemorial(key, dock, keepPlace, raised)
    UI.Init()
    local item = key and ns.MemorialOf and ns.MemorialOf(key)
    if not item then
        return UI.ShowMessage(L["This memorial is not in the database."])
    end
    if not navInProgress and not keepPlace then
        clearHistory()
    end
    local entry = item.entry
    if raised then
        frame:SetFrameStrata("FULLSCREEN_DIALOG")
    elseif not keepPlace then
        frame:SetFrameStrata("DIALOG")
    end
    local ringColors, badges = {}, {}
    for _, g in ipairs(item.codes) do
        local c = { ns.GameRGB(g) }
        ringColors[#ringColors + 1] = c
        badges[#badges + 1] = { ns.GAME_SHORT[g], c }
    end
    local place = entry.zone or ""
    if entry.coords and entry.coords ~= "" then
        place = place .. " · " .. entry.coords
    end
    if type(entry.locations) == "table" and #entry.locations > 1 then
        place = place .. " · " .. L["%d places"]:format(#entry.locations)
    end
    local honors = entry.kind == "book" and L["Tells of %s"] or L["Honors %s"]
    showHeader(entry.name, honors:format(ns.MemorialHonors(entry)), nil, badges)
    idText:SetText(S.HEX_MUTED .. place .. END)
    if #(entry.name or "") > 24 then
        C.SetFont(nameText, C.FONT_TITLE, 16) -- a long object name must fit the one-line title
    end
    shownMemorial = key
    setVisitedBadge(key)
    setRing(ringColors, 1)

    -- The portrait ring holds a plaque, tomb or monument icon; there is no creature to show.
    expectedNPC = nil
    if portraitModel then
        portraitModel:Hide()
    end
    if portraitCover then
        portraitCover:Hide()
    end
    portrait:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    local icons = "Interface\\Icons\\"
    if not C.SetIconTexture(portrait, icons .. (MEMORIAL_ICON[entry.kind] or MEMORIAL_ICON.plaque),
        icons .. MEMORIAL_ICON.plaque) then
        C.SetIconTexture(portrait, icons .. MEMORIAL_ICON.plaque, QUESTION_MARK)
    end

    clearContent()
    local blocks = {}
    local n = 0
    local function add(label, body, color, linkSelf)
        n = n + 1
        local s = section(n)
        fillSection(s, label, body, color, linkSelf)
        blocks[#blocks + 1] = s
    end
    if entry.story and entry.story ~= "" then
        add(L["STORY"], entry.story, nil, { memorial = key })
    end
    local games = {}
    for _, app in ipairs(UI.Timeline(entry)) do
        if app.game ~= "BOOK" then
            games[#games + 1] = app
        end
    end
    if #games > 0 then
        agesHeader = agesHeader or heading(L["THROUGH THE AGES"])
        blocks[#blocks + 1] = agesHeader
        for i, app in ipairs(games) do
            local b = gameBox(i)
            fillGameBox(b, app)
            blocks[#blocks + 1] = b
        end
    end
    if entry.sources and #entry.sources > 0 then
        blocks[#blocks + 1] = fillSources(entry.sources)
    end
    layout(blocks)
    if dock then
        dockTo(dock)
    elseif docked and not keepPlace then
        applyPosition()
    end
    updateBackButton()
    frame:Show()
    notifyBrowser()
end
