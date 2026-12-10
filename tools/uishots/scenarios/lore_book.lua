-- A book-only veteran: READ ABOUT IN with the novel titles (Rend Blackhand).
startAddon({ [10429] = 111 })
target(10429, "Warchief Rend Blackhand")
SlashCmdList.WARCRAFTLORE("")
MOCK.dump(SHOTDIR .. "/lore_book.json")
