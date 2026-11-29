# Audit of 45 random items (independent fact-check, 2026-11-29)

Sources: cached wiki pages (`_cache_pages.json`, `_cache_forever.json`) via `tools/research/item_lookup.py`, quest pages for every turn-in or reward, the veteran pages' loot tables, and `veterans.json`.
Checks per item: 1 ID/name, 2 exists in Classic Era or Forever, 3 connection of a kept kind, 4 note and gear, 5 blurb (true per veterans.json, at most 120 characters, no game codes, no post-Classic WoW history).

## Results

| id | name | veteran | verdict | what is wrong (quote) | fix |
|---|---|---|---|---|---|
| 17966 | Onyxia Hide Backpack | Onyxia | OK | "drops from {{C\|Onyxia}} in {{C\|Onyxia's Lair}}" | |
| 11366 | Helendis Riverhorn's Letter | Magistrate Solomon | OK | The True Masters: "end = [[Magistrate Solomon]]", letter is the objective | |
| 19982 | Duskbat Drape | Archmage Xylem | REMOVE | The Azure Key: "start = [[Archmage Xylem]] / end = [[Lord Jorach Ravenholdt]]". The reward is Jorach's ("take an enchanted garment from my stores"), and the quest is about Ravenholdt's key, not Xylem. This is a generic class-quest reward (brief rule 4: given by the NPC AND about them). | remove |
| 23045 | Shroud of Dominion | Sapphiron | OK | "drops from {{C\|Sapphiron}} in the {{expac\|Classic}} version of {{C\|Naxxramas}}" | |
| 23549 | Fortitude of the Scourge | Sapphiron | OK | Sapphiron drop. gear=false is right (a shoulder enchant, no slot) | |
| 18693 | Shivery Handwraps | Ras Frostwhisper | OK | Has a Classic version with the same ID; the Ras loot table lists it. Small wording point in the blurb ("rose as a lich; he led the cultists out of Andorhal") reverses the order of events, but no claim in it is false | |
| 6693 | Agamaggan's Clutch | Charlga Razorflank | OK | "drops from [[Charlga Razorflank]] in [[Razorfen Kraul]]" | |
| 16687 | Magister's Leggings | Baron Rivendare | OK | "drops from [[Baron Rivendare (tactics)\|Baron Rivendare]]"; listed in the tactics loot table | |
| 20255 | Whisperwalk Boots | Archmage Xylem | REMOVE | Same as Duskbat Drape: an Azure Key reward that Lord Jorach Ravenholdt hands out | remove |
| 4027 | Catelyn's Blade | Catelyn the Blade | FIX | gear wrong: "bind=quest ... use=Use the blade on the Altar of the Tides." The page has no slot, so it cannot be equipped | gear = false |
| 271205 | Abomination Bones | The Baron | OK | "dropped by [[The Baron]] in the Ruins of Lordaeron instance" (Forever only) | |
| 5848 | Hollow Vulture Bone | Pozzik | OK | Load Lightening: "Get 10 Hollow Vulture Bone for [[Pozzik]]". The blurb's "co-founded with Fizzle" is backed by the Pozzik page ("Pozzik and Fizzle have started hosting boat races") | |
| 21139 | Green Scepter Shard | Keeper Remulos | OK | The Champion Returns: "start=[[Keeper Remulos]]", shard "(provided)". The item page itself says it is "given ... by Eranikus the Redeemed". The sources disagree; the quest box backs the note | |
| 10847 | Dragon's Call | Shade of Eranikus | OK | "drops from the [[Shade of Eranikus]]" | |
| 13359 | Crown of Tyranny | Balnazzar | OK | "drops from [[Balnazzar (tactics)\|Balnazzar]] in the [[Stratholme Main Gate]] wing" | |
| 2944 | Cursed Eye of Paleth | Archbishop Benedictus | OK | Cleansing the Eye: "end=[[Archbishop Benedictus]]", eye is the objective. Held In Off-hand, so gear=true is right | |
| 8687 | Sealed Description of Thredd's Visitor | Master Mathias Shaw | OK | Shadow of the Past: "end = [[Master Mathias Shaw]]" | |
| 21139 | Green Scepter Shard | Anachronos | OK | "Take the Green Scepter Shard to Anachronos" | |
| 6692 | Pronged Reaver | Charlga Razorflank | OK | Charlga drop | |
| 22409 | Tunic of the Crescent Moon | Baron Rivendare | OK | "In {{expac\|Classic}}, they drop from [[Baron Rivendare (tactics)\|Baron Rivendare]] instead." | |
| 20085 | Arcane Shard | Archmage Xylem | OK | Destroy Morphaz: "Retrieve the Arcane Shard from [[Morphaz]] and return to [[Archmage Xylem]]" | |
| 23548 | Might of the Scourge | Sapphiron | OK | Sapphiron drop | |
| 16991 | Triage Bandage | Doctor Gustaf VanHowzen | OK | Triage (Alliance): "start = [[Doctor Gustaf VanHowzen]]", bandage "(provided)" | |
| 23198 | Idol of Brutality | Magistrate Barthilas | OK | "drops from [[Magistrate Barthilas]]"; relic slot, so gear=true is right | |
| 5103 | Washte Pawne's Feather | Jorn Skyseer | OK | "Bring Washte Pawne's Feather to [[Jorn Skyseer]]" | |
| 13353 | Book of the Dead | Balnazzar | OK | Balnazzar drop | |
| 6726 | Razzeric's Customized Seatbelt | Razzeric | OK | Safety First (2): "end = [[Razzeric]]", the quest is about his booster, and the item bears his name | |
| 7674 | Delivery to Mathias | Master Mathias Shaw | OK | Seek out SI: 7: "Deliver Keryn Sylvius's package to [[Master Mathias Shaw]]" | |
| 13360 | Gift of the Elven Magi | Grand Crusader Dathrohan | OK | Drops from Balnazzar, which is the same encounter, and the note says so. The item is also filed under Balnazzar, so it appears for two veterans (see design note) | |
| 277507 | Dalaran Sewer Key | Image of Archmage Modera | OK | "provided by the Image of Archmage Modera ... for [[Heart of Disruption]] ... a permanent key" | |
| 9436 | Faranell's Parcel | Master Apothecary Faranell | OK | Venom to the Undercity: "end = [[Master Apothecary Faranell]]" | |
| 22701 | Polar Leggings | Craftsman Wilhelm | OK (borderline) | ID checked on "Polar Leggings (Classic)" ("itemid=22701"). The cached page "Polar Leggings" is the retail 206432 version. Wilhelm starts The Only Song I Know... and makes the pants himself ("I can make a few variations of these pants"). This is a quest reward but not a generic one | |
| 21492 | Manslayer of the Qiraji | General Rajaxx | OK | "drops from [[General Rajaxx]]" | |
| 13372 | Slavedriver's Cane | Ramstein the Gorger | OK | "drops from [[Ramstein the Gorger]]" | |
| 5099 | Hoof of Lakota'mani | Jorn Skyseer | OK | "Bring the Hoof of Lakota'mani to Jorn" | |
| 18423 | Head of Onyxia | Onyxia | OK | ID checked on "Head of Onyxia (Classic)" ("itemid=18423 / addids=18422"). The cached base page shows WotLK IDs 49644/49643 | |
| 18717 | Hammer of the Grand Crusader | Grand Crusader Dathrohan | OK | Dathrohan page: "Balnazzar kept on him the greatsword [[Demonshear]] and the [[Hammer of the Grand Crusader]]" | |
| 5942 | Jeweled Pendant | Zor Lonetree | OK | Report to Zor: "end=[[Zor Lonetree]]", pendant "(provided)" | |
| 13952 | Iceblade Hacker | Ras Frostwhisper | OK | Classic version with the same ID; in the Ras loot table | |
| 16709 | Shadowcraft Pants | Baron Rivendare | OK | Rivendare drop | |
| 268518 | Head of the Baron | The Baron | OK | "[[Captain Truman]] wants it ... for [[Abominable Creatures]]" | |
| 13505 | Runeblade of Baron Rivendare | Baron Rivendare | OK | "In Classic, it drops from Baron Rivendare instead" | |
| 18643 | Cairne's Hoofprint | Cairne Bloodhoof | OK | "acquired from [[Cairne Bloodhoof]] during the Children's Week quest" | |
| 23053 | Stormrage's Talisman of Seething | Kel'Thuzad | OK | Kel'Thuzad drop (Classic Naxx) | |
| 4883 | Admiral Proudmoore's Orders | Vol'jin | OK | The Admiral's Orders (2): "start = [[Gar'Thok]] / end = [[Vol'jin]]" | |

All 45 blurbs are 120 characters or shorter, contain no game codes, and every claim is supported by veterans.json. None presents post-Classic events as WoW history.

## Counts

- OK: 42 (one borderline: Polar Leggings)
- FIX: 1 (Catelyn's Blade, gear flag)
- REMOVE: 2 (Duskbat Drape, Whisperwalk Boots)

Error rate per check type (out of 45):

| check | errors | rate |
|---|---|---|
| ID / name | 0 | 0 % |
| Exists in Classic/Forever | 0 | 0 % |
| Connection | 2 | 4.4 % |
| Note | 0 | 0 % |
| Gear | 1 | 2.2 % |
| Blurb | 0 (1 wording point) | 0 % |

## Judgment: random or systematic?

The errors are **systematic, but confined to two narrow, mechanically findable classes**:

1. **Connection: quest rewards where the veteran only starts the quest.** Both removals are class-quest rewards. Xylem starts the quest, but another NPC ends it, hands out the reward and is the subject of the quest (Lord Jorach Ravenholdt). The workers treated "the NPC starts the quest" as enough and skipped the "about them" half of rule 4. Only about 44 of the 363 merged items have a note saying "Reward ...". Several of them look like the same pattern, for example Crushridge Warmongers (Redpath), Delivery to Ridgewell, Malin's Request (2), The Grand Betrayal (Mekkatorque), the other Azure Key reward Ebon Mask, and arguably Destroy Morphaz.
2. **Gear flag on quest items.** I compared every item in merged_filtered.json with its page's `slot=`. Only 4 entries disagree: Catelyn's Blade (filed under both 2542 and 2496), The Scepter of the Shifting Sands (15192) and The Collector's Ring (240). In all three cases the page has `bind=quest` and no slot, yet the data has gear=true. They should all be gear=false.

ID, existence, note and blurb checks found nothing wrong. The cached base pages for Head of Onyxia and Polar Leggings show retail IDs, but the workers correctly used the "(Classic)" pages. The blurbs stay close to veterans.json.

Design note, not counted as an error: Balnazzar's loot is filed under both Balnazzar (10813) and Grand Crusader Dathrohan (10812), and the Green Scepter Shard under both Remulos and Anachronos. So these items show two veterans in the tooltip. That is defensible, but the owner should decide whether it is intended.

**A full re-check of all 370 items is not warranted.** Instead, re-check only the connection of the roughly 44 quest-reward items, asking whether the quest is about the veteran and whether the veteran hands out the reward. Then set gear=false on the 4 flagged quest items. The gear check is already done above.
