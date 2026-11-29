# R1 verdict (critic, 2026-11-29)

Checked every kept item: item page ID and name, Classic/Forever, connection kind, note, gear, blurb facts against `veterans.json`, length <= 120.
Pages not in the cache came from the wiki raw (Emerald Dragon items, Four Horsemen items, Tharg items, Army of the Black Dragon, An Audience with the King, Summoning Shadra (Classic), Four Horsemen (Classic)).
Classic IDs everywhere (the SoD copies 2341xx / 2363xx on the same pages are not used). All gear flags match the item slots.

## Apothecary Lydon (2216)
- PASS 9436 Faranell's Parcel – second owner on purpose (already under Faranell 2055). "Faranell's Parcel is provided by Apothecary Lydon to be delivered to Master Apothecary Faranell". Lydon is where it comes from.
- PASS 3495 Elixir of Suffering – Elixir of Suffering (2): start = Lydon, "(provided)".
- PASS 3497 Elixir of Pain – Elixir of Pain (2): start = Lydon, "What I have created with this blood, I like to call an Elixir of Pain."
- PASS 5588 Lydon's Toxin – Return to Thunder Bluff (1): start = Lydon, "Lydon's Toxin (provided)".
- PASS 3520 Tainted Keg – "with a concoction created by Apothecary Lydon"; Elixir of Agony (5) start = Lydon, "(provided)". Classic only.
- PASS 5628 Zamah's Note – Journey to Tarren Mill: end = Lydon.
- PASS 3468 Renferrel's Findings – "to be delivered to Apothecary Lydon".
- PASS 9324 Shadra's Venom – second owner on purpose (already under Shadra 2707). Summoning Shadra (Classic): end = Lydon, "bring her venom to Apothecary Lydon". A real turn-in.
- Blurb (105): "former young human alchemist" + "tests his poisons on his frog Umpi" in Tarren Mill; fine.

## Archmage Modera (246748)
- REJECT 277507 Dalaran Sewer Key – already in Data.lua under Image of Archmage Modera (269127), who is the NPC that hands it out. Not added twice.

## Aurora Skycaller (10304)
- FIX 13313 Sacred Highborne Writings – turn-in is right (Fragments of the Past (Classic): "bring them to Aurora Skycaller"). Blurb fixed: the story says she moved "just outside it, below Quel'Lithien Lodge", not to the lodge. New blurb (113): "High elf priestess who helped adventurers recreate the Crystal of Zin-Malor, then moved below Quel'Lithien Lodge."
- FIX 13347 Crystal of Zin-Malor – Classic trinket (gear true is right; it became a non-equippable quest item only in 3.1.0). She fuses it in Fragments of the Past (2), not (1): "Yes, I was able to reseal the relic". Note fixed to "(2)"; same blurb fix.

## Emeriss (14889)
- PASS 20621, 20623, 20622, 20599, 20624 – her own table: each page "drops from Emeriss, one of the Dragons of Nightmare". IDs 20621/20623/20622/20599/20624 match.
- PASS 20619, 20617, 20616, 20615, 20618, 20579, 20580, 20581, 20582 – the shared table: "can drop from any of the Dragons of Nightmare: Lethon, Emeriss, Ysondre and Taerar". (The Gloves of Delusional Power page copies the Dragonspur Wraps sentence by mistake, but lists the same four dragons.)
- PASS 20644 Nightmare Engulfed Object – second owner on purpose (under Remulos already). "This item is a guaranteed drop from Emeriss, Lethon, Taerar, and Ysondre."
- Blurb (116): green dragon of Ysera's flight, servant of the Nightmare, she and Lethon attack Eranikus in Stormrage. All in veterans.json.

## Huntress Swiftriver (15457)
- REJECT 6887 Spotted Yellowtail – a cooked fish anyone can make or buy. The war effort turn-in is a commodity quest (same ruling as Grunt Maug's Tin Bar in R2 and the commodity filter in round 1). Every stack of the fish in the game would get the tooltip.

## Malfurion Stormrage (15362)
- PASS 20600 Malfurion's Signet Ring – Waking Legends: "Take his ring, <name>. It has served its purpose for Malfurion." His own ring. Finger slot, gear true. Classic ID 20600 (234155 is SoD).
- REJECT 20644 Nightmare Engulfed Object – already under Remulos and now under Emeriss and Lethon as a drop. The page calls it "An unknown object shrouded in nightmares"; it ends at Remulos. Malfurion only appears when it is cleansed, and his ring already carries his tooltip.

## Mordent Evenshade (253471)
- PASS 282404 Narassin's Tome (Forever) – "<Hand over Narassin's Tome, and show Mordent the orb, hilt, and blade.>" and later "the tome you brought me". A real hand-over. Also kept under Athrikus (his own book); two owners on purpose.
- REJECT 282337 Befouled Water Globe – only "show Mordent the orb". It is never handed over. It is cleansed at the Shrine of Coalescence, and the secret starts with Je'neu / Onu.
- REJECT 282548 Star of Elune (Forever) – he only asks for it ("First, we will need a Star of Elune"). It comes from the Shen'dralar Vault in Feralas and is not handed to him.

## Sharlindra (2227)
- PASS 3554 Crown of Will – The Crown of Will (5): end = Sharlindra, "(provided)". Classic only. Blurb (111) matches the story (Melisara sends adventurers with the crown).

## Sir Zeliek (16063)
- PASS 22811 Soulstring, 22691 Corrupted Ashbringer, 23071 Leggings of Apocalypse, 22809 Maul of the Redeemed Crusader, 23025 Seal of the Damned, 23027 Warmth of Forgiveness – all on the "Non-set Loot" table of Four Horsemen (Classic), and each page says "drops from the Four Horsemen in the Classic version of Naxxramas". IDs are the Classic ones (2363xx are SoD). No Wrath 3.0 Naxx IDs.
- PASS 22349 Desecrated Breastplate, 22351 Desecrated Robe, 22350 Desecrated Tunic – the "Tier 3 Set Tokens" table of Four Horsemen (Classic). Tokens, gear false is right.
- Blurb (118): Silver Hand paladin, keeps his sanity and morals, forced to slay what he held dear. Fine.

## Tharg (4502)
- PASS 9706 Tharg's Disk, 10702 Enormous Ogre Boots – Army of the Black Dragon: start = Tharg (Classic quest 1168). It is about him: "Black dragons kill many ogre. Kill Tharg's wife. ... Me want revenge. Me want to go home." Rule 4 is met (his quest, his wife, his home). Off Hand / Feet, gear true.
- Blurb (113) matches the story.

## Ras Frostwhisper (10508)
- PASS 273112 Blueprint: Alchemy Laboratory (Forever) – "drops from Ras Frostwhisper in Scholomance". Not in Data.lua yet. Blurb (85) fine.

## Athrikus Narassin (3660)
- PASS 282404 Narassin's Tome (Forever) – "defeat Athrikus Narassin and loot the Azsharan Key from his corpse to open the strongbox". The text is his own writing. Blurb exactly 120.

## Lady Katrana Prestor (1749)
- FIX 2956 Report on the Defias Brotherhood – An Audience with the King (Classic only): "end = Lady Katrana Prestor"; patch 3.0.2: "Lady Katrana Prestor, who used to accept the report". In Classic Era she is the turn-in, so she stays as a second owner next to Baros (R2). Note: the patch code is gone, now "Delivered to Lady Prestor in An Audience with the King (Classic)".

## Spot checks of rejects / none found
- Head of Nefarian for Anduin/Saurfang: stays REJECT (Classic turn-ins are Bolvar/Thrall; round-1 ruling).
- Gordo: Gordo's Task (Classic) ends at Junior Apothecary Holland, Gloom Weed goes to him. None, confirmed.
- Lexington Mortaim: page has only Quotes / External links. None, confirmed.
- Innkeeper Farley's An Undelivered Letter, Sir Zeliek's Splinter of Atiesh (drops in all of Naxx), and Sharlindra's Ethereal Talisman (generic reward): agree with REJECT.

## Counts
- Worker kept 47. PASS 39, FIX 3, REJECT 5, ADDED 0.
- `R1_checked.lua`: 42 items, 12 veterans (Archmage Modera and Huntress Swiftriver lost their only item).
- Deliberate second owners: 9436 (Faranell), 9324 (Shadra), 20644 (Remulos + Emeriss + Lethon), 282404 (Mordent + Athrikus), 2956 (Katrana + Baros).
