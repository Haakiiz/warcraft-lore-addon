-- Style.lua – the look shared by every window: palette, small builders, the frame, the header band,
-- and the two themes. "wc2" (the default) is a Warcraft II remaster: stone frame, cracked leather,
-- dark inset panels, red buttons and gold text. "classic" is the violet frame with turquoise vines.
-- The theme is read once after the saved settings load (Style.ApplyTheme, called from Core.lua);
-- switching asks for a UI reload, because the windows are drawn once with the theme's art.

local ADDON_NAME, ns = ...
local C = ns.Compat
local L = ns.L

local Style = {}
ns.Style = Style

local TEX = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Textures\\"

Style.BAND = 20            -- width of the band around a window (vines, or stone + leather)
Style.PAD = 12             -- inner padding
Style.HEADER = 26          -- height of the title band
local VINE_TILE = 80       -- on-screen length of one vine tile (128x32 texture shown 20 px high)
local STONE = 10           -- width of the WC2 stone frame
local LEATHER_TILE, STONE_TILE = 256, 128

local BAND, PAD, HEADER = Style.BAND, Style.PAD, Style.HEADER

function Style.rgb(hex)
    return tonumber(hex:sub(1, 2), 16) / 255, tonumber(hex:sub(3, 4), 16) / 255, tonumber(hex:sub(5, 6), 16) / 255
end
local rgb = Style.rgb

-- The palette per theme. Every window reads Style.COL, so ApplyTheme changes the values inside these
-- tables (never the tables themselves): a window file that kept a reference sees the new colors.
local PALETTES = {
    classic = {
        outer = "120f1c", inner = "100d18", header = "181226",
        headerLine = "3d2a78", violet = "8b6cd6", teal = "2a6f68",
        title = "d4c6f7", text = "d9d2c3", muted = "a79d8a",
        divider = "2d2347", dim = "4d4434",
        met = "6fcf7f", gold = "e0b84a", hollow = "6b5f4a", stone = "9e9689",
    },
    wc2 = {
        outer = "1a0f06", inner = "120a04", header = "6b140c",
        headerLine = "8a7f68", violet = "e8c547", teal = "7c1a10",
        title = "f2d36b", text = "e6dcc4", muted = "b9ab8e",
        divider = "3b2a14", dim = "5c4a30",
        met = "4cb84c", gold = "e8c547", hollow = "6b5f4a", stone = "9a8f78",
    },
}
local HEXES = {
    classic = { MUTED = "a79d8a", TITLE = "d4c6f7", MET = "6fcf7f", VIOLET = "8b6cd6", GOLD = "e0b84a" },
    wc2 = { MUTED = "b9ab8e", TITLE = "f2d36b", MET = "4cb84c", VIOLET = "e8c547", GOLD = "e8c547" },
}
Style.DEFAULT_THEME = "wc2"

local COL = {}
Style.COL = COL
Style.END = "|r"

-- Sets the palette and the color codes for a theme ("wc2" or "classic"; anything else means the
-- default). Safe to call more than once; returns the theme in use.
function Style.ApplyTheme(name)
    if not PALETTES[name] then
        name = Style.DEFAULT_THEME
    end
    Style.theme = name
    for key, hex in pairs(PALETTES[name]) do
        local c = COL[key] or {}
        c[1], c[2], c[3] = rgb(hex)
        COL[key] = c
    end
    for key, hex in pairs(HEXES[name]) do
        Style["HEX_" .. key] = "|cff" .. hex
    end
    return name
end
Style.ApplyTheme(Style.DEFAULT_THEME) -- until the saved settings are loaded

function Style.IsWC2()
    return Style.theme == "wc2"
end

-- The other theme, for the switch buttons.
function Style.OtherTheme()
    return Style.theme == "wc2" and "classic" or "wc2"
end

function Style.ThemeLabel(name)
    return name == "wc2" and L["Warcraft II look"] or L["Classic look"]
end

-- Saves the chosen theme and reloads the interface, after a confirmation where the client has one.
function Style.RequestTheme(name)
    if not PALETTES[name] or type(WarcraftLoreDB) ~= "table" then
        return false
    end
    local function apply()
        WarcraftLoreDB.theme = name
        if ReloadUI then
            ReloadUI()
        end
    end
    if type(StaticPopupDialogs) == "table" and StaticPopup_Show then
        StaticPopupDialogs["WARCRAFTLORE_THEME"] = {
            text = L["Switch Warcraft Lore to the %s? This reloads the interface."]:format(Style.ThemeLabel(name)),
            button1 = L["Reload"],
            button2 = L["Cancel"],
            OnAccept = apply,
            timeout = 0,
            whileDead = true,
            hideOnEscape = true,
        }
        StaticPopup_Show("WARCRAFTLORE_THEME")
    else
        apply()
    end
    return true
end

-------------------------------------------------------------------- small builders
function Style.solid(parent, layer, c, a)
    local t = parent:CreateTexture(nil, layer)
    t:SetColorTexture(c[1], c[2], c[3], a or 1)
    return t
end
local solid = Style.solid

function Style.text(parent, font, size, c)
    local fs = parent:CreateFontString(nil, "OVERLAY")
    C.SetFont(fs, font, size)
    fs:SetJustifyH("LEFT")
    fs:SetJustifyV("TOP")
    if c then
        fs:SetTextColor(c[1], c[2], c[3])
    end
    return fs
end
local text = Style.text

-- Four textures forming a rectangle outline, `inset` px inside the parent.
function Style.outline(parent, inset, thickness, c, layer)
    local t = solid(parent, layer, c); t:SetPoint("TOPLEFT", inset, -inset); t:SetPoint("TOPRIGHT", -inset, -inset); t:SetHeight(thickness)
    local b = solid(parent, layer, c); b:SetPoint("BOTTOMLEFT", inset, inset); b:SetPoint("BOTTOMRIGHT", -inset, inset); b:SetHeight(thickness)
    local l = solid(parent, layer, c); l:SetPoint("TOPLEFT", inset, -inset); l:SetPoint("BOTTOMLEFT", inset, inset); l:SetWidth(thickness)
    local r = solid(parent, layer, c); r:SetPoint("TOPRIGHT", -inset, -inset); r:SetPoint("BOTTOMRIGHT", -inset, inset); r:SetWidth(thickness)
    return { t, b, l, r }
end
local outline = Style.outline

-- A frame with a flat background and a 1 px border whose colors can change.
-- frameType is optional ("Button" for something clickable; the default is "Frame").
-- In the WC2 theme the box is an inset panel: a dark base under the fill (so a faint tint never shows
-- the leather through), a shadow edge on top and left, and the edge color on the bottom and right.
-- `flat` keeps one color on all four edges (the small game badges).
function Style.box(parent, frameType, flat)
    local f = CreateFrame(frameType or "Frame", nil, parent)
    local wc2 = Style.IsWC2()
    if wc2 then
        f.base = solid(f, "BACKGROUND", { rgb("0e0904") }, 0.85)
        f.base:SetAllPoints()
        f.base:SetDrawLayer("BACKGROUND", -2)
    end
    f.bg = solid(f, "BACKGROUND", COL.inner)
    f.bg:SetAllPoints()
    f.edges = outline(f, 0, 1, COL.violet, "BORDER")
    local bevel = wc2 and not flat
    function f:SetColors(fill, fillAlpha, edge, edgeAlpha)
        self.bg:SetColorTexture(fill[1], fill[2], fill[3], fillAlpha)
        for i, e in ipairs(self.edges) do
            if bevel and (i == 1 or i == 3) then -- top, left
                e:SetColorTexture(0, 0, 0, 0.85)
            else
                e:SetColorTexture(edge[1], edge[2], edge[3], edgeAlpha)
            end
        end
    end
    return f
end
local box = Style.box

-- A texture from the addon's Textures folder (the WC2 art made from design/nano, see TEXTURES.md).
function Style.art(parent, layer, name)
    local t = parent:CreateTexture(nil, layer)
    t:SetTexture(TEX .. name)
    return t
end
local art = Style.art

-- Framed art stretched over any width: the two ends keep their shape (cap = share of the art's
-- width each end takes), only the middle stretches. Size of the art in px: for the cap width.
local SLICE = {
    Wc2Inset = { 256, 64, 0.09 }, Wc2BarFrame = { 256, 32, 0.05 },
    Wc2Tab = { 128, 64, 0.12 }, Wc2Tag = { 128, 64, 0.12 },
}

-- Puts the art `name` over `region` (a frame or a texture), grown by padX/padY on each side.
-- `h` is the height it is drawn at (for the end width). Returns the three textures.
function Style.slice3(owner, region, name, h, layer, padX, padY)
    local spec = SLICE[name]
    local cap = math.floor(spec[1] * spec[3] * h / spec[2] + 0.5)
    padX, padY = padX or 0, padY or 0
    local l = art(owner, layer or "BORDER", name)
    l:SetPoint("TOPLEFT", region, "TOPLEFT", -padX, padY)
    l:SetPoint("BOTTOMLEFT", region, "BOTTOMLEFT", -padX, -padY)
    l:SetWidth(cap)
    l:SetTexCoord(0, spec[3], 0, 1)
    local r = art(owner, layer or "BORDER", name)
    r:SetPoint("TOPRIGHT", region, "TOPRIGHT", padX, padY)
    r:SetPoint("BOTTOMRIGHT", region, "BOTTOMRIGHT", padX, -padY)
    r:SetWidth(cap)
    r:SetTexCoord(1 - spec[3], 1, 0, 1)
    local m = art(owner, layer or "BORDER", name)
    m:SetPoint("TOPLEFT", l, "TOPRIGHT")
    m:SetPoint("BOTTOMRIGHT", r, "BOTTOMLEFT")
    m:SetTexCoord(spec[3], 1 - spec[3], 0, 1)
    return { l, m, r }
end

function Style.tintParts(parts, r, g, b, a)
    for _, t in ipairs(parts) do t:SetVertexColor(r, g, b, a or 1) end
end

-- WC2: turns a Style.box (search field, dropdown button) into the dark inset with a gold rim.
-- The drawn 1 px edges are hidden; the fill under the art still shows hover and focus.
function Style.dressInset(b, h)
    for _, e in ipairs(b.edges) do e:Hide() end
    b.art = Style.slice3(b, b, "Wc2Inset", h, "BORDER", 2, 2)
    return b
end

-- WC2: the gold-rimmed bar frame around a thin progress track (a texture).
function Style.barFrame(owner, track, h)
    return Style.slice3(owner, track, "Wc2BarFrame", h, "BORDER", 5, math.floor((h - 4) / 2)) -- under the fill: the art is dark inside
end

-- WC2: a small bronze plate (the Wc2Tag art, darkened so light text reads on it) with the label
-- in the game's color, so it reads the same on leather and on parchment.
local PLATE_SHADE = 0.55

function Style.badge(parent, frameType)
    local b = box(parent, frameType, true)
    b:SetHeight(16)
    b.label = text(b, C.FONT_BODY, 10)
    b.label:SetPoint("CENTER", b, "CENTER", 0, 0)
    b.label:SetJustifyV("MIDDLE")
    local wc2 = Style.IsWC2()
    function b:Set(label, c)
        self.label:SetText(label)
        self.label:SetTextColor(c[1], c[2], c[3])
        if wc2 then
            if not self.plate then
                self.plate = art(self, "ARTWORK", "Wc2Tag")
                self.plate:SetPoint("TOPLEFT", -2, 2)
                self.plate:SetPoint("BOTTOMRIGHT", 2, -2)
                self.plate:SetTexCoord(0, 1, 0.12, 0.88) -- the plate fills the middle of the 2:1 art
                self.plate:SetVertexColor(PLATE_SHADE, PLATE_SHADE, PLATE_SHADE)
                self.label:SetDrawLayer("OVERLAY", 2)
            end
            self.bg:SetColorTexture(0, 0, 0, 0)
            for _, e in ipairs(self.edges) do e:SetColorTexture(0, 0, 0, 0) end
        else
            self:SetColors(c, 0.12, c, 1)
        end
        self:SetWidth(math.floor(self.label:GetStringWidth() + (wc2 and 18 or 14)))
        self:Show()
    end
    return b
end

-------------------------------------------------------------------- WC2 parchment and ornaments
-- Light parchment panels with dark ink, framed by a thin stone edge; section titles centered
-- between two gold lines. Built from colors only; textures from design/nano can replace them later.
local PARCH, PARCH_EDGE = { rgb("dcc697") }, { rgb("bfa36e") }
local PARCH_FRAME, PARCH_RIM = { rgb("6f675a") }, { rgb("1a120a") }
local GOLD_LINE, GOLD_DARK = { rgb("c9a14a") }, { rgb("4a3412") }
Style.INK = { rgb("2e2112") }
local INK_K = 0.34          -- how far a color is darkened to read on parchment

-- A color darkened into ink that reads on the parchment.
function Style.ink(c)
    return { c[1] * INK_K, c[2] * INK_K, c[3] * INK_K }
end

-- The same for every |cffRRGGBB color code in a string (colored names in the Met in line).
function Style.Inkify(str)
    return (str:gsub("|cff(%x%x)(%x%x)(%x%x)", function(r, g, b)
        local function d(h) return ("%02x"):format(math.floor(tonumber(h, 16) * INK_K)) end
        return "|cff" .. d(r) .. d(g) .. d(b)
    end))
end

-- A parchment panel: dark rim, a 2 px stone frame, the parchment, a soft darker edge inside.
function Style.parchment(parent, frameType)
    local f = CreateFrame(frameType or "Frame", nil, parent)
    local rim = solid(f, "BACKGROUND", PARCH_RIM)
    rim:SetAllPoints()
    rim:SetDrawLayer("BACKGROUND", -3)
    local stone = solid(f, "BACKGROUND", PARCH_FRAME)
    stone:SetPoint("TOPLEFT", 1, -1); stone:SetPoint("BOTTOMRIGHT", -1, 1)
    stone:SetDrawLayer("BACKGROUND", -2)
    f.bg = art(f, "BACKGROUND", "Wc2Parchment") -- stretched, not tiled: the art has a darker rim
    f.bg:SetPoint("TOPLEFT", 3, -3); f.bg:SetPoint("BOTTOMRIGHT", -3, 3)
    local edge = outline(f, 3, 1, PARCH_EDGE, "BORDER")
    edge[1]:SetColorTexture(PARCH_RIM[1], PARCH_RIM[2], PARCH_RIM[3], 0.35) -- shadow under the top
    return f
end

-- A centered title between two gold lines, each ending in a small stud by the text.
-- Returns the label; set its text with Style.setSectionTitle so the lines follow its width.
function Style.sectionTitle(parent, y, size)
    local label = text(parent, C.FONT_TITLE, size or 14, COL.title)
    label:SetPoint("TOP", parent, "TOP", 0, y or 0)
    label:SetJustifyH("CENTER")
    if label.SetShadowOffset then
        label:SetShadowOffset(1, -1)
        label:SetShadowColor(0, 0, 0, 1)
    end
    local parts = {}
    -- The ornament art points left with its curl on the right: as is left of the text, mirrored right.
    for side = -1, 1, 2 do
        local p = side < 0 and "RIGHT" or "LEFT"
        local line = art(parent, "ARTWORK", "Wc2Ornament")
        line:SetHeight(10)
        line:SetPoint(p, label, side < 0 and "LEFT" or "RIGHT", side * 8, 1)
        if side > 0 then
            line:SetTexCoord(1, 0, 0, 1)
        end
        parts[#parts + 1] = line
    end
    label.lines = parts
    return label
end

function Style.setSectionTitle(label, s, width)
    label:SetText(s)
    local len = math.max(10, math.floor((width - label:GetStringWidth()) / 2 - 8 - 6))
    for _, line in ipairs(label.lines) do
        line:SetWidth(len)
    end
end

-- A gold divider across a panel with a small gold stud in the middle.
function Style.goldDivider(parent, y)
    local line = solid(parent, "ARTWORK", GOLD_LINE)
    line:SetPoint("TOPLEFT", 6, y); line:SetPoint("TOPRIGHT", -6, y); line:SetHeight(2)
    local shade = solid(parent, "ARTWORK", GOLD_DARK)
    shade:SetPoint("TOPLEFT", line, "BOTTOMLEFT"); shade:SetPoint("TOPRIGHT", line, "BOTTOMRIGHT"); shade:SetHeight(1)
    local gem = art(parent, "OVERLAY", "Wc2Divider")
    gem:SetSize(76, 19)
    gem:SetPoint("CENTER", line, "CENTER", 0, 0)
    return line
end

-- Gold corner pieces over the stone frame: the corner art (drawn for the top left), mirrored.
local CORNER = 44
local function goldCorners(f, size)
    local spots = {
        { "TOPLEFT", 0, 1, 0, 1 }, { "TOPRIGHT", 1, 0, 0, 1 },
        { "BOTTOMLEFT", 0, 1, 1, 0 }, { "BOTTOMRIGHT", 1, 0, 1, 0 },
    }
    local holder = CreateFrame("Frame", nil, f)
    holder:SetAllPoints()
    holder:SetFrameLevel(f:GetFrameLevel() + 6)
    for _, s in ipairs(spots) do
        local t = art(holder, "OVERLAY", "Wc2Corner")
        t:SetSize(size or CORNER, size or CORNER)
        t:SetPoint(s[1], 0, 0)
        t:SetTexCoord(s[2], s[3], s[4], s[5])
    end
    return holder
end

-- WC2: a small framed slab for alerts: dark stone, stone rails top and bottom, gold corners.
-- The 1 px edges of the classic look are hidden but kept, so callers can still color them.
function Style.slab(f, edges)
    local stone = art(f, "BACKGROUND", "Wc2StoneTile")
    stone:SetAllPoints()
    stone:SetVertexColor(0.42, 0.38, 0.34)
    f.stone = stone
    for _, side in ipairs({ "TOP", "BOTTOM" }) do
        local rail = art(f, "BORDER", "Wc2StoneEdge")
        rail:SetPoint(side .. "LEFT", 0, 0)
        rail:SetPoint(side .. "RIGHT", 0, 0)
        rail:SetHeight(6)
        if side == "BOTTOM" then rail:SetTexCoord(0, 1, 1, 0) end
    end
    for _, side in ipairs({ "LEFT", "RIGHT" }) do
        local rail = solid(f, "BORDER", COL.stone or { 0.6, 0.58, 0.54 })
        rail:SetVertexColor(0.45, 0.43, 0.4)
        rail:SetPoint("TOP" .. side, 0, 0)
        rail:SetPoint("BOTTOM" .. side, 0, 0)
        rail:SetWidth(4)
    end
    for _, e in ipairs(edges or {}) do e:SetAlpha(0) end
    return goldCorners(f, 18)
end

-------------------------------------------------------------------- frame art: classic
-- Violet outer lines, turquoise vines along all four edges, rosettes in the corners,
-- for a frame of w x h.
local function classicFrameArt(f, w, h)
    local bg = solid(f, "BACKGROUND", COL.outer)
    bg:SetAllPoints()
    outline(f, 0, 3, COL.violet, "BORDER")
    outline(f, 6, 1, COL.teal, "BORDER")

    local half = BAND / 2
    local spanH, spanV = w - 2 * 24, h - 2 * 24
    local tilesH, tilesV = spanH / VINE_TILE, spanV / VINE_TILE

    local top = f:CreateTexture(nil, "ARTWORK")
    top:SetPoint("TOPLEFT", 24, 0); top:SetSize(spanH, BAND)
    C.SetTiledTexture(top, TEX .. "VineH", tilesH, 1)
    local bottom = f:CreateTexture(nil, "ARTWORK")
    bottom:SetPoint("BOTTOMLEFT", 24, 0); bottom:SetSize(spanH, BAND)
    C.SetTiledTexture(bottom, TEX .. "VineH", tilesH, -1)
    local left = f:CreateTexture(nil, "ARTWORK")
    left:SetPoint("TOPLEFT", 0, -24); left:SetSize(BAND, spanV)
    C.SetTiledTexture(left, TEX .. "VineV", 1, tilesV)
    local right = f:CreateTexture(nil, "ARTWORK")
    right:SetPoint("TOPRIGHT", 0, -24); right:SetSize(BAND, spanV)
    C.SetTiledTexture(right, TEX .. "VineV", -1, tilesV)

    -- Rosettes: the texture's leaves point right and down, so mirror it per corner.
    local corners = {
        { "CENTER", "TOPLEFT", half, -half, 0, 1, 0, 1 },
        { "CENTER", "TOPRIGHT", -half, -half, 1, 0, 0, 1 },
        { "CENTER", "BOTTOMLEFT", half, half, 0, 1, 1, 0 },
        { "CENTER", "BOTTOMRIGHT", -half, half, 1, 0, 1, 0 },
    }
    for _, c in ipairs(corners) do
        local t = f:CreateTexture(nil, "OVERLAY")
        t:SetTexture(TEX .. "Corner")
        t:SetSize(34, 34)
        t:SetPoint(c[1], f, c[2], c[3], c[4])
        t:SetTexCoord(c[5], c[6], c[7], c[8])
    end
end

-- The dark panel inside the vine band. Returns it.
local function classicInner(f)
    local inner = CreateFrame("Frame", nil, f)
    inner:SetPoint("TOPLEFT", BAND, -BAND)
    inner:SetPoint("BOTTOMRIGHT", -BAND, BAND)
    local ibg = solid(inner, "BACKGROUND", COL.inner)
    ibg:SetAllPoints()
    outline(inner, 0, 1, COL.violet, "BORDER")
    return inner
end

-- Title band with the window title and a close X that calls onClose.
local function classicHeader(inner, titleText, onClose)
    local band = solid(inner, "BORDER", COL.header)
    band:SetPoint("TOPLEFT"); band:SetPoint("TOPRIGHT"); band:SetHeight(HEADER)
    local line = solid(inner, "BORDER", COL.headerLine)
    line:SetPoint("TOPLEFT", 0, -HEADER); line:SetPoint("TOPRIGHT", 0, -HEADER); line:SetHeight(1)

    local title = text(inner, C.FONT_TITLE, 14, COL.title)
    title:SetPoint("LEFT", inner, "TOPLEFT", PAD, -HEADER / 2)
    title:SetJustifyV("MIDDLE")
    title:SetText(titleText)

    local close = CreateFrame("Button", nil, inner)
    close:SetSize(22, 18)
    close:SetPoint("RIGHT", inner, "TOPRIGHT", -PAD + 4, -HEADER / 2)
    local edges = outline(close, 0, 1, COL.headerLine, "BORDER")
    local x = text(close, C.FONT_BODY, 12, COL.violet)
    x:SetPoint("CENTER", 0, 0)
    x:SetText("X")
    C.RegisterClicks(close)
    close:SetScript("OnClick", onClose)
    close:SetScript("OnEnter", function()
        x:SetTextColor(COL.title[1], COL.title[2], COL.title[3])
        for _, e in ipairs(edges) do e:SetColorTexture(COL.violet[1], COL.violet[2], COL.violet[3], 1) end
    end)
    close:SetScript("OnLeave", function()
        x:SetTextColor(COL.violet[1], COL.violet[2], COL.violet[3])
        for _, e in ipairs(edges) do e:SetColorTexture(COL.headerLine[1], COL.headerLine[2], COL.headerLine[3], 1) end
    end)
    return close, title
end

-------------------------------------------------------------------- frame art: Warcraft II
local WC2_LIGHT, WC2_SHADOW = { rgb("d8cfb8") }, { rgb("5c5446") }
local WC2_RIM, WC2_INSET = { rgb("0e0904") }, { rgb("b8ad94") }
local RED, RED_HOVER = { rgb("6b140c") }, { rgb("7c1a10") }
local RED_LIGHT, RED_DARK = { rgb("b2483a") }, { rgb("2a0503") }

-- A raised dark-red WC2 button with a gold label; the bevel flips while it is pressed.
function Style.redButton(parent, w, h, label, size)
    local b = CreateFrame("Button", nil, parent)
    b:SetSize(w, h)
    b.face = solid(b, "BACKGROUND", RED)
    b.face:SetAllPoints()
    b.lines = outline(b, 0, 1, RED_LIGHT, "BORDER") -- top, bottom, left, right
    b.label = text(b, C.FONT_BODY, size or 11, COL.gold)
    b.label:SetPoint("CENTER", 0, 0)
    b.label:SetJustifyH("CENTER")
    b.label:SetJustifyV("MIDDLE")
    b.label:SetText(label or "")
    local function paint(down)
        local top, bottom = down and RED_DARK or RED_LIGHT, down and RED_LIGHT or RED_DARK
        for i, e in ipairs(b.lines) do
            local c = (i == 1 or i == 3) and top or bottom
            e:SetColorTexture(c[1], c[2], c[3], 1)
        end
        b.label:ClearAllPoints()
        b.label:SetPoint("CENTER", down and 1 or 0, down and -1 or 0)
    end
    paint(false)
    b:SetScript("OnMouseDown", function() paint(true) end)
    b:SetScript("OnMouseUp", function() paint(false) end)
    b:SetScript("OnEnter", function() b.face:SetColorTexture(RED_HOVER[1], RED_HOVER[2], RED_HOVER[3], 1) end)
    b:SetScript("OnLeave", function()
        b.face:SetColorTexture(RED[1], RED[2], RED[3], 1)
        paint(false)
    end)
    C.RegisterClicks(b)
    return b
end

-- Cracked leather over the whole window, a 10 px stone frame with a light top-left and a dark
-- bottom-right bevel, a dark rim outside and a dark lip where the stone meets the leather.
local function wc2FrameArt(f, w, h)
    local leather = f:CreateTexture(nil, "BACKGROUND")
    leather:SetAllPoints()
    C.SetTiledTexture(leather, TEX .. "WC2Leather", w / LEATHER_TILE, h / LEATHER_TILE)

    local function stone(p1, x1, y1, p2, x2, y2, tilesU, tilesV)
        local t = f:CreateTexture(nil, "BORDER")
        t:SetPoint(p1, x1, y1)
        t:SetPoint(p2, x2, y2)
        C.SetTiledTexture(t, TEX .. "WC2Stone", tilesU, tilesV)
        return t
    end
    local side = (h - 2 * STONE) / STONE_TILE
    stone("TOPLEFT", 0, 0, "TOPRIGHT", 0, 0, w / STONE_TILE, STONE / STONE_TILE):SetHeight(STONE)
    stone("BOTTOMLEFT", 0, 0, "BOTTOMRIGHT", 0, 0, w / STONE_TILE, STONE / STONE_TILE):SetHeight(STONE)
    stone("TOPLEFT", 0, -STONE, "BOTTOMLEFT", 0, STONE, STONE / STONE_TILE, side):SetWidth(STONE)
    stone("TOPRIGHT", 0, -STONE, "BOTTOMRIGHT", 0, STONE, STONE / STONE_TILE, side):SetWidth(STONE)

    local function line(c, p1, x1, y1, p2, x2, y2, wd, ht)
        local t = solid(f, "ARTWORK", c)
        t:SetPoint(p1, x1, y1)
        t:SetPoint(p2, x2, y2)
        if wd then t:SetWidth(wd) end
        if ht then t:SetHeight(ht) end
    end
    line(WC2_LIGHT, "TOPLEFT", 1, -1, "TOPRIGHT", -1, -1, nil, 2)
    line(WC2_LIGHT, "TOPLEFT", 1, -1, "BOTTOMLEFT", 1, 1, 2, nil)
    line(WC2_SHADOW, "BOTTOMLEFT", 1, 1, "BOTTOMRIGHT", -1, 1, nil, 2)
    line(WC2_SHADOW, "TOPRIGHT", -1, -1, "BOTTOMRIGHT", -1, 1, 2, nil)
    outline(f, 0, 1, WC2_RIM, "OVERLAY")
    outline(f, STONE, 1, WC2_RIM, "OVERLAY")
    goldCorners(f)
end

-- The content area: the leather darkened enough for text, with an inset edge.
local function wc2Inner(f)
    local inner = CreateFrame("Frame", nil, f)
    inner:SetPoint("TOPLEFT", BAND, -BAND)
    inner:SetPoint("BOTTOMRIGHT", -BAND, BAND)
    local shade = solid(inner, "BACKGROUND", WC2_RIM, 0.5)
    shade:SetAllPoints()
    local edges = outline(inner, 0, 1, WC2_INSET, "BORDER")
    edges[1]:SetColorTexture(0, 0, 0, 0.85) -- top
    edges[3]:SetColorTexture(0, 0, 0, 0.85) -- left
    return inner
end

-- A dark title band with a carved line under it, the title centered in gold, and a red close X.
local function wc2Header(inner, titleText, onClose)
    local band = solid(inner, "BORDER", { rgb("120a04") }, 0.92)
    band:SetPoint("TOPLEFT"); band:SetPoint("TOPRIGHT"); band:SetHeight(HEADER)
    local cut = solid(inner, "BORDER", WC2_RIM)
    cut:SetPoint("TOPLEFT", 0, -HEADER); cut:SetPoint("TOPRIGHT", 0, -HEADER); cut:SetHeight(1)
    local lit = solid(inner, "BORDER", WC2_INSET, 0.3)
    lit:SetPoint("TOPLEFT", 0, -HEADER - 1); lit:SetPoint("TOPRIGHT", 0, -HEADER - 1); lit:SetHeight(1)

    local title = text(inner, C.FONT_TITLE, 15, COL.title)
    title:SetPoint("CENTER", inner, "TOP", 0, -HEADER / 2)
    title:SetJustifyH("CENTER")
    title:SetJustifyV("MIDDLE")
    if title.SetShadowOffset then
        title:SetShadowOffset(1, -1)
        title:SetShadowColor(0, 0, 0, 1)
    end
    title:SetText(titleText)

    -- The title sits on the red banner art; its folded ends hang out past the text.
    local banner = art(inner, "ARTWORK", "Wc2Banner")
    banner:SetSize(math.floor(math.max(170, title:GetStringWidth() * 1.45 + 40)), HEADER + 10)
    banner:SetPoint("CENTER", inner, "TOP", 0, -HEADER / 2 - 1)

    local close = Style.redButton(inner, 20, 18, "X", 11)
    close:SetPoint("RIGHT", inner, "TOPRIGHT", -PAD + 4, -HEADER / 2)
    close:SetScript("OnClick", onClose)
    return close, title
end

-------------------------------------------------------------------- the theme switch button
-- A small button left of the close X that switches to the other theme (after a reload prompt).
function Style.themeButton(inner, close)
    local other = Style.OtherTheme()
    local b, enter, leave
    if Style.IsWC2() then
        b = Style.redButton(inner, 56, 18, L["Classic"], 10)
        enter, leave = b:GetScript("OnEnter"), b:GetScript("OnLeave")
    else
        b = CreateFrame("Button", nil, inner)
        b:SetSize(40, 18)
        local edges = outline(b, 0, 1, COL.headerLine, "BORDER")
        local label = text(b, C.FONT_BODY, 10, COL.violet)
        label:SetPoint("CENTER", 0, 0)
        label:SetText("WC2")
        enter = function()
            label:SetTextColor(COL.title[1], COL.title[2], COL.title[3])
            for _, e in ipairs(edges) do e:SetColorTexture(COL.violet[1], COL.violet[2], COL.violet[3], 1) end
        end
        leave = function()
            label:SetTextColor(COL.violet[1], COL.violet[2], COL.violet[3])
            for _, e in ipairs(edges) do e:SetColorTexture(COL.headerLine[1], COL.headerLine[2], COL.headerLine[3], 1) end
        end
        C.RegisterClicks(b)
    end
    b:SetPoint("RIGHT", close, "LEFT", -4, 0)
    b:SetScript("OnClick", function() Style.RequestTheme(other) end)
    b:SetScript("OnEnter", function()
        if enter then enter() end
        if GameTooltip then
            GameTooltip:SetOwner(b, "ANCHOR_TOP")
            GameTooltip:SetText(L["Switch to the %s"]:format(Style.ThemeLabel(other)), 1, 1, 1)
            GameTooltip:AddLine(L["Reloads the interface. Also in the settings and with /wcl theme."], 0.8, 0.8, 0.8, true)
            GameTooltip:Show()
        end
    end)
    b:SetScript("OnLeave", function()
        if leave then leave() end
        if GameTooltip then GameTooltip:Hide() end
    end)
    return b
end

-------------------------------------------------------------------- the builders the windows call
function Style.buildFrameArt(f, w, h)
    if Style.IsWC2() then
        return wc2FrameArt(f, w, h)
    end
    return classicFrameArt(f, w, h)
end

-- The content panel inside the band. Returns it.
function Style.buildInner(f)
    return (Style.IsWC2() and wc2Inner or classicInner)(f)
end

-- Title band with the window title, a close X that calls onClose, and the theme switch button.
-- Returns the close button (with the switch button as close.themeButton) and the title.
function Style.buildHeader(inner, titleText, onClose)
    local close, title = (Style.IsWC2() and wc2Header or classicHeader)(inner, titleText, onClose)
    close.themeButton = Style.themeButton(inner, close)
    return close, title
end
