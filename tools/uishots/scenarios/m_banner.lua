startProgress()
-- Show the pills directly: targeting met veterans gives no pill since v1.3.
__NS.Toast.Show(4949, __NS.NPCS[4949], "Thrall")
__NS.Toast.Show(3230, __NS.NPCS[3230], "Nazgrel")
__NS.Toast.ShowAchievement("Keeper of Lore", 1)
showAllFading()
MOCK.dump(SHOTDIR .. "/m_banner.json")
