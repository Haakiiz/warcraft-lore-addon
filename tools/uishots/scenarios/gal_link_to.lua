-- Gallery image 10, right: Thrall's story, opened from the link in Drek'Thar's, with the Back button.
startProgress(nil)
__NS.UI.ShowEntry(11946, __NS.NPCS[11946])
__NS.UI.NavigateTo({ kind = "npc", id = 4949 })
MOCK.dump(SHOTDIR .. "/gal_link_to.json")
