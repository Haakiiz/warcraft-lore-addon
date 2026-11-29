# R2 recall report (item round 2, group R2, 35 veterans)

Result: 32 items kept for 10 veterans (Lethon 16, Baros 3, Seahorn 4, Drek'Thar 2, Osric 2, Arren 1, Shandris 1, Morbent 1, Nazgrel 1, Renzik 1). 25 veterans: none.
No kept id appears in Data.lua or in any A-F `_items.lua`.

## KEEP

### [14888] Lethon (boss loot, "Lethon (Classic)" page, section Loot)
Quote: "'''Belt of the Dark Bog''' drop from {{C|Lethon}}, one of the {{C|Dragons of Nightmare}}." Shared items: "can drop from any of the Dragons of Nightmare: Lethon, Emeriss, Ysondre and Taerar."

| item | id | kind | page |
|---|---|---|---|
| Belt of the Dark Bog | 20625 | exclusive drop | Belt of the Dark Bog |
| Black Bark Wristbands | 20626 | exclusive drop | Black Bark Wristbands |
| Dark Heart Pants | 20627 | exclusive drop | Dark Heart Pants |
| Deviate Growth Cap | 20628 | exclusive drop | Deviate Growth Cap |
| Gauntlets of the Shining Light | 20630 | exclusive drop | Gauntlets of the Shining Light |
| Malignant Footguards | 20629 | exclusive drop | Malignant Footguards |
| Acid Inscribed Greaves | 20619 | shared drop | Acid Inscribed Greaves |
| Ancient Corroded Leggings | 20617 | shared drop | Ancient Corroded Leggings |
| Dragonbone Wristguards | 20616 | shared drop | Dragonbone Wristguards |
| Dragonspur Wraps | 20615 | shared drop | Dragonspur Wraps |
| Gloves of Delusional Power | 20618 | shared drop | Gloves of Delusional Power |
| Green Dragonskin Cloak | 20579 | shared drop | Green Dragonskin Cloak |
| Hammer of Bestial Fury | 20580 | shared drop | Hammer of Bestial Fury |
| Staff of Rampant Growth | 20581 | shared drop | Staff of Rampant Growth |
| Trance Stone | 20582 | shared drop | Trance Stone |
| Nightmare Engulfed Object | 20644 | guaranteed shared drop | "This item is a guaranteed drop from Emeriss, Lethon, Taerar, and Ysondre." (Nightmare Engulfed Object) |

Classic IDs used (the Season of Discovery copies 2341xx are ignored). The other three Emerald Dragons share this table; no other group has them yet.

### [1646] Baros Alexston
| item | id | kind | quote | page |
|---|---|---|---|---|
| Report on the Defias Brotherhood | 2956 | his own report | "From the hand of Baros Alexston, Office of the City Architect" | Report on the Defias Brotherhood |
| An Unsent Letter | 2874 | letter addressed to him, turn-in | "Deliver the Letter to the City Architect to Baros Alexston" (end = Baros) | The Unsent Letter |
| Sealed Description of Thredd's Visitor | 8687 | turn-in | "Bring the Sealed Description of Thredd's Visitor to Baros Alexston" (end = Baros) | The Curious Visitor |

### [1570] Executor Arren
| item | id | kind | quote | page |
|---|---|---|---|---|
| Scarlet Crusade Documents | 2885 | turn-in | "kill Meven Korgal ... then return any information you find to Executor Arren" | The Red Messenger |

### [11946] Drek'Thar
| item | id | kind | quote | page |
|---|---|---|---|---|
| Peeling the Onion | 19483 | his book | flavor "The How to Guide On Dismantling the Stormpike - By Drek'Thar" | Peeling the Onion |
| Frost Shock and You | 18363 | his book | flavor "-By Drek'Thar"; Drek'Thar page lists it as his book that "started a level 59 shaman quest" | Frost Shock and You; Drek'Thar |

### [3936] Shandris Feathermoon
| item | id | kind | quote | page |
|---|---|---|---|---|
| Raschal's Report | 11466 | quest item she hands out | "I am entrusting you with a copy of the report Raschal made" (start = Shandris) | Rise of the Silithid (Feralas) |

### [2487] Fleet Master Seahorn (pages fetched from the wiki, not in cache)
| item | id | kind | quote | page |
|---|---|---|---|---|
| Seahorn's Sealed Letter | 4494 | his letter, handed out | "Deliver Seahorn's Letter to Shakes O'Breen" (start = Seahorn) | Sunken Treasure (5) |
| Sample Elven Gem | 4502 | turn-in | "Take the Sample Elven Gem to Fleet Master Seahorn" (end = Seahorn) | Sunken Treasure (4) |
| Bloodsail Charts | 3920 | turn-in | "Bring me their charts along with their written orders" (start/end = Seahorn) | The Bloodsail Buccaneers (4) |
| Bloodsail Orders | 3921 | turn-in | "The orders need to be obtained for Fleet Master Seahorn" | Bloodsail Orders (Classic) |

### [1200] Morbent Fel
| item | id | kind | quote | page |
|---|---|---|---|---|
| Morbent's Bane | 7297 | made for killing him | "Removes the protective enchantments around Morbent Fel." | Morbent's Bane (Classic) |

### [1323] Osric Strang
| item | id | kind | quote | page |
|---|---|---|---|---|
| Lewis' Note | 15998 | letter addressed to him, turn-in | "Osric, Please find below the list of armor of which we are in need" (end = Osric) | Lewis' Note; Continue to Stormwind (Classic) |
| Osric's Crate | 16115 | quest item he hands out | "I gathered into this crate everything Lewis asked for" (start = Osric) | Dungar Longdrink (Classic) |

### [3230] Nazgrel and [6946] Renzik "The Shiv" (WoW Forever only)
| item | id | kind | quote | page |
|---|---|---|---|---|
| Document Box | 274041 | turn-in (both) | Nazgrel: "Ask him if any of these documents make any sense to him." with Document Box as progress item (start = Nazgrel); Renzik: same in State Secrets (Alliance) | Document Box; State Secrets (Horde / Alliance) |

The same item ID is listed under both veterans. If one item can carry only one veteran, keep one of them.

## NONE (checked) and REJECT per veteran
- [5734] Apothecary Keever: none (his page; quests Arms and Armor, Warfronts, Dread Infiltrators only).
- [13442] Arch Druid Renferal: Storm Crystal 17423 is already in A_items but was dropped by merge_filtered (commodity). Not re-added (Crystal Cluster, Ivus the Forest Lord).
- [4967] Archmage Tervosh: none. Shadowshard Fragment 17756 and the Zealous/Prodigious Shadowshard Pendants 17772/17773 are a generic Maraudon quest. The Missing Diplomat (14-16) gives no items. Forever hit "The Return of the King?" does not involve him.
- [8140] Brother Karman: none. Mistletoe 21519 is only a Winter Veil achievement criterion ("Using Mistletoe on him").
- [8197] Chronalis, [3329] Kor'jus, [3173] Swart, [3031] Tigor Skychaser, [11753] Gogo, [3679] Naralex: none (their pages and Classic pages list no loot or turn-in items; Swart's Forever page "Call of Fire (Skyborne)" has no item).
- [5159] Daryl Riknussun: none (Mild Spices 2678 is a vendor reagent of a cooking daily).
- [376] High Priestess Laurena: none. Classic quests give only spells (A Lack of Fear, Elune's Grace). Season of Discovery-only Diplomat Ring items rejected.
- [14753] Illiyana Moonblaze: Sentinel Basic/Standard/Advanced Care Package 19150/19151/19152 are rewards of reputation quests she starts, and the rest is Warsong Gulch vendor goods. REJECT.
- [6928] Innkeeper Grosk: Ukor's Burden 7629 is delivered to him in A Peon's Burden. REJECT (Ukor's errand, not about Grosk; see open questions).
- [2547] Ironpatch: none (Cataclysm quests only; the Bloodsail Orders merely mention him).
- [10181] Lady Sylvanas Windrunner: none. Classic quests (The Champion of the Banshee Queen, The Crimson Courier) give no item. TBC items (Letter Sealed by Sylvanas 23930, The Lady's Necklace 22597) are not Classic. Cruel Barb is VanCleef's weapon. Forever quest "A Token of Good Faith" delivers the head of Rudolph Gelhardt to her, but that item has no wiki page or item ID, so it cannot be added.
- [2423] Lord Aliden Perenolde: none. Taretha's Necklace 3498 is recovered from his mistress Elysa; the keys and rewards of The Rescue belong to other NPCs.
- [14394] Major Mattingly: Dragonslayer's Signet 18403, Onyxia Tooth Pendant 18404, Onyxia Blood Talisman 18406 (Celebrating Good Times, end = Mattingly): critic already ruled REJECT (quest is about the Onyxia victory), and they are already in A_items under Katrana. Onyxia Scale Cloak 15138 is a crafted item he only teaches.
- [11710] Mirador: none (page has no loot; the In Dreams rewards are Taelan's).
- [3936] Shandris: Ceremonial Elven Blade 11856 and Sanctimonial Rod 11857 stay REJECT (critic ruling). Gloves of the Dune / Marauder's Handwraps are rewards ended by Gracina.
- [1200] Morbent Fel: Torch of Holy Flame 7344, Night Watch Pantaloons 2954, Sparkmetal Coif 1282, Watch Master's Cloak 2953 are rewards of a quest Sven starts. REJECT.
- [3230] Nazgrel: Letter from Nazgrel 23662, Heavy Stone Axe 23550, Letter from the Mag'har 23569, Ominous Letter 23890 are Burning Crusade items. Admiral Proudmoore's Orders 4883 ends with Vol'jin.
- [6946] Renzik: retail Undermine items rejected. Classic rogue quests (SI:7, Redridge Rendezvous, Erion's Behest, Kingly Shakedown) give no item. Alcaz Operative Insignia 279471 is made from Fractured Insignias given by Renzik/Nazgrel/Rix, not by him alone, and has no drop line for him.
- [4720] Rizzle Brassbolts: none (vendor goods, Bar Fight quest).
- [3030] Siln Skychaser: none (Air/Earth/Fire/Water Totem 5178/5175/5176/5177 are the player's own totems turned in to Gotura Fourwinds).
- [40833] Tiala Whitemane: none. Forever quests The Staff of the Mountain / Paying Back the Pact use the "Staff of the Mountain", which has no wiki page or ID. Work Well Done rewards are Ketharas'.
- [7804] Trenton Lighthammer: Glimmering Mithril Insignia 10418, Sul'thraze the Lasher 9372 and the mithril armor pieces: REJECT, see open questions. Troll Temper: commodity.
- [328] Zaldimar Wefhellt: none (Speak with Jennea, Report to Jennea).
- [15460] Grunt Maug: none. Tin Bar 3576 and Horde Commendation Signet 21438 are generic war-effort goods; The Scepter of the Shifting Sands is not his.
- [1570] Arren other candidates: Scarlet Armband 3266 (stack of 12, commodity), Forsaken weapons and armor, Duskbat Wing, Scavenger Paw: REJECT.
- [1646] Baros other: Seal of Wrynn 2933 is the King's reward; A Simple Compass 2998 is a chest item.
- [11946] Drek'Thar other: Drek'thar's Spellbook is a Warcraft III item.
- [2487] Seahorn other: Blackwater Tunic (quest reward of The Bloodsail Buccaneers (5)) and post-Classic items rejected.

## Already in the database
None of the kept ids is in WarcraftLore/Data.lua.

## Open questions
1. Ukor's Burden 7629 (Grosk): a literal rule 3 turn-in, rejected as not about him. Easy to add back.
2. Trenton Lighthammer: Glimmering Mithril Insignia (given by Trenton to finish the Mithril Order chain) and Sul'thraze the Lasher (the sword he searches for, a Cataclysm-era story) are borderline.
3. Illiyana's Care Packages: items she hands out herself, but of a reputation quest.
4. Morbent's Bane is handed out by Sven, not Morbent; kept because the item exists only to kill him.
5. Sealed Description of Thredd's Visitor (Baros) and Scarlet Crusade Documents (Arren) are plot documents turned in to them; drop if the critic wants a stronger link.
6. Document Box 274041 appears under both Nazgrel and Renzik.
