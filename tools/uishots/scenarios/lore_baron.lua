-- Style C story (hook first) and the MET IN line: The Baron.
startAddon({ [250660] = 111 })
target(250660, "The Baron")
SlashCmdList.WARCRAFTLORE("")
MOCK.dump(SHOTDIR .. "/lore_baron.json")
