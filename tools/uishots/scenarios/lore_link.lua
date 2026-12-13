-- Clicking a source opens the copy box with the address selected.
startAddon({ [3391] = 111 })
target(3391, "Gazlowe")
SlashCmdList.WARCRAFTLORE("")
local row
for _, f in ipairs(MOCK.frames) do
    if f.url and f.url:find("To_Tame_a_Land", 1, true) then row = f end
end
assert(row, "no source row for To Tame a Land")
MOCK.click(row)
MOCK.dump(SHOTDIR .. "/lore_link.json")
