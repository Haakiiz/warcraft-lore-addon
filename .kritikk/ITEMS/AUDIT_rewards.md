# Audit of the 41 quest-reward items (rule 4, 2026-11-29)

Rule: keep a quest reward only when the veteran gives or ends the quest AND the quest is about them (their enemy, their lost thing, their people, their story). Every quest page and item page was opened (cache via `item_lookup.py`, otherwise wiki raw). IDs and slots were checked against the item pages; for Wilhelm's leggings the `(Classic)` pages were used (the base pages show the retail 2064xx IDs).

| id | name | veteran | quest | verdict | quote |
|---|---|---|---|---|---|
| 9623 | Civinad Robes | High Tinker Mekkatorque | The Grand Betrayal | KEEP | "I trusted Thermaplugg ... Kill the betrayer." |
| 9625 | Dual Reinforced Leggings | High Tinker Mekkatorque | The Grand Betrayal | KEEP | same |
| 9624 | Triprunner Dungarees | High Tinker Mekkatorque | The Grand Betrayal | KEEP | same |
| 4975 | Vigilant Buckler | Archmage Malin | Malin's Request (2) | KEEP | "let Malin know that Kryten an' I'll be home soon"; chain is his request (Trelane, per his story) |
| 15104 | Wingborne Boots | Archmage Malin | Malin's Request (2) | KEEP | same |
| 6726 | Razzeric's Customized Seatbelt | Razzeric | Safety First (2) | KEEP | "deliver Razzeric's seaforium booster back to him" |
| 6727 | Razzeric's Racing Grips | Razzeric | Safety First (2) | KEEP | same |
| 6729 | Fizzle's Zippy Lighter | Fizzle Brassbolts | News for Fizzle | KEEP | "I'm sure it will work for Fizzle's pistons" |
| 6757 | Jaina's Signet Ring | Lady Jaina Proudmoore | The Missing Diplomat (17) | KEEP | starts and ends with Jaina; "This is Lady Jaina Proudmoore's ring" |
| 270072 | Alterac Assassin's Gloves | Marshal Redpath | Crushridge Warmongers | KEEP (borderline) | "keep their distance from Alliance territory"; his story: "eager to rid the region of ... Crushridge ogres" |
| 5249 | Burning Sliver | Marshal Redpath | Crushridge Warmongers | KEEP (borderline) | same |
| 3763 | Lunar Buckler | Marshal Redpath | Crushridge Warmongers | KEEP (borderline) | same |
| 20036 | Fire Ruby | Archmage Xylem | Destroy Morphaz | KEEP | "he overwhelmed me in a bold ambush and consumed my apprentice whole" |
| 20035 | Glacial Spike (dagger) | Archmage Xylem | Destroy Morphaz | KEEP | same; "My first creation is yours" |
| 20037 | Arcane Crystal Pendant | Archmage Xylem | Destroy Morphaz | KEEP | same |
| 15860 | Blinkstrike Armguards | Count Remington Ridgewell | Delivery to Ridgewell | KEEP | chain starts with him: "objects that would fit nicely into our family museum" |
| 15861 | Swiftfoot Treads | Count Remington Ridgewell | Delivery to Ridgewell | KEEP | same |
| 279837 | Fallen Guard's Pendant | Image of Archmage Modera | Starving Arcane | KEEP (borderline) | "it would be a favor to the Kirin Tor if you could cull this elemental throng" (her city) |
| 279838 | Arcane Infused Rod | Image of Archmage Modera | Starving Arcane | KEEP (borderline) | same |
| 279839 | Spellguard Pauldrons | Image of Archmage Modera | Heart of Disruption (Alliance) | KEEP | "Take this key and meet me in the citadel ... We must put an end to this disruption." |
| 279840 | Renewing Footpads | Image of Archmage Modera | Heart of Disruption (Alliance) | KEEP | same |
| 279841 | Defender of Dalaran | Image of Archmage Modera | Heart of Disruption (Alliance) | KEEP | same |
| 12545 | Eye of Orgrimmar | Princess Moira Bronzebeard | The Princess Saved? | KEEP | "You have slain my husband ... My child will be born into this world without a father." |
| 12548 | Magni's Will | Princess Moira Bronzebeard | The Princess's Surprise | KEEP | "tell my father that the heir to the Kingdom of Ironforge will be a Dark Iron dwarf" |
| 12543 | Songstone of Ironforge | Princess Moira Bronzebeard | The Princess's Surprise | KEEP | same |
| 11874 | Clouddrift Mantle | Arei | Ancient Spirit | KEEP | "Escort Arei to safety"; "Help me find my way home." |
| 11873 | Ethereal Mist Cape | Arei | Ancient Spirit | KEEP | same |
| 16058 | Fordring's Seal | Tirion Fordring | In Dreams | KEEP | "The death of my son ... These possessions of my past" |
| 15411 | Mark of Fordring | Tirion Fordring | In Dreams | KEEP | same |
| 19970 | Arcanite Fishing Pole | Riggle Bassbait | Master Angler (Classic; "Grand Prize" is the 5.1+ version) | KEEP | his contest: "Just be the FIRST PERSON to bring me 40 Tastyfish" |
| 19971 | High Test Eternium Fishing Line | Riggle Bassbait | Grand Prize (5.1+ only) | REMOVE | Classic "Master Angler" rewards only the pole and hook; in Classic the line comes from Fishbot 5000's "Rare Fish - Dezian Queenfish" ("I seek rare fish for Fishmaster Bluegill"), not from Riggle |
| 19979 | Hook of the Master Angler | Riggle Bassbait | Master Angler | KEEP | same as pole; in Forever "winners can trade an Extravagant Extravaganza Coin for this trinket" |
| 22700 | Glacial Leggings | Craftsman Wilhelm | The Only Song I Know... | KEEP (borderline) | "Omarion left me with one recipe ... I can make a few variations of these pants" |
| 22699 | Icebane Leggings | Craftsman Wilhelm | The Only Song I Know... | KEEP (borderline) | same |
| 22702 | Icy Scale Leggings | Craftsman Wilhelm | The Only Song I Know... | KEEP (borderline) | same |
| 22701 | Polar Leggings | Craftsman Wilhelm | The Only Song I Know... | KEEP (borderline) | same |
| 4945 | Faintly Glowing Skull | Master Gadrin | Minshina's Skull | KEEP | "I hear the voice of my brother, Minshina, calling to me in my dreams." |
| 271716 | Explorer's League Dustcover | High Explorer Magellas | Prehistoric Prism | KEEP (borderline) | ends with him; "donate it to the museum"; "You've done the League a great service" (his league and his relic-cataloguing story; started by Prospector Whelgar) |
| 271767 | Healer's Staff | High Explorer Magellas | Prehistoric Prism | KEEP (borderline) | same |
| 271766 | Heavehammer | High Explorer Magellas | Prehistoric Prism | KEEP (borderline) | same |
| 2000 | Archeus | Watcher Ladimore | A Daughter's Love | KEEP | "Take Sarah Ladimore's ring to Morgan Ladimore's grave"; flavor "Morgan Ladimore's sword." |

## Note and gear flags

- 19970, 19979 (and 19971 if kept): note says "Grand Prize", which is the post-5.1 quest. Classic Era quest is **Master Angler** (same id 8193). Suggested note: "Reward from Master Angler, Riggle Bassbait's Fishing Extravaganza prize". For 19979 in Forever the hook is bought with an Extravagant Extravaganza Coin, not handed out directly.
- 12545 Eye of Orgrimmar: note is correct ("given by Moira (ends at Thrall)").
- 2000 Archeus: correct, the Classic reward is item 2000 (the 4.0.3+ page lists Restored/Refurbished/Reconditioned Archeus instead).
- Gear flags: all 41 match the item pages (every gear=true item has an equip slot; 19971 and 4945 have none and are gear=false).
- IDs: all 41 match (Wilhelm's four checked on the `(Classic)` pages: 22700, 22699, 22702, 22701).

## Counts

- KEEP: 40 (of which 12 borderline: Redpath x3, Modera Starving Arcane x2, Wilhelm x4, Magellas x3)
- REMOVE: 1 (19971)
- Note fixes: 2 (19970, 19979)
