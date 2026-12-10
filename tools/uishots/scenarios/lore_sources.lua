-- Sources as readable, clickable rows (Gazlowe), scrolled to the end.
startAddon({ [3391] = 111 })
target(3391, "Gazlowe")
SlashCmdList.WARCRAFTLORE("")
for _, f in ipairs(MOCK.frames) do
    if f._kind == "ScrollFrame" and f:GetScrollChild() then
        f:SetVerticalScroll(f:GetVerticalScrollRange())
    end
end
MOCK.dump(SHOTDIR .. "/lore_sources.json")
