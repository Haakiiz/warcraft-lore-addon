-- ChatLinks.lua – veteran links in chat.
-- What goes over the wire is plain text, "[Warcraft Lore: Thrall]": the server never sees an
-- addon hyperlink (it would strip or block it), and players without the addon read a normal
-- line that tells them where it comes from. Players with the addon get that text turned into a
-- link by a chat filter; clicking it opens the veteran's story.
-- The link type is "garrmission:wcl", the same trick WeakAuras uses: every client's SetItemRef
-- accepts it and does nothing with it, and a hook on SetItemRef picks it up.

local _, ns = ...
local C = ns.Compat
local L = ns.L

local ChatLinks = {}
ns.ChatLinks = ChatLinks

local TAG = "Warcraft Lore"          -- never translated: the text must match between clients
local LINK = "garrmission:wcl"
local COLOR = "|cff8b6cd6"

local EVENTS = {
    "CHAT_MSG_SAY", "CHAT_MSG_YELL", "CHAT_MSG_EMOTE", "CHAT_MSG_GUILD", "CHAT_MSG_OFFICER",
    "CHAT_MSG_PARTY", "CHAT_MSG_PARTY_LEADER", "CHAT_MSG_RAID", "CHAT_MSG_RAID_LEADER",
    "CHAT_MSG_RAID_WARNING", "CHAT_MSG_INSTANCE_CHAT", "CHAT_MSG_INSTANCE_CHAT_LEADER",
    "CHAT_MSG_WHISPER", "CHAT_MSG_WHISPER_INFORM", "CHAT_MSG_BN_WHISPER",
    "CHAT_MSG_BN_WHISPER_INFORM", "CHAT_MSG_CHANNEL", "CHAT_MSG_COMMUNITIES_CHANNEL",
}

-- lower-case name -> npcID, built on first use (the first NPC ID of each merged veteran).
local byName
local function index()
    if byName then
        return byName
    end
    byName = {}
    for npcID, entry in pairs(ns.NPCS or {}) do
        local name = type(entry.name) == "string" and entry.name:lower()
        if name and (not byName[name] or npcID < byName[name]) then
            byName[name] = npcID
        end
    end
    return byName
end

-- The npcID for a veteran's name (any case), or nil.
function ChatLinks.Find(name)
    if type(name) ~= "string" then
        return nil
    end
    return index()[name:lower()]
end

-- The plain text that is sent: "[Warcraft Lore: Thrall]".
function ChatLinks.Text(entry)
    return ("[%s: %s]"):format(TAG, entry.name or "?")
end

-- Puts the veteran's text into the chat box. Returns true on success.
function ChatLinks.Insert(entry)
    if type(entry) ~= "table" or not entry.name then
        return false
    end
    return C.InsertChatText(ChatLinks.Text(entry))
end

-- Turns every "[Warcraft Lore: Name]" of a known veteran into a link. Returns the new text and
-- how many were turned. Unknown names stay plain text.
function ChatLinks.Linkify(msg)
    if type(msg) ~= "string" or C.IsSecret(msg) or not msg:find(TAG, 1, true) then
        return msg, 0
    end
    return msg:gsub("%[" .. TAG .. ": ([^%]|]+)%]", function(name)
        if not ChatLinks.Find(name) then
            return nil -- keep it as it is
        end
        return ("%s|H%s|h[%s: %s]|h|r"):format(COLOR, LINK, TAG, name)
    end)
end

-- Chat filter: returns false (never hides a message) and the changed text when there was a link.
local function filter(_, _, msg, ...)
    local ok, new, n = pcall(ChatLinks.Linkify, msg)
    if ok and n and n > 0 then
        return false, new, ...
    end
    return false
end

-- SetItemRef hook: the name comes from the link's text, "[Warcraft Lore: Name]".
function ChatLinks.OnClick(link, text)
    if link ~= LINK or type(text) ~= "string" then
        return
    end
    local name = text:match("%[" .. TAG .. ": ([^%]]+)%]")
    local npcID = ChatLinks.Find(name)
    if not npcID then
        return
    end
    if C.IsShiftDown() then
        C.InsertChatText(ChatLinks.Text(ns.NPCS[npcID])) -- pass it on, like an item link
    elseif ns.UI and not ns.FeatureOff("window") then
        ns.UI.ShowEntry(npcID, ns.NPCS[npcID])
    end
end

function ChatLinks.Init()
    C.AddChatFilter(EVENTS, filter)
    C.HookLinkClick(ns.Guard("chatlink", L["the chat link"], ChatLinks.OnClick))
end
