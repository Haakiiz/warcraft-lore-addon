# R2 verdict (critic, 2026-11-29)

Checked every kept item: item page ID and name, Classic/Forever, connection kind, note, gear, blurb facts against `veterans.json`, length <= 120.
Pages not in the cache came from the wiki raw. Classic IDs everywhere. All gear flags match the item slots.

## Baros Alexston (1646)
- FIX 2956 Report on the Defias Brotherhood – the book starts "From the hand of Baros Alexston, Office of the City Architect"; An Audience with the King start = Baros, "(Provided)". His own report. Note made exact: "His own report on the Defias; he gives it to you to deliver in An Audience with the King". Also kept under Katrana (R1, the Classic turn-in), so two owners on purpose.
- PASS 2874 An Unsent Letter – "It is addressed to Baros Alexston"; The Unsent Letter end = Baros. Classic only, not in Data.lua.
- PASS 8687 Sealed Description of Thredd's Visitor – second owner on purpose (already under Shaw 332). The Curious Visitor: end = Baros, "Bring the Sealed Description of Thredd's Visitor to Baros Alexston". He then provides it for Shadow of the Past, so it really passes through his hands in his own Lescovar chain.
- Blurb (116): city architect who rebuilt the city with VanCleef in the Stonemasons' Guild, and the rebellion split them. Fine.

## Executor Arren (1570)
- PASS 2885 Scarlet Crusade Documents – The Red Messenger (Classic only): start = Arren, objective "Scarlet Crusade Documents", "return any information you find to Executor Arren"; Vital Intelligence (Classic): start = Arren, "(provided)". A turn-in to him, then handed out by him. The note is right. Blurb (118) fine.

## Drek'Thar (11946)
- PASS 19483 Peeling the Onion – flavor "The How to Guide On Dismantling the Stormpike - By Drek'Thar". The Drek'Thar page, Notes: "Drek'Thar has authored a few books, including: ... Peeling the Onion, a guide to Frostwolf strategy". His own book.
- FIX 18363 Frost Shock and You – flavor "-By Drek'Thar"; the Drek'Thar page lists it among the books he wrote ("which started a level 59 shaman quest"). Kept. But it drops in Dire Maul and starts one quest, not a chain. New note: "Book by Drek'Thar; drops in Dire Maul and starts a shaman quest".
- Blurb (109) fine.

## Shandris Feathermoon (3936)
- FIX 11466 Raschal's Report – Rise of the Silithid (Feralas): start = Shandris, "I am entrusting you with a copy of the report Raschal made", "(provided)". A quest item she hands you. Blurb: the story says she sends adventurers "to investigate the Hatecrest naga", not "against" them, and the old text was 119 characters. New blurb (116): "General of the Sentinel Army, commanding Feathermoon Stronghold, who sends adventurers to investigate the Hatecrest."

## Fleet Master Seahorn (2487)
- PASS 4494 Seahorn's Sealed Letter – Sunken Treasure (5): start = Seahorn, "Deliver Seahorn's Letter", "(provided)".
- PASS 4502 Sample Elven Gem – Sunken Treasure (4): end = Seahorn, "Take him this sample as proof."
- PASS 3920 Bloodsail Charts, 3921 Bloodsail Orders – The Bloodsail Buccaneers (4): start/end = Seahorn, "Bring me their charts along with their written orders". Bloodsail Orders (Classic) page has ID 3921.
- Blurb (99) fine.

## Morbent Fel (1200)
- FIX 7297 Morbent's Bane – the Classic page has ID 7297 (60212 is the Cataclysm quest item). It is a Held In Off-hand item, so gear true is right. "Removes the protective enchantments around Morbent Fel." It is named after him, exists only to be used on him, and is named in his story text, so I keep it. Note: it is an off-hand, not a weapon. New note: "Off-hand forged to strip Morbent Fel's barrier; used on him in the quest Morbent Fel". Torch of Holy Flame and the other rewards stay REJECT (Sven's quest).

## Osric Strang (1323)
- PASS 15998 Lewis' Note – "Osric, Please find below the list of armor..."; Continue to Stormwind (Classic) end = Osric.
- PASS 16115 Osric's Crate – Dungar Longdrink (Classic): start = Osric, "I gathered into this crate everything Lewis asked for", "(provided)".
- Blurb (118) fine.

## Nazgrel (3230) and Renzik "The Shiv" (6946) – Document Box 274041
- FIX (Nazgrel) and FIX (Renzik): both are real. Document Box: "Alliance characters should bring the box to Renzik ... Horde characters should bring the box to Nazgrel". State Secrets (Horde): start = Nazgrel, progress item Document Box, "Nazgrel's eyes widen when you show him the box". State Secrets (Alliance): start = Renzik, "Renzik's eyes widen...". Each is the faction turn-in, so the item is kept under both. Notes now say which faction: "Horde characters bring it to Nazgrel in State Secrets (WoW Forever only)" / "Alliance characters bring it to Renzik in State Secrets (WoW Forever only)". Blurbs (107 / 100) fine.

## Lethon (14888)
- FIX all 16 (blurb only). Items are right: 20625, 20626, 20627, 20628, 20630, 20629 each say "drop(s) from Lethon, one of the Dragons of Nightmare" (his own table, Classic IDs; 2341xx are SoD). 20619, 20617, 20616, 20615, 20618, 20579, 20580, 20581, 20582 are the shared table ("Lethon, Emeriss, Ysondre and Taerar"). 20644 is a guaranteed drop from all four (second owner next to Remulos, on purpose).
- Blurb: "torn apart at the edge of the Emerald Dream" was written as a plain fact. It is a novel event: veterans.json says "the unstable boundary between the Emerald Dream and Azeroth ... tear both dragons apart". The book is now named. New blurb (120): "One of Ysera's wayward dragons and a strong servant of the Nightmare; in Stormrage he is torn apart at the Dream's edge."

## Open questions decided
1. Ukor's Burden 7629 (Innkeeper Grosk): REJECT stays. A Peon's Burden is Ukor's errand ("Bring Ukor's Burden to Innkeeper Grosk"), and it has nothing to do with Grosk's story.
2. Trenton Lighthammer (7804): ADDED Glimmering Mithril Insignia 10418 (below). Sul'thraze the Lasher stays REJECT (his search for it is a Cataclysm story, and it drops in Zul'Farrak).
3. Illiyana's Sentinel Care Packages: REJECT stays (generic reputation-quest rewards).
4. Morbent's Bane: PASS (see above).
5. Sealed Description (Baros) and Scarlet Crusade Documents (Arren): both PASS, as real turn-ins in their own chains.
6. Document Box: kept under both (faction-split turn-in).

## ADDED
- ADDED [7804] Trenton Lighthammer – 10418 Glimmering Mithril Insignia. Did You Lose This? (Classic only): start = Trenton, reward Glimmering Mithril Insignia, objective "Watch Trenton Work", completion "Rise and be recognized, <name>, blacksmith of the Mithril Order." He makes it and gives it to you as the sign of his own Order (his story: "blacksmith of the Mithril Order"). Trinket, gear true. Not in Data.lua. Borderline: drop it if profession-chain rewards should stay out.
  Blurb (118): "Night elf blacksmith of the Mithril Order by Gadgetzan, who trains armorsmiths and wants troll temper from Zul'Farrak." ("night elf" follows veterans.json; the wiki says high elf.)

## Spot checks of none found
- Innkeeper Grosk page: only A Peon's Burden {{questfinish}}. Confirmed.
- Trenton Lighthammer page: Quests section checked, see the ADDED line above.
- Illiyana Moonblaze: reputation and vendor items only. Confirmed.

## Counts
- Worker kept 32. PASS 10, FIX 22 (16 of them are the Lethon blurb), REJECT 0, ADDED 1.
- `R2_checked.lua`: 33 items, 11 veterans.
- Deliberate second owners: 2956 (Baros + Katrana), 8687 (Shaw + Baros), 20644 (Remulos + Emeriss + Lethon), 274041 (Nazgrel + Renzik).
