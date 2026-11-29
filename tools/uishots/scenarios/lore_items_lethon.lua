-- The lore window for Lethon (16 items in three groups, shared Emerald Dragon loot), scrolled to the end.
startAddon({ [14888] = 111 })
target(14888, "Lethon")
SlashCmdList.WARCRAFTLORE("")
for _, f in ipairs(MOCK.frames) do
    if f._kind == "ScrollFrame" and f:GetScrollChild() then
        f:SetVerticalScroll(f:GetVerticalScrollRange())
    end
end
MOCK.dump(SHOTDIR .. "/lore_items_lethon.json")
