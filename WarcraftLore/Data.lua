-- Data.lua – the Warcraft Lore database
--
-- One entry per NPC, keyed by NPC ID: [NPC ID] = { ... }.
-- Find an NPC's ID in game with /wcl id (target the NPC first).
--
-- FIELDS
--   name        (required) The NPC's name in WoW (English client).
--   zone        (required) The zone the NPC stands in, e.g. "Orgrimmar".
--   coords      (optional) Map coordinates as text, e.g. "32.0, 37.8". "" if unknown.
--   alsoIn      (optional) Other zones the NPC also walks through, e.g. { "Desolace", "Feralas" }.
--   related     (optional) NPC IDs of other entries tied to this one (family, allies, rivals), e.g. { 3230, 10540 }.
--               One side is enough: the lore window shows the link on both entries.
--   roams       (optional) true for an NPC that is often not at its coords: it patrols, moves between
--               spawn points or only appears during an event. Its map pin stays, but walking past the
--               coords gives no "usually found near here" hint in chat.
--   forever     (optional) true for an NPC that only WoW Forever has (its new zones: Mount Hyjal, Dalaran,
--               Riverglades ...). The Classic Era build drops these entries when it loads.
--   appearances (required) List of appearances in the RTS games. Each has:
--       game      "WC1"  = Warcraft: Orcs & Humans
--                 "WC2"  = Warcraft II: Tides of Darkness
--                 "BTDP" = Warcraft II: Beyond the Dark Portal
--                 "WC3"  = Warcraft III: Reign of Chaos
--                 "TFT"  = Warcraft III: The Frozen Throne
--                 "FK"   = Warcraft III Reforged: Forsaken Kingdom (the new Undead campaign)
--                 "BOOK" = Warcraft novels and books (campaign = book title, missions = chapters)
--                 Characters Reforged added to old RoC/TFT missions keep WC3/TFT;
--                 say "Reforged only" in the role. A BOOK appearance is never a game appearance:
--                 use it only for what happens in the book.
--       campaign  Campaign and side, e.g. "The Invasion of Kalimdor (Orc)". "" if unknown.
--       missions  List of mission names (original English titles). {} if unknown.
--       role      The role there: hero, unit, quest giver, mentioned in dialogue, …
--   story       (optional) 3–10 sentences (1–2 paragraphs) bridging the RTS games / pre-WoW books to WoW. "" if unknown.
--   items       (optional) WoW items tied to the NPC:
--                 { id = <item ID>, name = "<name>", note = "<how it is connected>" }
--   portrait    (optional) File name (without extension) of a portrait you added yourself
--               in WarcraftLore/Portraits/, e.g. "Thrall" for Portraits/Thrall.tga.
--               Without it the window shows the NPC's normal WoW portrait.
--   sources     (required) List of links (http/https).
--   confidence  (required) "confirmed". Only confirmed veterans ship; leave out anything you cannot
--               confirm from a source (tests/validate_db.py rejects "uncertain").
--
-- Rule: never invent mission names, items or NPC IDs. If something is missing, leave the field empty.
-- Run tests/validate_db.py after changes.
--
-- NPC IDs and coordinates come from Wowhead Classic. Forever may change them,
-- so check them in game with /wcl id.

local _, ns = ...

ns.NPCS = {

    -- ===================================================================== Orgrimmar
    [15460] = {
        name = "Grunt Maug",
        zone = "Orgrimmar",
        coords = "",
        appearances = {
            {
                game = "WC3",
                campaign = "The Invasion of Kalimdor (Orc)",
                missions = { "To Tame a Land" },
                role = "One of the grunts guarding the front gate of Orgrimmar, named Maug (Warcraft III: Reforged only)",
            },
        },
        story = "If you played Warcraft III: Reforged's Orc bonus campaign, you walked right past Grunt Maug without knowing his name would matter later. "
             .. "He was one of the grunts standing watch at the front gate of the newly built Orgrimmar when Rexxar first arrived in To Tame a Land.\n\n"
             .. "Years later, Maug is still serving the Horde in Orgrimmar's Valley of Spirits—though he has traded gate duty for war logistics. "
             .. "During the Ahn'Qiraj war effort, he gathers 22,000 tin bars from adventurers so the Horde's smiths can forge weapons and armor for the coming campaign in Silithus.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Grunt_Maug",
            "https://warcraft.wiki.gg/wiki/To_Tame_a_Land_(WC3_Orc)",
        },
        confidence = "confirmed",
    },

    [4949] = {
        name = "Thrall",
        zone = "Orgrimmar",
        coords = "32.0, 37.8",
        related = { 3230, 10540, 3057, 4968, 10182, 3391 },
        appearances = {
            {
                game = "WC3",
                campaign = "Exodus of the Horde (Prologue)",
                missions = { "Thrall's Vision" },
                role = "Cinematic: wakes from a dream in which the Prophet tells him to lead the Horde west",
            },
            {
                game = "WC3",
                campaign = "The Invasion of Kalimdor (Orc)",
                missions = { "Landfall", "The Long March", "Cry of the Warsong",
                             "Where Wyverns Dare", "The Oracle", "By Demons Be Driven", "The Death of Hellscream" },
                role = "Playable hero (Far Seer); absent from chapters 4–5, which belong to Grom Hellscream; in the closing cinematic he faces Mannoroth with Grom",
            },
            {
                game = "WC3",
                campaign = "Eternity's End (Night Elf)",
                missions = { "The Last Guardian", "Twilight of the Gods" },
                role = "Allied commander (Far Seer): arrives with Jaina in The Last Guardian to hear the Prophet's warning, then fortifies the Horde base on Mount Hyjal against Archimonde's army in Twilight of the Gods",
            },
            {
                game = "TFT",
                campaign = "The Founding of Durotar (Orc bonus campaign)",
                missions = { "To Tame a Land", "Old Hatreds", "A Blaze of Glory" },
                role = "Allied NPC; the Warchief who gives Rexxar his orders and commands the Horde against Admiral Proudmoore",
            },
            {
                game = "BOOK",
                campaign = "Lord of the Clans",
                missions = {},
                role = "Protagonist: Go'el's life in the internment camps, his escape from Durnholde Keep, and his rise to Warchief",
            },
            {
                game = "BOOK",
                campaign = "Cycle of Hatred",
                missions = {},
                role = "Tries to keep the peace with Theramore while his chief warrior Burx attacks Northwatch Hold",
            },
            {
                game = "BOOK",
                campaign = "Of Blood and Honor",
                missions = {},
                role = "Leads an attack on Stratholme that saves Eitrigg from execution and lets him join the New Horde (chapter 7)",
            },
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Appoints Garrosh Hellscream acting warchief and travels to Nagrand to speak with the Furies",
            },
            {
                game = "BOOK",
                campaign = "Jaina Proudmoore: Tides of War",
                missions = {},
                role = "Leader of the Earthen Ring; meets Jaina in secret and refuses to return to the Horde to rein in Garrosh",
            },
            {
                game = "BOOK",
                campaign = "Thrall: Twilight of the Aspects",
                missions = {},
                role = "Protagonist: sent by Ysera through the Caverns of Time into an alternate timeline, where he relives the murder of his parents",
            },
            {
                game = "BOOK",
                campaign = "War Crimes",
                missions = {},
                role = "Suggests Baine Bloodhoof as Garrosh's defender and is called as Tyrande's witness at Garrosh's trial",
            },
        },
        story = "You followed Thrall from his very first prophetic dream in Warcraft III's Exodus of the Horde all the way to the Battle of Mount Hyjal. "
             .. "Raised as a gladiator in the human internment camps (told in the novel Lord of the Clans), he escaped Durnholde Keep, freed his people, and led the New Horde across the sea to Kalimdor—fighting beside Grom Hellscream to slay the pit lord Mannoroth and end the blood curse.\n\n"
             .. "In The Frozen Throne's Orc bonus campaign, he founded Durotar and raised Orgrimmar in honor of his father Durotan and his mentor Orgrim Doomhammer, relying on Rexxar to secure the young nation against Admiral Proudmoore. "
             .. "Between Warcraft III and WoW, in the novel Cycle of Hatred, he fought to keep a fragile peace with Jaina Proudmoore's Theramore. "
             .. "Today he rules as Warchief of the Horde from Grommash Hold in Orgrimmar's Valley of Wisdom.",
        items = {
            { id = 18422, name = "Head of Onyxia", note = "Turned in to Thrall for the quest Victory for the Horde", blurb = "The orc Far Seer who led the Horde to Kalimdor, allied with Jaina against Archimonde and founded Durotar.", gear = false },
            { id = 12630, name = "Head of Rend Blackhand", note = "Turned in to Thrall for the quest For The Horde! (the quest text says to present the head to the Warchief)", blurb = "The orc Far Seer who led the Horde to Kalimdor, allied with Jaina against Archimonde and founded Durotar.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/The_Last_Guardian_(WC3_Night_Elf)",
            "https://warcraft.wiki.gg/wiki/Thrall%27s_Vision_(WC3_demo)",
            "https://warcraft.wiki.gg/wiki/Thrall",
            "https://warcraft.wiki.gg/wiki/The_Invasion_of_Kalimdor",
            "https://warcraft.wiki.gg/wiki/To_Tame_a_Land",
            "https://warcraft.wiki.gg/wiki/Old_Hatreds_(WC3_Orc)",
            "https://warcraft.wiki.gg/wiki/A_Blaze_of_Glory_(WC3_Orc)",
            "https://warcraft.wiki.gg/wiki/Twilight_of_the_Gods_(WC3_Night_Elf)",
            "https://www.wowhead.com/classic/npc=4949/thrall",
        },
        confidence = "confirmed",
    },

    [3230] = {
        name = "Nazgrel",
        zone = "Orgrimmar",
        coords = "32.4, 36.0",
        appearances = {
            {
                game = "TFT",
                campaign = "The Founding of Durotar (Orc bonus campaign)",
                missions = { "To Tame a Land" },
                role = "Quest giver (Raider): asks Rexxar to stop the harpies raiding the supply caravans",
            },
            {
                game = "BOOK",
                campaign = "Cycle of Hatred",
                missions = {},
                role = "His men help carry the wounded orc Byrok to Thrall, and he readies the orc troops when the human army gathers at Northwatch Hold",
            },
        },
        story = "If you played The Frozen Throne's Orc bonus campaign, you met Nazgrel as the hardened captain guarding the young city of Orgrimmar. "
             .. "Freed from an Alliance internment camp by Thrall himself, he sent Rexxar to stop Queen Bloodfeather's harpies from raiding the supply caravans—and rode out beside the beastmaster when human raiders burned his watch post.\n\n"
             .. "Between Warcraft III and WoW, in the novel Cycle of Hatred, Nazgrel stayed on high alert as tensions flared near Northwatch Hold, never quite sharing Thrall's hope for peace with the Alliance. "
             .. "Now he stands at Thrall's side in Grommash Hold, still Orgrimmar's chief of security and ever-watchful for the next betrayal.",
        items = {
            { id = 274041, name = "Document Box", note = "Horde characters bring it to Nazgrel in State Secrets (WoW Forever only)", blurb = "Thrall's general and chief of security, freed from an internment camp and one of his most trusted advisors.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Nazgrel",
            "https://warcraft.wiki.gg/wiki/To_Tame_a_Land_(WC3_Orc)",
            "https://warcraft.wiki.gg/wiki/Cycle_of_Hatred",
            "https://www.wowhead.com/classic/npc=3230",
        },
        confidence = "confirmed",
    },

    [10540] = {
        name = "Vol'jin",
        zone = "Orgrimmar",
        coords = "34.2, 36.4",
        related = { 3205 },
        appearances = {
            {
                game = "TFT",
                campaign = "The Founding of Durotar (Orc bonus campaign)",
                missions = { "To Tame a Land", "Old Hatreds" },
                role = "Quest giver and advisor (Witch Doctor); the Darkspear chieftain turns Rexxar, Rokhan and Chen into spirit wyverns",
            },
            {
                game = "BOOK",
                campaign = "The Judgment",
                missions = {},
                role = "Protagonist: sent into First Home with his best friend Zalazane to be tested by the loa and become a shadow hunter",
            },
            {
                game = "BOOK",
                campaign = "Jaina Proudmoore: Tides of War",
                missions = {},
                role = "Leads the Darkspear at Northwatch Hold and in Garrosh's attack on Theramore, and questions the plan to drive out the night elves",
            },
            {
                game = "BOOK",
                campaign = "Vol'jin: Shadows of the Horde",
                missions = {},
                role = "Poisoned by Garrosh's assassins, recovers at the Shado-Pan Monastery with Chen Stormstout's help, and receives Shado-Pan monk training",
            },
            {
                game = "BOOK",
                campaign = "War Crimes",
                missions = {},
                role = "As Warchief he offers Baine Bloodhoof the role of Garrosh's defender, vetoes the Alliance's choice of Varian as accuser, and later testifies as Tyrande's witness",
            },
        },
        story = "Before he stood beside Thrall in Orgrimmar, Vol'jin fought to keep the Darkspear trolls alive in The Frozen Throne's Orc bonus campaign. "
             .. "As chieftain—having passed the loa's trials to become a shadow hunter in the short story The Judgment—he had stayed behind on the Darkspear isles, and it took Rexxar, Rokhan, and Chen Stormstout to help him evacuate his tribe when human fleets closed in. "
             .. "He even turned the heroes into spirit wyverns to sink the Alliance ships and urged Rexxar to rally the tauren and ogres to the Horde.\n\n"
             .. "After the war, Vol'jin led his people home to the Echo Isles, only for his former friend Zalazane to enslave much of the tribe with dark voodoo. "
             .. "Forced back to the mainland, Vol'jin founded Sen'jin Village on Durotar's southern coast, and now resides in Grommash Hold as Thrall's trusted advisor.",
        items = {
            { id = 4883, name = "Admiral Proudmoore's Orders", note = "Provided by Gar'Thok for The Admiral's Orders (2), delivered to Vol'jin in Orgrimmar", blurb = "Darkspear witch doctor who made Rexxar and friends spirit wyverns; in The Judgment he is tested at First Home.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Vol'jin",
            "https://warcraft.wiki.gg/wiki/To_Tame_a_Land_(WC3_Orc)",
            "https://warcraft.wiki.gg/wiki/Old_Hatreds_(WC3_Orc)",
            "https://warcraft.wiki.gg/wiki/The_Judgment",
            "https://www.wowhead.com/classic/npc=10540",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== Alterac Mountains
    [2257] = {
        name = "Mug'thol",
        zone = "Alterac Mountains",
        coords = "35.2, 54.0",
        appearances = {
            {
                game = "TFT",
                campaign = "Legacy of the Damned (Undead)",
                missions = { "The Dark Lady" },
                role = "Optional unit (Ogre Warlord of the Stonemaul): Sylvanas' banshees can possess him and his ogres to fight Varimathras",
            },
        },
        story = "The ogre warlord of Alterac is wearing a crown he was sent to deliver. "
             .. "In The Frozen Throne's Undead campaign, Sylvanas Windrunner had her banshees possess Mug'thol so his Stonemaul ogres would fight the dreadlord Varimathras instead of sitting out the war in the hills.\n\n"
             .. "Once Lordaeron fell, Sylvanas sent the still-possessed ogre and his warband into the ruins of Alterac to recover the Crown of Will. "
             .. "Instead of bringing it back, Mug'thol put the crown on his own head—breaking the banshee's hold in an instant. "
             .. "He claimed the ruins as warlord of the Crushridge ogres, and Horde adventurers are now sent to pry the crown back off his skull.",
        items = {
            { id = 3553, name = "Mug'thol's Head", note = "Quest item looted from him for \"The Crown of Will\"", blurb = "Ogre warlord of the Stonemaul, whose ogres Sylvanas' banshees possessed to fight Varimathras.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Mug%27thol",
            "https://warcraft.wiki.gg/wiki/Mug%27thol_(Warcraft_III)",
            "https://warcraft.wiki.gg/wiki/The_Dark_Lady_(WC3_Undead)",
            "https://www.wowhead.com/classic/npc=2257/mugthol",
            "https://www.wowhead.com/classic/item=3553",
        },
        confidence = "confirmed",
    },
    [2543] = {
        name = "Archmage Ansirem Runeweaver",
        zone = "Alterac Mountains",
        coords = "18.8, 78.5",
        alsoIn = { "Dalaran", "Zephras Isle" },
        foreverIDs = { 253958, 256621 },
        appearances = {
            {
                game = "WC3",
                campaign = "Path of the Damned (Undead)",
                missions = { "Under the Burning Sky" },
                role = "One of seven randomly named enemy archmage heroes (six on normal difficulty, all seven on hard) who oppose Arthas outside Dalaran while Kel'Thuzad summons Archimonde (Warcraft III: Reforged only)",
            },
            {
                game = "BOOK",
                campaign = "Jaina Proudmoore: Tides of War",
                missions = {},
                role = "Attends Council of Six meetings where Jaina asks for help defending Theramore and attacking Orgrimmar",
            },
            {
                game = "BOOK",
                campaign = "Quest for Pandaria",
                missions = {},
                role = "Arrives near Booty Bay with other magi to save his daughter Catelyn when the Bloodsail Buccaneers attack her crew",
            },
        },
        story = "In Warcraft III: Reforged's Undead campaign, Archmage Ansirem Runeweaver can appear among the Kirin Tor archmages who ride out to stop Arthas outside Dalaran while Kel'Thuzad summons Archimonde. "
             .. "As a member of the Council of Six, he survived the city's ruin when Archimonde tore Dalaran apart.\n\n"
             .. "Rather than abandoning the blasted grounds, Ansirem stayed behind in the Alterac Mountains beside the glowing dome of Dalaran Crater. "
             .. "There he continues the Kirin Tor's work, sending Alliance adventurers to track down arcane relics and uncover what the Scourge left behind.",
        items = {
            { id = 3960, name = "Bag of Water Elemental Bracers", note = "Provided for Magical Analysis, which ends with Ansirem", blurb = "Council of Six archmage; one of the randomly named enemy archmage heroes who oppose Arthas outside Dalaran.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Archmage_Ansirem_Runeweaver",
            "https://warcraft.wiki.gg/wiki/Under_the_Burning_Sky_(WC3_Undead)",
            "https://warcraft.wiki.gg/wiki/Jaina_Proudmoore:_Tides_of_War",
            "https://warcraft.wiki.gg/wiki/Quest_for_Pandaria",
            "https://www.wowhead.com/classic/npc=2543",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== Darnassus
    [4092] = {
        name = "Lariia",
        zone = "Darnassus",
        coords = "",
        appearances = {
            {
                game = "BOOK",
                campaign = "Elegy",
                missions = {},
                role = "Priestess of the Moon who scouts the burning city for Astarii Starseeker and reports the roads blocked, then stays in the Temple of the Moon with the last priestesses",
            },
        },
        story = "Lariia is a devoted priestess of the Sisterhood of Elune who tends the sacred halls of Darnassus. "
             .. "From inside the Temple of the Moon, she guides young night elf acolytes in the ways of the goddess and helps keep the ancient traditions of the priesthood alive in the new World Tree.\n\n"
             .. "While she spends her days quietly training priests beside the temple pools, she belongs to the same sisterhood that stood firm through the night elves' darkest hours—and her steadfast devotion would be tested again in the years to come.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Lariia",
            "https://warcraft.wiki.gg/wiki/Elegy",
        },
        confidence = "confirmed",
    },

    [7999] = {
        name = "Tyrande Whisperwind",
        zone = "Darnassus",
        coords = "38.4, 80.6",
        related = { 3936, 3516 },
        appearances = {
            {
                game = "WC3",
                campaign = "Eternity's End (Night Elf)",
                missions = { "Enemies at the Gate", "Daughters of the Moon", "The Awakening of Stormrage",
                             "The Druids Arise", "Brothers in Blood", "Twilight of the Gods" },
                role = "Playable hero (Priestess of the Moon)",
            },
            {
                game = "WC3",
                campaign = "Eternity's End (Night Elf)",
                missions = { "A Destiny of Flame and Sorrow", "The Last Guardian" },
                role = "Cutscenes only: the closing scene with Furion, and a speaking part in the interlude",
            },
            {
                game = "TFT",
                campaign = "Terror of the Tides (Night Elf)",
                missions = { "Balancing the Scales", "Shards of the Alliance" },
                role = "Playable hero (Priestess of the Moon)",
            },
            {
                game = "TFT",
                campaign = "Terror of the Tides (Night Elf)",
                missions = { "Unfinished Business", "A Parting of Ways" },
                role = "Speaking character in the cutscenes",
            },
            {
                game = "TFT",
                campaign = "Terror of the Tides (Night Elf)",
                missions = { "The Ruins of Dalaran" },
                role = "Mentioned only: Maiev says she saw her \"torn apart\"",
            },
            {
                game = "TFT",
                campaign = "Terror of the Tides (Night Elf)",
                missions = { "The Brothers Stormrage" },
                role = "Rescue target: the swept-away priestess whom Illidan and Malfurion save",
            },
            {
                game = "BOOK",
                campaign = "The Well of Eternity",
                missions = {},
                role = "In the novel, set about 10,000 years before the First War, she is Sister Tyrande, a novice priestess in Suramar who is kind to the captive orc Broxigar and later frees him with Krasus and Rhonin",
            },
            {
                game = "BOOK",
                campaign = "The Demon Soul",
                missions = {},
                role = "In the novel, set about 10,000 years before the First War, she appears as High Priestess Tyrande Whisperwind",
            },
            {
                game = "BOOK",
                campaign = "The Sundering",
                missions = {},
                role = "In the novel, set about 10,000 years before the First War, High Priestess Tyrande is abducted by Xavius and held in Queen Azshara's palace, where she refuses to join the queen's handmaidens",
            },
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "She learns through nightmares that Malfurion is dying, asks Broll Bearmantle to search the Emerald Dream and goes with him",
            },
            {
                game = "BOOK",
                campaign = "Wolfheart",
                missions = {},
                role = "Leads Alliance reinforcements into the battle for Ashenvale, blinds the invading Horde with Elune's light and is struck down by orc archers",
            },
            {
                game = "BOOK",
                campaign = "War Crimes",
                missions = {},
                role = "Accuser at Garrosh Hellscream's trial in the Temple of the White Tiger, opposite the defender Baine Bloodhoof",
            },
        },
        story = "You led Tyrande Whisperwind through Warcraft III's Night Elf campaign and The Frozen Throne—waking the druids, freeing Illidan, standing against Archimonde at Mount Hyjal, and later hunting Illidan alongside Maiev before being swept away and rescued by the Stormrage brothers. "
             .. "Long before that, during the War of the Ancients ten thousand years ago (in the War of the Ancients trilogy), she rose from a young novice in Suramar to High Priestess of Elune.\n\n"
             .. "After the Third War, Tyrande and Malfurion returned to Ashenvale to heal their shattered homeland, until Malfurion's spirit became trapped in the Emerald Dream. "
             .. "Left as the sole ruler of the night elves, she now presides from the Temple of the Moon in Darnassus, leading the Sentinels and the Sisterhood while clashing bitterly with Archdruid Fandral Staghelm over the planting of Teldrassil.",
        items = {
            { id = 9368, name = "Jer'kai's Signet Ring", note = "Delivered to Tyrande in Doling Justice (2).", blurb = "Night elf Priestess of the Moon and playable hero; in Stormrage she sends Broll to search the Dream for Malfurion.", gear = false },
            { id = 5188, name = "Filled Vessel", note = "Brought to Tyrande in Home of the Kaldorei.", blurb = "Night elf Priestess of the Moon and playable hero; in Stormrage she sends Broll to search the Dream for Malfurion.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Tyrande_Whisperwind",
            "https://warcraft.wiki.gg/wiki/Eternity%27s_End_(WC3_campaign)",
            "https://warcraft.wiki.gg/wiki/Terror_of_the_Tides",
            "https://warcraft.wiki.gg/wiki/Enemies_at_the_Gate_(WC3_Night_Elf)",
            "https://warcraft.wiki.gg/wiki/Daughters_of_the_Moon_(WC3_Night_Elf)",
            "https://warcraft.wiki.gg/wiki/The_Awakening_of_Stormrage_(WC3_Night_Elf)",
            "https://warcraft.wiki.gg/wiki/The_Druids_Arise_(WC3_Night_Elf)",
            "https://warcraft.wiki.gg/wiki/Brothers_in_Blood_(WC3_Night_Elf)",
            "https://warcraft.wiki.gg/wiki/A_Destiny_of_Flame_and_Sorrow_(WC3_Night_Elf)",
            "https://warcraft.wiki.gg/wiki/The_Last_Guardian_(WC3_Night_Elf)",
            "https://warcraft.wiki.gg/wiki/Twilight_of_the_Gods_(WC3_Night_Elf)",
            "https://warcraft.wiki.gg/wiki/Unfinished_Business_(WC3_Night_Elf)",
            "https://warcraft.wiki.gg/wiki/Balancing_the_Scales_(WC3_Night_Elf)",
            "https://warcraft.wiki.gg/wiki/Shards_of_the_Alliance_(WC3_Night_Elf)",
            "https://warcraft.wiki.gg/wiki/The_Ruins_of_Dalaran_(WC3_Night_Elf)",
            "https://warcraft.wiki.gg/wiki/The_Brothers_Stormrage_(WC3_Night_Elf)",
            "https://warcraft.wiki.gg/wiki/A_Parting_of_Ways_(WC3_Night_Elf)",
            "https://warcraft.wiki.gg/wiki/War_of_the_Ancients",
            "https://warcraft.wiki.gg/wiki/The_Well_of_Eternity",
            "https://warcraft.wiki.gg/wiki/The_Demon_Soul",
            "https://warcraft.wiki.gg/wiki/The_Sundering",
            "https://warcraft.wiki.gg/wiki/Stormrage",
            "https://warcraft.wiki.gg/wiki/Wolfheart",
            "https://warcraft.wiki.gg/wiki/War_Crimes",
            "https://warcraft.wiki.gg/wiki/Broxigar",
            "https://www.wowhead.com/classic/npc=7999/tyrande-whisperwind",
        },
        confidence = "confirmed",
    },

    [3516] = {
        name = "Arch Druid Fandral Staghelm",
        zone = "Darnassus",
        coords = "34.4, 8.4",
        appearances = {
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "Calls a convocation of druids on Teldrassil and insists on healing the tree, and the Nightmare Lord has tricked him with a vision of his dead son Valstann",
            },
            {
                game = "BOOK",
                campaign = "The War of the Shifting Sands",
                missions = {},
                role = "Leads the night elf armies against the qiraji in Silithus, cannot reach his son Valstann before the Qiraji general kills him, and later helps the bronze dragon Anachronos seal the gates of Ahn'Qiraj",
            },
        },
        story = "Long before the Third War, Fandral Staghelm led the night elf armies against the qiraji in Silithus (in the short story The War of the Shifting Sands). "
             .. "After watching the qiraji general cut down his own son Valstann, a grief-stricken Fandral helped the bronze dragon Anachronos seal Ahn'Qiraj behind the Scarab Wall.\n\n"
             .. "When the Third War cost the night elves Nordrassil and their immortality—and Malfurion's spirit fell into a coma in the Emerald Dream—leadership of the druids passed to Fandral. "
             .. "Determined to reclaim what was lost, he convinced the druids to plant a new World Tree, Teldrassil, off northern Kalimdor. "
             .. "The Dragon Aspects refused to bless it, corruption began to creep through its boughs, and today Fandral rules the Cenarion Enclave in Darnassus, proud, bitter, and openly at odds with Tyrande.",
        items = {
            { id = 5390, name = "Fandral's Message", note = "Quest item in \"Grove of the Ancients\", which he starts", blurb = "In the novel Stormrage the Nightmare Lord tricks him with a vision of his dead son Valstann.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/The_War_of_the_Shifting_Sands_(short_story)",
            "https://warcraft.wiki.gg/wiki/Fandral_Staghelm",
            "https://www.wowhead.com/classic/item=5390",
            "https://warcraft.wiki.gg/wiki/Stormrage",
            "https://www.wowhead.com/classic/npc=3516/arch-druid-fandral-staghelm",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== Darkshore
    [3660] = {
        name = "Athrikus Narassin",
        zone = "Darkshore",
        coords = "56.0, 26.0",
        appearances = {
            {
                game = "TFT",
                campaign = "The Founding of Durotar (Orc bonus campaign)",
                missions = { "A Blaze of Glory" },
                role = "Item lore only: the history text of the artifact Athrikus' Ring of Power tells his story; he does not appear as a unit",
            },
        },
        story = "If you found Athrikus' Ring of Power in The Frozen Throne's Orc bonus campaign, you read the grim history of Athrikus Narassin long before you ever met him. "
             .. "An ambitious Highborne who coveted the Well of Eternity, he was caught in the Great Sundering when the Well exploded, blasting his magical artifacts across Kalimdor.\n\n"
             .. "Athrikus survived the cataclysm, twisted by demonic power, and used it to bind the souls of lesser Highborne to himself in exchange for immortality. "
             .. "Today he leads the Cult of the Dark Strand from the Tower of Althalaxx in Darkshore, where Alliance scouts send adventurers to end his reign and bring back his head.",
        items = {
            { id = 5383, name = "Athrikus Narassin's Head", note = "Quest item dropped by him for the quest \"The Tower of Althalaxx\"", blurb = "His Ring of Power's item text says he coveted the Well of Eternity and was left imbued with demonic powers.", gear = false },
            { id = 5839, name = "Journal Page", note = "Dropped by Athrikus Narassin in Darkshore", blurb = "His Ring of Power's item text says he coveted the Well of Eternity and was left imbued with demonic powers.", gear = false },
            { id = 282406, name = "Azsharan Key", note = "Found on Athrikus Narassin's corpse atop the Tower of Althalaxx (WoW Forever only)", blurb = "His Ring of Power's item text says he coveted the Well of Eternity and was left imbued with demonic powers.", gear = false },
            { id = 282404, name = "Narassin's Tome", note = "Held in Narassin's Strongbox behind him; the Azsharan Key from his corpse opens it (WoW Forever only)", blurb = "Leader of the Cult of the Dark Strand at the Tower of Althalaxx, who coveted the Well of Eternity and its arcane powers.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Athrikus_Narassin",
            "https://warcraft.wiki.gg/wiki/Athrikus%27_Ring_of_Power",
            "https://warcraft.wiki.gg/wiki/A_Blaze_of_Glory_(WC3_Orc)",
            "https://www.wowhead.com/classic/npc=3660/athrikus-narassin",
            "https://www.wowhead.com/classic/item=5383",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== Durotar
    [3139] = {
        name = "Gar'Thok",
        zone = "Durotar",
        coords = "52.0, 43.4",
        related = { 3230 },
        appearances = {
            {
                game = "TFT",
                campaign = "The Founding of Durotar (Orc bonus campaign)",
                missions = { "To Tame a Land" },
                role = "Quest giver (Grunt, Nazgrel's lieutenant): sends Rexxar through the Beast Den to the observatory to survey the border; his outpost is later destroyed by the humans",
            },
        },
        story = "You first met Gar'Thok in The Frozen Throne's Orc bonus campaign, where he served as Nazgrel's lieutenant at an outlying watch post on the wild frontier of Durotar. "
             .. "When Rexxar passed through, Gar'Thok sent him past the quilboar-infested Beast Den to survey the border—only for Kul Tiras sailors to raid the outpost soon after and slaughter his men.\n\n"
             .. "Gar'Thok survived the massacre and fell back to the safety of Razor Hill. "
             .. "Today he stands near the town's barracks, passing his hard-won lessons on to young Horde recruits and sending them out to deal with Durotar's many threats.",
        items = {
            { id = 4883, name = "Admiral Proudmoore's Orders", note = "Turn-in: objective of The Admiral's Orders, which Gar'Thok ends", blurb = "Nazgrel's lieutenant who sent Rexxar to survey the border in The Founding of Durotar; the humans later raze his outpost.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Gar%27Thok",
            "https://warcraft.wiki.gg/wiki/Gar%27thok_(Warcraft_III)",
            "https://warcraft.wiki.gg/wiki/To_Tame_a_Land_(WC3_Orc)",
            "https://warcraft.wiki.gg/wiki/Founding_of_Durotar",
            "https://www.wowhead.com/classic/npc=3139/garthok",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== Mulgore and Thunder Bluff
    [3057] = {
        name = "Cairne Bloodhoof",
        zone = "Thunder Bluff",
        coords = "59.4, 51.4",
        related = { 2993, 4046, 5769 },
        appearances = {
            {
                game = "WC3",
                campaign = "The Invasion of Kalimdor (Orc)",
                missions = { "Landfall", "The Long March", "Where Wyverns Dare", "The Oracle", "By Demons Be Driven" },
                role = "Allied hero (Tauren Chieftain) fighting beside Thrall; in Landfall and The Long March he tells Thrall about the Oracle, and in all five missions he is on the Horde side",
            },
            {
                game = "TFT",
                campaign = "The Founding of Durotar (Orc bonus campaign)",
                missions = { "Old Hatreds", "A Blaze of Glory" },
                role = "Old Hatreds: the grieving chieftain whose aid Rexxar must secure; once Baine is rescued he joins as a Warrior Hero. A Blaze of Glory: hero fighting beside Rexxar against Admiral Proudmoore",
            },
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "Among the first tauren to fall under the Nightmare's sway and into slumber",
            },
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Main character: killed by Garrosh Hellscream in a mak'gora to the death in the Orgrimmar arena, after Magatha Grimtotem poisoned Garrosh's axe Gorehowl",
            },
        },
        story = "You fought beside Cairne Bloodhoof from the moment Thrall's Horde made landfall in Warcraft III, helping the Bloodhoof chieftain drive off centaur marauders and march north in search of the Oracle. "
             .. "In gratitude, Cairne pledged the tauren to the Horde—and when centaur later kidnapped his son Baine in The Frozen Throne's Orc bonus campaign, Rexxar rescued the boy and pulled Cairne out of his grief in time to march against Admiral Proudmoore.\n\n"
             .. "With the wars behind him, Cairne united the nomadic tauren tribes and led them to the green plains of Mulgore, raising their first permanent city high atop the mesas of Thunder Bluff. "
             .. "Today he stands as High Chieftain of the tauren, a steady voice of wisdom and honor within the Horde.",
        items = {
            { id = 18643, name = "Cairne's Hoofprint", note = "Quest item acquired from Cairne in the Children's Week quest \"Cairne's Hoofprint\"", blurb = "Tauren chieftain who tells Thrall of the Oracle and fights at his side; Rexxar must win his aid in Old Hatreds.", gear = false },
            { id = 4841, name = "Horn of Arra'chea", note = "Turn-in: brought to Cairne in Rites of the Earthmother (3); drops from Arra'chea", blurb = "Tauren chieftain who tells Thrall of the Oracle and fights at his side; Rexxar must win his aid in Old Hatreds.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Cairne_Bloodhoof",
            "https://warcraft.wiki.gg/wiki/Cairne_Bloodhoof_(Warcraft_III)",
            "https://warcraft.wiki.gg/wiki/Landfall_(WC3_Orc)",
            "https://warcraft.wiki.gg/wiki/The_Long_March_(WC3_Orc)",
            "https://warcraft.wiki.gg/wiki/Where_Wyverns_Dare_(WC3_Orc)",
            "https://warcraft.wiki.gg/wiki/The_Oracle_(WC3_Orc)",
            "https://warcraft.wiki.gg/wiki/By_Demons_Be_Driven_(WC3_Orc)",
            "https://warcraft.wiki.gg/wiki/Old_Hatreds_(WC3_Orc)",
            "https://warcraft.wiki.gg/wiki/A_Blaze_of_Glory_(WC3_Orc)",
            "https://warcraft.wiki.gg/wiki/Cairne%27s_Hoofprint",
            "https://www.wowhead.com/classic/npc=3057/cairne-bloodhoof",
            "https://www.wowhead.com/classic/item=18643",
        },
        confidence = "confirmed",
    },

    [2993] = {
        name = "Baine Bloodhoof",
        zone = "Mulgore",
        coords = "47.4, 60.2",
        appearances = {
            {
                game = "TFT",
                campaign = "The Founding of Durotar (Orc bonus campaign)",
                missions = { "Old Hatreds" },
                role = "Captive NPC (Cairne's son): kidnapped by centaur in Mulgore and rescued by Rexxar in the quest \"Rescue Cairne's Son\"",
            },
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "Guides the tauren in their resistance to the Nightmare and is forced to kill his friend Gam, whose vision the Nightmare twisted so that Baine looked like a centaur",
            },
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Main character: leads the tauren in Cairne's place during his father's absences, and after Cairne's death leads the assault that retakes Thunder Bluff from the Grimtotem tribe",
            },
            {
                game = "BOOK",
                campaign = "As Our Fathers Before Us",
                missions = {},
                role = "Main character: as high chieftain he agrees to send Mulgore's water to Orgrimmar, and with Hamuul he investigates the quilboar raids on the caravans",
            },
            {
                game = "BOOK",
                campaign = "Jaina Proudmoore: Tides of War",
                missions = {},
                role = "Co-leads the tauren and Darkspear army at Northwatch, confronts Garrosh over the molten giants and the Theramore attack, and has Perith Stormhoof warn Jaina Proudmoore of the attack",
            },
            {
                game = "BOOK",
                campaign = "War Crimes",
                missions = {},
                role = "Chosen by Vol'jin as Garrosh Hellscream's defender at his trial in the Temple of the White Tiger, opposite Tyrande Whisperwind",
            },
            {
                game = "BOOK",
                campaign = "Before the Storm",
                missions = {},
                role = "Sylvanas Windrunner tasks him with organizing the Horde's healing efforts and orders him to cut off contact with King Anduin Wrynn",
            },
            {
                game = "BOOK",
                campaign = "A Good War",
                missions = {},
                role = "Questions Varok Saurfang about the Horde's march through the Barrens; Saurfang realizes Baine knows something of the real plan to invade Ashenvale",
            },
        },
        story = "In The Frozen Throne's Orc bonus campaign, Baine Bloodhoof was the young tauren whose kidnapping nearly broke his father's spirit. "
             .. "After centaur led by Khiragg raided the tauren camp in Mulgore and carried him off, Cairne sank into despair until Rexxar tracked down the centaur with Bovan Windtotem's help, slew Khiragg, and brought Baine home.\n\n"
             .. "Having survived that brush with death, Baine grew into a trusted advisor at his father's side. "
             .. "Today he leads the tauren of Bloodhoof Village in Mulgore, keeping watch over the Venture Company's encroachment and defending the plains from the Palemane gnolls.",
        items = {
            { id = 4783, name = "Totem of Hawkwind", note = "Provided by Chief Hawkwind for Rites of the Earthmother (2), delivered to Baine in Bloodhoof Village", blurb = "Cairne's son, kidnapped by centaur and rescued by Rexxar; in Stormrage he leads the tauren against the Nightmare.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Baine_Bloodhoof",
            "https://warcraft.wiki.gg/wiki/Baine_Bloodhoof_(Warcraft_III)",
            "https://warcraft.wiki.gg/wiki/Old_Hatreds_(WC3_Orc)",
            "https://warcraft.wiki.gg/wiki/Stormrage",
            "https://www.wowhead.com/classic/npc=2993/baine-bloodhoof",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== The Barrens
    [3391] = {
        name = "Gazlowe",
        zone = "The Barrens",
        coords = "62.6, 36.2",
        appearances = {
            {
                game = "TFT",
                campaign = "The Founding of Durotar (Orc bonus campaign)",
                missions = { "To Tame a Land" },
                role = "Quest giver (Engineer): sends Rexxar into the tunnels under Orgrimmar to seal off the kobold dens",
            },
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Thrall hires him to rebuild Orgrimmar after rogue fire elementals devastated the city",
            },
            {
                game = "BOOK",
                campaign = "The Goblin Way",
                missions = {},
                role = "On his \"factfinding\" tours he strong-arms Marin Noggenfogger into letting him inspect his mine, and the two agree to align their cartels",
            },
            {
                game = "BOOK",
                campaign = "Traveler: The Spiral Path",
                missions = {},
                role = "Sponsors the Speedbarge boat race, lets Aram pilot for him, and helps the travelers into Gadgetzan and out again aboard his zeppelin Cloudkicker",
            },
        },
        story = "The tunnels beneath Orgrimmar were dug by the same goblin who now runs Ratchet. "
             .. "You first met Gazlowe in The Frozen Throne's Orc bonus campaign, where he served as chief engineer during Orgrimmar's construction—digging underground for water until he had to send Rexxar down into the dark to blast out the kobold dens.\n\n"
             .. "Once the capital was finished, Thrall paid him handsomely for his work. "
             .. "Gazlowe took his profits south to the mouth of the Southfury River and built Ratchet, where he still presides over the bustling neutral port in the Barrens.",
        items = {
            { id = 5080, name = "Gazlowe's Ledger", note = "Quest item in \"The Missing Shipment\"", blurb = "Engineer who sent Rexxar to seal the kobold dens under Orgrimmar; in The Goblin Way he strong-arms Noggenfogger.", gear = false },
            { id = 5084, name = "Baron Longshore's Head", note = "Turn-in: brought to Gazlowe for the quest WANTED: Baron Longshore", blurb = "Engineer who sent Rexxar to seal the kobold dens under Orgrimmar; in The Goblin Way he strong-arms Noggenfogger.", gear = false },
            { id = 5076, name = "Shipment of Boots", note = "Turn-in: objective of Stolen Booty, retrieved for Gazlowe (quest starts with him)", blurb = "Engineer who sent Rexxar to seal the kobold dens under Orgrimmar; in The Goblin Way he strong-arms Noggenfogger.", gear = false },
            { id = 5077, name = "Telescopic Lens", note = "Turn-in: objective of Stolen Booty, retrieved for Gazlowe (quest starts with him)", blurb = "Engineer who sent Rexxar to seal the kobold dens under Orgrimmar; in The Goblin Way he strong-arms Noggenfogger.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Monte_Gazlowe",
            "https://warcraft.wiki.gg/wiki/To_Tame_a_Land",
            "https://warcraft.wiki.gg/wiki/The_Founding_of_Durotar",
            "https://warcraft.wiki.gg/wiki/Traveler:_The_Spiral_Path",
            "https://www.wowhead.com/classic/npc=3391/gazlowe",
            "https://www.wowhead.com/classic/item=5080",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== Stonetalon Mountains
    [10182] = {
        name = "Rexxar",
        zone = "Stonetalon Mountains",
        coords = "30.2, 76.0",
        roams = true,
        alsoIn = { "Desolace", "Feralas" },
        related = { 10204, 4968 },
        appearances = {
            {
                game = "TFT",
                campaign = "The Founding of Durotar (Orc bonus campaign)",
                missions = { "To Tame a Land", "Old Hatreds", "A Blaze of Glory" },
                role = "Main playable hero (Beastmaster); the Mok'nathal who helps Thrall secure Durotar",
            },
            {
                game = "BOOK",
                campaign = "Cycle of Hatred",
                missions = {},
                role = "Beastmaster who finds the wounded orc Byrok with his bear Misha and brings him to Thrall in Orgrimmar, where Byrok tells Thrall about the Burning Blade clan",
            },
            {
                game = "BOOK",
                campaign = "Beyond the Dark Portal",
                missions = {},
                role = "Horde beastmaster; the novel describes him as a half-ogre (chapter 14)",
            },
        },
        story = "If you played The Frozen Throne's Orc bonus campaign, you played as Rexxar himself—the lone Mok'nathal beastmaster who wandered into Durotar and ended up saving the young Horde. "
             .. "A veteran who had already fought beside the orcs during the Second War (as seen in the novel Beyond the Dark Portal), he rallied the tauren and the Stonemaul ogres, named Mok'Morokk chieftain of the clan, and led Thrall's assault on Admiral Daelin Proudmoore at Theramore.\n\n"
             .. "Between Warcraft III and WoW, in the novel Cycle of Hatred, he rescued the wounded scout Byrok and brought him to Thrall with word of the Burning Blade. "
             .. "Thrall named him Champion of the Horde and offered him a home in Orgrimmar, but Rexxar chose the open road instead—and today he still patrols the wilds from the Stonetalon Mountains through Desolace to Feralas.",
        items = {
            { id = 16785, name = "Rokaro's Letter", note = "Quest item from Rexxar's quest The Testament of Rexxar (now Mistress of Deception); delivered to Myranda the Hag", blurb = "Beastmaster hero of the Horde, the Mok'nathal who, with his bear Misha, helps Thrall secure Durotar.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Rexxar",
            "https://warcraft.wiki.gg/wiki/Rexxar_(Warcraft_III)",
            "https://warcraft.wiki.gg/wiki/The_Founding_of_Durotar",
            "https://www.wowhead.com/classic/npc=10182",
        },
        confidence = "confirmed",
    },

    [10204] = {
        name = "Misha",
        zone = "Stonetalon Mountains",
        coords = "30.2, 76.0",
        roams = true,
        alsoIn = { "Desolace", "Feralas" },
        appearances = {
            {
                game = "TFT",
                campaign = "The Founding of Durotar (Orc bonus campaign)",
                missions = { "To Tame a Land", "A Blaze of Glory" },
                role = "Rexxar's bear companion, summoned with his \"Summon Misha\" ability",
            },
            {
                game = "BOOK",
                campaign = "Cycle of Hatred",
                missions = {},
                role = "Rexxar's bear, who helps him find the wounded orc Byrok and carry him to Orgrimmar",
            },
        },
        story = "Through all of The Frozen Throne's Orc bonus campaign, Misha was the fiercely loyal bear who never left Rexxar's side. "
             .. "She charged into battle beside the beastmaster from the dust of Durotar to the final assault on Admiral Daelin Proudmoore's forces at Theramore Isle.\n\n"
             .. "Between Warcraft III and WoW, in the novel Cycle of Hatred, she helped Rexxar track down the wounded orc Byrok and carry him back to Orgrimmar. "
             .. "When Rexxar turned down a home in the city to return to the wilderness, Misha stayed right at his heels—and today she still pads faithfully behind him along the roads of Stonetalon, Desolace, and Feralas.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Misha",
            "https://warcraft.wiki.gg/wiki/Misha_(Warcraft_III)",
            "https://www.wowhead.com/classic/npc=10204",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== Dustwallow Marsh
    [4889] = {
        name = "Torq Ironblast",
        zone = "Dustwallow Marsh",
        coords = "",
        appearances = {
            {
                game = "WC3",
                campaign = "The Invasion of Kalimdor (Orc)",
                missions = { "Cry of the Warsong", "Where Wyverns Dare" },
                role = "The randomly named enemy mountain king who commands the Gilneas Brigade, first defending a base against the Warsong clan and later the entrance to Stonetalon Peak (Warcraft III: Reforged only)",
            },
        },
        story = "In Warcraft III: Reforged's Orc campaign, Torq Ironblast can appear as the dwarven Mountain King leading the Gilneas Brigade in the Stonetalon Mountains. "
             .. "First defending a fortified outpost against Grom Hellscream's Warsong clan and later guarding the pass to Stonetalon Peak, he fought fiercely for Jaina Proudmoore's expedition.\n\n"
             .. "After the Third War ended and the survivors settled on the coast of Dustwallow Marsh, Torq hung up his battle hammer for a workbench. "
             .. "Today he runs a gunsmith shop inside Foothold Citadel on Theramore Isle, crafting firearms for the city's defenders.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Torq_Ironblast",
            "https://warcraft.wiki.gg/wiki/Cry_of_the_Warsong_(WC3_Orc)",
            "https://warcraft.wiki.gg/wiki/Where_Wyverns_Dare_(WC3_Orc)",
        },
        confidence = "confirmed",
    },

    [8140] = {
        name = "Brother Karman",
        zone = "Dustwallow Marsh",
        coords = "67.4, 47.4",
        appearances = {
            {
                game = "WC3",
                campaign = "The Invasion of Kalimdor (Orc)",
                missions = { "Cry of the Warsong" },
                role = "One of the randomly named enemy paladin heroes, a member of the Lordaeron Corps defending a human base in the Stonetalon Mountains against Grom Hellscream's Warsong clan (Warcraft III: Reforged only)",
            },
        },
        story = "In Warcraft III: Reforged's Orc campaign, Brother Karman can appear among the paladin heroes of the Lordaeron Corps defending the human outposts in the Stonetalon Mountains against Grom Hellscream's Warsong clan. "
             .. "A veteran of the Knights of the Silver Hand, he followed Jaina Proudmoore's expedition west when Lordaeron fell.\n\n"
             .. "Now that the remnants of the expedition have built a new home on Theramore Isle, Karman serves in the Theramore Guard. "
             .. "You can find him just outside Foothold Citadel by the training dummies, passing the discipline of the Light on to a new generation of paladins.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Brother_Karman",
            "https://warcraft.wiki.gg/wiki/Cry_of_the_Warsong_(WC3_Orc)",
        },
        confidence = "confirmed",
    },

    [4967] = {
        name = "Archmage Tervosh",
        zone = "Dustwallow Marsh",
        coords = "",
        appearances = {
            {
                game = "WC3",
                campaign = "The Invasion of Kalimdor (Orc)",
                missions = { "Cry of the Warsong", "Where Wyverns Dare" },
                role = "One of the randomly named enemy archmage heroes defending the human bases in the Stonetalon Mountains against Grom Hellscream's Warsong clan (Warcraft III: Reforged only)",
            },
            {
                game = "BOOK",
                campaign = "Jaina Proudmoore: Tides of War",
                missions = {},
                role = "Advises his friend Jaina in Theramore, helps search for the stolen Focusing Iris, and dies in the mana bomb attack on the city",
            },
            {
                game = "BOOK",
                campaign = "Wolfheart",
                missions = {},
                role = "Travels to Darnassus for Jaina and votes to readmit Gilneas to the Alliance",
            },
        },
        story = "In Warcraft III: Reforged's Orc campaign, Archmage Tervosh can appear among the human archmages defending Jaina Proudmoore's bases in the Stonetalon Mountains against Grom Hellscream's Warsong clan. "
             .. "A loyal mage and close friend of Jaina, he survived the fighting in Kalimdor and helped establish the island fortress of Theramore.\n\n"
             .. "Today he stands inside Theramore's tower as one of Jaina's most trusted advisors. "
             .. "From there he helps investigate intrigue across Dustwallow Marsh, sending Alliance adventurers after Private Hendel in the hunt for Stormwind's missing diplomat.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Archmage_Tervosh",
            "https://warcraft.wiki.gg/wiki/Cry_of_the_Warsong_(WC3_Orc)",
            "https://warcraft.wiki.gg/wiki/Where_Wyverns_Dare_(WC3_Orc)",
            "https://warcraft.wiki.gg/wiki/Jaina_Proudmoore:_Tides_of_War",
            "https://warcraft.wiki.gg/wiki/Wolfheart",
        },
        confidence = "confirmed",
    },

    [12939] = {
        name = "Doctor Gustaf VanHowzen",
        zone = "Dustwallow Marsh",
        coords = "67.6, 48.8",
        appearances = {
            {
                game = "BOOK",
                campaign = "Jaina Proudmoore: Tides of War",
                missions = {},
                role = "Stays in Theramore when the Horde attacks and tends the injured soldiers once the Horde has escaped the city",
            },
        },
        story = "Doctor Gustaf VanHowzen is the stern chief physician of Alliance Trauma, stationed inside Foothold Citadel on Theramore Isle. "
             .. "Tasked with keeping the garrison's wounded alive on a hostile continent, he trains Theramore's healers and puts aspiring medics to the test.\n\n"
             .. "Adventurers who want to prove their skill in first aid must pass his grueling triage trials—racing against the clock to bandage dying soldiers before they slip away.",
        items = {
            { id = 16991, name = "Triage Bandage", note = "Quest item Gustaf hands out in Triage (Alliance)", blurb = "In Jaina Proudmoore: Tides of War he stays in Theramore and tends the injured soldiers after the Horde attacks.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Doctor_Gustaf_VanHowzen",
            "https://warcraft.wiki.gg/wiki/Jaina_Proudmoore:_Tides_of_War",
        },
        confidence = "confirmed",
    },

    [4968] = {
        name = "Lady Jaina Proudmoore",
        zone = "Dustwallow Marsh",
        coords = "66.2, 49.0",
        appearances = {
            {
                game = "WC3",
                campaign = "The Scourge of Lordaeron (Human)",
                missions = { "Jaina's Meeting", "Ravages of the Plague", "The Cult of the Damned", "March of the Scourge", "The Prince and the Prophet", "The Culling", "Divergent Courses" },
                role = "Hero (sorceress) at Arthas's side: joins him in Jaina's Meeting, urges him to spare her people in Ravages of the Plague, follows him after the Prophet's warning, leaves him in The Culling and tells Uther in Divergent Courses that he has sailed for Northrend",
            },
            {
                game = "WC3",
                campaign = "The Invasion of Kalimdor (Orc)",
                missions = { "Where Wyverns Dare", "The Oracle", "By Demons Be Driven" },
                role = "Leader of the human survivors: opposes Thrall at Stonetalon Peak, then allies with him and gives him the soul gem",
            },
            {
                game = "WC3",
                campaign = "Eternity's End (Night Elf)",
                missions = { "The Last Guardian", "Twilight of the Gods" },
                role = "Allied commander (NPC) at the Battle of Mount Hyjal; arrives with Thrall in The Last Guardian to hear the Prophet's warning, then teleports in and helps Thrall delay Archimonde in Twilight of the Gods",
            },
            {
                game = "TFT",
                campaign = "The Founding of Durotar (Orc bonus campaign)",
                missions = { "Old Hatreds", "A Blaze of Glory" },
                role = "Allied NPC: helps Rexxar discover who is behind the human incursions, then tells Thrall about the goblin shipyard",
            },
        },
        story = "You fought beside Jaina Proudmoore from the earliest days of Warcraft III, when she investigated the plague of Lordaeron alongside Prince Arthas until she could no longer stomach his purge of Stratholme. "
             .. "Heeding the Prophet's warning, she led thousands of survivors west to Kalimdor, where she forged an unthinkable alliance with Thrall's Horde to defeat Archimonde at Mount Hyjal.\n\n"
             .. "After the war she founded the island citadel of Theramore in Dustwallow Marsh to shelter the remnants of the Alliance. "
             .. "When her own father, Admiral Daelin Proudmoore, arrived in The Frozen Throne to wipe out the Horde, Jaina made the agonizing choice to stand down and let Thrall's forces defeat him—earning the lasting hatred of Kul Tiras. "
             .. "Today she rules Theramore from her tower, still trying to preserve the fragile peace she paid so dearly to win.",
        items = {
            { id = 18642, name = "Jaina's Autograph", note = "Given by Jaina for the Children's Week quest Jaina's Autograph", blurb = "Her signature: the sorceress who stood with Arthas, then led the human survivors and allied with Thrall.", gear = false },
            { id = 6757, name = "Jaina's Signet Ring", note = "Lady Jaina's own ring, quest reward from The Missing Diplomat (17)", blurb = "Her own ring: the sorceress who stood with Arthas, then led the human survivors and allied with Thrall.", gear = true },
            { id = 6075, name = "Vimes' Report", note = "Turn-in: delivered to Jaina to finish Vimes's Report", blurb = "Sorceress hero at Arthas's side, later leader of the human survivors who allies with Thrall against Archimonde.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Jaina_Proudmoore",
            "https://warcraft.wiki.gg/wiki/Theramore_Isle",
            "https://warcraft.wiki.gg/wiki/Jaina%27s_Meeting_(WC3_Human)",
            "https://warcraft.wiki.gg/wiki/Ravages_of_the_Plague_(WC3_Human)",
            "https://warcraft.wiki.gg/wiki/The_Cult_of_the_Damned_(WC3_Human)",
            "https://warcraft.wiki.gg/wiki/March_of_the_Scourge_(WC3_Human)",
            "https://warcraft.wiki.gg/wiki/The_Prince_and_the_Prophet_(WC3_Human)",
            "https://warcraft.wiki.gg/wiki/The_Culling_(WC3_Human)",
            "https://warcraft.wiki.gg/wiki/Divergent_Courses_(WC3_Human)",
            "https://warcraft.wiki.gg/wiki/Where_Wyverns_Dare_(WC3_Orc)",
            "https://warcraft.wiki.gg/wiki/The_Oracle_(WC3_Orc)",
            "https://warcraft.wiki.gg/wiki/By_Demons_Be_Driven_(WC3_Orc)",
            "https://warcraft.wiki.gg/wiki/The_Last_Guardian_(WC3_Night_Elf)",
            "https://warcraft.wiki.gg/wiki/Twilight_of_the_Gods_(WC3_Night_Elf)",
            "https://warcraft.wiki.gg/wiki/Old_Hatreds_(WC3_Orc)",
            "https://warcraft.wiki.gg/wiki/A_Blaze_of_Glory_(WC3_Orc)",
            "https://www.wowhead.com/classic/npc=4968",
        },
        confidence = "confirmed",
    },

    [4501] = {
        name = "Draz'Zilb",
        zone = "Dustwallow Marsh",
        coords = "37.0, 33.0",
        appearances = {
            {
                game = "TFT",
                campaign = "The Founding of Durotar (Orc bonus campaign)",
                missions = { "Old Hatreds" },
                role = "Stonemaul ogre present in the ogre village in Dustwallow Marsh (Warcraft III: Reforged only)",
            },
        },
        story = "The sharp-minded ogre mage of Brackenwall Village was standing in the crowd when Rexxar killed his chieftain. "
             .. "In Warcraft III: Reforged's Orc bonus campaign, Draz'Zilb appears in Stonemaul Village when Rexxar arrives seeking ogre allies and slays the stubborn warlord Kor'gall in a duel.\n\n"
             .. "After black dragons of Onyxia's brood drove the Stonemaul clan from their village, Draz'Zilb fled with the survivors to Brackenwall Village in Dustwallow Marsh. "
             .. "Unusually shrewd for an ogre, he now works quietly with Horde adventurers to oust the corrupt and cowardly Mok'Morokk from leadership of the clan.",
        items = {
            { id = 5841, name = "Searing Heart", note = "Turn-in: 7 brought to Draz'Zilb in Identifying the Brood", blurb = "Stonemaul ogre present in the ogre village when Rexxar arrives to ask the ogres for their aid.", gear = false },
            { id = 5840, name = "Searing Tongue", note = "Turn-in: 7 brought to Draz'Zilb in Identifying the Brood", blurb = "Stonemaul ogre present in the ogre village when Rexxar arrives to ask the ogres for their aid.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Draz%27Zilb",
            "https://warcraft.wiki.gg/wiki/Old_Hatreds_(WC3_Orc)",
            "https://www.wowhead.com/classic/npc=4501",
        },
        confidence = "confirmed",
    },

    [4502] = {
        name = "Tharg",
        zone = "Dustwallow Marsh",
        coords = "37.2, 31.4",
        appearances = {
            {
                game = "TFT",
                campaign = "The Founding of Durotar (Orc bonus campaign)",
                missions = { "Old Hatreds" },
                role = "Stonemaul ogre present in the ogre village in Dustwallow Marsh (Warcraft III: Reforged only)",
            },
        },
        story = "In Warcraft III: Reforged's Orc bonus campaign, Tharg was among the Stonemaul ogres who watched Rexxar challenge and slay Chieftain Kor'gall to win the clan's loyalty for the Horde. "
             .. "Like the rest of his people, he followed the Horde's banner into the war against Admiral Proudmoore.\n\n"
             .. "Peace did not last for the Stonemaul. "
             .. "When Onyxia's black dragons burned their home and killed Tharg's wife, the survivors retreated to Brackenwall Village in Dustwallow Marsh—a refuge Tharg refuses to call home while he waits for the day his clan can reclaim Stonemaul Village.",
        items = {
            { id = 9706, name = "Tharg's Disk", note = "Reward of Army of the Black Dragon, Tharg's quest about his wife's death", blurb = "Stonemaul ogre who survived the Onyxia brood's raid that killed his wife, and wants to reclaim Stonemaul Village.", gear = true },
            { id = 10702, name = "Enormous Ogre Boots", note = "Reward of Army of the Black Dragon, Tharg's quest about his wife's death", blurb = "Stonemaul ogre who survived the Onyxia brood's raid that killed his wife, and wants to reclaim Stonemaul Village.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Tharg",
            "https://warcraft.wiki.gg/wiki/Old_Hatreds_(WC3_Orc)",
            "https://www.wowhead.com/classic/npc=4502",
        },
        confidence = "confirmed",
    },

    [5087] = {
        name = "Do'gol",
        zone = "Dustwallow Marsh",
        coords = "36.4, 30.8",
        appearances = {
            {
                game = "TFT",
                campaign = "The Founding of Durotar (Orc bonus campaign)",
                missions = { "Old Hatreds" },
                role = "Stonemaul ogre present in the ogre village in Dustwallow Marsh (Warcraft III: Reforged only)",
            },
        },
        story = "In Warcraft III: Reforged's Orc bonus campaign, Do'gol appears among the Stonemaul ogres in Dustwallow Marsh when Rexxar arrives at Stonemaul Village to win the clan over to the Horde. "
             .. "After the clan marched against Theramore and later lost their village to Onyxia's brood, Do'gol settled with the other survivors in Brackenwall Village.\n\n"
             .. "Today he keeps watch from the swamp settlement, helping Horde adventurers unravel the mystery of the Black Shield and the blackened ruins of the Shady Rest Inn.",
        items = {
            { id = 5919, name = "Blackened Iron Shield", note = "Shown to Do'gol in The Black Shield (Horde 2)", blurb = "Stonemaul ogre in the ogre village of Dustwallow Marsh, where Rexxar seeks the ogres' help in Old Hatreds.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Do%27gol",
            "https://warcraft.wiki.gg/wiki/Old_Hatreds_(WC3_Orc)",
            "https://www.wowhead.com/classic/npc=5087",
        },
        confidence = "confirmed",
    },

    [4879] = {
        name = "Ogg'marr",
        zone = "Dustwallow Marsh",
        coords = "36.6, 31.0",
        appearances = {
            {
                game = "TFT",
                campaign = "The Founding of Durotar (Orc bonus campaign)",
                missions = { "Old Hatreds" },
                role = "Stonemaul ogre present in the ogre village in Dustwallow Marsh (Warcraft III: Reforged only)",
            },
        },
        story = "In Warcraft III: Reforged's Orc bonus campaign, Ogg'marr was one of the Stonemaul ogres living in Dustwallow Marsh when Rexxar arrived to recruit the clan against Admiral Proudmoore. "
             .. "Like the rest of the survivors after Onyxia's dragons drove them from Stonemaul Village, he relocated to Brackenwall Village.\n\n"
             .. "Today Ogg'marr works as the settlement's butcher, supplying passing Horde travelers with meat, drink, and cooking recipes from the heart of the marsh.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Ogg%27marr",
            "https://warcraft.wiki.gg/wiki/Old_Hatreds_(WC3_Orc)",
            "https://www.wowhead.com/classic/npc=4879",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== Feralas
    [3936] = {
        name = "Shandris Feathermoon",
        zone = "Feralas",
        coords = "30.2, 46.0",
        appearances = {
            {
                game = "WC3",
                campaign = "Eternity's End (Night Elf)",
                missions = { "Enemies at the Gate", "Daughters of the Moon", "Twilight of the Gods" },
                role = "Night elf Sentinel unit (Ranger/Archer, not a hero) with Tyrande's forces; in Daughters of the Moon she waits at the outpost and warns that the undead attacked her village, and in Twilight of the Gods she is a playable unit at Mount Hyjal",
            },
            {
                game = "BOOK",
                campaign = "The Demon Soul",
                missions = {},
                role = "Young girl who secretly follows Tyrande into battle and shoots the arrow that wounds Xavius, giving Malfurion the opening to confront him (chapters 9, 17, 18, 23)",
            },
            {
                game = "BOOK",
                campaign = "The Sundering",
                missions = {},
                role = "Joins the Sisterhood of Elune under Jarod Shadowsong and drops demons with her arrows in the final battle against Archimonde (chapters 3, 20)",
            },
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "Left in charge of Darnassus while Tyrande follows Broll into the Emerald Dream, and gives Tyrande her hippogryph Jai'alator for the journey",
            },
            {
                game = "BOOK",
                campaign = "Wolfheart",
                missions = {},
                role = "Reunites with Jarod Shadowsong in Darnassus, then rallies an army with Tyrande to drive the Horde out of Ashenvale",
            },
            {
                game = "BOOK",
                campaign = "Jaina Proudmoore: Tides of War",
                missions = {},
                role = "Brings a force of Sentinels to defend Theramore, then leads them north into Dustwallow Marsh to find the traitor Thalen Songweaver",
            },
        },
        story = "You first fought beside Shandris Feathermoon in Warcraft III's Night Elf campaign, where she stood at Tyrande Whisperwind's side as orcs and humans pushed into Ashenvale. "
             .. "She warned Tyrande when the undead struck her village and held the line all the way to the Battle of Mount Hyjal. "
             .. "Long before the Third War, during the War of the Ancients (told in the novels The Demon Soul and The Sundering), she was an orphaned girl who slipped past her elders into battle and loosed the arrow that wounded the satyr lord Xavius, giving Malfurion the opening to defeat him.\n\n"
             .. "Raised by Tyrande and forged by ten thousand years of war, Shandris rose to become General of the Sentinel Army. "
             .. "Today she commands the island fortress of Feathermoon Stronghold on Sardor Isle in Feralas—named in her honor—where she sends Alliance adventurers to investigate the Hatecrest naga creeping out of the Ruins of Solarsal.",
        items = {
            { id = 11466, name = "Raschal's Report", note = "Copy of Raschal's report that Shandris gives you to deliver in Rise of the Silithid", blurb = "General of the Sentinel Army, commanding Feathermoon Stronghold, who sends adventurers to investigate the Hatecrest.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Shandris_Feathermoon",
            "https://warcraft.wiki.gg/wiki/Shandris_(Warcraft_III)",
            "https://warcraft.wiki.gg/wiki/Enemies_at_the_Gate_(WC3_Night_Elf)",
            "https://warcraft.wiki.gg/wiki/Daughters_of_the_Moon_(WC3_Night_Elf)",
            "https://warcraft.wiki.gg/wiki/Twilight_of_the_Gods_(WC3_Night_Elf)",
            "https://warcraft.wiki.gg/wiki/Eternity%27s_End_(WC3_campaign)",
            "https://warcraft.wiki.gg/wiki/The_Ruins_of_Solarsal",
            "https://warcraft.wiki.gg/wiki/The_Demon_Soul",
            "https://warcraft.wiki.gg/wiki/The_Sundering",
            "https://warcraft.wiki.gg/wiki/Stormrage",
            "https://warcraft.wiki.gg/wiki/Wolfheart",
            "https://warcraft.wiki.gg/wiki/Jaina_Proudmoore:_Tides_of_War",
            "https://www.wowhead.com/classic/npc=3936/shandris-feathermoon",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== Tirisfal Glades and Western Plaguelands
    [10666] = {
        name = "Gordo",
        zone = "Tirisfal Glades",
        coords = "39.8, 51.2",
        appearances = {
            {
                game = "FK",
                campaign = "Forsaken Kingdom (Undead)",
                missions = { "City of the Dead" },
                role = "Optional quest NPC (abomination): the player finds and frees him from a spider den and returns him to Melisara",
            },
        },
        story = "The abomination shambling along the road between Deathknell and Brill has been getting lost for a long time. "
             .. "In Warcraft III: Reforged's Forsaken Kingdom campaign, Gordo served at an undead camp northwest of the Capital City ruins, wandered off into the woods to gather supplies, and promptly got himself tangled in a spider den.\n\n"
             .. "Melisara had to send Garek Bandarion and Dark Ranger Anya out to cut him loose from the webs and haul him back to camp. "
             .. "Today he is out on the road in Tirisfal Glades again, faithfully searching for gloom weed for Junior Apothecary Holland.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Gordo",
            "https://warcraft.wiki.gg/wiki/City_of_the_Dead_(WC3_Undead)",
            "https://www.wowhead.com/classic/npc=10666/gordo",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== Book and novel links

    -- Dustwallow Marsh (Theramore Isle)
    [4965] = {
        name = "Pained",
        zone = "Dustwallow Marsh",
        coords = "66.2, 49.0",
        related = { 4968 },
        appearances = {
            {
                game = "BOOK",
                campaign = "Jaina Proudmoore: Tides of War",
                missions = {},
                role = "Jaina's night elf bodyguard, who dies when Theramore is destroyed",
            },
        },
        story = "During the Battle of Mount Hyjal in the Third War, Tyrande Whisperwind assigned the night elf warrior Pained to serve as Jaina Proudmoore's personal bodyguard. "
             .. "When the Burning Legion fell and the alliance of races went their separate ways, Tyrande never officially relieved her of that duty—so Pained simply never left Jaina's side.\n\n"
             .. "Following the young archmage south to Dustwallow Marsh, she became a permanent fixture at Theramore Isle. "
             .. "Today she still stands quiet, vigilant watch over Jaina inside Theramore's citadel, a living reminder of the pact forged on Mount Hyjal.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Pained",
            "https://warcraft.wiki.gg/wiki/Jaina_Proudmoore:_Tides_of_War",
            "https://www.wowhead.com/classic/npc=4965",
        },
        confidence = "confirmed",
    },

    -- Hillsbrad Foothills (Southshore)
    [2263] = {
        name = "Marshal Redpath",
        zone = "Hillsbrad Foothills",
        coords = "49.6, 58.6",
        appearances = {
            {
                game = "BOOK",
                campaign = "Tides of Darkness",
                missions = { "First prologue" },
                role = "The headman of Southshore who greets Anduin Lothar and the Stormwind refugees in the first prologue",
            },
        },
        story = "Before he ever wore a marshal's badge, Marcus Redpath was the headman of Southshore who welcomed the broken survivors of Stormwind ashore. "
             .. "In the opening of the novel Tides of Darkness (set at the start of the Second War), he greeted Anduin Lothar, Khadgar, and the fleeing refugees, immediately dispatching his fastest rider to warn King Terenas Menethil II in Lordaeron.\n\n"
             .. "Through the devastation of the Second and Third Wars, Redpath stayed loyal to his coastal town. "
             .. "Today he stands in Southshore in the Hillsbrad Foothills as Marshal Redpath, determined to clear the surrounding shores of murlocs, Crushridge ogres, and encroaching naga.",
        items = {
            { id = 270072, name = "Alterac Assassin's Gloves", note = "Reward of Crushridge Warmongers, which Redpath starts.", blurb = "In the novel Tides of Darkness he is Southshore's headman, who greets Anduin Lothar, Khadgar and the Stormwind refugees.", gear = true },
            { id = 5249, name = "Burning Sliver", note = "Reward of Crushridge Warmongers, which Redpath starts.", blurb = "In the novel Tides of Darkness he is Southshore's headman, who greets Anduin Lothar, Khadgar and the Stormwind refugees.", gear = true },
            { id = 3763, name = "Lunar Buckler", note = "Reward of Crushridge Warmongers, which Redpath starts.", blurb = "In the novel Tides of Darkness he is Southshore's headman, who greets Anduin Lothar, Khadgar and the Stormwind refugees.", gear = true },
            { id = 3717, name = "Sack of Murloc Heads", note = "Brought to Redpath in Farren's Proof (2).", blurb = "In the novel Tides of Darkness he is Southshore's headman, who greets Anduin Lothar, Khadgar and the Stormwind refugees.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Marcus_Redpath",
            "https://warcraft.wiki.gg/wiki/Tides_of_Darkness",
            "https://www.wowhead.com/classic/npc=2263",
        },
        confidence = "confirmed",
    },

    -- Alterac Mountains (Dandred's Fold)
    [2423] = {
        name = "Lord Aliden Perenolde",
        zone = "Alterac Mountains",
        coords = "39.4, 15.2",
        appearances = {
            {
                game = "BOOK",
                campaign = "Beyond the Dark Portal",
                missions = { "Chapter 7", "Chapter 10" },
                role = "Crown prince of Alterac whom the Alliance leaders discuss as heir in chapter 7; in chapter 10 he punches his father Aiden for trading the Book of Medivh to the Horde",
            },
        },
        story = "In the novel Beyond the Dark Portal, set right after the Second War, Aliden Perenolde was the crown prince of Alterac—burdened by the disgrace of his father King Aiden's treason against the Alliance. "
             .. "Though King Terenas thought him pampered and untested, Aliden spent two years trying to wash away his family's shame, until he caught his father trading the Book of Medivh to the Horde and punched him for ruining everything.\n\n"
             .. "Stripped of his birthright and left with a shattered kingdom, Aliden turned bitter and ruthless. "
             .. "Today he commands the Syndicate from Dandred's Fold in the Alterac Mountains, fighting to reclaim his lost realm by any means necessary—making him a prime target for Horde assassins.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Aliden_Perenolde",
            "https://warcraft.wiki.gg/wiki/Beyond_the_Dark_Portal",
            "https://warcraft.wiki.gg/wiki/Aiden_Perenolde",
            "https://warcraft.wiki.gg/wiki/Lord_Aliden_Perenolde_(quest)",
            "https://www.wowhead.com/classic/npc=2423",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== Undercity
    [2492] = {
        name = "Lexington Mortaim",
        zone = "Undercity",
        coords = "84.2, 15.6",
        appearances = {
            {
                game = "FK",
                campaign = "Forsaken Kingdom (Undead)",
                missions = { "City of the Dead" },
                role = "Optional quest giver (Relic Raiders): believes a powerful artifact remains in the Arcane Sanctuary and asks the player to retrieve it for study",
            },
        },
        story = "In Warcraft III: Reforged's Forsaken Kingdom campaign, Lexington Mortaim was already scouring the ruins of Lordaeron for lost arcane power. "
             .. "Believing a potent relic still lay hidden inside the abandoned Arcane Sanctuary of the Capital City ruins, he sent Forsaken agents to recover it so the newly freed undead could turn the old kingdom's magic to their own use.\n\n"
             .. "With the Undercity established beneath those same ruins, Mortaim has settled into the Magic Quarter as a master of portal magic. "
             .. "He teaches experienced mages how to open the Portal to Undercity—and wastes no time reminding non-mages that they lack the mental acuity to grasp his craft.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Lexington_Mortaim",
            "https://warcraft.wiki.gg/wiki/City_of_the_Dead_(WC3_Undead)",
        },
        confidence = "confirmed",
    },

    [10181] = {
        name = "Lady Sylvanas Windrunner",
        zone = "Undercity",
        coords = "57.8, 91.4",
        related = { 2425, 2227 },
        appearances = {
            {
                game = "WC3",
                campaign = "Path of the Damned (Undead)",
                missions = { "Into the Realm Eternal", "Key of the Three Moons", "The Fall of Silvermoon" },
                role = "Enemy hero (Ranger) defending Quel'Thalas; turned into a banshee",
            },
            {
                game = "TFT",
                campaign = "Legacy of the Damned (Undead)",
                missions = { "King Arthas", "The Dark Lady", "Dreadlord's Fall", "A New Power in Lordaeron" },
                role = "Playable hero (Dark Ranger)",
            },
            {
                game = "TFT",
                campaign = "Legacy of the Damned (Undead)",
                missions = { "A Kingdom Divided", "Sylvanas' Farewell" },
                role = "Banshee in the story interludes: meets the dreadlords in secret, then ambushes Arthas with a poisoned arrow",
            },
            {
                game = "FK",
                campaign = "Forsaken Kingdom (Undead)",
                missions = { "City of the Dead", "A Scarlet Flame" },
                role = "Leader of the Forsaken; gives the player orders",
            },
            {
                game = "BOOK",
                campaign = "Arthas: Rise of the Lich King",
                missions = {},
                role = "Ranger-General of Silvermoon: fights Arthas' Scourge at the elfgates of Quel'Thalas and falls back with her surviving rangers to the second gate",
            },
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "Tormented by the Lich King and betrayed by Varimathras in her Emerald Nightmare dream",
            },
            {
                game = "BOOK",
                campaign = "Jaina Proudmoore: Tides of War",
                missions = {},
                role = "Attends Garrosh Hellscream's Horde leader meeting, opposes his plan to attack Theramore, and gets no support from Lor'themar Theron",
            },
            {
                game = "BOOK",
                campaign = "Before the Storm",
                missions = {},
                role = "Warchief of the Horde and queen of the Forsaken, whose trust Anduin must win while she pursues her own schemes",
            },
            {
                game = "BOOK",
                campaign = "A Good War",
                missions = {},
                role = "Leads a Horde army into Darkshore and later duels Malfurion after the two Horde armies rejoin",
            },
            {
                game = "BOOK",
                campaign = "In the Shadow of the Sun",
                missions = {},
                role = "Travels to Sunfury Spire to gain the blood elves' support for the war effort",
            },
            {
                game = "BOOK",
                campaign = "World of Warcraft: Sylvanas",
                missions = {},
                role = "Protagonist: her story from Ranger-General of Silvermoon through her death at Arthas' hands to the founding of the Forsaken",
            },
            {
                game = "BOOK",
                campaign = "War Crimes",
                missions = {},
                role = "Offers to defend Garrosh but is told she would serve better as an accuser, opposes Baine Bloodhoof as defender, and quarrels with him over his defense",
            },
        },
        story = "You first faced Sylvanas Windrunner in Warcraft III's Undead campaign as the proud Ranger-General of Silvermoon, fighting Arthas Menethil at the gates of Quel'Thalas until he cut her down and tore her soul into a screaming banshee bound to his will. "
             .. "When the Lich King's grip faltered in The Frozen Throne, she broke free, reclaimed her body, and—with ruthless cunning—wrested the ruins of Lordaeron from the dreadlords who ruled it.\n\n"
             .. "In the Forsaken Kingdom campaign, she led the freed undead to carve the Undercity beneath the fallen capital, forging an uneasy pact with the Horde through the tauren so her people would not stand alone. "
             .. "Today the Banshee Queen holds court in the Undercity's Royal Quarter, patient, bitter, and driven by an undying hunger for vengeance.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Sylvanas_Windrunner",
            "https://warcraft.wiki.gg/wiki/Path_of_the_Damned",
            "https://warcraft.wiki.gg/wiki/Legacy_of_the_Damned",
            "https://warcraft.wiki.gg/wiki/City_of_the_Dead_(WC3_Undead)",
            "https://warcraft.wiki.gg/wiki/Into_the_Realm_Eternal_(WC3_Undead)",
            "https://warcraft.wiki.gg/wiki/Key_of_the_Three_Moons_(WC3_Undead)",
            "https://warcraft.wiki.gg/wiki/A_Kingdom_Divided_(WC3_Undead)",
            "https://www.wowhead.com/classic/npc=10181",
        },
        confidence = "confirmed",
    },

    [2425] = {
        name = "Varimathras",
        zone = "Undercity",
        coords = "56.4, 92.4",
        appearances = {
            {
                game = "TFT",
                campaign = "Legacy of the Damned (Undead)",
                missions = { "A Kingdom Divided", "The Dark Lady" },
                role = "Enemy hero (Dreadlord): in the A Kingdom Divided interlude he and his brothers tell Sylvanas the Lich King is losing his power; offers her a place in the dreadlords' new order, then begs for his life and defects to her",
            },
            {
                game = "TFT",
                campaign = "Legacy of the Damned (Undead)",
                missions = { "Dreadlord's Fall", "A New Power in Lordaeron" },
                role = "Playable hero (Dreadlord)",
            },
            {
                game = "FK",
                campaign = "Forsaken Kingdom (Undead)",
                missions = { "City of the Dead", "A Scarlet Flame" },
                role = "Quest NPC: the player reports to him",
            },
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "Appears in Sylvanas' Emerald Nightmare dream, where he torments her alongside Arthas (chapter 18)",
            },
            {
                game = "BOOK",
                campaign = "World of Warcraft: Sylvanas",
                missions = {},
                role = "Named by Sylvanas as the one who must supply Putress with whatever he needs for the New Plague (chapter 15)",
            },
            {
                game = "BOOK",
                campaign = "Arthas: Rise of the Lich King",
                missions = {},
                role = "Sylvanas tells him that something has happened with the Lich King and that their plans must be stepped up",
            },
        },
        story = "You met Varimathras in The Frozen Throne's Undead campaign as one of the three dreadlords ruling Lordaeron after Arthas departed for Northrend. "
             .. "When Sylvanas Windrunner turned on them, Varimathras begged for his life, broke the sacred nathrezim code by striking down his brother Balnazzar, and executed Grand Marshal Garithos on Sylvanas's command to prove his loyalty.\n\n"
             .. "In the Forsaken Kingdom campaign, he helped organize the Undercity's defenses, laying the groundwork for the Deathguard while quietly supplying the apothecaries' dark work. "
             .. "Today he stands at Sylvanas's side in the Royal Quarter—a demon bowing to an undead queen, wearing a smile no one in Azeroth should trust.",
        items = {
            { id = 17008, name = "Small Scroll", note = "Turn-in to Varimathras for the quest An Unholy Alliance (Classic): take the scroll to him", blurb = "Dreadlord hero, one of three brothers ruling Lordaeron, who secretly made a deal with Sylvanas to overthrow Arthas.", gear = false },
            { id = 17009, name = "Ambassador Malcin's Head", note = "Turn-in to Varimathras for the quest An Unholy Alliance (Classic 2): bring the head to him", blurb = "Dreadlord hero, one of three brothers ruling Lordaeron, who secretly made a deal with Sylvanas to overthrow Arthas.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Varimathras",
            "https://warcraft.wiki.gg/wiki/Legacy_of_the_Damned",
            "https://warcraft.wiki.gg/wiki/The_Dark_Lady_(WC3_Undead)",
            "https://warcraft.wiki.gg/wiki/City_of_the_Dead_(WC3_Undead)",
            "https://warcraft.wiki.gg/wiki/A_Scarlet_Flame_(WC3_Undead)",
            "https://www.wowhead.com/classic/npc=2425",
        },
        confidence = "confirmed",
    },

    [2227] = {
        name = "Sharlindra",
        zone = "Undercity",
        coords = "57.4, 93.4",
        appearances = {
            {
                game = "TFT",
                campaign = "Legacy of the Damned (Undead)",
                missions = { "The Dark Lady", "Dreadlord's Fall" },
                role = "Playable banshee unit in Sylvanas' forces (Warcraft III: Reforged only)",
            },
            {
                game = "BOOK",
                campaign = "World of Warcraft: Sylvanas",
                missions = {},
                role = "Witnesses Sylvanas refuse Varimathras' invitation to join his new order and wonders whether it would have been prudent to accept (chapter 14)",
            },
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "The first of Sylvanas' trusted counsel to fall in Sylvanas' Emerald Nightmare dream (chapter 18)",
            },
        },
        story = "In Warcraft III: Reforged's Undead campaign, Sharlindra fought as one of the banshees who rallied to Sylvanas Windrunner the moment the Dark Lady broke free from the Lich King. "
             .. "She marched with Sylvanas's freed undead against the dreadlords of Lordaeron, helping storm the stronghold of Detheroc as the Forsaken carved out their new kingdom.\n\n"
             .. "Today she serves in the Royal Quarter of the Undercity as one of Sylvanas's trusted officers. "
             .. "From the heart of the city, her lieutenant Melisara dispatches Horde adventurers to Alterac to recover the stolen Crown of Will from the ogre warlord Mug'thol.",
        items = {
            { id = 3554, name = "Crown of Will", note = "Delivered to Sharlindra in The Crown of Will (5)", blurb = "Banshee who followed Sylvanas against the dreadlords; Melisara sends adventurers to her with the Crown of Will.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Sharlindra",
            "https://warcraft.wiki.gg/wiki/The_Dark_Lady_(WC3_Undead)",
            "https://warcraft.wiki.gg/wiki/Dreadlord's_Fall_(WC3_Undead)",
            "https://www.wowhead.com/classic/npc=2227",
        },
        confidence = "confirmed",
    },

    [5734] = {
        name = "Apothecary Keever",
        zone = "Undercity",
        coords = "52.6, 73.4",
        related = { 2055 },
        appearances = {
            {
                game = "FK",
                campaign = "Forsaken Kingdom (Undead)",
                missions = { "City of the Dead" },
                role = "Quest NPC: needs parts to assemble a new abomination (optional quest \"From Many, One\")",
            },
            {
                game = "BOOK",
                campaign = "Arthas: Rise of the Lich King",
                missions = {},
                role = "Assisted Faranell in showing the effects of the Forsaken Blight to Sylvanas shortly before the War against the Lich King",
            },
        },
        story = "The apothecary who first stitched the Baron together still works in the Undercity. "
             .. "During the founding of the Forsaken kingdom in Warcraft III: Reforged's Forsaken Kingdom campaign, Grand Apothecary Putress had Garek Bandarion and Dark Ranger Anya haul fresh corpses to Keever so he could build a new abomination.\n\n"
             .. "Among the bodies delivered to his slab was Grand Marshal Othmar Garithos, whom Keever sewed into a monstrous construct. "
             .. "Today he continues his grim craft in the Undercity's Apothecarium, experimenting on caged prisoners under Master Apothecary Faranell.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Apothecary_Keever",
            "https://warcraft.wiki.gg/wiki/City_of_the_Dead_(WC3_Undead)",
            "https://www.wowhead.com/classic/npc=5734",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== Stormwind City
    [1747] = {
        name = "Anduin Wrynn",
        zone = "Stormwind City",
        coords = "77.4, 18.4",
        related = { 1748, 1749 },
        appearances = {
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Thirteen-year-old prince staying in Ironforge as a Stormwind diplomat; witnesses King Magni Bronzebeard's petrification and persuades his father Varian to spare Moira Thaurissan (chapter 11)",
            },
            {
                game = "BOOK",
                campaign = "Wolfheart",
                missions = {},
                role = "Declines Varian's suggestion to study under Archbishop Benedictus and chooses to study the Light with the prophet Velen, leaving Stormwind to follow him",
            },
            {
                game = "BOOK",
                campaign = "Prophet's Lesson",
                missions = {},
                role = "Heals the sick among the human refugees outside the Exodar after the Cataclysm and begs Velen to stop the riot between the refugees and the draenei guards",
            },
            {
                game = "BOOK",
                campaign = "Blood of Our Fathers",
                missions = {},
                role = "Reunited with Varian at Queen Tiffin's grave on Remembrance Day; shields his father from Twilight's Hammer assassins and heals him with the Light when a drakonid nearly kills him",
            },
            {
                game = "BOOK",
                campaign = "Jaina Proudmoore: Tides of War",
                missions = {},
                role = "Returns to Stormwind after the attack on Theramore Isle and cries out against Jaina's call to slaughter all orcs",
            },
            {
                game = "BOOK",
                campaign = "Before the Storm",
                missions = {},
                role = "As King of Stormwind, leads the Alliance's debate on Azerite and organizes the Gathering between the Forsaken and their living families in the Arathi Highlands",
            },
            {
                game = "BOOK",
                campaign = "Blood Ties",
                missions = {},
                role = "Returns to Stormwind after the fighting in Khaz Algar but does not reclaim his throne, leaving Turalyon in charge for now (chapter 2)",
            },
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "Suffers nightmares from the Emerald Nightmare in the weeks after the Lich King is killed (chapter 10)",
            },
        },
        story = "Named after the legendary hero Anduin Lothar and his own grandfather King Llane, young Anduin Llane Wrynn is the son of King Varian Wrynn and the late Queen Tiffin. "
             .. "When his father vanished without a trace on a diplomatic voyage, the boy was thrust onto the throne of Stormwind far too soon.\n\n"
             .. "Still only a child, Anduin stands in the throne room of Stormwind Keep while Highlord Bolvar Fordragon rules as regent beside him—bearing the weight of a crown and a divided kingdom well beyond his years.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Anduin_Wrynn",
            "https://warcraft.wiki.gg/wiki/Prophet%27s_Lesson",
            "https://warcraft.wiki.gg/wiki/Blood_of_Our_Fathers",
            "https://www.wowhead.com/classic/npc=1747/anduin-wrynn",
        },
        confidence = "confirmed",
    },

    [332] = {
        name = "Master Mathias Shaw",
        zone = "Stormwind City",
        coords = "75.8, 59.8",
        appearances = {
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Handpicks Owynn Graddock to accompany Varian and other SI:7 assassins through the Deeprun Tram into Ironforge to liberate it (chapter 30)",
            },
            {
                game = "BOOK",
                campaign = "Blood of Our Fathers",
                missions = {},
                role = "Worries when King Varian is missing before his Remembrance Day speech and joins Marcus Jonathan and Jaina Proudmoore in searching for the king and the prince",
            },
            {
                game = "BOOK",
                campaign = "The Tipping Point",
                missions = {},
                role = "Protects his goblin informants in Undermine, fights Renzik and is let go by him, and gives him a coin to show to Elling Trias, the master of cheese in Stormwind",
            },
            {
                game = "BOOK",
                campaign = "Before the Storm",
                missions = {},
                role = "Leader of SI:7; briefs King Anduin Wrynn's advisers on the Azerite information SI:7 gathered, and remains neutral when Anduin proposes the Gathering",
            },
            {
                game = "BOOK",
                campaign = "Elegy",
                missions = {},
                role = "Oversees the SI:7 operation that saturates Orgrimmar with agents and reports the quarrel between Nathanos Blightcaller and Varok Saurfang to Anduin and Genn Greymane",
            },
            {
                game = "BOOK",
                campaign = "Shadows Rising",
                missions = {},
                role = "Travels to Zandalar with Flynn Fairwind to gather intelligence, is captured by the Zandalari, and later brings the prisoner Sira Moonwarden to Stormwind",
            },
            {
                game = "BOOK",
                campaign = "Terror by Torchlight",
                missions = {},
                role = "With Flynn Fairwind, tracks down the necromancer who stole the Torch of Holy Flame in Duskwood and retrieves the torch",
            },
        },
        story = "Master Mathias Shaw is the sharp-eyed head of SI:7, Stormwind's secretive intelligence service and guild of spies, scouts, and assassins. "
             .. "Trained from youth in the shadows of Old Town, he has built an information network that reaches into every corner of the kingdom—and far beyond its borders.\n\n"
             .. "With King Varian missing and threats pressing in from Blackrock Mountain, Westfall, and Stormwind's own nobles, Shaw runs operations out of the SI:7 barracks in Old Town, quietly doing the dirty work that keeps the crown standing.",
        items = {
            { id = 12630, name = "Head of Rend Blackhand", note = "Turn-in: taken to Mathias Shaw in End of the Dark Horde; drops from Rend Blackhand", blurb = "SI:7's spymaster, who in the short story Blood of Our Fathers helps search for the missing King Varian.", gear = false },
            { id = 7674, name = "Delivery to Mathias", note = "Turn-in: Keryn Sylvius's package delivered to Shaw in Seek out SI: 7", blurb = "SI:7's spymaster, who in the short story Blood of Our Fathers helps search for the missing King Varian.", gear = false },
            { id = 8046, name = "Kearnen's Journal", note = "Turn-in: information from Klaven's Tower brought back to Shaw", blurb = "SI:7's spymaster, who in the short story Blood of Our Fathers helps search for the missing King Varian.", gear = false },
            { id = 7908, name = "Klaven Mortwake's Journal", note = "Turn-in: information from Klaven's Tower brought back to Shaw", blurb = "SI:7's spymaster, who in the short story Blood of Our Fathers helps search for the missing King Varian.", gear = false },
            { id = 8687, name = "Sealed Description of Thredd's Visitor", note = "Turn-in: brought to Shaw in Shadow of the Past", blurb = "SI:7's spymaster, who in the short story Blood of Our Fathers helps search for the missing King Varian.", gear = false },
            { id = 7675, name = "Shipping Schedule", note = "Recovered for Shaw in Snatch and Grab (Classic)", blurb = "SI:7's spymaster, who in the short story Blood of Our Fathers helps search for the missing King Varian.", gear = false },
            { id = 1353, name = "Shaw's Report", note = "Report written by Shaw for Gryan Stoutmantle; provided for The Defias Brotherhood (4)", blurb = "SI:7's spymaster, who in the short story Blood of Our Fathers helps search for the missing King Varian.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Mathias_Shaw",
            "https://warcraft.wiki.gg/wiki/The_Tipping_Point_(short_story)",
            "https://warcraft.wiki.gg/wiki/Terror_by_Torchlight",
            "https://www.wowhead.com/classic/npc=332/master-mathias-shaw",
        },
        confidence = "confirmed",
    },

    [3520] = {
        name = "Ol' Emma",
        zone = "Stormwind City",
        coords = "52.4, 41.8",
        appearances = {
            {
                game = "BOOK",
                campaign = "Before the Storm",
                missions = {},
                role = "Emma Felstone, searching among the Forsaken at the Gathering in the Arathi Highlands for her sons; when Sylvanas's dark rangers fire on the Forsaken, Anduin Wrynn sends her to safety on his gryphon",
            },
        },
        story = "Most people walk past the old woman hauling water through Stormwind's Canal District without ever knowing what the northern wars took from her. "
             .. "Years ago, Emma Felstone worked the Felstone Field farm in Lordaeron's Eastweald, raising her three sons—Jem, Jack, and Jake—after losing her husband Jem in the First War.\n\n"
             .. "When the Scourge swept across Lordaeron, it drove her south and swallowed everything she had left. "
             .. "Today Ol' Emma lives quietly in Stormwind City as a refugee, carrying water through the streets and holding tight to the memory of the home and family she lost.",
        items = {
            { id = 12724, name = "Janice's Parcel", note = "Parcel from Janice Felstone for Ol' Emma, provided in Good Natured Emma", blurb = "In the novel Before the Storm she searches among the Forsaken for her sons, and Anduin flies her to safety.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Ol%27_Emma",
            "https://www.wowhead.com/classic/npc=3520/ol-emma",
        },
        confidence = "confirmed",
    },

    [14394] = {
        name = "Major Mattingly",
        zone = "Stormwind City",
        coords = "61.4, 78.4",
        appearances = {
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "Stormwind Army veteran in the Valley of Heroes, serving under General Hammond Clay; during the Emerald Nightmare attack on Stormwind, King Varian Wrynn orders him to escort Tyrande Whisperwind and others (chapter 21)",
            },
        },
        story = "Major Mattingly is a battle-hardened veteran of the Stormwind Army who serves under General Hammond Clay in the Valley of Heroes. "
             .. "Posted right inside the city's monumental entrance, beneath the statues of the Second War's greatest champions, he helps coordinate the defense of the capital.\n\n"
             .. "Whenever heroes return from the Dragonflights' lairs bearing proof of a great victory—such as the head of Onyxia or Nefarian—it is Mattingly who stands ready to receive them and rally the citizens of Stormwind.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Major_Mattingly",
            "https://www.wowhead.com/classic/npc=14394/major-mattingly",
        },
        confidence = "confirmed",
    },

    [466] = {
        name = "General Marcus Jonathan",
        zone = "Stormwind City",
        coords = "63.4, 75.8",
        appearances = {
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "High Commander of Stormwind Defense; during the War Against the Nightmare he sends Major Mattingly to King Varian Wrynn for reinforcements as the mists seize the Valley of Heroes",
            },
            {
                game = "BOOK",
                campaign = "Blood of Our Fathers",
                missions = {},
                role = "Orders Field Marshal Afrasiabi to stall the crowds while he organizes a search for the missing King Varian, then helps Jaina Proudmoore find the king dying and sees Anduin heal him",
            },
            {
                game = "BOOK",
                campaign = "Jaina Proudmoore: Tides of War",
                missions = {},
                role = "First to accept King Wrynn's call to support Theramore Isle; he is the main organizer of its defense and is killed when the Horde detonates a mana bomb about 30 years after the Dark Portal opened",
            },
        },
        story = "General Marcus Jonathan is the High Commander of Stormwind Defense, the towering paladin and cavalry officer who holds the line at the city's front gates. "
             .. "Riding his armored warhorse across the bridge of the Valley of Heroes, he watches over every traveler, soldier, and caravan entering the capital.\n\n"
             .. "With the king missing and Stormwind's armies stretched thin across Elwynn, Westfall, and Redridge, Jonathan is the iron shield keeping order at the gates and the first to rally the city's defenders when danger approaches.",
        items = {
            { id = 1293, name = "The State of Lakeshire", note = "Delivered to Marcus in Messenger to Stormwind", blurb = "Stormwind's High Commander: searches for the missing Varian in Blood of Our Fathers; defends Theramore in Tides of War.", gear = false },
            { id = 1294, name = "The General's Response", note = "Handed out by Marcus in Messenger to Stormwind (2)", blurb = "Stormwind's High Commander: searches for the missing Varian in Blood of Our Fathers; defends Theramore in Tides of War.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/General_Marcus_Jonathan",
            "https://warcraft.wiki.gg/wiki/Blood_of_Our_Fathers",
            "https://www.wowhead.com/classic/npc=466/general-marcus-jonathan",
        },
        confidence = "confirmed",
    },

    [928] = {
        name = "Lord Grayson Shadowbreaker",
        zone = "Stormwind City",
        coords = "37.2, 33.0",
        appearances = {
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Silver Hand paladin at the ceremony for the fallen Alliance members of Northrend; at the request of King Varian Wrynn he fetches food and drink for the night elf women who had arrived with news",
            },
            {
                game = "BOOK",
                campaign = "Blood Ties",
                missions = {},
                role = "Gains a new squire, Winthrop, about 42 years after the Dark Portal opened; at Light's Hope Chapel, Winthrop and Arator the Redeemer clean his armor while he speaks with other paladins",
            },
        },
        story = "Lord Grayson Shadowbreaker is one of Stormwind's foremost paladins and a veteran lord of the Order of the Silver Hand. "
             .. "Bearing the scars of a long life on the front lines—including the battle that cost him his right eye—he has seen the kingdom rebuilt from ashes.\n\n"
             .. "Today he stands inside the Cathedral of Light in Stormwind City, training young paladins in both martial discipline and the virtues of the Holy Light so the order endures in uncertain times.",
        items = {
            { id = 18792, name = "Blessed Arcanite Barding", note = "Turn-in: returned to Lord Grayson at the end of Blessed Arcanite Barding", blurb = "In the novel Blood Ties he is the Silver Hand lord who takes on Winthrop as his new squire.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Lord_Grayson_Shadowbreaker",
            "https://www.wowhead.com/classic/npc=928/lord-grayson-shadowbreaker",
        },
        confidence = "confirmed",
    },

    [1284] = {
        name = "Archbishop Benedictus",
        zone = "Stormwind City",
        coords = "39.4, 27.4",
        appearances = {
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Leader of the Church of the Holy Light in Stormwind; leads the memorial service at the Cathedral of Light for the fallen of the war against the Lich King (chapter 6)",
            },
            {
                game = "BOOK",
                campaign = "Blood of Our Fathers",
                missions = {},
                role = "Counsels King Varian on Remembrance Day and gives him the key to Queen Tiffin's locket at her grave, shortly before Twilight's Hammer assassins attack",
            },
            {
                game = "BOOK",
                campaign = "Thrall: Twilight of the Aspects",
                missions = {},
                role = "As the Twilight Father, leads the Twilight's Hammer at Wyrmrest Temple, captures the blue dragon Kirygosa, and is cast down when Chromatus falls",
            },
        },
        story = "Archbishop Benedictus succeeded the legendary Alonsus Faol as leader of the Church of the Holy Light before the Third War, guiding Stormwind's faithful through the rebuilding of the kingdom. "
             .. "Yet the fall of Lordaeron and the horrors of the Scourge shook him deeply, pushing his faith toward a breaking point few around him suspect.\n\n"
             .. "For now, he presides over the Cathedral of Light in Stormwind City as the pillar of the Alliance's clergy—offering counsel, blessings, and quiet resolve while darker doubts take root behind his serene gaze.",
        items = {
            { id = 2944, name = "Cursed Eye of Paleth", note = "Turn-in: objective of Cleansing the Eye, which Benedictus ends", blurb = "In the novel The Shattering he leads the Cathedral of Light's memorial service for those who fell against the Lich King.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Archbishop_Benedictus",
            "https://warcraft.wiki.gg/wiki/Blood_of_Our_Fathers",
            "https://www.wowhead.com/classic/npc=1284/archbishop-benedictus",
        },
        confidence = "confirmed",
    },

    [2285] = {
        name = "Count Remington Ridgewell",
        zone = "Stormwind City",
        coords = "74.0, 30.0",
        appearances = {
            {
                game = "BOOK",
                campaign = "Before the Storm",
                missions = {},
                role = "Member of the House of Nobles; greets Fredrik Farley when King Anduin Wrynn summons him to Stormwind Keep after the Argus Campaign, and serves them drinks during the meeting",
            },
        },
        story = "Count Remington Ridgewell is a prominent member of Stormwind's House of Nobles, a fixture of the aristocratic courts that hold immense sway in the king's absence. "
             .. "Beyond politics, his noble family maintains a private museum displaying rare artworks and priceless curiosities from across the realm.\n\n"
             .. "You can find him inside the Petitioner's Chamber of Stormwind Keep, moving effortlessly among diplomats and courtiers in the halls of power.",
        items = {
            { id = 15860, name = "Blinkstrike Armguards", note = "Reward of Delivery to Ridgewell, which Ridgewell ends.", blurb = "In the novel Before the Storm he greets Fredrik Farley in Stormwind Keep and serves drinks at King Anduin's meeting.", gear = true },
            { id = 15861, name = "Swiftfoot Treads", note = "Reward of Delivery to Ridgewell, which Ridgewell ends.", blurb = "In the novel Before the Storm he greets Fredrik Farley in Stormwind Keep and serves drinks at King Anduin's meeting.", gear = true },
            { id = 12437, name = "Ridgewell's Crate", note = "Brought to Ridgewell in Delivery to Ridgewell.", blurb = "In the novel Before the Storm he greets Fredrik Farley in Stormwind Keep and serves drinks at King Anduin's meeting.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Count_Remington_Ridgewell",
            "https://www.wowhead.com/classic/npc=2285/count-remington-ridgewell",
        },
        confidence = "confirmed",
    },

    [7917] = {
        name = "Brother Sarno",
        zone = "Stormwind City",
        coords = "40.4, 30.4",
        appearances = {
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Cathedral of Light priest; when Anduin Wrynn arrives at the cathedral's ceremony for the fallen of the war against the Lich King, they exchange smiles and nods",
            },
        },
        story = "Brother Sarno is a devoted priest of the Church of the Holy Light who serves at the Cathedral of Light in Stormwind City. "
             .. "Warm and welcoming, he is often the very first face pilgrims, soldiers, and young adventurers see as they step through the cathedral's grand doors.\n\n"
             .. "In a city weighed down by war and uncertainty, Sarno keeps the threshold of the cathedral open as a quiet place of refuge, prayer, and guidance.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Brother_Sarno",
            "https://www.wowhead.com/classic/npc=7917/brother-sarno",
        },
        confidence = "confirmed",
    },

    [1323] = {
        name = "Osric Strang",
        zone = "Stormwind City",
        coords = "74.2, 47.4",
        appearances = {
            {
                game = "BOOK",
                campaign = "Before the Storm",
                missions = {},
                role = "Attends the Gathering with a helm he made for his friend Tomas Gray, with whom he used to argue over who made the best armor when they served as guards; walks with Emma Felstone",
            },
        },
        story = "Osric Strang is a veteran armor smith and former Stormwind guard who now runs Limited Immunity, a heavy armor shop tucked into Old Town. "
             .. "In earlier years he traded friendly rivalries over armor-making with his old friend Tomas Gray, who served as a guard up north in Lordaeron before the Scourge tore the kingdoms apart.\n\n"
             .. "Today Osric hammers out plate and mail for Stormwind's defenders and passing adventurers, keeping his old craft sharp in the heart of the city's toughest district.",
        items = {
            { id = 15998, name = "Lewis' Note", note = "Armor order brought to Osric in Continue to Stormwind", blurb = "A Stormwind heavy armor vendor who, in Before the Storm, recalls arguing over armor-making with his friend Tomas Gray.", gear = false },
            { id = 16115, name = "Osric's Crate", note = "The crate of armor Osric gives you to deliver in Dungar Longdrink", blurb = "A Stormwind heavy armor vendor who, in Before the Storm, recalls arguing over armor-making with his friend Tomas Gray.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Osric_Strang",
            "https://www.wowhead.com/classic/npc=1323/osric-strang",
        },
        confidence = "confirmed",
    },

    [376] = {
        name = "High Priestess Laurena",
        zone = "Stormwind City",
        coords = "38.4, 26.2",
        appearances = {
            {
                game = "BOOK",
                campaign = "Before the Storm",
                missions = {},
                role = "Blesses King Anduin Wrynn at the Lion's Rest ceremony after the Argus Campaign; later asks him to return to Stormwind as his servant Wyll Benton is dying, and tends to Wyll's body for the funeral",
            },
        },
        story = "High Priestess Laurena is one of the senior leaders of the Church of the Holy Light in Stormwind City, standing behind the main altar of the Cathedral of Light. "
             .. "Respected by both clergy and royalty, she helps guide the spiritual life of the capital while the kingdom faces threats on every frontier.\n\n"
             .. "From her place beneath the cathedral's stained glass, she trains young priests in the discipline of the Light and prepares them to heal the wounded on the roads beyond Elwynn.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/High_Priestess_Laurena",
            "https://www.wowhead.com/classic/npc=376/high-priestess-laurena",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== Elwynn Forest
    [240] = {
        name = "Marshal Dughan",
        zone = "Elwynn Forest",
        coords = "42.2, 65.8",
        appearances = {
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "Stormwind Army leader in Goldshire; during the Emerald Nightmare he dreams of a mission against kobolds in Jasperlode Mine with Zaldimar Wefhellt, where he fails his men and himself (chapter 4)",
            },
        },
        story = "Marshal Dughan is the officer of the Stormwind Army charged with keeping the peace in Goldshire and the surrounding woods of Elwynn Forest. "
             .. "With the capital's main legions tied down elsewhere, he has to hold the entire shire together with a handful of guards and whatever willing adventurers pass through town.\n\n"
             .. "Standing outside the Lion's Pride Inn, Dughan juggles constant reports of kobolds swarming the northern mines, gnolls prowling the western riverbanks, and Defias highwaymen growing bolder by the day.",
        items = {
            { id = 745, name = "Marshal McBride's Documents", note = "Turn-in: taken to Marshal Dughan in Report to Goldshire", blurb = "In the novel Stormrage the Emerald Nightmare gives him a dream of a failed kobold mission in Jasperlode Mine.", gear = false },
            { id = 2239, name = "The Collector's Ring", note = "Turn-in: returned to Dughan in Manhunt (Classic); drops from Morgan the Collector", blurb = "In the novel Stormrage the Emerald Nightmare gives him a dream of a failed kobold mission in Jasperlode Mine.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Marshal_Dughan",
            "https://www.wowhead.com/classic/npc=240/marshal-dughan",
        },
        confidence = "confirmed",
    },

    [328] = {
        name = "Zaldimar Wefhellt",
        zone = "Elwynn Forest",
        coords = "43.2, 66.2",
        appearances = {
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "Accompanies Marshal Dughan on the Jasperlode Mine mission in Dughan's nightmare, and betrays him after revealing he is a necromancer",
            },
        },
        story = "Zaldimar Wefhellt is a seasoned human mage who has taken up residence upstairs in the Lion's Pride Inn in Goldshire. "
             .. "Far from the grand spires of Dalaran, he serves as Elwynn Forest's resident arcane mentor for young spellcasters just learning to harness their power.\n\n"
             .. "Between teaching apprentices their first bolts of frost and fire, he keeps a quiet eye on the troubles creeping out of the surrounding woods and mines.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Zaldimar_Wefhellt",
            "https://www.wowhead.com/classic/npc=328/zaldimar-wefhellt",
        },
        confidence = "confirmed",
    },

    [295] = {
        name = "Innkeeper Farley",
        zone = "Elwynn Forest",
        coords = "43.8, 65.8",
        appearances = {
            {
                game = "BOOK",
                campaign = "Before the Storm",
                missions = {},
                role = "Innkeeper Fredrik Farley; his brother Frandis, a caravan guard, dies of plague in Lordaeron, and Fredrik only learns years later that Frandis became Forsaken. Summoned to Stormwind Keep by King Anduin Wrynn after the Argus Campaign (chapter 23)",
            },
        },
        story = "Innkeeper Fredrik Farley runs the Lion's Pride Inn in Goldshire, the warm hearth where nearly every young Stormwind adventurer stops for a mug of ale and a bed. "
             .. "Beneath his cheerful welcome, however, lies a quiet grief: his brother Frandis, a caravan guard, traveled north to Lordaeron and died when the plague struck.\n\n"
             .. "Still carrying that loss, Farley pours his energy into keeping Goldshire's tavern lively and welcoming—offering food, drink, and a safe roof to travelers heading out into Elwynn Forest.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Innkeeper_Farley",
            "https://warcraft.wiki.gg/wiki/Count_Remington_Ridgewell",
            "https://www.wowhead.com/classic/npc=295/innkeeper-farley",
        },
        confidence = "confirmed",
    },

    [1748] = {
        name = "Highlord Bolvar Fordragon",
        zone = "Stormwind City",
        coords = "77.4, 18.8",
        related = { 1749 },
        appearances = {
            {
                game = "BOOK",
                campaign = "We Ride Forth",
                missions = {},
                role = "As the Lich King, he is confronted by the Four Horsemen over his increasingly militant actions",
            },
        },
        story = "Highlord Bolvar Fordragon is a decorated veteran paladin and the steady hand holding Stormwind together in its hour of crisis. "
             .. "When King Varian Wrynn vanished on a diplomatic mission, Bolvar stepped forward as Regent of Stormwind to safeguard the throne for the young Prince Anduin.\n\n"
             .. "Today he stands in Stormwind Keep beside the boy-king, balancing the scheming of the House of Nobles and Lady Katrana Prestor while commanding Stormwind's armies against the threats closing in on every border.",
        items = {
            { id = 11368, name = "Bolvar's Decree", note = "Given by Bolvar in The True Masters (4).", blurb = "In the short story We Ride Forth the Four Horsemen confront him as the Lich King over his increasingly militant actions.", gear = false },
            { id = 11367, name = "Solomon's Plea to King Wrynn", note = "Brought to Bolvar in The True Masters (2).", blurb = "In the short story We Ride Forth the Four Horsemen confront him as the Lich King over his increasingly militant actions.", gear = false },
            { id = 2625, name = "Menethil Statuette", note = "Brought to Bolvar in A Friend of the Family.", blurb = "In the short story We Ride Forth the Four Horsemen confront him as the Lich King over his increasingly militant actions.", gear = false },
            { id = 16662, name = "Fragment of the Dragon's Eye", note = "Quest The Dragon's Eye starts with Bolvar.", blurb = "In the short story We Ride Forth the Four Horsemen confront him as the Lich King over his increasingly militant actions.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Bolvar_Fordragon",
            "https://warcraft.wiki.gg/wiki/We_Ride_Forth",
            "https://www.wowhead.com/classic/npc=1748",
        },
        confidence = "confirmed",
    },

    [6946] = {
        name = "Renzik \"The Shiv\"",
        zone = "Stormwind City",
        coords = "75.8, 60.2",
        appearances = {
            {
                game = "BOOK",
                campaign = "The Tipping Point",
                missions = {},
                role = "Enforcer of Trade Prince Mozzy Gloxscorn in Undermine, who fights Mathias Shaw and lets him go",
            },
            {
                game = "BOOK",
                campaign = "Elegy",
                missions = {},
                role = "SI:7's chief spy in Orgrimmar, watching the Horde disguised as a merchant near Grommash Hold",
            },
        },
        story = "Before he ever worked for Stormwind's spymasters, Renzik was a ruthless goblin enforcer in Undermine, serving as the right hand of Trade Prince Mozzy Gloxscorn in the Krackslagger Cartel. "
             .. "In the pre-WoW short story The Tipping Point, he crossed blades with SI:7 leader Mathias Shaw while Shaw was protecting his informants—and chose to let the human walk away, earning a token to find Shaw's network in Stormwind.\n\n"
             .. "Eventually leaving Undermine behind for good, Renzik traded cartel muscle for Alliance espionage. "
             .. "Today he works out of the SI:7 barracks in Stormwind's Old Town, known simply as \"The Shiv.\"",
        items = {
            { id = 274041, name = "Document Box", note = "Alliance characters bring it to Renzik in State Secrets (WoW Forever only)", blurb = "The goblin from Undermine who left it behind to serve SI:7, and now works from Stormwind's Old Town.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Renzik_%22The_Shiv%22",
            "https://warcraft.wiki.gg/wiki/The_Tipping_Point_(short_story)",
            "https://warcraft.wiki.gg/wiki/Elegy",
            "https://www.wowhead.com/classic/npc=6946",
        },
        confidence = "confirmed",
    },

    [2784] = {
        name = "King Magni Bronzebeard",
        zone = "Ironforge",
        coords = "39.4, 55.8",
        related = { 7937 },
        appearances = {
            {
                game = "BOOK",
                campaign = "Tides of Darkness",
                missions = {},
                role = "Dwarf king who defends Ironforge during the Siege of Ironforge in the Second War and pledges the kingdom's support to the Alliance of Lordaeron after its liberation",
            },
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "King of Ironforge who performs a ritual from a tablet from Ulduar in Old Ironforge to commune with Azeroth and is turned into diamond",
            },
            {
                game = "BOOK",
                campaign = "Before the Storm",
                missions = {},
                role = "Former king and Herald of Azeroth who recruits Alliance and Horde leaders to help restore Azeroth after Sargeras's destruction, meeting Warchief Sylvanas Windrunner and Baine Bloodhoof in Thunder Bluff",
            },
            {
                game = "BOOK",
                campaign = "Blood Ties",
                missions = {},
                role = "Attends the wedding of Turalyon and Alleria Windrunner with his family in chapter 17",
            },
        },
        story = "When the orcish Horde besieged Khaz Modan during the Second War (chronicled in the novel Tides of Darkness), King Magni Bronzebeard barred the great gates of Ironforge and held the mountain fortress against every assault. "
             .. "Once the Alliance broke the siege, he pledged the full might of the dwarven clans to the Alliance of Lordaeron.\n\n"
             .. "Since the wars, Magni has helped his brother Brann establish the Explorers' League and sheltered the exiled gnomes of Gnomeregan within his halls. "
             .. "Today he holds court in Ironforge's High Seat, a steady, hammer-fisted monarch keeping watch over both his people and the Alliance.",
        items = {
            { id = 4514, name = "Sara Balloo's Plea", note = "Turn-in: note taken to King Magni, who ends Sara Balloo's Plea (quest)", blurb = "In the novel Tides of Darkness he defends Ironforge in the Second War; in The Shattering he is turned to diamond.", gear = false },
            { id = 2188, name = "A Letter to Grelin Whitebeard", note = "Letter signed by King Magni, given for Coldridge Valley Mail Delivery (2)", blurb = "Signed by the dwarf king who defended Ironforge in the Second War and joined the Alliance of Lordaeron.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Magni_Bronzebeard",
            "https://warcraft.wiki.gg/wiki/Tides_of_Darkness",
            "https://warcraft.wiki.gg/wiki/Before_the_Storm",
            "https://warcraft.wiki.gg/wiki/Blood_Ties",
            "https://warcraft.wiki.gg/wiki/The_Shattering:_Prelude_to_Cataclysm",
            "https://www.wowhead.com/classic/npc=2784",
        },
        confidence = "confirmed",
    },

    [5137] = {
        name = "Reyna Stonebranch",
        zone = "Ironforge",
        coords = "55.4, 58.8",
        related = { 2784 },
        appearances = {
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Herbalism trainer in the Great Forge who follows instructions from a tablet from Ulduar to make a liquid meant for Magni to communicate with Azeroth",
            },
        },
        story = "Reyna Stonebranch is a master dwarven herbalist who tends her trade amid the heat and clatter of Ironforge's Great Forge. "
             .. "Knowledgeable in both mountain flora and rare alchemical roots, she teaches aspiring gatherers how to spot valuable herbs across Dun Morogh and beyond.\n\n"
             .. "Her reputation for careful preparation and deep botanical lore makes her one of the most trusted herbalists in the dwarven capital.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Reyna_Stonebranch",
            "https://warcraft.wiki.gg/wiki/The_Shattering:_Prelude_to_Cataclysm",
            "https://www.wowhead.com/classic/npc=5137",
        },
        confidence = "confirmed",
    },

    [5144] = {
        name = "Bink",
        zone = "Ironforge",
        coords = "26.8, 8.6",
        related = { 7312 },
        appearances = {
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Gnome mage, sister of Dink, who is caught by Dark Iron guards when Moira Thaurissan arrives in Ironforge and is released when Ironforge dwarves attack them",
            },
        },
        story = "Bink is a bright, spirited gnome mage who found refuge in Ironforge after the fall of Gnomeregan. "
             .. "Working alongside her brother Dink, she has carved out a lively corner inside the Hall of Mysteries, bringing gnomish curiosity to the mountain halls of the dwarves.\n\n"
             .. "Today she trains young arcane apprentices in Ironforge, passing on the discipline of frost, fire, and portal magic to a new generation of spellcasters.",
        items = {
            { id = 7226, name = "Mage-Tastic Gizmonitor", note = "Brought to Bink for the quest Mage-tastic Gizmonitor, which she starts", blurb = "In the novel The Shattering the gnome mage and Dink's sister is caught by Dark Iron guards at Moira's arrival.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Bink",
            "https://warcraft.wiki.gg/wiki/Dink",
            "https://warcraft.wiki.gg/wiki/The_Shattering:_Prelude_to_Cataclysm",
            "https://www.wowhead.com/classic/npc=5144",
        },
        confidence = "confirmed",
    },

    [7312] = {
        name = "Dink",
        zone = "Ironforge",
        coords = "26.8, 8.4",
        appearances = {
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Gnome mage, brother of Bink, who is caught by Dark Iron guards when Moira Thaurissan arrives in Ironforge and is released when Ironforge dwarves attack them",
            },
        },
        story = "Dink is a seasoned gnome mage and the twin-in-trade of his sister Bink, both of them survivors of Gnomeregan's ruin who settled beneath Ironforge's stone arches. "
             .. "Together they form the heart of the gnomish arcane community in the dwarven capital.\n\n"
             .. "From his post in the Hall of Mysteries, Dink mentors young mages in the finer points of spellcraft and keeps Gnomeregan's scholarly traditions alive.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Dink",
            "https://warcraft.wiki.gg/wiki/Bink",
            "https://warcraft.wiki.gg/wiki/The_Shattering:_Prelude_to_Cataclysm",
            "https://www.wowhead.com/classic/npc=7312",
        },
        confidence = "confirmed",
    },

    [7937] = {
        name = "High Tinker Mekkatorque",
        zone = "Ironforge",
        coords = "69.0, 49.0",
        related = { 7800 },
        appearances = {
            {
                game = "BOOK",
                campaign = "Beyond the Dark Portal",
                missions = { "Chapter 5" },
                role = "Gnome engineer who keeps General Turalyon informed about the Deeprun Tram project and a problem with rats",
            },
            {
                game = "BOOK",
                campaign = "Cut Short",
                missions = {},
                role = "High Tinker who leads the gnomes' push to retake Gnomeregan, survives Sicco Thermaplugg's trap in his old quarters in Sector 17 and turns his trap so that it cuts Thermaplugg in half",
            },
            {
                game = "BOOK",
                campaign = "Wolfheart",
                missions = {},
                role = "High Tinker of Gnomeregan who represents the gnomes at a meeting in Darnassus, makes peace with Drukan and votes to accept Gilneas into the Alliance (chapters 9, 10 and 29)",
            },
            {
                game = "BOOK",
                campaign = "Jaina Proudmoore: Tides of War",
                missions = {},
                role = "Alliance leader who plans a counterattack against the Horde blockade of Kalimdor in Stormwind after the Attack on Theramore Isle (chapter 23)",
            },
            {
                game = "BOOK",
                campaign = "Before the Storm",
                missions = {},
                role = "Gnome engineer who studies Azerite samples and sends Sapphronetta Flivvers to Silithus, and meets Magni Bronzebeard in Ironforge (chapters 8 and 14)",
            },
            {
                game = "BOOK",
                campaign = "War Crimes",
                missions = { "Chapter 2" },
                role = "Joins the Horde and Alliance leaders who meet before Garrosh Hellscream's trial and mocks Jastor Gallywix's call for compensation",
            },
        },
        story = "After the Second War, when King Magni Bronzebeard needed a faster link between Ironforge and Stormwind, it was the brilliant inventor Gelbin Mekkatorque who drafted the blueprints for the Deeprun Tram (as seen in the novel Beyond the Dark Portal). "
             .. "Admired for his genius and decency, the gnomes elected him High Tinker of Gnomeregan.\n\n"
             .. "Tragedy struck when troggs invaded the underground city and Gelbin trusted his closest friend and chief advisor, Sicco Thermaplugg—whose catastrophic plan to irradiate the lower halls killed most of their people. "
             .. "Forced to evacuate to Ironforge, Mekkatorque now leads the exiled gnomes from Tinker Town, carrying the weight of his lost city while planning the day his people can go home.",
        items = {
            { id = 9623, name = "Civinad Robes", note = "Reward from The Grand Betrayal, which Mekkatorque starts", blurb = "In the short story Cut Short he leads the gnomes to retake Gnomeregan and cuts Thermaplugg in half with his own trap.", gear = true },
            { id = 9625, name = "Dual Reinforced Leggings", note = "Reward from The Grand Betrayal, which Mekkatorque starts", blurb = "In the short story Cut Short he leads the gnomes to retake Gnomeregan and cuts Thermaplugg in half with his own trap.", gear = true },
            { id = 9624, name = "Triprunner Dungarees", note = "Reward from The Grand Betrayal, which Mekkatorque starts", blurb = "In the short story Cut Short he leads the gnomes to retake Gnomeregan and cuts Thermaplugg in half with his own trap.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Gelbin_Mekkatorque",
            "https://warcraft.wiki.gg/wiki/Beyond_the_Dark_Portal",
            "https://warcraft.wiki.gg/wiki/Cut_Short",
            "https://warcraft.wiki.gg/wiki/Wolfheart",
            "https://warcraft.wiki.gg/wiki/Jaina_Proudmoore:_Tides_of_War",
            "https://warcraft.wiki.gg/wiki/Before_the_Storm",
            "https://warcraft.wiki.gg/wiki/War_Crimes",
            "https://www.wowhead.com/classic/npc=7937",
        },
        confidence = "confirmed",
    },

    [11406] = {
        name = "High Priest Rohan",
        zone = "Ironforge",
        coords = "23.4, 6.4",
        appearances = {
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "High priest of Ironforge and priest trainer in the Hall of Mysteries; heals Anduin Wrynn, witnesses Magni's petrification, and backs Moira Thaurissan as heir (chapters 11, 14, 15 and 31)",
            },
        },
        story = "High Priest Rohan is the foremost dwarven priest of the Holy Light in Ironforge and a steady spiritual pillar for the mountain kingdom. "
             .. "Stationed in the Hall of Mysteries, he mentors young priests and tends to the faithful who seek healing or guidance.\n\n"
             .. "Quietly devoted to both the Light and the Bronzebeard crown, Rohan is respected across the capital as a calm, compassionate voice in turbulent times.",
        items = {
            { id = 18752, name = "Exorcism Censer", note = "Originally owned by High Priest Rohan; objective of Exorcising Terrordale", blurb = "In the novel The Shattering he heals Anduin Wrynn and witnesses King Magni's petrification, then backs Moira Thaurissan.", gear = false },
            { id = 18819, name = "Rohan's Exorcism Censer", note = "Originally owned by High Priest Rohan; turned in on To Show Due Judgment", blurb = "In the novel The Shattering he heals Anduin Wrynn and witnesses King Magni's petrification, then backs Moira Thaurissan.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/High_Priest_Rohan",
            "https://warcraft.wiki.gg/wiki/The_Shattering:_Prelude_to_Cataclysm",
            "https://www.wowhead.com/classic/npc=11406",
        },
        confidence = "confirmed",
    },

    [344] = {
        name = "Magistrate Solomon",
        zone = "Redridge Mountains",
        coords = "29.8, 44.6",
        appearances = {
            {
                game = "BOOK",
                campaign = "Traveler",
                missions = {},
                role = "The judge who declares Greydon Thorne dead two years after he leaves his family, so that Ceya Northbrooke can marry Robb Glade (chapter 12)",
            },
        },
        story = "Magistrate Solomon is the chief judge and civic leader of Lakeshire in the Redridge Mountains. "
             .. "With Stormwind's armies stretched thin and Blackrock orcs pressing down from the northern hills, he is the man left holding the lakeside town together.\n\n"
             .. "Stationed in Lakeshire's town hall, Solomon balances the local court with desperate pleas for aid—relying on passing Alliance adventurers to carry word to Stormwind and keep Redridge from falling.",
        items = {
            { id = 11367, name = "Solomon's Plea to King Wrynn", note = "Letter from Solomon, handed to you for The True Masters (2)", blurb = "In the novel Traveler he declares Greydon Thorne dead so that Ceya Northbrooke can marry Robb Glade.", gear = false },
            { id = 1409, name = "Solomon's Plea to Darkshire", note = "Letter from Solomon, carried to Lord Ebonlocke in Messenger to Darkshire", blurb = "In the novel Traveler he declares Greydon Thorne dead so that Ceya Northbrooke can marry Robb Glade.", gear = false },
            { id = 1407, name = "Solomon's Plea to Westfall", note = "Letter from Solomon, carried to Gryan Stoutmantle in Messenger to Westfall", blurb = "In the novel Traveler he declares Greydon Thorne dead so that Ceya Northbrooke can marry Robb Glade.", gear = false },
            { id = 1410, name = "Ebonlocke's Response to Solomon", note = "Turn-in: Ebonlocke's reply brought back to Solomon in Messenger to Darkshire (2)", blurb = "In the novel Traveler he declares Greydon Thorne dead so that Ceya Northbrooke can marry Robb Glade.", gear = false },
            { id = 1408, name = "Stoutmantle's Response to Solomon", note = "Turn-in: Stoutmantle's reply brought back to Solomon in Messenger to Westfall (2)", blurb = "In the novel Traveler he declares Greydon Thorne dead so that Ceya Northbrooke can marry Robb Glade.", gear = false },
            { id = 1294, name = "The General's Response", note = "Turn-in: General Marcus Jonathan's reply brought back to Solomon in Messenger to Stormwind (2)", blurb = "In the novel Traveler he declares Greydon Thorne dead so that Ceya Northbrooke can marry Robb Glade.", gear = false },
            { id = 1293, name = "The State of Lakeshire", note = "Report Solomon gives you for General Marcus Jonathan in Messenger to Stormwind", blurb = "In the novel Traveler he declares Greydon Thorne dead so that Ceya Northbrooke can marry Robb Glade.", gear = false },
            { id = 11366, name = "Helendis Riverhorn's Letter", note = "Turn-in: delivered to Solomon in The True Masters", blurb = "In the novel Traveler he declares Greydon Thorne dead so that Ceya Northbrooke can marry Robb Glade.", gear = false },
            { id = 11368, name = "Bolvar's Decree", note = "Turn-in: taken to Solomon in The True Masters (4)", blurb = "In the novel Traveler he declares Greydon Thorne dead so that Ceya Northbrooke can marry Robb Glade.", gear = false },
            { id = 3633, name = "Head of Gath'Ilzogg", note = "Turn-in: head brought to Solomon in Wanted: Gath'Ilzogg", blurb = "In the novel Traveler he declares Greydon Thorne dead so that Ceya Northbrooke can marry Robb Glade.", gear = false },
            { id = 3632, name = "Fangore's Paw", note = "Turn-in: paw returned to Solomon in Wanted: Lieutenant Fangore", blurb = "In the novel Traveler he declares Greydon Thorne dead so that Ceya Northbrooke can marry Robb Glade.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Magistrate_Solomon",
            "https://warcraft.wiki.gg/wiki/Traveler",
            "https://warcraft.wiki.gg/wiki/Ceya_Northbrooke_Thorne_Glade",
            "https://www.wowhead.com/classic/npc=344",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== Duskwood
    [576] = {
        name = "Watcher Ladimore",
        zone = "Duskwood",
        coords = "73.4, 46.6",
        appearances = {
            {
                game = "BOOK",
                campaign = "Terror by Torchlight",
                missions = {},
                role = "Commander of the Night Watch in the short story: found mortally wounded after confronting the Necromancer who stole the Torch of Holy Flame in the Forlorn Rowe; later thanks Shaw and Fairwind at the Scarlet Raven Tavern",
            },
        },
        story = "Sarah Ladimore is the sole survivor of the tragedy that destroyed her family in Duskwood, where her father Morgan Ladimore fell to madness and undeath. "
             .. "Rather than fleeing the haunted woods, she picked up a blade and swore to protect the living from the horrors lurking in the dark.\n\n"
             .. "Today she serves as a dedicated Watcher of Darkshire's Night Watch, standing guard over the town's shadowed roads and honoring the memory of the father she lost.",
        items = {
            { id = 2000, name = "Archeus", note = "Reward of A Daughter's Love, which Watcher Ladimore starts", blurb = "In Terror by Torchlight she commands the Night Watch and is found mortally wounded after facing the Necromancer.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Sarah_Ladimore",
            "https://warcraft.wiki.gg/wiki/Terror_by_Torchlight",
            "https://www.wowhead.com/classic/npc=576",
        },
        confidence = "confirmed",
    },

    [1436] = {
        name = "Watcher Cutford",
        zone = "Duskwood",
        coords = "45.0, 67.4",
        appearances = {
            {
                game = "BOOK",
                campaign = "Terror by Torchlight",
                missions = {},
                role = "Night Watch member: watches over the ailing Commander Ladimore while Shaw and Fairwind retrieve the torch and defeat the necromancer",
            },
        },
        story = "Watcher Cutford is a steadfast soldier of Darkshire's Night Watch, tasked with one of the loneliest beats in Duskwood. "
             .. "Day and night, he patrols the mist-choked main road stretching from Darkshire toward the Twilight Grove.\n\n"
             .. "Armed with little more than steel, grit, and a lantern against the creeping dark, he keeps watch for worgen, undead, and whatever else slips out of the trees.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Watcher_Cutford",
            "https://warcraft.wiki.gg/wiki/Terror_by_Torchlight",
            "https://www.wowhead.com/classic/npc=1436",
        },
        confidence = "confirmed",
    },
    [1200] = {
        name = "Morbent Fel",
        zone = "Duskwood",
        coords = "17.2, 33.4",
        appearances = {
            {
                game = "BOOK",
                campaign = "Terror by Torchlight",
                missions = {},
                role = "Remembered as the dead lich of the Forlorn Rowe; the stolen Torch of Holy Flame is placed outside his old house",
            },
        },
        story = "Morbent Fel is a twisted human necromancer who claimed the hilltop house atop the Forlorn Rowe in Raven Hill Cemetery and turned Duskwood's dead into his own legion. "
             .. "Allied with the sinister Dark Riders, he is the dark mind behind the relentless tide of undead haunting the western woods.\n\n"
             .. "Wrapped in a protective magical barrier and surrounded by shambling minions, he cannot be felled by ordinary steel alone—forcing Alliance heroes to seek out the weapon known as Morbent's Bane before daring to climb his hill.",
        items = {
            { id = 7297, name = "Morbent's Bane", note = "Off-hand forged to strip Morbent Fel's barrier; used on him in the quest Morbent Fel", blurb = "The human necromancer who ruled Duskwood's undead from Raven Hill; his barrier fell only to Morbent's Bane.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Morbent_Fel",
            "https://warcraft.wiki.gg/wiki/Terror_by_Torchlight",
            "https://www.wowhead.com/classic/npc=1200",
        },
        confidence = "confirmed",
    },


    -- ================================================================ Thousand Needles
    [4706] = {
        name = "Razzeric",
        zone = "Thousand Needles",
        coords = "80.2, 76.0",
        appearances = {
            {
                game = "BOOK",
                campaign = "Traveler: The Spiral Path",
                missions = {},
                role = "Sponsor, engineer and pilot of the speedboat Guzzler: second place in the Annual Fizzle and Pozzik's Speedbarge Boat Race, then led the protest against the result with Fizzle Brassbolts",
            },
        },
        story = "Razzeric is an independent goblin pilot and tinkerer who lives for the roar of engines at the Mirage Raceway in Thousand Needles. "
             .. "Driven by equal parts ambition and greed, he spends his days fine-tuning high-speed contraptions on the blinding salt flats of the Shimmering Flats.\n\n"
             .. "Always hunting for an edge over the gnomish crew across the track, he hires passing adventurers to track down rare parts and keep his racers ahead of the pack.",
        items = {
            { id = 5862, name = "Seaforium Booster", note = "Retrieved for Razzeric in Razzeric's Tweaking", blurb = "In the novel Traveler: The Spiral Path he pilots the speedboat Guzzler to second place, then protests the result.", gear = false },
            { id = 5865, name = "Modified Seaforium Booster", note = "Returned to Razzeric in Safety First (2)", blurb = "In the novel Traveler: The Spiral Path he pilots the speedboat Guzzler to second place, then protests the result.", gear = false },
            { id = 6726, name = "Razzeric's Customized Seatbelt", note = "Reward for Safety First (2), which ends with Razzeric", blurb = "In the novel Traveler: The Spiral Path he pilots the speedboat Guzzler to second place, then protests the result.", gear = true },
            { id = 6727, name = "Razzeric's Racing Grips", note = "Reward for Safety First (2), which ends with Razzeric", blurb = "In the novel Traveler: The Spiral Path he pilots the speedboat Guzzler to second place, then protests the result.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Razzeric",
            "https://warcraft.wiki.gg/wiki/Traveler:_The_Spiral_Path",
            "https://www.wowhead.com/classic/npc=4706",
        },
        confidence = "confirmed",
    },

    [4720] = {
        name = "Rizzle Brassbolts",
        zone = "Thousand Needles",
        coords = "77.2, 77.4",
        related = { 4454 },
        appearances = {
            {
                game = "BOOK",
                campaign = "Traveler: The Spiral Path",
                missions = {},
                role = "Pilot of the Annihilator in the Annual Fizzle and Pozzik's Speedbarge Boat Race (chapter 28)",
            },
        },
        story = "Rizzle Brassbolts is one of the fearless Brassbolts brothers—alongside Fizzle and Wizzle—representing the gnomish engineering crew at the Mirage Raceway in Thousand Needles. "
             .. "Locked in an endless, high-octane rivalry with the goblins sharing the salt flats, he lives to prove gnomish engineering is faster and smarter.\n\n"
             .. "Out on the sun-baked Shimmering Flats, Rizzle tests wild prototypes and pushes every engine past its safety limits in pursuit of the checkered flag.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Rizzle_Brassbolts",
            "https://warcraft.wiki.gg/wiki/Traveler:_The_Spiral_Path",
            "https://www.wowhead.com/classic/npc=4720",
        },
        confidence = "confirmed",
    },

    [6730] = {
        name = "Jinky Twizzlefixxit",
        zone = "Thousand Needles",
        coords = "77.6, 77.8",
        appearances = {
            {
                game = "BOOK",
                campaign = "Traveler: The Spiral Path",
                missions = {},
                role = "Engineer of the Freebooters' Fire in the Annual Speedbarge Boat Race, with teammates Tony Two-Tusk and Rugfizzle",
            },
        },
        story = "Jinky Twizzlefixxit is a sharp-witted neutral vendor and tinkerer who keeps the racers supplied at the Mirage Raceway in Thousand Needles. "
             .. "Comfortable among both goblins and gnomes, she knows every bolt, gear, and jury-rigged part that keeps the Shimmering Flats running.\n\n"
             .. "Whether a traveler needs supplies for the road or components for a daring contraption, Jinky is right in the middle of the raceway's noise and dust.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Jinky_Twizzlefixxit",
            "https://warcraft.wiki.gg/wiki/Traveler:_The_Spiral_Path",
            "https://www.wowhead.com/classic/npc=6730",
        },
        confidence = "confirmed",
    },

    [4454] = {
        name = "Fizzle Brassbolts",
        zone = "Thousand Needles",
        coords = "78.0, 77.0",
        related = { 4706 },
        appearances = {
            {
                game = "BOOK",
                campaign = "Traveler: The Spiral Path",
                missions = {},
                role = "Avid MEGA member who led the protest with Razzeric after the Annual Speedbarge Boat Race",
            },
        },
        story = "Fizzle Brassbolts is a proud gnome inventor and a passionate member of the Mechanical Engineers' Guild of Azeroth. "
             .. "Together with his goblin rival Pozzik, he helped build the Mirage Raceway across the Shimmering Flats in Thousand Needles to settle—once and for all—whose race builds the fastest machines.\n\n"
             .. "Between tweaking rocket cars and trading barbs with the goblin pit crew, Fizzle enlists passing adventurers to gather the parts that might finally give the gnomes the winning edge.",
        items = {
            { id = 5827, name = "Fizzle Brassbolts' Letter", note = "Handed out by Fizzle to start Martek the Exiled's quest, to deliver to Martek", blurb = "In the novel Traveler: The Spiral Path he led a protest with Razzeric after the Annual Speedbarge Boat Race.", gear = false },
            { id = 6729, name = "Fizzle's Zippy Lighter", note = "Reward for News for Fizzle, which ends with him", blurb = "In the novel Traveler: The Spiral Path he led a protest with Razzeric after the Annual Speedbarge Boat Race.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Fizzle_Brassbolts",
            "https://warcraft.wiki.gg/wiki/Razzeric",
            "https://warcraft.wiki.gg/wiki/Traveler:_The_Spiral_Path",
            "https://www.wowhead.com/classic/npc=4454",
        },
        confidence = "confirmed",
    },

    [4507] = {
        name = "Daisy",
        zone = "Thousand Needles",
        coords = "78.8, 75.4",
        appearances = {
            {
                game = "BOOK",
                campaign = "Traveler: The Spiral Path",
                missions = {},
                role = "Racer, boat pilot and singer at the Speedbarge and a friend of Rendow; Aram meets her in chapter 24 and learns that winning the annual boat race earns salvage rights",
            },
        },
        story = "Daisy is the spirited race starter at the Mirage Raceway in the Shimmering Flats of Thousand Needles. "
             .. "Amid the exhaust smoke, shouting goblins, and sputtering gnomish rocket cars, she is the one who keeps the heats moving across the salt flats.\n\n"
             .. "Standing right by the starting line, she brings energy and charm to one of the most chaotic engineering rivalries on Kalimdor.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Daisy",
            "https://warcraft.wiki.gg/wiki/Traveler:_The_Spiral_Path",
            "https://www.wowhead.com/classic/npc=4507",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== Loch Modan
    [1156] = {
        name = "Vyrin Swiftwind",
        zone = "Loch Modan",
        coords = "81.8, 64.2",
        appearances = {
            {
                game = "BOOK",
                campaign = "Quest for Pandaria",
                missions = {},
                role = "Talithar Swiftwind's estranged wife, who tells the dwarf Baenan of her longing for her husband; Talithar asks Baenan to bring her their wedding rings",
            },
        },
        story = "Vyrin Swiftwind is a proud high elf ranger who once shared a life with her husband Talithar—until the fall of Quel'Thalas in the Third War drove a bitter wedge between them. "
             .. "When Talithar chose to follow Prince Kael'thas's new path for the sake of their people, Vyrin refused to compromise her principles and walked away.\n\n"
             .. "Now estranged from the husband she still misses, she makes her home at the Farstrider Lodge in Loch Modan, hunting the wilds and testing the mettle of passing Alliance adventurers.",
        items = {
            { id = 2713, name = "Ol' Sooty's Head", note = "Dropped by Ol' Sooty; provided for Vyrin's Revenge (2), which ends with Vyrin", blurb = "In the novella Quest for Pandaria she tells the dwarf Baenan of her longing for her estranged husband Talithar.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Vyrin_Swiftwind",
            "https://warcraft.wiki.gg/wiki/Quest_for_Pandaria",
            "https://www.wowhead.com/classic/npc=1156",
        },
        confidence = "confirmed",
    },

    [3679] = {
        name = "Naralex",
        zone = "Wailing Caverns",
        related = { 5769, 3516 },
        appearances = {
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "A druid who discovers Fandral Staghelm's corruption, is silenced with Hamuul Runetotem and Shandris Feathermoon, and is later freed by Malfurion",
            },
        },
        story = "Hoping to heal the arid wastes of the Barrens, the night elf druid Naralex entered the underground Wailing Caverns and tapped into the Emerald Dream to restore life to the land. "
             .. "Instead, his vision was twisted by the Emerald Nightmare—corrupting the caverns into a tangle of mutated beasts and mad druids, and trapping Naralex himself in an endless, tormented slumber.\n\n"
             .. "Deep inside the caverns, his faithful disciple Muyoh waits for brave adventurers to clear the corrupted Fanglords and wake Naralex from the nightmare before it consumes him.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Naralex",
            "https://warcraft.wiki.gg/wiki/Stormrage",
            "https://www.wowhead.com/classic/npc=3679/naralex",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== Scarlet Monastery
    [3976] = {
        name = "Scarlet Commander Mograine",
        zone = "Scarlet Monastery",
        related = { 3977 },
        appearances = {
            {
                game = "FK",
                campaign = "Forsaken Kingdom (Undead)",
                missions = { "A Scarlet Flame" },
                role = "Scarlet Crusade commander who leads the assault on the Forsaken with High Inquisitor Whitemane; the player must defeat him in the quest \"The Dark Lady's Scalpel\"",
            },
        },
        story = "In Warcraft III: Reforged's Forsaken Kingdom campaign, Renault Mograine was one of the zealots leading the Scarlet Crusade's all-out assault on the newly founded Undercity—roughly a year after the Forsaken claimed Lordaeron. "
             .. "Before that, blinded by Saidan Dathrohan's promises of power, Renault had committed the unthinkable: murdering his own father, Highlord Alexandros Mograine, with the Ashbringer near Stratholme.\n\n"
             .. "Driven back from the Undercity by Garek Bandarion and Dark Ranger Anya, Renault retreated to the Scarlet Monastery in Tirisfal Glades. "
             .. "Today he commands the monastery's Cathedral wing as Scarlet Commander Mograine, standing shoulder to shoulder with High Inquisitor Whitemane against any intruder.",
        items = {
            { id = 7723, name = "Mograine's Might", note = "Drops from Scarlet Commander Mograine in the Scarlet Monastery", blurb = "The Scarlet Crusade commander who led the assault on the Forsaken together with High Inquisitor Whitemane.", gear = true },
            { id = 7726, name = "Aegis of the Scarlet Commander", note = "Drops from Scarlet Commander Mograine in the Scarlet Monastery", blurb = "The Scarlet Crusade commander who led the assault on the Forsaken together with High Inquisitor Whitemane.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Renault_Mograine",
            "https://warcraft.wiki.gg/wiki/A_Scarlet_Flame_(WC3_Undead)",
            "https://www.wowhead.com/classic/npc=3976",
        },
        confidence = "confirmed",
    },

    [3977] = {
        name = "High Inquisitor Whitemane",
        zone = "Scarlet Monastery",
        appearances = {
            {
                game = "FK",
                campaign = "Forsaken Kingdom (Undead)",
                missions = { "A Scarlet Flame" },
                role = "Scarlet Crusade commander and enemy of the Forsaken; the player must defeat her in the quests \"Our Home, Our Land\" and \"The Dark Lady's Scalpel\"",
            },
            {
                game = "BOOK",
                campaign = "We Ride Forth",
                missions = {},
                role = "Four Horsemen member in the short story: Darion Mograine orders her and Nazgrim to rescue Bolvar Fordragon after the Scourge slips out of control",
            },
        },
        story = "You clashed with Sally Whitemane in Warcraft III: Reforged's Forsaken Kingdom campaign, when the fanatical priestess and Renault Mograine led the Scarlet Crusade's furious assault on the Forsaken settlements of Tirisfal Glades. "
             .. "Pushed back by Garek Bandarion, Dark Ranger Anya, and Leonid Barthalomew, she withdrew her zealots behind the stone walls of the Scarlet Monastery.\n\n"
             .. "Once a human priestess of the Light twisted by hatred for the undead, she now rules the monastery's Cathedral as High Inquisitor Whitemane—ready to raise her fallen comrade Mograine and purge anyone who dares step into her sanctuary.",
        items = {
            { id = 7720, name = "Whitemane's Chapeau", note = "Drops from High Inquisitor Whitemane in the Scarlet Monastery Cathedral", blurb = "Scarlet Crusade commander and enemy of the Forsaken; in the short story We Ride Forth she rides with the Four Horsemen.", gear = true },
            { id = 7721, name = "Hand of Righteousness", note = "Drops from High Inquisitor Whitemane in the Scarlet Monastery Cathedral", blurb = "Scarlet Crusade commander and enemy of the Forsaken; in the short story We Ride Forth she rides with the Four Horsemen.", gear = true },
            { id = 7722, name = "Triune Amulet", note = "Drops from High Inquisitor Whitemane in the Scarlet Monastery Cathedral", blurb = "Scarlet Crusade commander and enemy of the Forsaken; in the short story We Ride Forth she rides with the Four Horsemen.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Sally_Whitemane",
            "https://warcraft.wiki.gg/wiki/A_Scarlet_Flame_(WC3_Undead)",
            "https://warcraft.wiki.gg/wiki/Renault_Mograine",
            "https://warcraft.wiki.gg/wiki/We_Ride_Forth",
            "https://www.wowhead.com/classic/npc=3977",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== Gnomeregan
    [7800] = {
        name = "Mekgineer Thermaplugg",
        zone = "Gnomeregan",
        appearances = {
            {
                game = "BOOK",
                campaign = "Cut Short",
                missions = {},
                role = "Self-styled king of Gnomeregan who traps Gelbin Mekkatorque in his old quarters and attacks him in a battle suit until Gelbin's trap cuts Thermaplugg in half",
            },
        },
        story = "The mad tyrant of Gnomeregan was once Gelbin Mekkatorque's closest friend. "
             .. "Bitter that the gnomes elected Gelbin as High Tinker instead of him, Sicco Thermaplugg spent years as his chief advisor, nursing a grudge while dreaming of using gnomish inventions for conquest.\n\n"
             .. "When troggs poured into the city, Sicco urged Gelbin to flood the lower halls with lethal radiation—a catastrophic plan that failed to stop the invaders and wiped out most of their own people. "
             .. "While the survivors fled to Ironforge, the traitor stayed behind in the poisoned dark, his mind and body warped by the fallout. "
             .. "Deep in Gnomeregan's Tinkers' Court, the self-proclaimed King of Gnomes still plots behind his war machines.",
        items = {
            { id = 9492, name = "Electromagnetic Gigaflux Reactivator", note = "Drops from Thermaplugg in Gnomeregan", blurb = "In the short story Cut Short he makes himself king of Gnomeregan, until Gelbin Mekkatorque's trap cuts him in half.", gear = true },
            { id = 9299, name = "Thermaplugg's Safe Combination", note = "Quest objective of Rig Wars, taken from Gnomeregan to Nogg", blurb = "In the short story Cut Short he makes himself king of Gnomeregan, until Gelbin Mekkatorque's trap cuts him in half.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Sicco_Thermaplugg",
            "https://warcraft.wiki.gg/wiki/Cut_Short",
            "https://www.wowhead.com/classic/npc=7800",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== Razorfen Kraul
    [4421] = {
        name = "Charlga Razorflank",
        zone = "Razorfen Kraul",
        appearances = {
            {
                game = "BOOK",
                campaign = "Traveler: The Spiral Path",
                missions = {},
                role = "Mentioned in the novel: she shaped most of the thorn dome of Razorfen Downs and trained Chugara Razorflank to maintain it",
            },
        },
        story = "Charlga Razorflank is the ruthless quilboar crone and shaman who rules the Razorfen tribe from the thorny depths of Razorfen Kraul. "
             .. "Under her leadership, the quilboar pushed the tauren out of the southern Barrens and fortified their sprawling bramble strongholds.\n\n"
             .. "Though she serves as the fierce public figurehead of her people's alliance with the Death's Head tribe, darker Scourge powers—led by the lich Amnennar the Coldbringer—pull the strings behind the scenes as adventurers fight their way into her lair.",
        items = {
            { id = 5793, name = "Razorflank's Heart", note = "Listed in Charlga's own loot table.", blurb = "In the novel Traveler: The Spiral Path she is said to have shaped most of the thorn dome of Razorfen Downs.", gear = false },
            { id = 6692, name = "Pronged Reaver", note = "Drops from Charlga Razorflank in Razorfen Kraul.", blurb = "In the novel Traveler: The Spiral Path she is said to have shaped most of the thorn dome of Razorfen Downs.", gear = true },
            { id = 6693, name = "Agamaggan's Clutch", note = "Drops from Charlga Razorflank in Razorfen Kraul.", blurb = "In the novel Traveler: The Spiral Path she is said to have shaped most of the thorn dome of Razorfen Downs.", gear = true },
            { id = 6694, name = "Heart of Agamaggan", note = "Listed in Charlga's own loot table.", blurb = "In the novel Traveler: The Spiral Path she is said to have shaped most of the thorn dome of Razorfen Downs.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Charlga_Razorflank",
            "https://warcraft.wiki.gg/wiki/Traveler:_The_Spiral_Path",
            "https://www.wowhead.com/classic/npc=4421",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== Undercity (BOOK)
    [2055] = {
        name = "Master Apothecary Faranell",
        zone = "Undercity",
        coords = "48.4, 69.4",
        appearances = {
            {
                game = "BOOK",
                campaign = "Arthas: Rise of the Lich King",
                missions = {},
                role = "Grand Apothecary Putress' apothecary who demonstrates the New Plague to Sylvanas with two prisoners",
            },
            {
                game = "BOOK",
                campaign = "World of Warcraft: Sylvanas",
                missions = {},
                role = "Subordinate of Grand Apothecary Putress",
            },
        },
        story = "Before the Scourge ruined Lordaeron, Faranell was a celebrated human alchemist who studied alongside the wizards of Dalaran. "
             .. "Raised into undeath and freed alongside Sylvanas's Forsaken, he brought that formidable intellect straight into the Royal Apothecary Society—serving under Grand Apothecary Putress as one of the foremost minds behind the New Plague (as seen in the novels Sylvanas and Arthas: Rise of the Lich King).\n\n"
             .. "Today he presides over the Apothecarium in the Undercity as Master Apothecary Faranell, directing gruesome experiments on captives and enlisting Forsaken adventurers to refine the Dark Lady's deadliest concoctions.",
        items = {
            { id = 9436, name = "Faranell's Parcel", note = "Provided by Apothecary Lydon, delivered to Faranell for Venom to the Undercity", blurb = "In the novel Arthas: Rise of the Lich King he shows Sylvanas the New Plague by making two prisoners drink it.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Master_Apothecary_Faranell",
            "https://warcraft.wiki.gg/wiki/Arthas:_Rise_of_the_Lich_King",
            "https://warcraft.wiki.gg/wiki/World_of_Warcraft:_Sylvanas",
            "https://www.wowhead.com/classic/npc=2055",
        },
        confidence = "confirmed",
    },

    [4488] = {
        name = "Parqual Fintallas",
        zone = "Undercity",
        coords = "57.4, 65.4",
        appearances = {
            {
                game = "BOOK",
                campaign = "Before the Storm",
                missions = {},
                role = "Forsaken former historian of Lordaeron, titled Governor in chapter 19 and a member of the Desolate Council; reunited with his daughter Philia at the Gathering and killed in chapter 34",
            },
        },
        story = "Before the Plague of Undeath swept through Lordaeron, Parqual Fintallas was a respected human historian in Capital City, sharing a peaceful life with his wife Mina and young daughter Philia. "
             .. "Raised as one of the Forsaken, he was left adrift without knowing whether his family had survived—clinging to Philia's worn teddy bear, Brownie, as one of his last ties to his former life.\n\n"
             .. "Now working quietly in the Apothecarium of the Undercity, Parqual still carries the grief and curiosity of the scholar he used to be.",
        items = {
            { id = 5861, name = "Beginnings of the Undead Threat", note = "Book returned to Parqual in Test of Lore (5)", blurb = "In the novel Before the Storm he is a Forsaken historian and Desolate Council member, reunited with his daughter Philia.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Parqual_Fintallas",
            "https://warcraft.wiki.gg/wiki/Before_the_Storm",
            "https://www.wowhead.com/classic/npc=4488",
        },
        confidence = "confirmed",
    },

    [4046] = {
        name = "Magatha Grimtotem",
        zone = "Thunder Bluff",
        coords = "70.2, 30.8",
        related = { 11833 },
        appearances = {
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Antagonist: Grimtotem matriarch who poisons the blade of Garrosh's axe Gorehowl so that Garrosh can kill Cairne Bloodhoof; then orders her tribe to attack Thunder Bluff",
            },
        },
        story = "Magatha Grimtotem is the ambitious, iron-willed matriarch of the Grimtotem tauren, having claimed leadership of her tribe after her husband's suspiciously convenient death. "
             .. "Unlike High Chieftain Cairne Bloodhoof, she despises peace with the other races and openly covets control of the tauren people.\n\n"
             .. "Though she outwardly honors the unity of Thunder Bluff from the Elder Rise, her whispers, schemes, and cold ruthlessness make her one of the most dangerous figures inside the Horde.",
        items = {
            { id = 10678, name = "Magatha's Note", note = "Given by Magatha Grimtotem for the quest Magatha's Payment to Jediga", blurb = "In the novel The Shattering she poisons Gorehowl so Garrosh can kill Cairne, then has her tribe attack Thunder Bluff.", gear = false },
            { id = 12785, name = "Incendia Powder", note = "Provided by Magatha Grimtotem for the quest Arikara", blurb = "In the novel The Shattering she poisons Gorehowl so Garrosh can kill Cairne, then has her tribe attack Thunder Bluff.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Magatha_Grimtotem",
            "https://warcraft.wiki.gg/wiki/Rahauro",
            "https://warcraft.wiki.gg/wiki/Narm_Skychaser",
            "https://www.wowhead.com/classic/npc=4046",
        },
        confidence = "confirmed",
    },

    [5769] = {
        name = "Hamuul Runetotem",
        zone = "Thunder Bluff",
        coords = "78.4, 28.4",
        related = { 2993 },
        appearances = {
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "Archdruid who becomes a close friend of Broll and is among the archdruids summoned to Teldrassil",
            },
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Archdruid in Orgrimmar; sends messages to the Cenarion Circle and discusses Garrosh's rebuilt Orgrimmar with Cairne Bloodhoof at Red Rocks",
            },
            {
                game = "BOOK",
                campaign = "As Our Fathers Before Us",
                missions = {},
                role = "Baine Bloodhoof asks him about the Quilboar attacks on the water caravans to Orgrimmar",
            },
            {
                game = "BOOK",
                campaign = "Jaina Proudmoore: Tides of War",
                missions = {},
                role = "Steps in to aid Baine Bloodhoof when Baine and Garrosh confront each other over the attack on Theramore, until both are ordered to stand down",
            },
        },
        story = "Hamuul Runetotem is the wise archdruid of the tauren and the spiritual leader of the Horde's druids. "
             .. "Long an advocate for balance and peace, he helped guide the tauren back to the ancient teachings of druidism after the Third War and forged close ties with the Cenarion Circle.\n\n"
             .. "Standing atop the Elder Rise in Thunder Bluff, Hamuul counsels Cairne Bloodhoof and sends Horde druids out across Kalimdor to heal lands scarred by war and corruption.",
        items = {
            { id = 10649, name = "Nightmare Shard", note = "Turned in to Hamuul in In Nightmares (Horde).", blurb = "In the novel Stormrage the tauren archdruid becomes a close friend of Broll Bearmantle and is summoned to Teldrassil.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Hamuul_Runetotem",
            "https://warcraft.wiki.gg/wiki/Stormrage",
            "https://warcraft.wiki.gg/wiki/The_Shattering:_Prelude_to_Cataclysm",
            "https://warcraft.wiki.gg/wiki/As_Our_Fathers_Before_Us",
            "https://warcraft.wiki.gg/wiki/Jaina_Proudmoore:_Tides_of_War",
            "https://www.wowhead.com/classic/npc=5769",
        },
        confidence = "confirmed",
    },

    [11833] = {
        name = "Rahauro",
        zone = "Thunder Bluff",
        coords = "70.0, 29.2",
        appearances = {
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Servant of Magatha Grimtotem: helps her secure Thunder Bluff for the Grimtotem tribe",
            },
        },
        story = "Rahauro is a devoted servant and confidant of Magatha Grimtotem, tending to her affairs atop the Elder Rise in Thunder Bluff. "
             .. "Quiet and fiercely loyal to his matriarch, he stays close to the Grimtotem camp while the tribe keeps its distance from the rest of the tauren.\n\n"
             .. "Beneath the calm surface of Thunder Bluff's mesas, Rahauro carries out Magatha's bidding without question.",
        items = {
            { id = 14381, name = "Grimtotem Satchel", note = "Turn-in: objective of Returning the Lost Satchel, which Rahauro ends", blurb = "In the novel The Shattering he is Magatha Grimtotem's servant, helping her secure Thunder Bluff for the Grimtotem.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Rahauro",
            "https://www.wowhead.com/classic/npc=11833",
        },
        confidence = "confirmed",
    },

    [3066] = {
        name = "Narm Skychaser",
        zone = "Mulgore",
        coords = "48.4, 59.2",
        appearances = {
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Victim: killed by the Grimtotem tribe after Cairne Bloodhoof's death",
            },
        },
        story = "Narm Skychaser is a seasoned tauren shaman who guides young initiates in the ways of the elements at Bloodhoof Village in Mulgore. "
             .. "Rooted in the traditions of the Earth Mother, he teaches fledgling shamans to listen to the spirits of wind, stone, and flame.\n\n"
             .. "When his students are ready to step beyond the plains of Mulgore, Narm sends them onward to seek deeper wisdom from older masters like Kranal Fiss.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Narm_Skychaser",
            "https://www.wowhead.com/classic/npc=3066",
        },
        confidence = "confirmed",
    },

    [3144] = {
        name = "Eitrigg",
        zone = "Orgrimmar",
        coords = "34.2, 39.0",
        related = { 4949 },
        appearances = {
            {
                game = "BOOK",
                campaign = "Of Blood and Honor",
                missions = {},
                role = "Blackrock orc who meets Thrall and leaves with his people to return to their shamanistic roots",
            },
            {
                game = "BOOK",
                campaign = "Jaina Proudmoore: Tides of War",
                missions = {},
                role = "Opposes Garrosh Hellscream's plan to conquer Kalimdor at the Horde leaders' meeting, with Baine Bloodhoof's support",
            },
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Accompanies Thrall to Dustwallow Marsh, becomes one of Garrosh's advisers and warns Garrosh that Magatha has staged a coup",
            },
            {
                game = "BOOK",
                campaign = "War Crimes",
                missions = {},
                role = "Goes with Go'el and Varok to Garrosh's trial, where he declines to be Garrosh's defender and backs the choice of Baine instead",
            },
            {
                game = "BOOK",
                campaign = "Heartlands",
                missions = {},
                role = "Advises Overlord Geya'rah to stand down during a clash with Stromgarde, and later joins the allied armies before Stromgarde Keep",
            },
        },
        story = "Born into the Blackrock clan on Draenor, Eitrigg fought through the old wars until disillusionment drove him into solitary exile in the forests of Lordaeron—where an unlikely friendship with the paladin Tirion Fordring nearly cost them both their lives. "
             .. "In the pre-WoW novel Of Blood and Honor, Thrall stormed Stratholme to save Eitrigg from execution, showing the old warrior that the Horde had finally rediscovered its shamanistic honor.\n\n"
             .. "Grateful to belong to his people again, Eitrigg followed Thrall across the sea to Kalimdor. "
             .. "Today the grizzled veteran stands in Grommash Hold in Orgrimmar, serving as one of the Warchief's wisest and most steadfast advisors.",
        items = {
            { id = 19002, name = "Head of Nefarian", note = "Turned in to Eitrigg for the quest The Lord of Blackrock (Horde)", blurb = "In the novel Of Blood and Honor this Blackrock orc is saved from execution in Stratholme and joins Thrall's New Horde.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Eitrigg",
            "https://warcraft.wiki.gg/wiki/Of_Blood_and_Honor",
            "https://warcraft.wiki.gg/wiki/Jaina_Proudmoore:_Tides_of_War",
            "https://www.wowhead.com/classic/npc=3144",
        },
        confidence = "confirmed",
    },

    [14720] = {
        name = "High Overlord Saurfang",
        zone = "Orgrimmar",
        coords = "50.4, 76.0",
        appearances = {
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Remains at Warsong Hold as leader of the Warsong Offensive and the Horde Expedition after Cairne Bloodhoof visits Garrosh",
            },
            {
                game = "BOOK",
                campaign = "War Crimes",
                missions = {},
                role = "Goes with Go'el and Eitrigg to Garrosh's trial, agrees with Baine as defender, and testifies as Tyrande's third witness about his conflicts with Garrosh in Northrend",
            },
            {
                game = "BOOK",
                campaign = "A Good War",
                missions = {},
                role = "Leads the Horde's attack on Darnassus in the War of the Thorns, lets Malfurion and Tyrande go, and watches Sylvanas burn Teldrassil",
            },
        },
        story = "Varok Saurfang is a legendary Blackrock orc warrior, the younger brother of the hero Broxigar, and the former second-in-command to Warchief Orgrim Doomhammer during the old wars. "
             .. "Scarred by decades of bloodshed and haunted by the atrocities of the First and Second Wars, he commands deep respect from every soldier in the Horde.\n\n"
             .. "Today he stands guard at the front of Orgrimmar as High Overlord Saurfang, leader of the elite Kor'kron Guard—and when the gates of Ahn'Qiraj stir in Silithus, he steps forward as Supreme Commander of the Might of Kalimdor.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Varok_Saurfang",
            "https://warcraft.wiki.gg/wiki/The_Shattering:_Prelude_to_Cataclysm",
            "https://warcraft.wiki.gg/wiki/War_Crimes",
            "https://warcraft.wiki.gg/wiki/A_Good_War",
            "https://www.wowhead.com/classic/npc=14720",
        },
        confidence = "confirmed",
    },

    [3355] = {
        name = "Saru Steelfury",
        zone = "Orgrimmar",
        coords = "82.2, 23.0",
        appearances = {
            {
                game = "BOOK",
                campaign = "A Good War",
                missions = {},
                role = "Smith at the Burning Anvil in Orgrimmar; keeps High Overlord Saurfang's letter promising replacement Azerite after an explosion",
            },
        },
        story = "Saru Steelfury is a burly orc blacksmith who works the blazing forges of the Burning Anvil in Orgrimmar's Valley of Honor. "
             .. "Surrounded by the ring of hammers and the heat of molten iron, he shapes weapons and armor for the Horde's growing armies.\n\n"
             .. "Aspiring smiths who want to master the craft come to Saru's anvil to learn their trade from one of the capital's toughest metalworkers.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Saru_Steelfury",
            "https://warcraft.wiki.gg/wiki/A_Good_War",
            "https://www.wowhead.com/classic/npc=3355",
        },
        confidence = "confirmed",
    },

    [3329] = {
        name = "Kor'jus",
        zone = "Orgrimmar",
        coords = "49.0, 54.0",
        appearances = {
            {
                game = "BOOK",
                campaign = "Jaina Proudmoore: Tides of War",
                missions = {},
                role = "Shopkeeper arrested and beaten by Malkorok and Kor'kron soldiers for not fully supporting Garrosh Hellscream",
            },
            {
                game = "BOOK",
                campaign = "War Crimes",
                missions = {},
                role = "Called as the second witness at Garrosh's trial, where the court sees Malkorok's attack on him in a vision",
            },
        },
        story = "Kor'jus is an independent orc merchant who runs a modest mushroom stall in the bustling markets of Orgrimmar. "
             .. "While warriors and warlocks trade weapons and reagents around him, he makes his living supplying everyday food and fungi to the city's citizens.\n\n"
             .. "Quiet and outspoken in his own way, he tends his shop day after day in the heart of the Horde's capital.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Kor%27jus",
            "https://warcraft.wiki.gg/wiki/Jaina_Proudmoore:_Tides_of_War",
            "https://warcraft.wiki.gg/wiki/War_Crimes",
            "https://www.wowhead.com/classic/npc=3329",
        },
        confidence = "confirmed",
    },

    [6928] = {
        name = "Innkeeper Grosk",
        zone = "Durotar",
        coords = "51.4, 41.6",
        appearances = {
            {
                game = "BOOK",
                campaign = "Jaina Proudmoore: Tides of War",
                missions = {},
                role = "Innkeeper of the inn in Razor Hill who serves Malkorok and his Kor'kron soldiers, vanishes during their visit, and the inn explodes after they leave",
            },
            {
                game = "BOOK",
                campaign = "War Crimes",
                missions = {},
                role = "Shown in a vision at Garrosh's trial, where he maintains that he knew nothing about the inn explosion",
            },
        },
        story = "Innkeeper Grosk runs the busy tavern in Razor Hill, the first real stop for young Horde travelers heading inland from the red sands of Durotar. "
             .. "Behind the counter he pours drinks, offers beds to weary grunts, and hears every rumor passing down the road from Orgrimmar.\n\n"
             .. "In a frontier town surrounded by quilboar, harpies, and Kul Tiras raiders, Grosk's inn is the warm hub that keeps Razor Hill alive.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Innkeeper_Grosk",
            "https://warcraft.wiki.gg/wiki/Jaina_Proudmoore:_Tides_of_War",
            "https://www.wowhead.com/classic/npc=6928",
        },
        confidence = "confirmed",
    },

    [3205] = {
        name = "Zalazane",
        zone = "Durotar",
        coords = "66.4, 87.4",
        appearances = {
            {
                game = "BOOK",
                campaign = "The Judgment",
                missions = {},
                role = "Vol'jin's childhood best friend; he joins Vol'jin in First Home to be tested by the loa and emerges a witch doctor",
            },
        },
        story = "Before he became the most hated traitor of the Darkspear trolls, Zalazane was Vol'jin's childhood best friend. "
             .. "In the pre-WoW short story The Judgment, the two boys ventured together into First Home to be tested by the loa—where Vol'jin became a shadow hunter and Zalazane emerged as a gifted witch doctor under Master Gadrin.\n\n"
             .. "When the Darkspear returned to the Echo Isles after the Third War, Zalazane's thirst for dark voodoo twisted him beyond recognition. "
             .. "Turning on his own people, he enslaved much of the tribe with dark magic and declared himself ruler of the islands—forcing Vol'jin to flee to the mainland while Horde adventurers raid the Echo Isles to break his hexes.",
        items = {
            { id = 4866, name = "Zalazane's Head", note = "Drops from Zalazane on the Echo Isles in Durotar", blurb = "His head: Vol'jin's boyhood best friend, who in the short story The Judgment became a witch doctor.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Zalazane",
            "https://warcraft.wiki.gg/wiki/The_Judgment",
            "https://www.wowhead.com/classic/npc=3205",
        },
        confidence = "confirmed",
    },

    [4047] = {
        name = "Zor Lonetree",
        zone = "Orgrimmar",
        coords = "39.0, 38.0",
        appearances = {
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "Ally whom Malfurion Stormrage contacts for help against the Nightmare Lord when the Emerald Nightmare attacks Azeroth",
            },
        },
        story = "Zor Lonetree is an elder tauren shaman and shrewd observer of Alliance politics who stands inside Thrall's fortress of Grommash Hold in Orgrimmar. "
             .. "Respected for his calm judgment and deep connection to the elements, he bridges the spiritual wisdom of the tauren with the practical needs of the Warchief's court.\n\n"
             .. "From the throne room, Zor sends Horde adventurers west into the Stonetalon Mountains to aid the troubled spirits of the land.",
        items = {
            { id = 5942, name = "Jeweled Pendant", note = "Turn-in: objective of Marg Speaks, then brought to Zor for Report to Zor (ends at Zor)", blurb = "In the novel Stormrage Malfurion contacts him for help against the Nightmare Lord when the Emerald Nightmare strikes.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Zor_Lonetree",
            "https://warcraft.wiki.gg/wiki/Stormrage",
            "https://www.wowhead.com/classic/npc=4047",
        },
        confidence = "confirmed",
    },

    [3173] = {
        name = "Swart",
        zone = "Durotar",
        coords = "54.4, 42.4",
        appearances = {
            {
                game = "BOOK",
                campaign = "As Our Fathers Before Us",
                missions = {},
                role = "Explains the reasons for quilboar aggression to Baine Bloodhoof",
            },
        },
        story = "Swart is a veteran orc shaman stationed inside the Razor Hill Barracks in Durotar, tasked with guiding young recruits down the path of the elements. "
             .. "Having witnessed the Horde's return to its ancestral shamanism under Thrall, he takes his duty seriously.\n\n"
             .. "Amid the dust and training shouts of Razor Hill, Swart teaches fledgling shamans how to call upon earth, fire, and lightning before sending them out into the Barrens.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Swart",
            "https://warcraft.wiki.gg/wiki/As_Our_Fathers_Before_Us",
            "https://www.wowhead.com/classic/npc=3173",
        },
        confidence = "confirmed",
    },

-- ===================================================================== Ashenvale
    [14753] = {
        name = "Illiyana Moonblaze",
        zone = "Ashenvale",
        coords = "61.4, 83.8",
        appearances = {
            {
                game = "BOOK",
                campaign = "Wolfheart",
                missions = {},
                role = "Silverwing Sentinel scout under Su'ura Swiftarrow who survives the Horde invasion of Ashenvale, saves Su'ura from Garrosh Hellscream, and turns down a commission afterwards",
            },
        },
        story = "Illiyana Moonblaze is a sharp-eyed night elf scout and fiercely independent veteran of the Silverwing Sentinels, stationed at Silverwing Grove in Ashenvale. "
             .. "Preferring the freedom of the forest trails over rank or ceremony, she knows every shadow along the Warsong Gulch border.\n\n"
             .. "Today she supplies Alliance fighters pushing back the Warsong clan's lumber camps, rewarding proven warriors with gear from the Silverwing armory.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Illiyana_Moonblaze",
            "https://warcraft.wiki.gg/wiki/Wolfheart",
            "https://warcraft.wiki.gg/wiki/Silverwing_Outpost",
            "https://www.wowhead.com/classic/npc=14753",
        },
        confidence = "confirmed",
    },

    [14889] = {
        name = "Emeriss",
        zone = "Ashenvale",
        coords = "90.3, 40.1",
        roams = true,
        alsoIn = { "Duskwood", "Feralas", "The Hinterlands" },
        appearances = {
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "Corrupted green dragon and servant of the Nightmare; one of the major antagonists of the War Against the Nightmare, who is disintegrated when Tyrande tries to cleanse her",
            },
        },
        story = "Emeriss was once one of Ysera's noble green dragons, sworn to guard the Dreamways and watch over the mortal world from the Emerald Dream. "
             .. "When the creeping corruption of the Emerald Nightmare took hold, it twisted her mind and body into something grotesque and hateful.\n\n"
             .. "Now she slips through the great dream portals into Azeroth—including the Bough Shadow in Ashenvale—bringing plague, rotting spores, and Nightmare corruption wherever her shadow falls.",
        items = {
            { id = 20621, name = "Boots of the Endless Moor", note = "Drops from Emeriss", blurb = "Green dragon of Ysera's flight, turned into a servant of the Nightmare. In Stormrage she and Lethon attack Eranikus.", gear = true },
            { id = 20623, name = "Circlet of Restless Dreams", note = "Drops from Emeriss", blurb = "Green dragon of Ysera's flight, turned into a servant of the Nightmare. In Stormrage she and Lethon attack Eranikus.", gear = true },
            { id = 20622, name = "Dragonheart Necklace", note = "Drops from Emeriss", blurb = "Green dragon of Ysera's flight, turned into a servant of the Nightmare. In Stormrage she and Lethon attack Eranikus.", gear = true },
            { id = 20599, name = "Polished Ironwood Crossbow", note = "Drops from Emeriss", blurb = "Green dragon of Ysera's flight, turned into a servant of the Nightmare. In Stormrage she and Lethon attack Eranikus.", gear = true },
            { id = 20624, name = "Ring of the Unliving", note = "Drops from Emeriss", blurb = "Green dragon of Ysera's flight, turned into a servant of the Nightmare. In Stormrage she and Lethon attack Eranikus.", gear = true },
            { id = 20619, name = "Acid Inscribed Greaves", note = "Drops from the Dragons of Nightmare, including Emeriss", blurb = "Green dragon of Ysera's flight, turned into a servant of the Nightmare. In Stormrage she and Lethon attack Eranikus.", gear = true },
            { id = 20617, name = "Ancient Corroded Leggings", note = "Drops from the Dragons of Nightmare, including Emeriss", blurb = "Green dragon of Ysera's flight, turned into a servant of the Nightmare. In Stormrage she and Lethon attack Eranikus.", gear = true },
            { id = 20616, name = "Dragonbone Wristguards", note = "Drops from the Dragons of Nightmare, including Emeriss", blurb = "Green dragon of Ysera's flight, turned into a servant of the Nightmare. In Stormrage she and Lethon attack Eranikus.", gear = true },
            { id = 20615, name = "Dragonspur Wraps", note = "Drops from the Dragons of Nightmare, including Emeriss", blurb = "Green dragon of Ysera's flight, turned into a servant of the Nightmare. In Stormrage she and Lethon attack Eranikus.", gear = true },
            { id = 20618, name = "Gloves of Delusional Power", note = "Drops from the Dragons of Nightmare, including Emeriss", blurb = "Green dragon of Ysera's flight, turned into a servant of the Nightmare. In Stormrage she and Lethon attack Eranikus.", gear = true },
            { id = 20579, name = "Green Dragonskin Cloak", note = "Drops from the Dragons of Nightmare, including Emeriss", blurb = "Green dragon of Ysera's flight, turned into a servant of the Nightmare. In Stormrage she and Lethon attack Eranikus.", gear = true },
            { id = 20580, name = "Hammer of Bestial Fury", note = "Drops from the Dragons of Nightmare, including Emeriss", blurb = "Green dragon of Ysera's flight, turned into a servant of the Nightmare. In Stormrage she and Lethon attack Eranikus.", gear = true },
            { id = 20581, name = "Staff of Rampant Growth", note = "Drops from the Dragons of Nightmare, including Emeriss", blurb = "Green dragon of Ysera's flight, turned into a servant of the Nightmare. In Stormrage she and Lethon attack Eranikus.", gear = true },
            { id = 20582, name = "Trance Stone", note = "Drops from the Dragons of Nightmare, including Emeriss", blurb = "Green dragon of Ysera's flight, turned into a servant of the Nightmare. In Stormrage she and Lethon attack Eranikus.", gear = true },
            { id = 20644, name = "Nightmare Engulfed Object", note = "Drops from the Dragons of Nightmare, including Emeriss", blurb = "Green dragon of Ysera's flight, turned into a servant of the Nightmare. In Stormrage she and Lethon attack Eranikus.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Emeriss",
            "https://warcraft.wiki.gg/wiki/Stormrage",
            "https://www.wowhead.com/classic/npc=14889",
        },
        confidence = "confirmed",
    },

    [14888] = {
        name = "Lethon",
        zone = "Ashenvale",
        coords = "90.3, 40.1",
        roams = true,
        alsoIn = { "Duskwood", "Feralas", "The Hinterlands" },
        related = { 14889 },
        appearances = {
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "One of Ysera's wayward dragons and a strong servant of the Nightmare; attacks Ysera, Tyrande, Broll Bearmantle, Eranikus and Gnarl, and is torn apart when he is pulled into the boundary between the Emerald Dream and Azeroth",
            },
        },
        story = "Lethon was one of Ysera's strongest and most trusted lieutenants in the green dragonflight, tasked with keeping watch over the Emerald Dream. "
             .. "Consumed by the Emerald Nightmare's dark whispers, he turned from protector to relentless predator.\n\n"
             .. "Emerging through the great portals of the Dream into zones like Ashenvale, Lethon unleashes shadowy bolts and drains the very spirits of any heroes bold enough to challenge him.",
        items = {
            { id = 20625, name = "Belt of the Dark Bog", note = "Drops from Lethon, one of the Dragons of Nightmare", blurb = "One of Ysera's wayward dragons and a strong servant of the Nightmare; in Stormrage he is torn apart at the Dream's edge.", gear = true },
            { id = 20626, name = "Black Bark Wristbands", note = "Drops from Lethon, one of the Dragons of Nightmare", blurb = "One of Ysera's wayward dragons and a strong servant of the Nightmare; in Stormrage he is torn apart at the Dream's edge.", gear = true },
            { id = 20627, name = "Dark Heart Pants", note = "Drops from Lethon, one of the Dragons of Nightmare", blurb = "One of Ysera's wayward dragons and a strong servant of the Nightmare; in Stormrage he is torn apart at the Dream's edge.", gear = true },
            { id = 20628, name = "Deviate Growth Cap", note = "Drops from Lethon, one of the Dragons of Nightmare", blurb = "One of Ysera's wayward dragons and a strong servant of the Nightmare; in Stormrage he is torn apart at the Dream's edge.", gear = true },
            { id = 20630, name = "Gauntlets of the Shining Light", note = "Drops from Lethon, one of the Dragons of Nightmare", blurb = "One of Ysera's wayward dragons and a strong servant of the Nightmare; in Stormrage he is torn apart at the Dream's edge.", gear = true },
            { id = 20629, name = "Malignant Footguards", note = "Drops from Lethon, one of the Dragons of Nightmare", blurb = "One of Ysera's wayward dragons and a strong servant of the Nightmare; in Stormrage he is torn apart at the Dream's edge.", gear = true },
            { id = 20619, name = "Acid Inscribed Greaves", note = "Drops from the Dragons of Nightmare, including Lethon", blurb = "One of Ysera's wayward dragons and a strong servant of the Nightmare; in Stormrage he is torn apart at the Dream's edge.", gear = true },
            { id = 20617, name = "Ancient Corroded Leggings", note = "Drops from the Dragons of Nightmare, including Lethon", blurb = "One of Ysera's wayward dragons and a strong servant of the Nightmare; in Stormrage he is torn apart at the Dream's edge.", gear = true },
            { id = 20616, name = "Dragonbone Wristguards", note = "Drops from the Dragons of Nightmare, including Lethon", blurb = "One of Ysera's wayward dragons and a strong servant of the Nightmare; in Stormrage he is torn apart at the Dream's edge.", gear = true },
            { id = 20615, name = "Dragonspur Wraps", note = "Drops from the Dragons of Nightmare, including Lethon", blurb = "One of Ysera's wayward dragons and a strong servant of the Nightmare; in Stormrage he is torn apart at the Dream's edge.", gear = true },
            { id = 20618, name = "Gloves of Delusional Power", note = "Drops from the Dragons of Nightmare, including Lethon", blurb = "One of Ysera's wayward dragons and a strong servant of the Nightmare; in Stormrage he is torn apart at the Dream's edge.", gear = true },
            { id = 20579, name = "Green Dragonskin Cloak", note = "Drops from the Dragons of Nightmare, including Lethon", blurb = "One of Ysera's wayward dragons and a strong servant of the Nightmare; in Stormrage he is torn apart at the Dream's edge.", gear = true },
            { id = 20580, name = "Hammer of Bestial Fury", note = "Drops from the Dragons of Nightmare, including Lethon", blurb = "One of Ysera's wayward dragons and a strong servant of the Nightmare; in Stormrage he is torn apart at the Dream's edge.", gear = true },
            { id = 20581, name = "Staff of Rampant Growth", note = "Drops from the Dragons of Nightmare, including Lethon", blurb = "One of Ysera's wayward dragons and a strong servant of the Nightmare; in Stormrage he is torn apart at the Dream's edge.", gear = true },
            { id = 20582, name = "Trance Stone", note = "Drops from the Dragons of Nightmare, including Lethon", blurb = "One of Ysera's wayward dragons and a strong servant of the Nightmare; in Stormrage he is torn apart at the Dream's edge.", gear = true },
            { id = 20644, name = "Nightmare Engulfed Object", note = "Guaranteed drop from the Dragons of Nightmare, including Lethon", blurb = "One of Ysera's wayward dragons and a strong servant of the Nightmare; in Stormrage he is torn apart at the Dream's edge.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Lethon",
            "https://warcraft.wiki.gg/wiki/Stormrage",
            "https://www.wowhead.com/classic/npc=14888",
        },
        confidence = "confirmed",
    },

    [3916] = {
        name = "Shael'dryn",
        zone = "Ashenvale",
        coords = "53.4, 46.2",
        appearances = {
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "Dryad guardian who warns the other guardians about the shadow attackers of the Emerald Nightmare, then falls asleep herself (chapter 11)",
            },
        },
        story = "Shael'dryn is a lighthearted dryad guardian who watches over the forest paths of Ashenvale with an unusual weapon: an endless supply of puns and dry humor. "
             .. "Known among the night elves as something of a word-jester, she brings a rare spark of wit to the ancient, embattled woods.\n\n"
             .. "Even so, her playful banter hides a fierce loyalty to the forest, and she enlists passing Alliance adventurers to protect Ashenvale from encroaching threats.",
        items = {
            { id = 5463, name = "Glowing Gem", note = "Brought to Shael'dryn in Dryad Delivery.", blurb = "In the novel Stormrage the dryad warns the other guardians about the shadow attackers, then falls asleep herself.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Shael%27dryn",
            "https://warcraft.wiki.gg/wiki/Stormrage",
            "https://www.wowhead.com/classic/npc=3916",
        },
        confidence = "confirmed",
    },

-- ===================================================================== Hillsbrad Foothills (Tarren Mill)
    [2216] = {
        name = "Apothecary Lydon",
        zone = "Hillsbrad Foothills",
        coords = "61.4, 19.2",
        appearances = {
            {
                game = "BOOK",
                campaign = "Edge of Night",
                missions = {},
                role = "A former young human alchemist who serves Sylvanas and oversees the attack on Gilneas alongside Garrosh Hellscream",
            },
        },
        story = "Before the Third War, Lydon was a young human alchemist who was raised into undeath and fought during Sylvanas Windrunner's liberation of Lordaeron (as recalled in the short story Edge of Night). "
             .. "Unlike many Forsaken who mourn their lost humanity, Lydon embraced his new existence completely, speaking of the living almost as a separate species.\n\n"
             .. "Now serving as Apothecary Lydon in Tarren Mill in the Hillsbrad Foothills, he brews lethal concoctions for the Royal Apothecary Society—testing his latest poisons on his unfortunate frog Umpi while sending Horde adventurers after fresh subjects.",
        items = {
            { id = 9436, name = "Faranell's Parcel", note = "Provided by Lydon, to be delivered to Faranell in Venom to the Undercity", blurb = "Former human alchemist turned Forsaken apothecary, who tests his poisons on his frog Umpi in Tarren Mill.", gear = false },
            { id = 3495, name = "Elixir of Suffering", note = "Lydon mixes it and gives it to you in Elixir of Suffering (2)", blurb = "Former human alchemist turned Forsaken apothecary, who tests his poisons on his frog Umpi in Tarren Mill.", gear = false },
            { id = 3497, name = "Elixir of Pain", note = "Lydon mixes it and gives it to you in Elixir of Pain (2)", blurb = "Former human alchemist turned Forsaken apothecary, who tests his poisons on his frog Umpi in Tarren Mill.", gear = false },
            { id = 5588, name = "Lydon's Toxin", note = "Lydon's own toxin, given to you in Return to Thunder Bluff (1)", blurb = "Former human alchemist turned Forsaken apothecary, who tests his poisons on his frog Umpi in Tarren Mill.", gear = false },
            { id = 3520, name = "Tainted Keg", note = "Made with Lydon's concoction; he gives it to you in Elixir of Agony (5)", blurb = "Former human alchemist turned Forsaken apothecary, who tests his poisons on his frog Umpi in Tarren Mill.", gear = false },
            { id = 5628, name = "Zamah's Note", note = "Delivered to Lydon in Journey to Tarren Mill", blurb = "Former human alchemist turned Forsaken apothecary, who tests his poisons on his frog Umpi in Tarren Mill.", gear = false },
            { id = 3468, name = "Renferrel's Findings", note = "Delivered to Lydon in Journey to Hillsbrad Foothills", blurb = "Former human alchemist turned Forsaken apothecary, who tests his poisons on his frog Umpi in Tarren Mill.", gear = false },
            { id = 9324, name = "Shadra's Venom", note = "Brought to Lydon in Summoning Shadra (Classic)", blurb = "Former human alchemist turned Forsaken apothecary, who tests his poisons on his frog Umpi in Tarren Mill.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Master_Apothecary_Lydon",
            "https://warcraft.wiki.gg/wiki/Edge_of_Night",
            "https://www.wowhead.com/classic/npc=2216",
        },
        confidence = "confirmed",
    },

    [1749] = {
        name = "Lady Katrana Prestor",
        zone = "Stormwind City",
        coords = "77.6, 18.6",
        appearances = {
            {
                game = "BOOK",
                campaign = "Beyond the Dark Portal",
                missions = { "Chapter 8" },
                role = "As the dragon Onyxia, ordered by Deathwing to win over the Blackrock orcs",
            },
            {
                game = "BOOK",
                campaign = "Visage Day",
                missions = {},
                role = "As the dragon Onyxia, receives the bronze dragon Chronormu in the Obsidian Dragonshrine, tells him a visage is only a tool for hunting mortals, and later attends his Visage Day ceremony at Wyrmrest Temple",
            },
        },
        story = "Standing beside Stormwind's throne as a poised royal councilor, Lady Katrana Prestor is actually the black dragon Onyxia—daughter of Deathwing—wearing a mortal disguise. "
             .. "Years earlier, right after the Second War (in the novel Beyond the Dark Portal), Deathwing ordered Onyxia and her brother Nefarian to seize control of the Blackrock orcs inside Blackrock Spire.\n\n"
             .. "While Nefarian rules the mountain, Onyxia infiltrated Stormwind's House of Nobles, using her charm and dark magic to keep Alliance troops from aiding the lands near the Burning Steppes. "
             .. "When King Varian vanished, she saw young Anduin crowned and bent the regent Bolvar Fordragon to her will—quietly whispering in Stormwind Keep against sending help to Lakeshire while her brood tightens its grip.",
        items = {
            { id = 2956, name = "Report on the Defias Brotherhood", note = "Delivered to Lady Prestor in An Audience with the King (Classic)", blurb = "The black dragon Onyxia in human form, who as Lady Prestor was the royal councilor in Stormwind Keep.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Onyxia",
            "https://warcraft.wiki.gg/wiki/Beyond_the_Dark_Portal",
            "https://warcraft.wiki.gg/wiki/Visage_Day_(short_story)",
            "https://warcraft.wiki.gg/wiki/The_True_Masters_(3)",
            "https://www.wowhead.com/classic/npc=1749",
        },
        confidence = "confirmed",
    },

    [482] = {
        name = "Elling Trias",
        zone = "Stormwind City",
        coords = "60.0, 64.4",
        appearances = {
            {
                game = "BOOK",
                campaign = "The Tipping Point",
                missions = {},
                role = "Meets Mathias Shaw in the cellar beneath Trias' Cheese to plan the protection of SI:7's informants in Undermine; Shaw tells Renzik to show a coin to him as the \"master of cheese\"",
            },
        },
        story = "To most shoppers in Stormwind's Trade District, Elling Trias is just a friendly cheesemaker running Trias' Cheese with his wife Elaine and son Ben. "
             .. "Beneath his shop, however, lies a secret cellar where SI:7's real business is done. "
             .. "In the pre-WoW short story The Tipping Point, Mathias Shaw met him there to protect his Undermine informants and told the goblin Renzik to seek out Stormwind's \"master of cheese.\"\n\n"
             .. "With contacts stretching from Stormwind's alleys all the way to Hearthglen, Trias quietly pulls strings behind the scenes. "
             .. "Today he guides Alliance adventurers through the hunt for the missing diplomat and orders the elimination of the traitor Lord Gregor Lescovar.",
        items = {
            { id = 5946, name = "Sealed Note to Elling", note = "Provided for The Missing Diplomat (3), which ends with Elling Trias", blurb = "In the audio short story The Tipping Point he meets Mathias Shaw in his cellar to plan protecting SI:7's informants.", gear = false },
            { id = 5947, name = "Defias Docket", note = "Provided for The Missing Diplomat (6), which ends with Elling Trias", blurb = "In the audio short story The Tipping Point he meets Mathias Shaw in his cellar to plan protecting SI:7's informants.", gear = false },
            { id = 5960, name = "Sealed Note to Watcher Backus", note = "Handed out by Elling Trias in The Missing Diplomat (4)", blurb = "In the audio short story The Tipping Point he meets Mathias Shaw in his cellar to plan protecting SI:7's informants.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Elling_Trias",
            "https://warcraft.wiki.gg/wiki/The_Tipping_Point_(short_story)",
            "https://warcraft.wiki.gg/wiki/Renzik_%22The_Shiv%22",
            "https://warcraft.wiki.gg/wiki/Lord_Gregor_Lescovar",
            "https://www.wowhead.com/classic/npc=482",
        },
        confidence = "confirmed",
    },

    [1646] = {
        name = "Baros Alexston",
        zone = "Stormwind City",
        coords = "49.0, 30.2",
        appearances = {
            {
                game = "BOOK",
                campaign = "Blood of Our Fathers",
                missions = {},
                role = "The architect rebuilding Stormwind after Deathwing's attack",
            },
        },
        story = "Baros Alexston grew up on the Alexston Farmstead in Westfall and worked side by side with Edwin VanCleef in the Stonemasons' Guild to rebuild Stormwind from the ashes of the First War. "
             .. "When the House of Nobles refused to pay the masons and VanCleef led the outraged workers into rebellion as the Defias Brotherhood, Baros made a very different choice.\n\n"
             .. "Accepting the post of City Architect instead, he stayed behind in Stormwind—earning the lasting enmity of his old friend. "
             .. "Today Baros works in Stormwind's City Hall in Cathedral Square, overseeing the capital's stonework while the guild he left behind wages war across Westfall.",
        items = {
            { id = 2956, name = "Report on the Defias Brotherhood", note = "His own report on the Defias; he gives it to you to deliver in An Audience with the King", blurb = "Stormwind's city architect, who rebuilt the city beside Edwin VanCleef before the Stonemasons' rebellion split them.", gear = false },
            { id = 2874, name = "An Unsent Letter", note = "Letter addressed to him; delivered to Baros for The Unsent Letter", blurb = "Stormwind's city architect, who rebuilt the city beside Edwin VanCleef before the Stonemasons' rebellion split them.", gear = false },
            { id = 8687, name = "Sealed Description of Thredd's Visitor", note = "Brought to Baros in The Curious Visitor", blurb = "Stormwind's city architect, who rebuilt the city beside Edwin VanCleef before the Stonemasons' rebellion split them.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Baros_Alexston",
            "https://warcraft.wiki.gg/wiki/Blood_of_Our_Fathers",
            "https://www.wowhead.com/classic/npc=1646",
        },
        confidence = "confirmed",
    },

    [2708] = {
        name = "Archmage Malin",
        zone = "Stormwind City",
        coords = "39.8, 80.4",
        appearances = {
            {
                game = "BOOK",
                campaign = "Elegy",
                missions = {},
                role = "Holds portals open for night elf refugees from Teldrassil",
            },
        },
        story = "Archmage Malin is a seasoned human mage of Stormwind who learned his craft under his first master, Archmage Trelane. "
             .. "Loyal to the kingdom's arcane traditions, he serves as one of the senior spellcasters coordinating magical research and intelligence for the crown.\n\n"
             .. "Standing outside the Wizard's Sanctum in Stormwind's Mage Quarter, Malin dispatches Alliance agents to the Arathi Highlands to gather rare reagents and recover his old master's missing belongings.",
        items = {
            { id = 4533, name = "Sealed Letter to Archmage Malin", note = "Brought to Malin in Malin's Request (2).", blurb = "In the novella Elegy he holds portals open at the Wizard's Sanctum for night elf refugees from Teldrassil.", gear = false },
            { id = 4975, name = "Vigilant Buckler", note = "Reward of Malin's Request (2), which Malin ends.", blurb = "In the novella Elegy he holds portals open at the Wizard's Sanctum for night elf refugees from Teldrassil.", gear = true },
            { id = 15104, name = "Wingborne Boots", note = "Reward of Malin's Request (2), which Malin ends.", blurb = "In the novella Elegy he holds portals open at the Wizard's Sanctum for night elf refugees from Teldrassil.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Archmage_Malin",
            "https://warcraft.wiki.gg/wiki/Elegy",
            "https://www.wowhead.com/classic/npc=2708",
        },
        confidence = "confirmed",
    },


    -- ===================================================================== Ironforge
    [1573] = {
        name = "Gryth Thurden",
        zone = "Ironforge",
        coords = "55.5, 47.7",
        appearances = {
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Ironforge gryphon master who tells Anduin Wrynn about Moira's gryphon quarantine",
            },
        },
        story = "Gryth Thurden is the veteran dwarven gryphon master who oversees the bustling flight roost overlooking Ironforge's Great Forge. "
             .. "Day and night, he keeps the mountain kingdom's winged mounts fed, saddled, and ready to carry riders across the Eastern Kingdoms.\n\n"
             .. "Whether a traveler is bound for Stormwind, Loch Modan, or the war-torn northern borderlands, Gryth is the steady hand sending them into the skies.",
        items = {
            { id = 16311, name = "Honorary Picks", note = "Brought to Gryth Thurden in Gryth Thurden (Classic).", blurb = "In the novel The Shattering he tells Anduin Wrynn how Moira Thaurissan had Ironforge's gryphons quarantined.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Gryth_Thurden",
            "https://warcraft.wiki.gg/wiki/The_Shattering:_Prelude_to_Cataclysm",
            "https://www.wowhead.com/classic/npc=1573",
        },
        confidence = "confirmed",
    },

    [2918] = {
        name = "Advisor Belgrum",
        zone = "Ironforge",
        coords = "76.8, 10.4",
        related = { 2784 },
        appearances = {
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Explorers' League dwarf who helps Muninn Magellas decipher the tablet from Ulduar, speaks at Magni's ritual and fills in as head of Ironforge's government after Magni is petrified",
            },
        },
        story = "Advisor Belgrum is a sharp-minded dwarven scholar of the Explorers' League and a trusted counselor who speaks with King Magni Bronzebeard's authority. "
             .. "Deeply invested in uncovering the ancient origins of the dwarves, he works closely with field researchers scouring dig sites across Khaz Modan.\n\n"
             .. "Standing in the Library of Ironforge's Hall of Explorers, Belgrum acts on Historian Karnik's warnings about the Shadowforge dwarves in Uldaman—sending Alliance adventurers back into the ruins to recover the Tablet of Will.",
        items = {
            { id = 4622, name = "Sealed Note to Advisor Belgrum", note = "Provided for Passing Word of a Threat, which ends with Belgrum", blurb = "In the novel The Shattering he helps decipher the Ulduar tablet, then steps up in Ironforge after Magni is petrified.", gear = false },
            { id = 4621, name = "Ambassador Infernus' Bracer", note = "Proof of Infernus's death, delivered to Belgrum for An Ambassador of Evil", blurb = "In the novel The Shattering he helps decipher the Ulduar tablet, then steps up in Ironforge after Magni is petrified.", gear = false },
            { id = 5824, name = "Tablet of Will", note = "Quest item returned to Belgrum in The Lost Tablets of Will", blurb = "In the novel The Shattering he helps decipher the Ulduar tablet, then steps up in Ironforge after Magni is petrified.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Advisor_Belgrum",
            "https://warcraft.wiki.gg/wiki/The_Shattering:_Prelude_to_Cataclysm",
            "https://www.wowhead.com/classic/npc=2918",
        },
        confidence = "confirmed",
    },

    [5387] = {
        name = "High Explorer Magellas",
        zone = "Ironforge",
        coords = "69.9, 18.2",
        appearances = {
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Head of the Explorers' League who tries to decipher the tablet from Ulduar and translates the unknown language of Magni's ritual for Anduin Wrynn",
            },
            {
                game = "BOOK",
                campaign = "Before the Storm",
                missions = {},
                role = "Meets Magni Bronzebeard in the Hall of Explorers and agrees to send an Explorers' League team to Silithus to study Azerite (chapter 8)",
            },
        },
        story = "High Explorer Muninn Magellas is the energetic head of the Explorers' League, guiding the dwarves' relentless quest to map the world and uncover the secrets of the titans. "
             .. "Passionate about every crumbling tablet and buried ruin, he treats each archaeological breakthrough as a triumph for all of Ironforge.\n\n"
             .. "From his post in the Library of the Hall of Explorers, Magellas catalogues incoming relics and eagerly examines ancient treasures like the platinum discs brought back from Uldaman.",
        items = {
            { id = 6064, name = "Miniature Platinum Discs", note = "Brought to Magellas in The Platinum Discs (Alliance).", blurb = "In the novel The Shattering he tries to decipher the Ulduar tablet and translates Magni's ritual for Anduin.", gear = false },
            { id = 8070, name = "Reward Voucher", note = "Given by Magellas in The Platinum Discs (Alliance 2).", blurb = "In the novel The Shattering he tries to decipher the Ulduar tablet and translates Magni's ritual for Anduin.", gear = false },
            { id = 271716, name = "Explorer's League Dustcover", note = "Reward of Prehistoric Prism, which Magellas ends.", blurb = "In the novel The Shattering he tries to decipher the Ulduar tablet and translates Magni's ritual for Anduin.", gear = true },
            { id = 271767, name = "Healer's Staff", note = "Reward of Prehistoric Prism, which Magellas ends.", blurb = "In the novel The Shattering he tries to decipher the Ulduar tablet and translates Magni's ritual for Anduin.", gear = true },
            { id = 271766, name = "Heavehammer", note = "Reward of Prehistoric Prism, which Magellas ends.", blurb = "In the novel The Shattering he tries to decipher the Ulduar tablet and translates Magni's ritual for Anduin.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/High_Explorer_Muninn_Magellas",
            "https://warcraft.wiki.gg/wiki/The_Shattering:_Prelude_to_Cataclysm",
            "https://warcraft.wiki.gg/wiki/Before_the_Storm",
            "https://www.wowhead.com/classic/npc=5387",
        },
        confidence = "confirmed",
    },

    [5159] = {
        name = "Daryl Riknussun",
        zone = "Ironforge",
        coords = "60.2, 37.1",
        appearances = {
            {
                game = "BOOK",
                campaign = "The War Effort",
                missions = {},
                role = "Helps Saegan clean and cook fish supplies for the Ahn'Qiraj War",
            },
        },
        story = "Daryl Riknussun is a warm-hearted dwarven master chef who tends his kitchen in Ironforge, teaching passing travelers how to turn wild game and fresh catch into hearty meals. "
             .. "When the Alliance mobilizes for the war against Ahn'Qiraj (as told in the short story The War Effort), he pitches in right beside young recruits like Saegan—cleaning and cooking massive batches of fish to feed the troops marching to Silithus.\n\n"
             .. "Between wartime supply drives and everyday lessons, Daryl keeps Ironforge's cooking fires burning bright.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Daryl_Riknussun",
            "https://warcraft.wiki.gg/wiki/The_War_Effort",
            "https://www.wowhead.com/classic/npc=5159",
        },
        confidence = "confirmed",
    },
    [15457] = {
        name = "Huntress Swiftriver",
        zone = "Ironforge",
        coords = "71.2, 69.7",
        roams = true,
        appearances = {
            {
                game = "BOOK",
                campaign = "The War Effort",
                missions = {},
                role = "Waits for the fish that Saegan and Daryl Riknussun prepare for the Ahn'Qiraj war effort, which Saegan carries to the Military Ward",
            },
        },
        story = "Huntress Swiftriver is a night elf officer stationed in Ironforge's Military Ward to help coordinate the Alliance's massive supply drive for the war against Ahn'Qiraj. "
             .. "Working with local cooks like Daryl Riknussun and recruits like Saegan (featured in the short story The War Effort), she oversees the collection of 17,000 spotted yellowtail fish to keep the armies fed in the sands of Silithus.\n\n"
             .. "Standing ready beside the supply crates, she collects every delivery Alliance adventurers bring her so the march on the Qiraji can begin.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Huntress_Swiftriver",
            "https://warcraft.wiki.gg/wiki/The_War_Effort",
            "https://www.wowhead.com/classic/npc=15457",
        },
        confidence = "confirmed",
    },


    -- ===================================================================== Durotar
    [3188] = {
        name = "Master Gadrin",
        zone = "Durotar",
        coords = "56.0, 74.6",
        related = { 10540, 3205 },
        appearances = {
            {
                game = "BOOK",
                campaign = "The Judgment",
                missions = {},
                role = "Mentor of Vol'jin and Zalazane: after their return from First Home he tells them they were gone three months, confirms the death of Sen'jin and takes over the evacuation",
            },
            {
                game = "BOOK",
                campaign = "Before the Storm",
                missions = {},
                role = "Present at Spirit Rise in Thunder Bluff beside Baine Bloodhoof when Magni Bronzebeard arrives to speak about healing Azeroth (chapter 12)",
            },
        },
        story = "Master Gadrin is the elderly, deeply respected chief witch doctor of the Darkspear trolls and the mentor who guided both Vol'jin and Zalazane in their youth. "
             .. "In the pre-WoW short story The Judgment, when the two boys finally returned from their three-month trial at First Home, it was Gadrin who broke the news of Chieftain Sen'jin's death and helped lead the tribe's evacuation.\n\n"
             .. "Now settled in Sen'jin Village on the southern coast of Durotar, Gadrin watches with heavy heart over what his former pupil Zalazane has become—sending Horde adventurers into the Echo Isles to recover Minshina's skull and strike back at Zalazane's enslaved minions.",
        items = {
            { id = 4864, name = "Minshina's Skull", note = "Objective of the quest Minshina's Skull, started and ended by Master Gadrin", blurb = "In the short story The Judgment he mentors Vol'jin and Zalazane, then confirms the death of Sen'jin after First Home.", gear = false },
            { id = 4945, name = "Faintly Glowing Skull", note = "Quest reward from Minshina's Skull, which Master Gadrin gives", blurb = "In the short story The Judgment he mentors Vol'jin and Zalazane, then confirms the death of Sen'jin after First Home.", gear = false },
            { id = 9323, name = "Gadrin's Parchment", note = "Provided by Master Gadrin for the quest Summoning Shadra", blurb = "In the short story The Judgment he mentors Vol'jin and Zalazane, then confirms the death of Sen'jin after First Home.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Master_Gadrin",
            "https://warcraft.wiki.gg/wiki/The_Judgment",
            "https://warcraft.wiki.gg/wiki/Before_the_Storm",
            "https://www.wowhead.com/classic/npc=3188/master-gadrin",
        },
        confidence = "confirmed",
    },

-- ===================================================================== The Barrens
    [3387] = {
        name = "Jorn Skyseer",
        zone = "The Barrens",
        coords = "44.8, 59.0",
        related = { 2993 },
        appearances = {
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Gives shelter to Baine Bloodhoof and his loyal forces in Thunder Bluff after Magatha Grimtotem takes control of the city (chapter 22)",
            },
        },
        story = "Jorn Skyseer is a seasoned tauren hunter and mentor who watches over the crossroads of Camp Taurajo in the southern Barrens. "
             .. "Grounded in the traditions of the hunt and the respect owed to the wilds, he guides young Horde travelers as they learn to survive on the arid plains.\n\n"
             .. "From his post at Camp Taurajo, Jorn sends adventurers out to test their skill against the beasts and quilboar roaming the Barrens.",
        items = {
            { id = 5138, name = "Harvester's Head", note = "Brought to Jorn in The Harvester.", blurb = "In the novel The Shattering he shelters Baine Bloodhoof and his loyal forces after Magatha seizes Thunder Bluff.", gear = false },
            { id = 5099, name = "Hoof of Lakota'mani", note = "Brought to Jorn in Lakota'mani.", blurb = "In the novel The Shattering he shelters Baine Bloodhoof and his loyal forces after Magatha seizes Thunder Bluff.", gear = false },
            { id = 5102, name = "Owatanka's Tailspike", note = "Brought to Jorn in Owatanka.", blurb = "In the novel The Shattering he shelters Baine Bloodhoof and his loyal forces after Magatha seizes Thunder Bluff.", gear = false },
            { id = 5103, name = "Washte Pawne's Feather", note = "Brought to Jorn in Washte Pawne.", blurb = "In the novel The Shattering he shelters Baine Bloodhoof and his loyal forces after Magatha seizes Thunder Bluff.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Jorn_Skyseer",
            "https://warcraft.wiki.gg/wiki/The_Shattering:_Prelude_to_Cataclysm",
            "https://www.wowhead.com/classic/npc=3387/jorn-skyseer",
        },
        confidence = "confirmed",
    },

    [3453] = {
        name = "Wharfmaster Dizzywig",
        zone = "The Barrens",
        coords = "63.2, 38.4",
        appearances = {
            {
                game = "BOOK",
                campaign = "Night of the Dragon",
                missions = {},
                role = "Provides boat transport to the night elf Velinde Starsong, and later to the draenei Iridi when she comes through Ratchet to buy a boat",
            },
        },
        story = "Wharfmaster Dizzywig is the shrewd goblin dockmaster who runs the busy piers of Ratchet on the coast of the Barrens. "
             .. "With neutral ships sailing constantly between Kalimdor and Booty Bay, he keeps cargo moving, tariffs paid, and pirates at arm's length.\n\n"
             .. "When Southsea Freebooters start raiding his shipping lanes, Dizzywig wastes no time hiring passing adventurers to clear the waters and keep his port profitable.",
        items = {
            { id = 5799, name = "Kravel's Parts Order", note = "Turn-in: brought to Dizzywig in Wharfmaster Dizzywig (quest)", blurb = "In the novel Night of the Dragon he provides boat transport to Velinde Starsong and later to the draenei Iridi.", gear = false },
            { id = 6462, name = "Secure Crate", note = "Turn-in: brought to Dizzywig in Wharfmaster Dizzywig (Barrens)", blurb = "In the novel Night of the Dragon he provides boat transport to Velinde Starsong and later to the draenei Iridi.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Wharfmaster_Dizzywig",
            "https://warcraft.wiki.gg/wiki/Night_of_the_Dragon",
            "https://www.wowhead.com/classic/npc=3453/wharfmaster-dizzywig",
        },
        confidence = "confirmed",
    },



    -- ===================================================================== Thunder Bluff
    [3032] = {
        name = "Beram Skychaser",
        zone = "Thunder Bluff",
        coords = "22.2, 19.0",
        related = { 3057 },
        appearances = {
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Killed by the Grimtotem tribe after Cairne Bloodhoof's death",
            },
        },
        story = "Beram Skychaser is a respected tauren shaman of the Skychaser tribe, the traditional spiritual leaders of the tauren people. "
             .. "Rooted in deep reverence for the elements and the ancestors, he helps keep the old ways alive atop Thunder Bluff.\n\n"
             .. "Standing on Spirit Rise, Beram trains young Horde shamans in the discipline of earth, air, fire, and water before they venture out across Azeroth.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Beram_Skychaser",
            "https://warcraft.wiki.gg/wiki/The_Shattering:_Prelude_to_Cataclysm",
            "https://www.wowhead.com/classic/npc=3032",
        },
        confidence = "confirmed",
    },

    [3030] = {
        name = "Siln Skychaser",
        zone = "Thunder Bluff",
        coords = "23.0, 20.4",
        appearances = {
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Mentioned: killed by the Grimtotem tribe after Cairne Bloodhoof's death",
            },
        },
        story = "Siln Skychaser is a wise tauren shaman of the Skychaser tribe, serving as one of the spiritual mentors of Thunder Bluff. "
             .. "Calm and steadfast, she passes down the ancient rites that bind the tauren to the Earth Mother and the elemental spirits.\n\n"
             .. "You can find her on Spirit Rise, guiding young shamans as they take their first steps on the elemental path.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Siln_Skychaser",
            "https://warcraft.wiki.gg/wiki/The_Shattering:_Prelude_to_Cataclysm",
            "https://www.wowhead.com/classic/npc=3030",
        },
        confidence = "confirmed",
    },

    [3031] = {
        name = "Tigor Skychaser",
        zone = "Thunder Bluff",
        coords = "23.4, 19.2",
        appearances = {
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Mentioned: killed by the Grimtotem tribe after Cairne Bloodhoof's death",
            },
        },
        story = "Tigor Skychaser is a devoted shaman of the Skychaser tribe and one of the elders upholding tauren spiritual traditions high atop Thunder Bluff. "
             .. "Alongside his kin Beram and Siln, he teaches that true power comes from harmony with the elements rather than domination.\n\n"
             .. "From his post on Spirit Rise, Tigor instructs aspiring Horde shamans and prepares them for the trials awaiting them beyond Mulgore.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Tigor_Skychaser",
            "https://warcraft.wiki.gg/wiki/The_Shattering:_Prelude_to_Cataclysm",
            "https://www.wowhead.com/classic/npc=3031",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== Thousand Needles
    [4630] = {
        name = "Pozzik",
        zone = "Thousand Needles",
        coords = "80.0, 75.8",
        related = { 4454 },
        appearances = {
            {
                game = "BOOK",
                campaign = "Traveler: The Spiral Path",
                missions = {},
                role = "Cofounder of the Speedbarge who registers and officiates the Annual Boat Race; Gazlowe pays him to verify that Aram and Hotfix switched pilots only after the race; a member of the Mechanical Engineers' Guild of Azeroth (MEGA)",
            },
        },
        story = "Pozzik is a loud, ambitious goblin tinker who co-founded the Mirage Raceway on the Shimmering Flats of Thousand Needles alongside his longtime gnomish rival, Fizzle Brassbolts. "
             .. "Determined to prove that goblin explosives and grit beat gnomish precision every time, the pair built a track across the salt flats and recruited crews to race their custom rocket cars.\n\n"
             .. "Standing amid the smoke and clatter of the goblin pit, Pozzik hires passing adventurers to gather parts and keep his racers one step ahead of the Brassbolts brothers.",
        items = {
            { id = 5852, name = "Fuel Regulator Blueprints", note = "Turn-in: delivered to Pozzik in Goblin Sponsorship (5)", blurb = "In the novel Traveler: The Spiral Path he officiates the Annual Boat Race that he co-founded with Fizzle Brassbolts.", gear = false },
            { id = 5848, name = "Hollow Vulture Bone", note = "Turn-in: 10 gathered for Pozzik in Load Lightening", blurb = "In the novel Traveler: The Spiral Path he officiates the Annual Boat Race that he co-founded with Fizzle Brassbolts.", gear = false },
            { id = 5866, name = "Sample of Indurium Ore", note = "Turn-in: taken to Pozzik in Rizzle's Schematics", blurb = "In the novel Traveler: The Spiral Path he officiates the Annual Boat Race that he co-founded with Fizzle Brassbolts.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Pozzik",
            "https://warcraft.wiki.gg/wiki/Traveler:_The_Spiral_Path",
            "https://www.wowhead.com/classic/npc=4630",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== Arathi Highlands

    -- ===================================================================== Eastern Plaguelands
    [1855] = {
        name = "Tirion Fordring",
        zone = "Eastern Plaguelands",
        coords = "7.5, 43.5",
        appearances = {
            {
                game = "BOOK",
                campaign = "Tides of Darkness",
                missions = {},
                role = "Studies under Archbishop Alonsus Faol and is chosen with Uther, Saidan, Turalyon and Gavinrad as one of the first knights of the Silver Hand (chapter 5)",
            },
            {
                game = "BOOK",
                campaign = "Of Blood and Honor",
                missions = {},
                role = "Rides to Stratholme to free Eitrigg from execution and flees with him into the wilds (chapters 6-7)",
            },
            {
                game = "BOOK",
                campaign = "Arthas: Rise of the Lich King",
                missions = {},
                role = "Attends Arthas's induction as a paladin in Stormwind",
            },
        },
        story = "Before he became an outcast in the Plaguelands, Tirion Fordring was one of the original five Knights of the Silver Hand—chosen by Archbishop Alonsus Faol alongside Uther, Turalyon, Saidan, and Gavinrad during the Second War (in the novel Tides of Darkness). "
             .. "A celebrated hero and governor of Hearthglen, he even stood witness when Prince Arthas was inducted into the order (in Arthas: Rise of the Lich King).\n\n"
             .. "Everything changed in the pre-WoW novel Of Blood and Honor, when Tirion met the exiled orc Eitrigg, discovered true honor in his former enemy, and rode into Stratholme to save Eitrigg from execution. "
             .. "Stripped of his titles and excommunicated from the Silver Hand for defending an orc, Tirion retreated into quiet exile—and today he lives alone with his horse Mirador in a small cottage by the Thondroril River in the Eastern Plaguelands, still keeping faith with the Light.",
        items = {
            { id = 16058, name = "Fordring's Seal", note = "Reward for In Dreams, which ends with Tirion", blurb = "The Silver Hand knight who frees the orc Eitrigg from execution in the novel Of Blood and Honor.", gear = true },
            { id = 15411, name = "Mark of Fordring", note = "Reward for In Dreams, which ends with Tirion", blurb = "The Silver Hand knight who frees the orc Eitrigg from execution in the novel Of Blood and Honor.", gear = true },
            { id = 14679, name = "Of Love and Family", note = "Painting from Stratholme, turned in to Tirion in Of Love and Family (2)", blurb = "The Silver Hand knight who frees the orc Eitrigg from execution in the novel Of Blood and Honor.", gear = false },
            { id = 14625, name = "Symbol of Lost Honor", note = "Handed out by Tirion to start Of Lost Honor", blurb = "The Silver Hand knight who frees the orc Eitrigg from execution in the novel Of Blood and Honor.", gear = false },
            { id = 14613, name = "Taelan's Hammer", note = "Handed out by Tirion to start Of Forgotten Memories", blurb = "The Silver Hand knight who frees the orc Eitrigg from execution in the novel Of Blood and Honor.", gear = false },
            { id = 14872, name = "Tirion's Gift", note = "Handed out by Tirion, shown to Myranda in Find Myranda", blurb = "The Silver Hand knight who frees the orc Eitrigg from execution in the novel Of Blood and Honor.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Tirion_Fordring",
            "https://warcraft.wiki.gg/wiki/Of_Blood_and_Honor",
            "https://warcraft.wiki.gg/wiki/Arthas:_Rise_of_the_Lich_King",
            "https://warcraft.wiki.gg/wiki/Tides_of_Darkness",
            "https://www.wowhead.com/classic/npc=1855",
        },
        confidence = "confirmed",
    },

    [10304] = {
        name = "Aurora Skycaller",
        zone = "Eastern Plaguelands",
        coords = "53.5, 22.0",
        appearances = {
            {
                game = "BOOK",
                campaign = "In the Shadow of the Sun",
                missions = {},
                role = "Joins Renthar Hawkspear in turning down Lor'themar Theron's offer of supplies at Quel'Lithien Lodge",
            },
        },
        story = "Aurora Skycaller is a resilient high elf priestess who refused to abandon the old ways after the fall of Quel'Thalas. "
             .. "Stationed in the haunted Eastern Plaguelands, she originally worked near Northpass Tower, enlisting Alliance adventurers to help recreate the Crystal of Zin-Malor.\n\n"
             .. "When fighting turned the tower into a contested battleground, Aurora relocated just outside its walls below Quel'Lithien Lodge, where she continues her quiet stand against the Scourge.",
        items = {
            { id = 13313, name = "Sacred Highborne Writings", note = "Brought to Aurora in Fragments of the Past (Classic)", blurb = "High elf priestess who helped adventurers recreate the Crystal of Zin-Malor, then moved below Quel'Lithien Lodge.", gear = false },
            { id = 13347, name = "Crystal of Zin-Malor", note = "The relic Aurora fuses back together in Fragments of the Past (2)", blurb = "High elf priestess who helped adventurers recreate the Crystal of Zin-Malor, then moved below Quel'Lithien Lodge.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Aurora_Skycaller",
            "https://warcraft.wiki.gg/wiki/In_the_Shadow_of_the_Sun",
            "https://www.wowhead.com/classic/npc=10304",
        },
        confidence = "confirmed",
    },

    [10824] = {
        name = "Ranger Lord Hawkspear",
        zone = "Eastern Plaguelands",
        coords = "52.8, 18.2",
        appearances = {
            {
                game = "BOOK",
                campaign = "World of Warcraft: Sylvanas",
                missions = {},
                role = "Leads the hunters of Quel'Lithien Lodge and investigates the slaying of Lireesa and Verath Windrunner with the Farstriders",
            },
            {
                game = "BOOK",
                campaign = "In the Shadow of the Sun",
                missions = {},
                role = "Refuses Lor'themar Theron's aid and reveals that the Regent Lord banished the lodge's quel'dorei",
            },
        },
        story = "Renthar Hawkspear is a proud high elf ranger lord who once rode with the Farstriders of Quel'Thalas—investigating the murder of Lireesa and Verath Windrunner in the days before the kingdom fell (as told in the novel Sylvanas). "
             .. "After the Third War shattered his homeland, he refused to follow the path of the blood elves and took his loyal hunters into exile.\n\n"
             .. "Today Ranger Lord Hawkspear leads the remnant high elves of Quel'Lithien Lodge in the Eastern Plaguelands, patrolling the blighted woods south of the lodge to keep the Scourge at bay.",
        items = {
            { id = 284157, name = "Ranger Lord's Longsword", note = "Dropped by Hawkspear in Eastern Plaguelands; Forever only", blurb = "In the novel World of Warcraft: Sylvanas he leads Quel'Lithien Lodge's hunters and probes Lireesa Windrunner's slaying.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Death-Hunter_Hawkspear",
            "https://warcraft.wiki.gg/wiki/World_of_Warcraft:_Sylvanas",
            "https://warcraft.wiki.gg/wiki/In_the_Shadow_of_the_Sun",
            "https://www.wowhead.com/classic/npc=10824",
        },
        confidence = "confirmed",
    },

    [11034] = {
        name = "Lord Maxwell Tyrosus",
        zone = "Eastern Plaguelands",
        coords = "81.6, 58.0",
        appearances = {
            {
                game = "FK",
                campaign = "Forsaken Kingdom (Undead)",
                missions = { "A Scarlet Flame" },
                role = "Leads the Argent Dawn forces at Dawn's Watch, which the Crushridge clan attacks until Garek, Anya and Leonid liberate it",
            },
            {
                game = "BOOK",
                campaign = "Blood Ties",
                missions = {},
                role = "Turns down Arator the Redeemer's request for promotion at Light's Hope Chapel, then inducts three new paladins into the order",
            },
        },
        story = "You first fought alongside Lord Maxwell Tyrosus's Argent Dawn in Warcraft III: Reforged's Forsaken Kingdom campaign, where he led the defenders of Dawn's Watch when the Crushridge ogres assaulted the outpost—until Garek Bandarion, Dark Ranger Anya, and Leonid Barthalomew broke the siege.\n\n"
             .. "Now the seasoned paladin commands the Argent Dawn from Light's Hope Chapel in the Eastern Plaguelands. "
             .. "Working alongside Duke Nicholas Zverenhoff, he plans an offensive straight into the burning streets of Stratholme to bring down Baron Rivendare.",
        items = {
            { id = 21533, name = "Colossus of Zora's Husk", note = "Brought to Tyrosus in Secrets of the Colossus - Zora.", blurb = "Argent Dawn leader at Dawn's Watch, which Garek, Anya and Leonid liberate from the Crushridge clan.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Lord_Maxwell_Tyrosus",
            "https://warcraft.wiki.gg/wiki/A_Scarlet_Flame_(WC3_Undead)",
            "https://warcraft.wiki.gg/wiki/Blood_Ties",
            "https://www.wowhead.com/classic/npc=11034",
        },
        confidence = "confirmed",
    },

    [11036] = {
        name = "Leonid Barthalomew the Revered",
        zone = "Eastern Plaguelands",
        coords = "81.6, 57.8",
        alsoIn = { "Tirisfal Glades" },
        foreverIDs = { 267008 },
        appearances = {
            {
                game = "FK",
                campaign = "Forsaken Kingdom (Undead)",
                missions = { "A Scarlet Flame", "War of the Damned" },
                role = "Helps Garek Bandarion and Dark Ranger Anya take Dawn's Watch from the Crushridge clan, then destroys the central crystal of Naxxramas with them",
            },
        },
        story = "In Warcraft III: Reforged's Forsaken Kingdom campaign, Leonid Barthalomew was an undead warrior of the Argent Dawn who fought beside Garek Bandarion and Dark Ranger Anya—helping liberate Dawn's Watch from the Crushridge clan before striking into the floating necropolis of Naxxramas to shatter its central crystal. "
             .. "Raised as a mindless Scourge thrall before Sylvanas Windrunner's rebellion broke the Lich King's hold, he chose to dedicate his second life to fighting the Scourge.\n\n"
             .. "Today Leonid Barthalomew the Revered stands at Light's Hope Chapel in the Eastern Plaguelands, aiding adventurers against the lich Ras Frostwhisper—and even tricking Tinkee Steamboil into delivering frozen black dragon eggs for the Dawn's cause.",
        items = {
            { id = 13761, name = "Frozen Eggs", note = "Objective of Leonid Barthalomew (quest), delivered to him", blurb = "Undead Argent Dawn member who helps Garek and Anya retake Dawn's Watch and destroy Naxxramas' central crystal.", gear = false },
            { id = 13585, name = "Keepsake of Remembrance", note = "Objective of The Dying, Ras Frostwhisper, shown to Leonid", blurb = "Undead Argent Dawn member who helps Garek and Anya retake Dawn's Watch and destroy Naxxramas' central crystal.", gear = false },
            { id = 13624, name = "Soulbound Keepsake", note = "Taken to Leonid at the end of Menethil's Gift (2)", blurb = "Undead Argent Dawn member who helps Garek and Anya retake Dawn's Watch and destroy Naxxramas' central crystal.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Leonid_Barthalomew",
            "https://warcraft.wiki.gg/wiki/A_Scarlet_Flame_(WC3_Undead)",
            "https://warcraft.wiki.gg/wiki/War_of_the_Damned_(WC3_Undead)",
            "https://www.wowhead.com/classic/npc=11036",
        },
        confidence = "confirmed",
    },

    [11710] = {
        name = "Mirador",
        zone = "Eastern Plaguelands",
        coords = "7.5, 43.5",
        appearances = {
            {
                game = "BOOK",
                campaign = "Of Blood and Honor",
                missions = {},
                role = "Carries the wounded Tirion Fordring back to Mardenholde after his duel with Eitrigg, then carries him to Stratholme to save Eitrigg from execution (chapters 2 and 6-7)",
            },
        },
        story = "Mirador is no ordinary farm horse—he is the loyal warhorse who carried Tirion Fordring through the defining trial of his life. "
             .. "In the pre-WoW novella Of Blood and Honor, Mirador bore a gravely wounded Tirion back to Mardenholde after his fateful clash with Eitrigg, and later galloped him straight into Stratholme so Tirion could save the orc from execution.\n\n"
             .. "When Tirion was stripped of his titles and cast out of the Silver Hand, Mirador followed him into exile. "
             .. "Today the faithful stallion stands quietly outside Tirion's cottage by the Thondroril River in the Eastern Plaguelands, still waiting at his master's side.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Mirador",
            "https://warcraft.wiki.gg/wiki/Of_Blood_and_Honor",
            "https://www.wowhead.com/classic/npc=11710",
        },
        confidence = "confirmed",
    },

    [11878] = {
        name = "Nathanos Blightcaller",
        zone = "Eastern Plaguelands",
        coords = "26.5, 74.8",
        appearances = {
            {
                game = "BOOK",
                campaign = "A Good War",
                missions = {},
                role = "Accompanies Varok Saurfang on the trip to Felwood",
            },
            {
                game = "BOOK",
                campaign = "Before the Storm",
                missions = {},
                role = "Serves as Sylvanas's champion and bodyguard and reports on the Undercity to her",
            },
            {
                game = "BOOK",
                campaign = "Shadows Rising",
                missions = {},
                role = "Sent by Sylvanas to kill the loa Bwonsamdi, fails, and returns to the Marris Stead to await orders",
            },
            {
                game = "BOOK",
                campaign = "Dark Mirror",
                missions = {},
                role = "Agrees to a ritual Sylvanas calls him to, in which the Val'kyr sacrifice his cousin Stephon Marris to make him stronger",
            },
            {
                game = "BOOK",
                campaign = "World of Warcraft: Sylvanas",
                missions = {},
                role = "Saves Sylvanas and Lor'themar from an Amani ambush, is inducted into the Farstriders at her command, and after Garrosh's trial promises to stand by her side (chapter 23)",
            },
        },
        story = "Before the Third War, Nathanos Marris achieved the impossible: trained by the high elves of Quel'Thalas after saving Sylvanas Windrunner and Lor'themar from an Amani ambush (recalled in the novel Sylvanas), he became the first and only human Ranger Lord of the Farstriders. "
             .. "When the Scourge killed him in the Eastern Plaguelands, Sylvanas eventually freed him from the Lich King's grasp, and he swore himself completely to her rogue Forsaken.\n\n"
             .. "Now known as Nathanos Blightcaller, he has reclaimed his ruined family home at the Marris Stead alongside his pack of blighthounds. "
             .. "Cold, ruthless, and fiercely loyal to the Banshee Queen, he recruits Horde champions to hunt plaguebats, Scourge abominations, and the Scarlet Crusaders of Tyr's Hand.",
        items = {
            { id = 15880, name = "Head of Ramstein the Gorger", note = "Taken to Nathanos as a souvenir in the Ramstein quest; drops from Ramstein", blurb = "In the novel Before the Storm he is Sylvanas's champion and bodyguard; in Shadows Rising he fails to kill Bwonsamdi.", gear = false },
            { id = 15850, name = "Patch of Duskwing's Fur", note = "Turn-in: recovered from Duskwing and returned to Nathanos", blurb = "In the novel Before the Storm he is Sylvanas's champion and bodyguard; in Shadows Rising he fails to kill Bwonsamdi.", gear = false },
            { id = 15876, name = "Nathanos' Chest", note = "His chest, provided as an objective for Nathanos' Ruse", blurb = "In the novel Before the Storm he is Sylvanas's champion and bodyguard; in Shadows Rising he fails to kill Bwonsamdi.", gear = false },
            { id = 15868, name = "The Grand Crusader's Command", note = "Turn-in: recovered from the Crimson Courier and returned to Nathanos", blurb = "In the novel Before the Storm he is Sylvanas's champion and bodyguard; in Shadows Rising he fails to kill Bwonsamdi.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Nathanos_Blightcaller",
            "https://warcraft.wiki.gg/wiki/A_Good_War",
            "https://warcraft.wiki.gg/wiki/Before_the_Storm",
            "https://warcraft.wiki.gg/wiki/Shadows_Rising",
            "https://warcraft.wiki.gg/wiki/Dark_Mirror",
            "https://warcraft.wiki.gg/wiki/World_of_Warcraft:_Sylvanas",
            "https://www.wowhead.com/classic/npc=11878",
        },
        confidence = "confirmed",
    },

    [16376] = {
        name = "Craftsman Wilhelm",
        zone = "Eastern Plaguelands",
        coords = "81.0, 59.5",
        appearances = {
            {
                game = "BOOK",
                campaign = "Blood Ties",
                missions = {},
                role = "Works at his forge at Light's Hope Chapel while Arator the Redeemer visits him",
            },
        },
        story = "Craftsman Wilhelm is a gruff, dependable dwarven blacksmith affiliated with the Brotherhood of the Light at Light's Hope Chapel in the Eastern Plaguelands. "
             .. "Amid the constant threat of the Scourge, he keeps his forge burning day and night, hammering out repairs for the battered blades and plate armor of the chapel's defenders.\n\n"
             .. "Never far from his anvil—or a mug of Thunderbrew lager—Wilhelm supplies passing heroes preparing to march into Stratholme or Naxxramas.",
        items = {
            { id = 22719, name = "Omarion's Handbook", note = "Turn-in: taken to Craftsman Wilhelm, who then crafts Omarion's frost gear", blurb = "In the novel Blood Ties he works his forge at Light's Hope Chapel, where Arator the Redeemer visits him.", gear = false },
            { id = 22700, name = "Glacial Leggings", note = "Reward of The Only Song I Know..., Wilhelm's recipe quest", blurb = "In the novel Blood Ties he works his forge at Light's Hope Chapel, where Arator the Redeemer visits him.", gear = true },
            { id = 22699, name = "Icebane Leggings", note = "Reward of The Only Song I Know..., Wilhelm's recipe quest", blurb = "In the novel Blood Ties he works his forge at Light's Hope Chapel, where Arator the Redeemer visits him.", gear = true },
            { id = 22702, name = "Icy Scale Leggings", note = "Reward of The Only Song I Know..., Wilhelm's recipe quest", blurb = "In the novel Blood Ties he works his forge at Light's Hope Chapel, where Arator the Redeemer visits him.", gear = true },
            { id = 22701, name = "Polar Leggings", note = "Reward of The Only Song I Know..., Wilhelm's recipe quest", blurb = "In the novel Blood Ties he works his forge at Light's Hope Chapel, where Arator the Redeemer visits him.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Master_Craftsman_Wilhelm",
            "https://warcraft.wiki.gg/wiki/Blood_Ties",
            "https://www.wowhead.com/classic/npc=16376",
        },
        confidence = "confirmed",
    },


    -- ===================================================================== Felwood
    [9598] = {
        name = "Arei",
        zone = "Felwood",
        coords = "48.2, 28.8",
        appearances = {
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "Ancient of War who fights the Emerald Nightmare from inside the Emerald Dream, finds Broll Bearmantle there and leads him to Zaetar",
            },
        },
        story = "Arei is the restless spirit of an Ancient of War, bound to the blighted Irontree Woods of northern Felwood since the corruption of the Third War. "
             .. "Trapped amid twisted trees and demonic taint, he waits silently for someone with the reverence to summon him using the Flute of the Ancients.\n\n"
             .. "Once awakened, Arei asks brave adventurers to escort his spirit safely through the corrupted woods so he can finally find peace and aid the land's healing.",
        items = {
            { id = 11874, name = "Clouddrift Mantle", note = "Reward from Ancient Spirit, the escort quest that starts with Arei (Classic)", blurb = "In the novel Stormrage the Ancient of War fights the Emerald Nightmare from within the Dream and leads Broll to Zaetar.", gear = true },
            { id = 11873, name = "Ethereal Mist Cape", note = "Reward from Ancient Spirit, the escort quest that starts with Arei (Classic)", blurb = "In the novel Stormrage the Ancient of War fights the Emerald Nightmare from within the Dream and leads Broll to Zaetar.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Arei",
            "https://warcraft.wiki.gg/wiki/Stormrage",
            "https://www.wowhead.com/classic/npc=9598/arei",
        },
        confidence = "confirmed",
    },


    -- ===================================================================== Moonglade
    [11832] = {
        name = "Keeper Remulos",
        zone = "Moonglade",
        coords = "36.2, 41.8",
        appearances = {
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "Turns on Malfurion after Xavius uses him as a pawn to lure Malfurion into a trap, until he is cleansed of his corruption",
            },
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Refuses to let Hamuul Runetotem and Elerethe Renferal meet in Moonglade, but allows a second meeting there if the first goes well",
            },
        },
        story = "Keeper Remulos is a noble keeper of the grove and one of the sons of the demigod Cenarius. "
             .. "A few years after the Third War, when the ancient sanctuary of Moonglade was opened to druids of both night elf and tauren blood, Remulos stepped forward as its new guardian.\n\n"
             .. "From his glade beside Lake Elune'ara, he watches over the Cenarion Circle, mentors druids seeking harmony with the Emerald Dream, and guards the fragile peace of the sanctuary.",
        items = {
            { id = 21139, name = "Green Scepter Shard", note = "Handed out by Remulos to start The Champion Returns", blurb = "In the novel Stormrage Xavius uses him as a pawn to trap Malfurion, until he is cleansed of the corruption.", gear = false },
            { id = 21147, name = "Fragment of the Nightmare's Corruption (Ashenvale)", note = "Collected for Remulos in The Nightmare's Corruption", blurb = "In the novel Stormrage Xavius uses him as a pawn to trap Malfurion, until he is cleansed of the corruption.", gear = false },
            { id = 21149, name = "Fragment of the Nightmare's Corruption (Duskwood)", note = "Collected for Remulos in The Nightmare's Corruption", blurb = "In the novel Stormrage Xavius uses him as a pawn to trap Malfurion, until he is cleansed of the corruption.", gear = false },
            { id = 21148, name = "Fragment of the Nightmare's Corruption (Feralas)", note = "Collected for Remulos in The Nightmare's Corruption", blurb = "In the novel Stormrage Xavius uses him as a pawn to trap Malfurion, until he is cleansed of the corruption.", gear = false },
            { id = 21146, name = "Fragment of the Nightmare's Corruption (Hinterlands)", note = "Collected for Remulos in The Nightmare's Corruption", blurb = "In the novel Stormrage Xavius uses him as a pawn to trap Malfurion, until he is cleansed of the corruption.", gear = false },
            { id = 20644, name = "Nightmare Engulfed Object", note = "Turned in to Remulos to end Shrouded in Nightmare", blurb = "In the novel Stormrage Xavius uses him as a pawn to trap Malfurion, until he is cleansed of the corruption.", gear = false },
            { id = 17760, name = "Seed of Life", note = "Given to Remulos to end the Seeds of Life quest", blurb = "In the novel Stormrage Xavius uses him as a pawn to trap Malfurion, until he is cleansed of the corruption.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Keeper_Remulos",
            "https://warcraft.wiki.gg/wiki/Moonglade",
            "https://warcraft.wiki.gg/wiki/Stormrage",
            "https://warcraft.wiki.gg/wiki/The_Shattering:_Prelude_to_Cataclysm",
            "https://www.wowhead.com/classic/npc=11832",
        },
        confidence = "confirmed",
    },


    -- ===================================================================== Stranglethorn Vale
    [2487] = {
        name = "Fleet Master Seahorn",
        zone = "Stranglethorn Vale",
        coords = "27.2, 77.0",
        appearances = {
            {
                game = "BOOK",
                campaign = "Traveler: The Spiral Path",
                missions = {},
                role = "Gives the ship Sea King to the new captain Adashe Flintwill (chapter 32)",
            },
            {
                game = "BOOK",
                campaign = "Stranglethorn Fishing Extravaganza",
                missions = {},
                role = "Warns Baron Revilgaz that a goblin is rowing into the harbor shouting his name, which brings Riggle Bassbait to the Baron",
            },
        },
        story = "Fleet Master Seahorn is a towering tauren pirate of the Blackwater Raiders and Baron Revilgaz's most trusted right-hand advisor. "
             .. "In the short story Stranglethorn Fishing Extravaganza, it is Seahorn who spots the eccentric goblin angler Riggle Bassbait rowing into the harbor shouting the Baron's name—sparking the tournament that revives Booty Bay's trade.\n\n"
             .. "Standing on the top floor of the Salty Sailor Tavern overlooking the docks, Seahorn helps keep the port's ships sailing and its rivals at bay.",
        items = {
            { id = 4494, name = "Seahorn's Sealed Letter", note = "His secret letter, given to you to deliver in Sunken Treasure", blurb = "The tauren pirate of the Blackwater Raiders and Baron Revilgaz's most trusted advisor in Booty Bay.", gear = false },
            { id = 4502, name = "Sample Elven Gem", note = "Proof of the treasure, brought to Seahorn in Sunken Treasure", blurb = "The tauren pirate of the Blackwater Raiders and Baron Revilgaz's most trusted advisor in Booty Bay.", gear = false },
            { id = 3920, name = "Bloodsail Charts", note = "Brought to Seahorn in The Bloodsail Buccaneers", blurb = "The tauren pirate of the Blackwater Raiders and Baron Revilgaz's most trusted advisor in Booty Bay.", gear = false },
            { id = 3921, name = "Bloodsail Orders", note = "Brought to Seahorn in The Bloodsail Buccaneers", blurb = "The tauren pirate of the Blackwater Raiders and Baron Revilgaz's most trusted advisor in Booty Bay.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Stranglethorn_Fishing_Extravaganza_(short_story)",
            "https://warcraft.wiki.gg/wiki/Fleet_Master_Seahorn",
            "https://warcraft.wiki.gg/wiki/Baron_Revilgaz",
            "https://warcraft.wiki.gg/wiki/Traveler:_The_Spiral_Path",
            "https://www.wowhead.com/classic/npc=2487",
        },
        confidence = "confirmed",
    },

    [15077] = {
        name = "Riggle Bassbait",
        zone = "Stranglethorn Vale",
        coords = "27.4, 76.8",
        related = { 2496, 2487 },
        appearances = {
            {
                game = "BOOK",
                campaign = "Stranglethorn Fishing Extravaganza",
                missions = {},
                role = "Asks Baron Revilgaz for a loan to fund a fishing tournament, wins him over with a plate of tastyfish, and then goes off to seed the coastal waters with fish for the contest",
            },
        },
        story = "Riggle Bassbait is the fast-talking goblin angler behind Booty Bay's most famous weekly event. "
             .. "In the short story Stranglethorn Fishing Extravaganza, he rowed into harbor begging Baron Revilgaz for a loan to fund a fishing contest; the Baron refused at first, until one bite of Riggle's speckled tastyfish convinced him to back the scheme and let Riggle seed the coast with fish.\n\n"
             .. "Every Sunday afternoon, Riggle stands on the docks of Booty Bay, weighing speckled tastyfish and crowning the fastest angler in Stranglethorn Vale.",
        items = {
            { id = 19807, name = "Speckled Tastyfish", note = "Turned in to Riggle in the Grand Prize contest of the Stranglethorn Fishing Extravaganza", blurb = "In Stranglethorn Fishing Extravaganza he wins over Baron Revilgaz with tastyfish and gets his tournament.", gear = false },
            { id = 19970, name = "Arcanite Fishing Pole", note = "Reward of Master Angler, the Stranglethorn Fishing Extravaganza prize from Riggle Bassbait", blurb = "In Stranglethorn Fishing Extravaganza he wins over Baron Revilgaz with tastyfish and gets his tournament.", gear = true },
            { id = 19979, name = "Hook of the Master Angler", note = "Reward of Master Angler, the Stranglethorn Fishing Extravaganza prize from Riggle Bassbait", blurb = "In Stranglethorn Fishing Extravaganza he wins over Baron Revilgaz with tastyfish and gets his tournament.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Riggle_Bassbait",
            "https://warcraft.wiki.gg/wiki/Stranglethorn_Fishing_Extravaganza_(short_story)",
            "https://warcraft.wiki.gg/wiki/Stranglethorn_Fishing_Extravaganza",
            "https://www.wowhead.com/classic/npc=15077/riggle-bassbait",
        },
        confidence = "confirmed",
    },

    [2496] = {
        name = "Baron Revilgaz",
        zone = "Stranglethorn Vale",
        coords = "27.2, 76.8",
        appearances = {
            {
                game = "BOOK",
                campaign = "Stranglethorn Fishing Extravaganza",
                missions = {},
                role = "Hears Riggle Bassbait's loan request, is won over by his tastyfish, and agrees to a fishing tournament that brings visitors back to Booty Bay",
            },
        },
        story = "Baron Revilgaz is the shrewd goblin ruler of Booty Bay and leader of the Blackwater Raiders, running the jungle port from his balcony atop the Salty Sailor Tavern with Fleet Master Seahorn at his side. "
             .. "When the wars in Alterac Valley and Warsong Gulch drew travelers away from Stranglethorn (in the short story Stranglethorn Fishing Extravaganza), business slumped—until Riggle Bassbait won him over with a plate of tastyfish and launched the fishing tournament that brought trade roaring back.\n\n"
             .. "Ever watchful of his coffers and his harbor, Revilgaz hires passing adventurers to push back the rival Bloodsail Buccaneers and keep Booty Bay open for profit.",
        items = {
            { id = 5852, name = "Fuel Regulator Blueprints", note = "Turn-in: brought to Baron Revilgaz in Goblin Sponsorship (4)", blurb = "In Stranglethorn Fishing Extravaganza he is won over by Riggle's tastyfish and agrees to a fishing tournament.", gear = false },
            { id = 4034, name = "Stone of the Tides", note = "Turn-in: brought back to Revilgaz in The Curse of the Tides; drops from Gazban", blurb = "In Stranglethorn Fishing Extravaganza he is won over by Riggle's tastyfish and agrees to a fishing tournament.", gear = false },
            { id = 4027, name = "Catelyn's Blade", note = "Turn-in: brought back to Revilgaz in The Curse of the Tides", blurb = "In Stranglethorn Fishing Extravaganza he is won over by Riggle's tastyfish and agrees to a fishing tournament.", gear = false },
            { id = 3960, name = "Bag of Water Elemental Bracers", note = "Quest item from Revilgaz for Magical Analysis; to be brought to Ansirem Runeweaver", blurb = "In Stranglethorn Fishing Extravaganza he is won over by Riggle's tastyfish and agrees to a fishing tournament.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Baron_Revilgaz",
            "https://warcraft.wiki.gg/wiki/Stranglethorn_Fishing_Extravaganza_(short_story)",
            "https://www.wowhead.com/classic/npc=2496/baron-revilgaz",
        },
        confidence = "confirmed",
    },

    [2542] = {
        name = "Catelyn the Blade",
        zone = "Stranglethorn Vale",
        coords = "27.2, 77.4",
        appearances = {
            {
                game = "BOOK",
                campaign = "Quest for Pandaria",
                missions = {},
                role = "Steals the Pearl of Pandaria from Li Li Stormstout to pay her debt to the Steamwheedle Cartel, then gives it back",
            },
        },
        story = "Catelyn Runeweaver—better known in Booty Bay as Catelyn the Blade—is the rebellious daughter of Kirin Tor Archmage Ansirem Runeweaver. "
             .. "Trading arcane libraries for salt air and steel, she joined the Blackwater Raiders, earned a reputation as the deadliest knife fighter in port, and rose to captain the raider ship Neptulon's Bride.\n\n"
             .. "Between voyages, you can find her inside the Salty Sailor Tavern in Booty Bay, sharp-tongued, quick with a blade, and always looking for daring jobs.",
        items = {
            { id = 4027, name = "Catelyn's Blade", note = "Troll relic that Ansirem Runeweaver gave to his daughter Catelyn the Blade", blurb = "The troll relic blade her father Ansirem gave her. In Quest for Pandaria she steals a pearl to pay her debt.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Catelyn_the_Blade",
            "https://warcraft.wiki.gg/wiki/Quest_for_Pandaria",
            "https://www.wowhead.com/classic/npc=2542",
        },
        confidence = "confirmed",
    },

    [2547] = {
        name = "Ironpatch",
        zone = "Stranglethorn Vale",
        coords = "30.4, 90.2",
        appearances = {
            {
                game = "BOOK",
                campaign = "Traveler: The Spiral Path",
                missions = {},
                role = "Attacks the Sea King with the Killmonger and executes its captain, Adashe Flintwill",
            },
        },
        story = "Ironpatch is a brutal orc pirate serving with the Bloodsail Buccaneers, the bitter enemies of Booty Bay's Blackwater Raiders. "
             .. "Operating from the deck of The Crimson Veil anchored off the southern coast of Stranglethorn Vale, he helps direct raids against Steamwheedle ships and shoreline outposts.\n\n"
             .. "Adventurers looking to earn favor with Baron Revilgaz often swim out to the Bloodsail fleet to cut Ironpatch down—at the cost of making permanent enemies of the Buccaneers.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Ironpatch",
            "https://warcraft.wiki.gg/wiki/Traveler:_The_Spiral_Path",
            "https://www.wowhead.com/classic/npc=2547",
        },
        confidence = "confirmed",
    },

    [6807] = {
        name = "Innkeeper Skindle",
        zone = "Stranglethorn Vale",
        coords = "27.0, 77.2",
        appearances = {
            {
                game = "BOOK",
                campaign = "Quest for Pandaria",
                missions = {},
                role = "Tells Chen Stormstout everything about Catelyn after Chen pays him",
            },
        },
        story = "Innkeeper Skindle is the sharp-eyed goblin who runs the bar inside Booty Bay's notorious Salty Sailor Tavern. "
             .. "Pouring drinks and serving food to pirates, smugglers, and travelers from every corner of Azeroth, he hears far more secrets than he lets on.\n\n"
             .. "For the right stack of coins, Skindle is always ready to fill a mug—or share whatever gossip has drifted through his tavern doors.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Innkeeper_Skindle",
            "https://warcraft.wiki.gg/wiki/Quest_for_Pandaria",
            "https://www.wowhead.com/classic/npc=6807",
        },
        confidence = "confirmed",
    },


    -- ===================================================================== Sunken Temple
    [5709] = {
        name = "Shade of Eranikus",
        zone = "Sunken Temple",
        coords = "",
        appearances = {
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "Refuses at first to help for fear of being corrupted again, then carries Tyrande and Broll to Bough Shadow and later sacrifices himself so Ysera can escape",
            },
        },
        story = "Eranikus, once the proud consort of Ysera the Dreamer, was sent to guard the sunken ruins of the Temple of Atal'Hakkar and ensure the blood god Hakkar could never return. "
             .. "Instead, the dark magic festering inside the temple corrupted Eranikus and his entire retinue, twisting him into a tormented shade caught between the Emerald Dream and the waking world.\n\n"
             .. "Deep inside the Sunken Temple in the Swamp of Sorrows, the Shade of Eranikus waits behind the sanctum of Jammal'an the Prophet—trapped in madness until heroes strike him down and seek a way to redeem his essence.",
        items = {
            { id = 10828, name = "Dire Nail", note = "Drops from the Shade of Eranikus in Temple of Atal'Hakkar", blurb = "In the novel Stormrage he first refuses to help, then carries Tyrande and Broll and sacrifices himself for Ysera.", gear = true },
            { id = 10847, name = "Dragon's Call", note = "Drops from the Shade of Eranikus in Temple of Atal'Hakkar", blurb = "In the novel Stormrage he first refuses to help, then carries Tyrande and Broll and sacrifices himself for Ysera.", gear = true },
            { id = 10837, name = "Tooth of Eranikus", note = "Drops from the Shade of Eranikus in Temple of Atal'Hakkar", blurb = "In the novel Stormrage he first refuses to help, then carries Tyrande and Broll and sacrifices himself for Ysera.", gear = true },
            { id = 10836, name = "Rod of Corrosion", note = "Drops from the Shade of Eranikus in Temple of Atal'Hakkar", blurb = "In the novel Stormrage he first refuses to help, then carries Tyrande and Broll and sacrifices himself for Ysera.", gear = true },
            { id = 10835, name = "Crest of Supremacy", note = "Drops from the Shade of Eranikus in Temple of Atal'Hakkar", blurb = "In the novel Stormrage he first refuses to help, then carries Tyrande and Broll and sacrifices himself for Ysera.", gear = true },
            { id = 10833, name = "Horns of Eranikus", note = "Drops from the Shade of Eranikus in Temple of Atal'Hakkar", blurb = "In the novel Stormrage he first refuses to help, then carries Tyrande and Broll and sacrifices himself for Ysera.", gear = true },
            { id = 10829, name = "The Dragon's Eye", note = "Drops from the Shade of Eranikus in Temple of Atal'Hakkar", blurb = "In the novel Stormrage he first refuses to help, then carries Tyrande and Broll and sacrifices himself for Ysera.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Shade_of_Eranikus",
            "https://warcraft.wiki.gg/wiki/Stormrage",
            "https://www.wowhead.com/classic/npc=5709/shade-of-eranikus",
        },
        confidence = "confirmed",
    },

    [15362] = {
        name = "Malfurion Stormrage",
        zone = "Sunken Temple",
        coords = "",
        appearances = {
            {
                game = "WC3",
                campaign = "Eternity's End (Night Elf)",
                missions = { "The Awakening of Stormrage", "The Druids Arise", "Brothers in Blood", "Twilight of the Gods" },
                role = "Keeper of the Grove hero, called Furion in these missions, who is woken by Tyrande and rouses the druids against the Burning Legion",
            },
            {
                game = "WC3",
                campaign = "Eternity's End (Night Elf)",
                missions = { "A Destiny of Flame and Sorrow", "The Last Guardian", "Eternity's End" },
                role = "Cutscenes only, as Furion: he and Tyrande confront the transformed Illidan in Felwood and meet Medivh on Mount Hyjal; in the final cinematic he unleashes Nordrassil's power to destroy Archimonde",
            },
            {
                game = "TFT",
                campaign = "Terror of the Tides (Night Elf)",
                missions = { "Balancing the Scales", "The Ruins of Dalaran", "The Brothers Stormrage" },
                role = "Archdruid hero who joins Tyrande and Maiev against Illidan and his naga",
            },
            {
                game = "TFT",
                campaign = "Terror of the Tides (Night Elf)",
                missions = { "Shards of the Alliance", "Unfinished Business", "Malfurion's Vision", "A Parting of Ways" },
                role = "Speaking character in the cutscenes: he learns of Illidan's naga from Maiev's messenger, sees the Eye of Sargeras plan in a vision and lets Illidan go",
            },
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "Held captive in the Emerald Dream by the Nightmare Lord until Thura frees him, then heals Teldrassil and marries Tyrande",
            },
        },
        story = "You played as Malfurion Stormrage—then called Furion—through Warcraft III's Night Elf campaign and The Frozen Throne. "
             .. "Awakened by Tyrande Whisperwind to rally the druids against the Burning Legion, he stood beside his brother Illidan, united with Thrall and Jaina at Mount Hyjal, and unleashed the power of the World Tree Nordrassil to destroy Archimonde before later hunting Illidan alongside Maiev.\n\n"
             .. "After the Third War, Malfurion's spirit became lost inside the Emerald Dream, leaving his mortal body in a deep coma while Fandral Staghelm planted Teldrassil. "
             .. "Now he can only reach the waking world as a fleeting apparition—appearing in Moonglade and the Temple of Atal'Hakkar during the Scepter of the Shifting Sands quest chain to warn heroes that an Old God is corrupting the Dream.",
        items = {
            { id = 20600, name = "Malfurion's Signet Ring", note = "Malfurion's own ring, reward of Waking Legends", blurb = "The first druid, Keeper of the Grove. In World of Warcraft he appears only as an apparition, in Moonglade and a temple.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Malfurion_Stormrage",
            "https://warcraft.wiki.gg/wiki/Brothers_in_Blood_(WC3_Night_Elf)",
            "https://warcraft.wiki.gg/wiki/Balancing_the_Scales_(WC3_Night_Elf)",
            "https://warcraft.wiki.gg/wiki/Terror_of_the_Tides",
            "https://warcraft.wiki.gg/wiki/Stormrage",
            "https://www.wowhead.com/classic/npc=15362/malfurion-stormrage",
        },
        confidence = "confirmed",
    },


    -- ===================================================================== Tanaris
    [7564] = {
        name = "Marin Noggenfogger",
        zone = "Tanaris",
        coords = "51.8, 28.6",
        appearances = {
            {
                game = "BOOK",
                campaign = "Traveler: The Spiral Path",
                missions = {},
                role = "Under Malus's blackmail, tips him off that Aramar Thorne booked passage on the Crustacean, which sends Malus out of Gadgetzan",
            },
            {
                game = "BOOK",
                campaign = "The Goblin Way",
                missions = {},
                role = "Agrees to align his Steamwheedle Cartel with Gazlowe's after Gazlowe demands an inspection of his mine",
            },
        },
        story = "Marin Noggenfogger is an eccentric goblin alchemist in Gadgetzan who is forever chasing the next profitable concoction. "
             .. "Always scheming in the desert heat of Tanaris, he has made a name for himself across the Steamwheedle Cartel with his unpredictable brews.\n\n"
             .. "Right now he enlists passing adventurers to hunt down Laden Dew Glands and consult his friend Sprinkle for a secret mushroom powder—all to perfect his famous Noggenfogger Elixir.",
        items = {
            { id = 8529, name = "Noggenfogger Elixir", note = "Elixir Marin makes; the quest Noggenfogger Elixir starts with him", blurb = "In Traveler: The Spiral Path he tips off Malus under blackmail; in The Goblin Way he aligns his cartel with Gazlowe's.", gear = false },
            { id = 8528, name = "Violet Powder", note = "Delivered to Marin in Delivery for Marin", blurb = "In Traveler: The Spiral Path he tips off Malus under blackmail; in The Goblin Way he aligns his cartel with Gazlowe's.", gear = false },
            { id = 8428, name = "Laden Dew Gland", note = "Brought to Marin in The Thirsty Goblin", blurb = "In Traveler: The Spiral Path he tips off Malus under blackmail; in The Goblin Way he aligns his cartel with Gazlowe's.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Marin_Noggenfogger",
            "https://warcraft.wiki.gg/wiki/Traveler:_The_Spiral_Path",
            "https://warcraft.wiki.gg/wiki/The_Goblin_Way",
            "https://www.wowhead.com/classic/npc=7564",
        },
        confidence = "confirmed",
    },

    [7583] = {
        name = "Sprinkle",
        zone = "Tanaris",
        coords = "51.0, 26.8",
        appearances = {
            {
                game = "BOOK",
                campaign = "Traveler: The Spiral Path",
                missions = {},
                role = "Smuggles Aramar Thorne's companions into Gadgetzan hidden in her caravan during a staged picnic, and suggests Winifred's home as a safe house",
            },
        },
        story = "Sprinkle is a clever, resourceful goblin chef working in the dusty streets of Gadgetzan in Tanaris. "
             .. "Known for guarding her culinary secrets closely, she relies on rare Violet Tragan mushrooms harvested all the way from the Hinterlands to work her magic.\n\n"
             .. "When Marin Noggenfogger needs his latest elixir made drinkable, Sprinkle sends adventurers to fetch the mushrooms, grinds them into powder, and makes sure Marin remembers he owes her a favor.",
        items = {
            { id = 8526, name = "Violet Tragan", note = "Turn-in: returned to Sprinkle in Sprinkle's Secret Ingredient", blurb = "In the novel Traveler: The Spiral Path she smuggles Aramar Thorne's companions into Gadgetzan hidden in her caravan.", gear = false },
            { id = 8603, name = "Thistleshrub Dew", note = "Turn-in: brought to Sprinkle to finish In Good Taste", blurb = "In the novel Traveler: The Spiral Path she smuggles Aramar Thorne's companions into Gadgetzan hidden in her caravan.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Sprinkle_Noggenfogger",
            "https://warcraft.wiki.gg/wiki/Traveler:_The_Spiral_Path",
            "https://www.wowhead.com/classic/npc=7583",
        },
        confidence = "confirmed",
    },

    [7804] = {
        name = "Trenton Lighthammer",
        zone = "Tanaris",
        coords = "51.4, 28.6",
        appearances = {
            {
                game = "BOOK",
                campaign = "Traveler: The Spiral Path",
                missions = {},
                role = "Lets Aramar Thorne and his companions sleep in his tower, and forges a harpoon with Aram for Makasa Flintwill",
            },
        },
        story = "Trenton Lighthammer is a skilled night elf armorsmith of the Mithril Order who set up his forge near the southern gate of Gadgetzan in Tanaris. "
             .. "Far from the forests of northern Kalimdor, he thrives in the desert heat where rare metals and daring craftsmen cross paths.\n\n"
             .. "Today he trains aspiring armorsmiths in the finer arts of plate forging, sending them into the sand troll ruins of Zul'Farrak to bring back troll temper.",
        items = {
            { id = 10418, name = "Glimmering Mithril Insignia", note = "Trenton makes it and gives it to you on joining the Mithril Order in Did You Lose This?", blurb = "Night elf blacksmith of the Mithril Order by Gadgetzan, who trains armorsmiths and wants troll temper from Zul'Farrak.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Trenton_Lighthammer",
            "https://warcraft.wiki.gg/wiki/Traveler:_The_Spiral_Path",
            "https://www.wowhead.com/classic/npc=7804",
        },
        confidence = "confirmed",
    },

    [8197] = {
        name = "Chronalis",
        zone = "Tanaris",
        coords = "64.5, 50.4",
        appearances = {
            {
                game = "BOOK",
                campaign = "Thrall: Twilight of the Aspects",
                missions = {},
                role = "Denies Thrall and Desharin entry to the Caverns of Time, then escorts them in once they are shown to be acting under Ysera's direction",
            },
        },
        story = "Chronalis is a vigilant bronze drake sworn to Nozdormu's flight, tasked with safeguarding the hidden timeways of Azeroth. "
             .. "Alongside his fellow drake Tick, he watches over every traveler who approaches the ancient sands of eastern Tanaris.\n\n"
             .. "Standing sentinel outside the sealed entrance to the Caverns of Time, Chronalis turns away trespassers and waits for the hour when the bronze flight must call upon mortals.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Chronalis",
            "https://warcraft.wiki.gg/wiki/Thrall:_Twilight_of_the_Aspects",
            "https://www.wowhead.com/classic/npc=8197",
        },
        confidence = "confirmed",
    },

    [8198] = {
        name = "Tick",
        zone = "Tanaris",
        coords = "63.2, 50.4",
        appearances = {
            {
                game = "BOOK",
                campaign = "Thrall: Twilight of the Aspects",
                missions = {},
                role = "Takes Thrall to meet the other dragonflights and carries him in the battle to retake Wyrmrest Temple, then returns him to the Maelstrom",
            },
            {
                game = "BOOK",
                campaign = "Charge of the Aspects",
                missions = {},
                role = "Carries the badly wounded Zirion, the only survivor of Nozdormu's twelve agents sent into the past, and tells Nozdormu the Infinite Dragonflight attacked him",
            },
        },
        story = "Tick is a swift and devoted bronze drake who shares the quiet vigil outside the Caverns of Time in eastern Tanaris alongside Chronalis. "
             .. "As a guardian of Nozdormu's realm, she watches the shifting sands for anything that might disturb the true timeline.\n\n"
             .. "Patient and watchful, she stands guard at the caverns' threshold while the bronze dragonflight keeps its secrets locked beneath the desert.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Tick_(drake)",
            "https://warcraft.wiki.gg/wiki/Thrall:_Twilight_of_the_Aspects",
            "https://warcraft.wiki.gg/wiki/Charge_of_the_Aspects",
            "https://www.wowhead.com/classic/npc=8198",
        },
        confidence = "confirmed",
    },

    [15192] = {
        name = "Anachronos",
        zone = "Tanaris",
        coords = "65.2, 50.0",
        appearances = {
            {
                game = "BOOK",
                campaign = "The War of the Shifting Sands",
                missions = {},
                role = "Calls the bronze dragonflight and the other dragon flights to fight the qiraji, and summons the barrier at Ahn'Qiraj",
            },
            {
                game = "BOOK",
                campaign = "Thrall: Twilight of the Aspects",
                missions = {},
                role = "Is present when Thrall returns Nozdormu to the Caverns of Time after the Cataclysm",
            },
        },
        story = "A thousand years before the Third War, when the insectoid qiraji poured out of Silithus, it was Anachronos—heir to the bronze Aspect Nozdormu—who rallied the dragonflights to aid the night elves (told in the short story The War of the Shifting Sands). "
             .. "Standing beside Archdruid Fandral Staghelm, Anachronos raised the massive magical barrier of the Scarab Wall to seal Ahn'Qiraj away from the world.\n\n"
             .. "Today the mighty bronze dragon waits outside the Caverns of Time in Tanaris, watching as the ancient seal weakens and preparing to guide mortal champions who seek to reforge the Scepter of the Shifting Sands.",
        items = {
            { id = 21139, name = "Green Scepter Shard", note = "Turn-in: taken to Anachronos in The Champion Returns", blurb = "Bronze dragon who, in The War of the Shifting Sands, calls the other dragonflights against the qiraji.", gear = false },
            { id = 21137, name = "Blue Scepter Shard", note = "Turn-in: objective of The Wrath of Neptulon, which ends with Anachronos", blurb = "Bronze dragon who, in The War of the Shifting Sands, calls the other dragonflights against the qiraji.", gear = false },
            { id = 21138, name = "Red Scepter Shard", note = "Turn-in: dropped by Nefarian, taken to Anachronos in The Champion Returns", blurb = "Bronze dragon who, in The War of the Shifting Sands, calls the other dragonflights against the qiraji.", gear = false },
            { id = 21175, name = "The Scepter of the Shifting Sands", note = "Created by Anachronos; end of the Anachronos quest chain (Classic 1.9.0 to 4.0.3a)", blurb = "Bronze dragon who, in The War of the Shifting Sands, calls the other dragonflights against the qiraji.", gear = false },
            { id = 20415, name = "The War of the Shifting Sands", note = "Book provided for the Anachronos quest, which ends with him", blurb = "Bronze dragon who, in The War of the Shifting Sands, calls the other dragonflights against the qiraji.", gear = false },
            { id = 22733, name = "Staff Head of Atiesh", note = "Turn-in: Anachronos wants it for Atiesh, the Befouled Greatstaff", blurb = "Bronze dragon who, in The War of the Shifting Sands, calls the other dragonflights against the qiraji.", gear = false },
            { id = 22734, name = "Base of Atiesh", note = "Turn-in: Anachronos wants it for Atiesh, the Befouled Greatstaff; drops from C'Thun", blurb = "Bronze dragon who, in The War of the Shifting Sands, calls the other dragonflights against the qiraji.", gear = false },
            { id = 21201, name = "Signet Ring of the Bronze Dragonflight (Conqueror)", note = "Turn-in: presented to Anachronos when changing path (The Changing of Paths)", blurb = "Bronze dragon who, in The War of the Shifting Sands, calls the other dragonflights against the qiraji.", gear = true },
            { id = 21206, name = "Signet Ring of the Bronze Dragonflight (Invoker)", note = "Turn-in: presented to Anachronos when changing path (The Changing of Paths)", blurb = "Bronze dragon who, in The War of the Shifting Sands, calls the other dragonflights against the qiraji.", gear = true },
            { id = 21196, name = "Signet Ring of the Bronze Dragonflight (Protector)", note = "Turn-in: presented to Anachronos when changing path (The Changing of Paths)", blurb = "Bronze dragon who, in The War of the Shifting Sands, calls the other dragonflights against the qiraji.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Anachronos",
            "https://warcraft.wiki.gg/wiki/The_War_of_the_Shifting_Sands_(short_story)",
            "https://warcraft.wiki.gg/wiki/Thrall:_Twilight_of_the_Aspects",
            "https://www.wowhead.com/classic/npc=15192",
        },
        confidence = "confirmed",
    },


    -- ===================================================================== Temple of Ahn'Qiraj
    [15378] = {
        name = "Merithra of the Dream",
        zone = "Temple of Ahn'Qiraj",
        coords = "",
        appearances = {
            {
                game = "BOOK",
                campaign = "The War of the Shifting Sands",
                missions = {},
                role = "Charges into Ahn'Qiraj with Caelestrasz and Arygos to hold the qiraji back while the barrier is raised, and is overwhelmed",
            },
        },
        story = "During the War of the Shifting Sands a thousand years ago (told in the short story of the same name), Merithra of the Dream—child of Ysera—answered Anachronos's call to stop the qiraji swarm. "
             .. "Alongside Caelestrasz and Arygos, she charged straight into the jaws of Ahn'Qiraj to hold the insectoid legions back long enough for the Scarab Wall to be sealed, knowing she would be trapped inside.\n\n"
             .. "Overwhelmed and imprisoned for centuries within the Temple of Ahn'Qiraj, Merithra now waits deep inside the ancient fortress, rewarding the heroes who break through the gates and bring her Imperial Qiraji Regalia and Elementium Ore.",
        items = {
            { id = 21237, name = "Imperial Qiraji Regalia", note = "Brought to Merithra for the Regalia quest she starts.", blurb = "Ysera's child who, in The War of the Shifting Sands, charges into Ahn'Qiraj with Caelestrasz and Arygos.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Merithra",
            "https://warcraft.wiki.gg/wiki/The_War_of_the_Shifting_Sands_(short_story)",
            "https://www.wowhead.com/classic/npc=15378",
        },
        confidence = "confirmed",
    },

    [15379] = {
        name = "Caelestrasz",
        zone = "Temple of Ahn'Qiraj",
        coords = "",
        appearances = {
            {
                game = "BOOK",
                campaign = "The War of the Shifting Sands",
                missions = {},
                role = "Charges into Ahn'Qiraj with Merithra and Arygos to hold the qiraji back while the barrier is raised, and is overwhelmed",
            },
        },
        story = "When Anachronos called the dragonflights to Silithus a thousand years ago (in the short story The War of the Shifting Sands), Caelestrasz of the red dragonflight flew into battle beside Merithra and Arygos. "
             .. "Together the three dragon progeny plunged into Ahn'Qiraj to hold back the qiraji tide while the magical barrier sealed the city shut—sacrificing their own freedom to save Kalimdor.\n\n"
             .. "Held captive inside the Temple of Ahn'Qiraj ever since, Caelestrasz now awaits the mortal champions who breach the temple's inner halls and carry the fight to C'Thun.",
        items = {
            { id = 21221, name = "Eye of C'Thun", note = "Brought to Caelestrasz in C'Thun's Legacy.", blurb = "Red dragon progeny who, in The War of the Shifting Sands, charges into Ahn'Qiraj beside Merithra and Arygos.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Caelestrasz",
            "https://warcraft.wiki.gg/wiki/The_War_of_the_Shifting_Sands_(short_story)",
            "https://www.wowhead.com/classic/npc=15379",
        },
        confidence = "confirmed",
    },

    [15380] = {
        name = "Arygos",
        zone = "Temple of Ahn'Qiraj",
        coords = "",
        appearances = {
            {
                game = "BOOK",
                campaign = "The War of the Shifting Sands",
                missions = {},
                role = "Charges into Ahn'Qiraj with Merithra and Caelestrasz to hold the qiraji back while the barrier is raised",
            },
            {
                game = "BOOK",
                campaign = "Thrall: Twilight of the Aspects",
                missions = {},
                role = "Orders his guards to kill Thrall when he arrives at the Nexus, until Kalecgos intervenes",
            },
        },
        story = "A thousand years before the Third War, Arygos—progeny of the blue dragonflight—answered Anachronos's summons in the short story The War of the Shifting Sands. "
             .. "Charging into Ahn'Qiraj beside Merithra and Caelestrasz, he held the qiraji armies at bay while the Scarab Wall slammed shut behind them, trapping the three dragons inside for centuries.\n\n"
             .. "Now waiting within the Temple of Ahn'Qiraj in the disguise of a gnome, Arygos aids the adventurers who break the ancient seal, offering powerful weapons in exchange for Imperial Qiraji Armaments.",
        items = {
            { id = 21232, name = "Imperial Qiraji Armaments", note = "Turn-in: brought to Arygos, who forges Elementium Infused Armaments from them", blurb = "Blue dragon who, in The War of the Shifting Sands, flies into Ahn'Qiraj with Merithra and Caelestrasz.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Arygos",
            "https://warcraft.wiki.gg/wiki/The_War_of_the_Shifting_Sands_(short_story)",
            "https://warcraft.wiki.gg/wiki/Thrall:_Twilight_of_the_Aspects",
            "https://www.wowhead.com/classic/npc=15380",
        },
        confidence = "confirmed",
    },


    -- ===================================================================== The Hinterlands
    [2707] = {
        name = "Shadra",
        zone = "The Hinterlands",
        coords = "33.4, 72.6",
        appearances = {
            {
                game = "BOOK",
                campaign = "Traveler: The Spiral Path",
                missions = { "Chapter 34" },
                role = "Spider loa Elortha no Shadra who refuses to claim the captive Taryndrella and Murky when the Sandfury trolls prepare to sacrifice them at Zul'Farrak",
            },
            {
                game = "BOOK",
                campaign = "Vol'jin: Shadows of the Horde",
                missions = {},
                role = "Communicates with Vol'jin through visions shortly after the Landfall",
            },
        },
        story = "Elortha no Shadra, the venomous spider loa, is revered in dark rituals by the Witherbark and Vilebranch forest trolls lurking in the Hinterlands. "
             .. "Feared for her lethal poison and cold cunning, she answers the call of her followers from the shadowed temple ruins of Shadra'Alor.\n\n"
             .. "Horde adventurers working for the Royal Apothecary Society are sent to summon Shadra at her altar, slay her avatar, and carry her potent venom back to the Undercity.",
        items = {
            { id = 9324, name = "Shadra's Venom", note = "Drops from Shadra; used in Summoning Shadra (Classic)", blurb = "In the novel Traveler: The Spiral Path the spider loa refuses to claim the captives the Sandfury trolls would sacrifice.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Shadra",
            "https://warcraft.wiki.gg/wiki/Traveler:_The_Spiral_Path",
            "https://warcraft.wiki.gg/wiki/Vol%27jin:_Shadows_of_the_Horde",
            "https://www.wowhead.com/classic/npc=2707",
        },
        confidence = "confirmed",
    },

    [5635] = {
        name = "Falstad Wildhammer",
        zone = "The Hinterlands",
        coords = "11.8, 46.8",
        appearances = {
            {
                game = "BOOK",
                campaign = "Day of the Dragon",
                missions = {},
                role = "Leads a flight of gryphon riders that protects Hasic, then transports Rhonin and his companions across the Great Sea to Khaz Modan",
            },
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = { "Chapter 3" },
                role = "Attends the wedding of Malfurion Stormrage and Tyrande Whisperwind after the War Against the Nightmare",
            },
            {
                game = "BOOK",
                campaign = "Quest for Pandaria",
                missions = {},
                role = "Sits on the Council of Three Hammers that cannot help Li Li Stormstout find Magni, and laughs at how rude she is",
            },
            {
                game = "BOOK",
                campaign = "War Crimes",
                missions = { "Chapter 1" },
                role = "Attends the trial of Garrosh Hellscream in the Temple of the White Tiger with his fellow Council of Three Hammers members",
            },
            {
                game = "BOOK",
                campaign = "Before the Storm",
                missions = {},
                role = "Welcomes King Anduin Wrynn to Ironforge as a member of the Council of Three Hammers",
            },
        },
        story = "Before he led the Wildhammer clan from Aerie Peak, Falstad Wildhammer rode the skies during the chaos after the Second War (in the novel Day of the Dragon). "
             .. "Leading a flight of fearless gryphon riders, he defended the port of Hasic and carried the mage Rhonin and his companions across the Great Sea to Khaz Modan to confront the Dragonmaw clan.\n\n"
             .. "Today Falstad stands as High Thane of the Wildhammer dwarves at Aerie Peak in the Hinterlands, keeping his gryphon riders ready and enlisting Alliance adventurers to drive back the encroaching forest trolls.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Falstad_Wildhammer",
            "https://warcraft.wiki.gg/wiki/Day_of_the_Dragon",
            "https://warcraft.wiki.gg/wiki/Stormrage",
            "https://warcraft.wiki.gg/wiki/Quest_for_Pandaria",
            "https://warcraft.wiki.gg/wiki/War_Crimes",
            "https://warcraft.wiki.gg/wiki/Before_the_Storm",
            "https://www.wowhead.com/classic/npc=5635",
        },
        confidence = "confirmed",
    },


    -- ===================================================================== Winterspring
    [11186] = {
        name = "Lunnix Sprocketslip",
        zone = "Winterspring",
        coords = "61.7, 38.5",
        related = { 11753 },
        appearances = {
            {
                game = "BOOK",
                campaign = "Before the Storm",
                missions = {},
                role = "Ends her relationship with Kezzig Klackwhistle after she catches him hanging around Gogo",
            },
        },
        story = "Lunnix Sprocketslip—known to locals as \"Lunny\"—is a sharp-tongued goblin merchant who braves the freezing winds of Winterspring to run a mining supply shop in Everlook. "
             .. "Surrounded by snowdrifts and frostsabers, she keeps prospectors and engineers stocked with picks, blasting powder, and tools.\n\n"
             .. "No-nonsense in both business and life, she runs one of the busiest little stalls in the neutral goblin town.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Lunnix_Sprocketslip",
            "https://warcraft.wiki.gg/wiki/Gogo",
            "https://warcraft.wiki.gg/wiki/Before_the_Storm",
            "https://www.wowhead.com/classic/npc=11186",
        },
        confidence = "confirmed",
    },

    [11753] = {
        name = "Gogo",
        zone = "Winterspring",
        coords = "61.2, 38.5",
        appearances = {
            {
                game = "BOOK",
                campaign = "Before the Storm",
                missions = {},
                role = "Kezzig Klackwhistle hangs around her while he is in a relationship with Lunnix Sprocketslip",
            },
        },
        story = "Gogo is a goblin resident of Everlook, the snowy neutral trading post tucked high in the mountains of Winterspring. "
             .. "Amid the constant stream of treasure hunters, miners, and alchemists passing through the chilly town, she has made a quiet home for herself in the north.\n\n"
             .. "Like most goblins in Everlook, she keeps an ear to the local gossip while watching travelers brave the frozen wilds outside the walls.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Gogo",
            "https://warcraft.wiki.gg/wiki/Lunnix_Sprocketslip",
            "https://warcraft.wiki.gg/wiki/Before_the_Storm",
            "https://www.wowhead.com/classic/npc=11753",
        },
        confidence = "confirmed",
    },


    -- ===================================================================== Zul'Farrak
    [7267] = {
        name = "Chief Ukorz Sandscalp",
        zone = "Zul'Farrak",
        coords = "",
        appearances = {
            {
                game = "BOOK",
                campaign = "Traveler: The Spiral Path",
                missions = {},
                role = "Joins the sand trolls in summoning the loa Kimbul, Shadra and Mueh'zala with the blood of his prisoners (chapters 33-34)",
            },
        },
        story = "Chief Ukorz Sandscalp is the ruthless leader of the Sandfury trolls, ruling the sun-bleached ruins of Zul'Farrak in Tanaris with his loyal lieutenant Ruuzlu at his side. "
             .. "Obsessed with restoring the Sandfury tribe to its ancient, blood-soaked glory, he guards the sacred city against every outsider who crosses the desert.\n\n"
             .. "Adventurers who fight their way through the pyramid steps—whether guided by Weegli Blastfuse or caught in Sergeant Bly's frantic stand—must face Ukorz himself at the heart of Zul'Farrak.",
        items = {
            { id = 9477, name = "The Chief's Enforcer", note = "Drops from Chief Ukorz Sandscalp in Zul'Farrak", blurb = "In the novel Traveler: The Spiral Path he helps summon the loa Kimbul, Shadra and Mueh'zala with his prisoners' blood.", gear = true },
            { id = 11086, name = "Jang'thraze the Protector", note = "Drops from Chief Ukorz Sandscalp in Zul'Farrak", blurb = "In the novel Traveler: The Spiral Path he helps summon the loa Kimbul, Shadra and Mueh'zala with his prisoners' blood.", gear = true },
            { id = 9478, name = "Ripsaw", note = "Drops from Chief Ukorz Sandscalp in Zul'Farrak", blurb = "In the novel Traveler: The Spiral Path he helps summon the loa Kimbul, Shadra and Mueh'zala with his prisoners' blood.", gear = true },
            { id = 9479, name = "Embrace of the Lycan", note = "Drops from Chief Ukorz Sandscalp in Zul'Farrak", blurb = "In the novel Traveler: The Spiral Path he helps summon the loa Kimbul, Shadra and Mueh'zala with his prisoners' blood.", gear = true },
            { id = 9476, name = "Big Bad Pauldrons", note = "Drops from Chief Ukorz Sandscalp in Zul'Farrak", blurb = "In the novel Traveler: The Spiral Path he helps summon the loa Kimbul, Shadra and Mueh'zala with his prisoners' blood.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Chief_Ukorz_Sandscalp",
            "https://warcraft.wiki.gg/wiki/Traveler:_The_Spiral_Path",
            "https://www.wowhead.com/classic/npc=7267/chief-ukorz-sandscalp",
        },
        confidence = "confirmed",
    },
    -- ===================================================================== Alterac Valley
    [11946] = {
        name = "Drek'Thar",
        zone = "Alterac Valley",
        coords = "",
        related = { 4949 },
        appearances = {
            {
                game = "TFT",
                campaign = "The Founding of Durotar (Orc bonus campaign)",
                missions = { "To Tame a Land" },
                role = "Quest giver and ally: sends Rexxar for shimmerweed in Thunder Ridge, then joins him to find out why the thunder lizards turned hostile",
            },
            {
                game = "BOOK",
                campaign = "Rise of the Horde",
                missions = {},
                role = "Frostwolf shaman who accepts Ner'zhul's word that the draenei are plotting against the orcs, and later shares the Frostwolves' exile into the Alterac Mountains",
            },
            {
                game = "BOOK",
                campaign = "Lord of the Clans",
                missions = {},
                role = "Farseer who takes Thrall under his wing, trains him as a shaman and sets up his meeting with Orgrim Doomhammer",
            },
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Elderly and increasingly senile, he has visions of an attack on a peace meeting of druids and of the world breaking apart, and pleads with Palkar to send warnings",
            },
        },
        story = "Long before you ever saw him in Alterac Valley, Drek'Thar was the blind farseer of the Frostwolf clan who lived through the darkest chapters of orcish history. "
             .. "In Rise of the Horde he followed the warlocks on Draenor before renouncing fel magic and sharing the Frostwolves' exile into the Alterac Mountains; in Lord of the Clans he recognized young Thrall as Durotan's son, trained him as a shaman, and introduced him to Orgrim Doomhammer.\n\n"
             .. "After crossing the sea to help found Durotar—where you met him in The Frozen Throne's Orc bonus campaign sending Rexxar for shimmerweed in Thunder Ridge—Drek'Thar returned north to his clan's snowy valley. "
             .. "Still carrying guilt for the Horde's early sins, he now commands the Frostwolf clan from Frostwolf Keep in Alterac Valley in a bitter war against the Stormpike Guard.",
        items = {
            { id = 19483, name = "Peeling the Onion", note = "Guide to the Alterac Valley fight, written by Drek'Thar", blurb = "The Frostwolf shaman who trained Thrall and now leads the clan and the Horde in the battle of Alterac Valley.", gear = false },
            { id = 18363, name = "Frost Shock and You", note = "Book by Drek'Thar; drops in Dire Maul and starts a shaman quest", blurb = "The Frostwolf shaman who trained Thrall and now leads the clan and the Horde in the battle of Alterac Valley.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Drek%27Thar",
            "https://warcraft.wiki.gg/wiki/To_Tame_a_Land_(WC3_Orc)",
            "https://warcraft.wiki.gg/wiki/Lord_of_the_Clans",
            "https://warcraft.wiki.gg/wiki/Rise_of_the_Horde",
            "https://warcraft.wiki.gg/wiki/The_Shattering:_Prelude_to_Cataclysm",
            "https://www.wowhead.com/classic/npc=11946/drekthar",
        },
        confidence = "confirmed",
    },
    [13442] = {
        name = "Arch Druid Renferal",
        zone = "Alterac Valley",
        coords = "",
        appearances = {
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "Attends the Cenarion Circle convocation Fandral Staghelm calls in Teldrassil, where Broll Bearmantle sees her speaking with Naralex (chapter 2)",
            },
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Meets Hamuul Runetotem in southern Ashenvale to mend relations after an attack on the Sentinels, criticizes Thrall's choice of Garrosh but agrees to work toward peace",
            },
        },
        story = "Elerethe Renferal is a dedicated night elf archdruid of the Cenarion Circle and a close friend of Malfurion Stormrage. "
             .. "Sent from Darnassus alongside her Druids of the Grove to aid the Stormpike Guard against the Frostwolf clan, she fights not out of hatred, but out of deep love for the wild lands and creatures of Alterac.\n\n"
             .. "Stationed at the Dun Baldar North Bunker in Alterac Valley, Arch Druid Renferal asks Alliance fighters to gather storm crystals so she can summon Ivus the Forest Lord to judge the Horde's devastation of the valley.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Elerethe_Renferal",
            "https://warcraft.wiki.gg/wiki/Stormrage",
            "https://warcraft.wiki.gg/wiki/The_Shattering:_Prelude_to_Cataclysm",
            "https://www.wowhead.com/classic/npc=13442",
        },
        confidence = "confirmed",
    },
    -- ===================================================================== Naxxramas
    [15990] = {
        name = "Kel'Thuzad",
        zone = "Naxxramas",
        coords = "",
        related = { 10440, 10813 },
        appearances = {
            {
                game = "WC3",
                campaign = "The Scourge of Lordaeron (Human)",
                missions = { "Ravages of the Plague", "The Cult of the Damned" },
                role = "Necromancer behind the plague who flees from the cultists' camp in Ravages of the Plague, then admits to Arthas and Jaina in Andorhal that his cult spread the plagued grain, points them to Mal'Ganis in Stratholme and is hunted down and killed",
            },
            {
                game = "WC3",
                campaign = "Path of the Damned (Undead)",
                missions = { "Digging up the Dead", "Into the Realm Eternal", "Key of the Three Moons", "The Fall of Silvermoon", "The Revelation", "Blackrock & Roll, Too!", "The Siege of Dalaran", "Under the Burning Sky" },
                role = "Ghost advising Arthas while his remains are carried to the Sunwell, reborn as a lich in The Fall of Silvermoon, then guides the Scourge army, opens the Demon Gate, takes the Book of Medivh in Dalaran and summons Archimonde",
            },
            {
                game = "TFT",
                campaign = "Legacy of the Damned (Undead)",
                missions = { "King Arthas", "The Flight from Lordaeron", "Sylvanas' Farewell" },
                role = "Arthas's majordomo in Lordaeron: warns of the fleeing humans, helps him escape the assassins and drives off Sylvanas's banshees before Arthas sails for Northrend",
            },
            {
                game = "FK",
                campaign = "Forsaken Kingdom (Undead)",
                missions = { "War of the Damned" },
                role = "Commands the Scourge assault on the Undercity from Naxxramas; Garek, Anya and Leonid defeat him and Baron Rivendare and he teleports away (Warcraft III: Reforged only)",
            },
            {
                game = "BOOK",
                campaign = "Road to Damnation",
                missions = {},
                role = "Protagonist: Antonidas threatens to strip him of his rank over his necromancy, and he leaves Dalaran for Northrend to offer his service to the Lich King",
            },
            {
                game = "BOOK",
                campaign = "Cycle of Hatred",
                missions = {},
                role = "Antonidas introduces him to Jaina Proudmoore as one of the finest mages in the Kirin Tor (chapter 8)",
            },
        },
        story = "You watched Kel'Thuzad's entire dark ascent across Warcraft III and The Frozen Throne. "
             .. "Once a brilliant archmage on Dalaran's Council of Six who fled north after Antonidas condemned his necromancy (told in the short story Road to Damnation), he founded the Cult of the Damned and spread the plague across Lordaeron—until Prince Arthas hunted him down in Andorhal, only to later carry his remains to the Sunwell and raise him as a mighty lich who summoned Archimonde into Azeroth.\n\n"
             .. "After guarding Arthas's escape to Northrend and clashing with the Forsaken in Warcraft III: Reforged's Forsaken Kingdom campaign, Kel'Thuzad claimed command of the Scourge in the Eastern Plaguelands. "
             .. "Today he sits enthroned at the heart of the floating necropolis Naxxramas, shielded by the Four Horsemen and the frost wyrm Sapphiron.",
        items = {
            { id = 22520, name = "The Phylactery of Kel'Thuzad", note = "Drops from Kel'Thuzad in Naxxramas; starts The Fall of Kel'Thuzad", blurb = "His phylactery: the necromancer behind the plague and Archimonde's summoning returns as long as it lasts.", gear = false },
            { id = 22733, name = "Staff Head of Atiesh", note = "Drops from Kel'Thuzad in Naxxramas (40-man loot)", blurb = "The necromancer who spread the plague and summoned Archimonde. While the phylactery lasts, he returns.", gear = false },
            { id = 22821, name = "Doomfinger", note = "Drops from Kel'Thuzad in Naxxramas (40-man loot)", blurb = "The necromancer who spread the plague and summoned Archimonde. While the phylactery lasts, he returns.", gear = true },
            { id = 23054, name = "Gressil, Dawn of Ruin", note = "Drops from Kel'Thuzad in Naxxramas (40-man loot)", blurb = "The necromancer who spread the plague and summoned Archimonde. While the phylactery lasts, he returns.", gear = true },
            { id = 23056, name = "Hammer of the Twisting Nether", note = "Drops from Kel'Thuzad in Naxxramas (40-man loot)", blurb = "The necromancer who spread the plague and summoned Archimonde. While the phylactery lasts, he returns.", gear = true },
            { id = 23057, name = "Gem of Trapped Innocents", note = "Drops from Kel'Thuzad in Naxxramas (40-man loot)", blurb = "The necromancer who spread the plague and summoned Archimonde. While the phylactery lasts, he returns.", gear = true },
            { id = 22802, name = "Kingsfall", note = "Drops from Kel'Thuzad in Naxxramas (40-man loot)", blurb = "The necromancer who spread the plague and summoned Archimonde. While the phylactery lasts, he returns.", gear = true },
            { id = 22798, name = "Might of Menethil", note = "Drops from Kel'Thuzad in Naxxramas (40-man loot)", blurb = "The necromancer who spread the plague and summoned Archimonde. While the phylactery lasts, he returns.", gear = true },
            { id = 22812, name = "Nerubian Slavemaker", note = "Drops from Kel'Thuzad in Naxxramas (40-man loot)", blurb = "The necromancer who spread the plague and summoned Archimonde. While the phylactery lasts, he returns.", gear = true },
            { id = 22819, name = "Shield of Condemnation", note = "Drops from Kel'Thuzad in Naxxramas (40-man loot)", blurb = "The necromancer who spread the plague and summoned Archimonde. While the phylactery lasts, he returns.", gear = true },
            { id = 22799, name = "Soulseeker", note = "Drops from Kel'Thuzad in Naxxramas (40-man loot)", blurb = "The necromancer who spread the plague and summoned Archimonde. While the phylactery lasts, he returns.", gear = true },
            { id = 23053, name = "Stormrage's Talisman of Seething", note = "Drops from Kel'Thuzad in Naxxramas (40-man loot)", blurb = "The necromancer who spread the plague and summoned Archimonde. While the phylactery lasts, he returns.", gear = true },
            { id = 23577, name = "The Hungering Cold", note = "Drops from Kel'Thuzad in Naxxramas (40-man loot)", blurb = "The necromancer who spread the plague and summoned Archimonde. While the phylactery lasts, he returns.", gear = true },
            { id = 23060, name = "Bonescythe Ring", note = "Tier ring dropped by Kel'Thuzad in Naxxramas", blurb = "The necromancer who spread the plague and summoned Archimonde. While the phylactery lasts, he returns.", gear = true },
            { id = 23062, name = "Frostfire Ring", note = "Tier ring dropped by Kel'Thuzad in Naxxramas", blurb = "The necromancer who spread the plague and summoned Archimonde. While the phylactery lasts, he returns.", gear = true },
            { id = 23061, name = "Ring of Faith", note = "Tier ring dropped by Kel'Thuzad in Naxxramas", blurb = "The necromancer who spread the plague and summoned Archimonde. While the phylactery lasts, he returns.", gear = true },
            { id = 23066, name = "Ring of Redemption", note = "Tier ring dropped by Kel'Thuzad in Naxxramas", blurb = "The necromancer who spread the plague and summoned Archimonde. While the phylactery lasts, he returns.", gear = true },
            { id = 23067, name = "Ring of the Cryptstalker", note = "Tier ring dropped by Kel'Thuzad in Naxxramas", blurb = "The necromancer who spread the plague and summoned Archimonde. While the phylactery lasts, he returns.", gear = true },
            { id = 23059, name = "Ring of the Dreadnaught", note = "Tier ring dropped by Kel'Thuzad in Naxxramas", blurb = "The necromancer who spread the plague and summoned Archimonde. While the phylactery lasts, he returns.", gear = true },
            { id = 23064, name = "Ring of the Dreamwalker", note = "Tier ring dropped by Kel'Thuzad in Naxxramas", blurb = "The necromancer who spread the plague and summoned Archimonde. While the phylactery lasts, he returns.", gear = true },
            { id = 23065, name = "Ring of the Earthshatterer", note = "Tier ring dropped by Kel'Thuzad in Naxxramas", blurb = "The necromancer who spread the plague and summoned Archimonde. While the phylactery lasts, he returns.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Kel%27Thuzad",
            "https://warcraft.wiki.gg/wiki/Ravages_of_the_Plague_(WC3_Human)",
            "https://warcraft.wiki.gg/wiki/The_Cult_of_the_Damned_(WC3_Human)",
            "https://warcraft.wiki.gg/wiki/The_Fall_of_Silvermoon_(WC3_Undead)",
            "https://warcraft.wiki.gg/wiki/The_Flight_from_Lordaeron_(WC3_Undead)",
            "https://warcraft.wiki.gg/wiki/War_of_the_Damned_(WC3_Undead)",
            "https://warcraft.wiki.gg/wiki/Road_to_Damnation",
            "https://warcraft.wiki.gg/wiki/Cycle_of_Hatred",
            "https://www.wowhead.com/classic/npc=15990",
        },
        confidence = "confirmed",
    },
    [15989] = {
        name = "Sapphiron",
        zone = "Naxxramas",
        coords = "",
        related = { 15990 },
        appearances = {
            {
                game = "TFT",
                campaign = "Legacy of the Damned (Undead)",
                missions = { "The Return to Northrend", "Into the Shadow Web Caverns" },
                role = "Blue dragon who guards a hoard of artifacts and fights Arthas and Anub'arak, then is raised as a frost wyrm and breaks the dwarves' gate to Azjol-Nerub",
            },
        },
        story = "You first fought Sapphiron in The Frozen Throne's Undead campaign, when the ancient blue dragon guarded a hoard of magical artifacts near the entrance to Azjol-Nerub in Northrend. "
             .. "Arthas and Anub'arak slew him for his treasure, and Arthas immediately raised his corpse as a massive frost wyrm—turning Sapphiron's icy fury against the dwarves guarding the subterranean gates.\n\n"
             .. "Strengthened by Arthas's dark necromancy, the undead wyrm was later stationed inside Kel'Thuzad's floating fortress. "
             .. "Today Sapphiron guards the Frostwyrm Lair of Naxxramas, standing as the final frozen barrier before Kel'Thuzad's inner chamber.",
        items = {
            { id = 23242, name = "Claw of the Frost Wyrm", note = "Drops from Sapphiron in Naxxramas.", blurb = "The blue dragon who fought Arthas and Anub'arak over his hoard, then was raised as a Scourge frost wyrm.", gear = true },
            { id = 23050, name = "Cloak of the Necropolis", note = "Drops from Sapphiron in Naxxramas.", blurb = "The blue dragon who fought Arthas and Anub'arak over his hoard, then was raised as a Scourge frost wyrm.", gear = true },
            { id = 23047, name = "Eye of the Dead", note = "Drops from Sapphiron in Naxxramas.", blurb = "The blue dragon who fought Arthas and Anub'arak over his hoard, then was raised as a Scourge frost wyrm.", gear = true },
            { id = 23040, name = "Glyph of Deflection", note = "Drops from Sapphiron in Naxxramas.", blurb = "The blue dragon who fought Arthas and Anub'arak over his hoard, then was raised as a Scourge frost wyrm.", gear = true },
            { id = 23049, name = "Sapphiron's Left Eye", note = "Drops from Sapphiron in Naxxramas.", blurb = "The blue dragon who fought Arthas and Anub'arak over his hoard, then was raised as a Scourge frost wyrm.", gear = true },
            { id = 23048, name = "Sapphiron's Right Eye", note = "Drops from Sapphiron in Naxxramas.", blurb = "The blue dragon who fought Arthas and Anub'arak over his hoard, then was raised as a Scourge frost wyrm.", gear = true },
            { id = 23045, name = "Shroud of Dominion", note = "Drops from Sapphiron in Naxxramas.", blurb = "The blue dragon who fought Arthas and Anub'arak over his hoard, then was raised as a Scourge frost wyrm.", gear = true },
            { id = 23041, name = "Slayer's Crest", note = "Drops from Sapphiron in Naxxramas.", blurb = "The blue dragon who fought Arthas and Anub'arak over his hoard, then was raised as a Scourge frost wyrm.", gear = true },
            { id = 23043, name = "The Face of Death (shield)", note = "Drops from Sapphiron in Naxxramas.", blurb = "The blue dragon who fought Arthas and Anub'arak over his hoard, then was raised as a Scourge frost wyrm.", gear = true },
            { id = 23046, name = "The Restrained Essence of Sapphiron", note = "Drops from Sapphiron in Naxxramas.", blurb = "The blue dragon who fought Arthas and Anub'arak over his hoard, then was raised as a Scourge frost wyrm.", gear = true },
            { id = 23549, name = "Fortitude of the Scourge", note = "Shoulder enchant drop from Sapphiron (Tank).", blurb = "The blue dragon who fought Arthas and Anub'arak over his hoard, then was raised as a Scourge frost wyrm.", gear = false },
            { id = 23548, name = "Might of the Scourge", note = "Shoulder enchant drop from Sapphiron (Physical dps).", blurb = "The blue dragon who fought Arthas and Anub'arak over his hoard, then was raised as a Scourge frost wyrm.", gear = false },
            { id = 23545, name = "Power of the Scourge", note = "Shoulder enchant drop from Sapphiron (Caster).", blurb = "The blue dragon who fought Arthas and Anub'arak over his hoard, then was raised as a Scourge frost wyrm.", gear = false },
            { id = 23547, name = "Resilience of the Scourge", note = "Shoulder enchant drop from Sapphiron (Healer).", blurb = "The blue dragon who fought Arthas and Anub'arak over his hoard, then was raised as a Scourge frost wyrm.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Sapphiron",
            "https://warcraft.wiki.gg/wiki/The_Return_to_Northrend_(WC3_Undead)",
            "https://warcraft.wiki.gg/wiki/Into_the_Shadow_Web_Caverns_(WC3_Undead)",
            "https://www.wowhead.com/classic/npc=15989",
        },
        confidence = "confirmed",
    },
    [16063] = {
        name = "Sir Zeliek",
        zone = "Naxxramas",
        coords = "",
        related = { 15990 },
        appearances = {
            {
                game = "FK",
                campaign = "Forsaken Kingdom (Undead)",
                missions = { "War of the Damned" },
                role = "Scourge death knight and former paladin who fights Garek, Anya and Leonid inside Naxxramas and prays for the Light to destroy him so he is freed from his master (Warcraft III: Reforged only)",
            },
        },
        story = "In Warcraft III: Reforged's Forsaken Kingdom campaign, Sir Zeliek fought Garek Bandarion, Dark Ranger Anya, and Leonid Barthalomew inside Naxxramas—pleading for the Light to destroy him so he could finally escape his master's chains. "
             .. "Once a paladin of the Silver Hand so devout that the Holy Light still answers him in undeath, Zeliek kept his mind and conscience intact even as Kel'Thuzad seized control of his body.\n\n"
             .. "Though the Forsaken strike team cut him down, Leonid knew the Scourge would simply raise him again. "
             .. "Today the tragic horseman stands watch in the Military Quarter of Naxxramas above Stratholme, warning intruders to flee before his own cursed blade is forced to strike them down.",
        items = {
            { id = 22811, name = "Soulstring", note = "Drops from the Four Horsemen in Naxxramas, including Zeliek", blurb = "Paladin of the Silver Hand turned Horseman of Naxxramas, who keeps his morals but is forced to slay what he held dear.", gear = true },
            { id = 22691, name = "Corrupted Ashbringer", note = "Drops from the Four Horsemen in Naxxramas, including Zeliek", blurb = "Paladin of the Silver Hand turned Horseman of Naxxramas, who keeps his morals but is forced to slay what he held dear.", gear = true },
            { id = 23071, name = "Leggings of Apocalypse", note = "Drops from the Four Horsemen in Naxxramas, including Zeliek", blurb = "Paladin of the Silver Hand turned Horseman of Naxxramas, who keeps his morals but is forced to slay what he held dear.", gear = true },
            { id = 22809, name = "Maul of the Redeemed Crusader", note = "Drops from the Four Horsemen in Naxxramas, including Zeliek", blurb = "Paladin of the Silver Hand turned Horseman of Naxxramas, who keeps his morals but is forced to slay what he held dear.", gear = true },
            { id = 23025, name = "Seal of the Damned", note = "Drops from the Four Horsemen in Naxxramas, including Zeliek", blurb = "Paladin of the Silver Hand turned Horseman of Naxxramas, who keeps his morals but is forced to slay what he held dear.", gear = true },
            { id = 23027, name = "Warmth of Forgiveness", note = "Drops from the Four Horsemen in Naxxramas, including Zeliek", blurb = "Paladin of the Silver Hand turned Horseman of Naxxramas, who keeps his morals but is forced to slay what he held dear.", gear = true },
            { id = 22349, name = "Desecrated Breastplate", note = "Tier 3 token that drops from the Four Horsemen, including Zeliek", blurb = "Paladin of the Silver Hand turned Horseman of Naxxramas, who keeps his morals but is forced to slay what he held dear.", gear = false },
            { id = 22351, name = "Desecrated Robe", note = "Tier 3 token that drops from the Four Horsemen, including Zeliek", blurb = "Paladin of the Silver Hand turned Horseman of Naxxramas, who keeps his morals but is forced to slay what he held dear.", gear = false },
            { id = 22350, name = "Desecrated Tunic", note = "Tier 3 token that drops from the Four Horsemen, including Zeliek", blurb = "Paladin of the Silver Hand turned Horseman of Naxxramas, who keeps his morals but is forced to slay what he held dear.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Sir_Zeliek",
            "https://warcraft.wiki.gg/wiki/War_of_the_Damned_(WC3_Undead)",
            "https://www.wowhead.com/classic/npc=16063",
        },
        confidence = "confirmed",
    },
    -- ===================================================================== Ruins of Ahn'Qiraj
    [15341] = {
        name = "General Rajaxx",
        zone = "Ruins of Ahn'Qiraj",
        coords = "",
        appearances = {
            {
                game = "BOOK",
                campaign = "The War of the Shifting Sands",
                missions = {},
                role = "Commands the qiraji and silithid against the night elves, clashes with Fandral and Valstann Staghelm and personally kills Valstann",
            },
        },
        story = "A thousand years before the Third War, General Rajaxx was the ruthless insectoid commander who led the qiraji and silithid swarms against the night elves in Silithus (told in the short story The War of the Shifting Sands). "
             .. "In the heat of that desperate war, he clashed with Archdruid Fandral Staghelm and tore Fandral's own son, Valstann, in two with his claws—before the dragons finally sealed his legions behind the Scarab Wall.\n\n"
             .. "With the barrier broken at last, Rajaxx commands the front lines inside the Ruins of Ahn'Qiraj. "
             .. "Adventurers who push into the sands must survive seven relentless waves of his officers and swarms before facing the butcher of Valstann himself.",
        items = {
            { id = 21492, name = "Manslayer of the Qiraji", note = "Dropped by General Rajaxx in the Ruins of Ahn'Qiraj (named drop)", blurb = "In The War of the Shifting Sands he leads the qiraji and silithid against the night elves and kills Valstann Staghelm.", gear = true },
            { id = 21493, name = "Boots of the Vanguard", note = "Dropped by General Rajaxx in the Ruins of Ahn'Qiraj (named drop)", blurb = "In The War of the Shifting Sands he leads the qiraji and silithid against the night elves and kills Valstann Staghelm.", gear = true },
            { id = 21497, name = "Boots of the Qiraji General", note = "Dropped by General Rajaxx in the Ruins of Ahn'Qiraj (named drop)", blurb = "In The War of the Shifting Sands he leads the qiraji and silithid against the night elves and kills Valstann Staghelm.", gear = true },
            { id = 21495, name = "Legplates of the Qiraji Command", note = "Dropped by General Rajaxx in the Ruins of Ahn'Qiraj (named drop)", blurb = "In The War of the Shifting Sands he leads the qiraji and silithid against the night elves and kills Valstann Staghelm.", gear = true },
            { id = 21496, name = "Bracers of Qiraji Command", note = "Dropped by General Rajaxx in the Ruins of Ahn'Qiraj (named drop)", blurb = "In The War of the Shifting Sands he leads the qiraji and silithid against the night elves and kills Valstann Staghelm.", gear = true },
            { id = 21494, name = "Southwind's Grasp", note = "Dropped by General Rajaxx in the Ruins of Ahn'Qiraj (named drop)", blurb = "In The War of the Shifting Sands he leads the qiraji and silithid against the night elves and kills Valstann Staghelm.", gear = true },
            { id = 20888, name = "Qiraji Ceremonial Ring", note = "Cenarion Circle token in Rajaxx's loot table; also drops from all AQ bosses", blurb = "In The War of the Shifting Sands he leads the qiraji and silithid against the night elves and kills Valstann Staghelm.", gear = false },
            { id = 20884, name = "Qiraji Magisterial Ring", note = "Cenarion Circle token in Rajaxx's loot table; also drops from all AQ bosses", blurb = "In The War of the Shifting Sands he leads the qiraji and silithid against the night elves and kills Valstann Staghelm.", gear = false },
            { id = 20885, name = "Qiraji Martial Drape", note = "Cenarion Circle token in Rajaxx's loot table; drops from Kurinnaxx, Rajaxx, Buru and Ayamiss", blurb = "In The War of the Shifting Sands he leads the qiraji and silithid against the night elves and kills Valstann Staghelm.", gear = false },
            { id = 20889, name = "Qiraji Regal Drape", note = "Cenarion Circle token in Rajaxx's loot table; drops from Kurinnaxx, Rajaxx, Buru and Ayamiss", blurb = "In The War of the Shifting Sands he leads the qiraji and silithid against the night elves and kills Valstann Staghelm.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/General_Rajaxx",
            "https://warcraft.wiki.gg/wiki/The_War_of_the_Shifting_Sands_(short_story)",
            "https://www.wowhead.com/classic/npc=15341",
        },
        confidence = "confirmed",
    },
    -- ===================================================================== Upper Blackrock Spire
    [10429] = {
        name = "Warchief Rend Blackhand",
        zone = "Upper Blackrock Spire",
        coords = "",
        related = { 11583, 10162 },
        appearances = {
            {
                game = "BOOK",
                campaign = "Tides of Darkness",
                missions = { "Chapter 11" },
                role = "Lieutenant to Warchief Orgrim Doomhammer; he and his brother Maim question Orgrim's orders but never disobey them",
            },
            {
                game = "BOOK",
                campaign = "Beyond the Dark Portal",
                missions = { "Chapter 8" },
                role = "Laughs off Teron Gorefiend's request to rejoin Ner'zhul's Horde, then falls under Nefarian's command when the dragon arrives at Blackrock Spire",
            },
        },
        story = "During the Second War (in the novel Tides of Darkness), Rend Blackhand and his brother Maim served as proud, resentful lieutenants under Warchief Orgrim Doomhammer—never forgiving him for killing their father and blaming him when the Horde fell. "
             .. "After the war, they seized Blackrock Mountain to build a Dark Horde of their own, laughing off Teron Gorefiend's plea to rejoin Ner'zhul in Beyond the Dark Portal—only to bend the knee when the black dragon Nefarian arrived and took command of Blackrock Spire.\n\n"
             .. "Now styling himself Warchief of the True Horde, Rend holds court in the arena of Upper Blackrock Spire, dreaming of overthrowing Thrall and riding the chromatic drake Gyth into battle against any heroes who dare challenge his throne.",
        items = {
            { id = 12630, name = "Head of Rend Blackhand", note = "Drops from Rend Blackhand in Upper Blackrock Spire", blurb = "His head: the Blackhand brother who declared himself Warchief, then fell under Nefarian's command.", gear = false },
            { id = 12583, name = "Blackhand Doomsaw", note = "Drops from Rend Blackhand in Upper Blackrock Spire", blurb = "In the novel Beyond the Dark Portal he refuses to rejoin Ner'zhul's Horde, then falls under Nefarian's command.", gear = true },
            { id = 12940, name = "Dal'Rend's Sacred Charge", note = "Drops from Rend Blackhand in Upper Blackrock Spire", blurb = "In the novel Beyond the Dark Portal he refuses to rejoin Ner'zhul's Horde, then falls under Nefarian's command.", gear = true },
            { id = 12939, name = "Dal'Rend's Tribal Guardian", note = "Drops from Rend Blackhand in Upper Blackrock Spire", blurb = "In the novel Beyond the Dark Portal he refuses to rejoin Ner'zhul's Horde, then falls under Nefarian's command.", gear = true },
            { id = 18987, name = "Blackhand's Command", note = "Letter from Rend Blackhand, carried by the Scarshield Quartermaster at Blackrock Spire", blurb = "His command: the Blackhand brother who refused Ner'zhul's Horde and later fell under Nefarian's command.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Dal%27rend_Blackhand",
            "https://warcraft.wiki.gg/wiki/Tides_of_Darkness",
            "https://warcraft.wiki.gg/wiki/Beyond_the_Dark_Portal",
            "https://www.wowhead.com/classic/npc=10429/warchief-rend-blackhand",
        },
        confidence = "confirmed",
    },
    [10162] = {
        name = "Lord Victor Nefarius",
        zone = "Upper Blackrock Spire",
        coords = "",
        alsoIn = { "Blackwing Lair" },
        related = { 10184 },
        appearances = {
            {
                game = "BOOK",
                campaign = "Beyond the Dark Portal",
                missions = { "Chapter 8" },
                role = "Human guise of the dragon Nefarian, who is sent by Deathwing to Blackrock Spire and takes command of the Blackhand brothers",
            },
        },
        story = "Right after the Second War, in the novel Beyond the Dark Portal, Deathwing ordered his eldest son Nefarian—wearing the suave human disguise of Lord Victor Nefarius—to seize control of the Blackrock orcs inside Blackrock Spire. "
             .. "Walking straight into the mountain fortress, Nefarius bent the Blackhand brothers, Rend and Maim, to his will and turned the remnants of the Old Horde into his private army.\n\n"
             .. "Today, known as the Lord of Blackrock, Nefarius watches from the high halls of Upper Blackrock Spire—holding the Blackrock orcs and their ogre allies firmly under his thumb while darker experiments unfold in the lair above.",
        items = {
            { id = 21142, name = "From the Desk of Lord Victor Nefarius", note = "Letter he wrote, dropped by Nefarian if he dies more than five hours into the Scepter quest", blurb = "A letter in the human guise of Nefarian, who took command of the Blackhand brothers in Beyond the Dark Portal.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Nefarian",
            "https://warcraft.wiki.gg/wiki/Beyond_the_Dark_Portal",
            "https://www.wowhead.com/classic/npc=10162/lord-victor-nefarius",
        },
        confidence = "confirmed",
    },
    -- ===================================================================== Blackwing Lair
    [11583] = {
        name = "Nefarian",
        zone = "Blackwing Lair",
        coords = "",
        alsoIn = { "Upper Blackrock Spire" },
        related = { 10162, 10184 },
        appearances = {
            {
                game = "BOOK",
                campaign = "Beyond the Dark Portal",
                missions = { "Chapter 8" },
                role = "Sent by Deathwing with his sister Onyxia to secure the Blackrock orcs as a new force; he arrives at Blackrock Spire and takes command of the Blackhand brothers",
            },
        },
        story = "In the novel Beyond the Dark Portal, set right after the Second War, Deathwing sent his eldest son Nefarian—alongside his sister Onyxia—to claim the Blackrock orcs of Blackrock Spire as a new army for the black dragonflight. "
             .. "Taking command of Rend and Maim Blackhand, Nefarian forged the Dark Horde and began horrific experiments with the blood of every dragonflight to create his twisted chromatic dragons.\n\n"
             .. "Now ruling from the summit of Blackrock Mountain inside Blackwing Lair, Nefarian has enslaved the noble red dragon Vaelastrasz—forcing him to fight the very heroes who climb the spire to bring the black dragon down.",
        items = {
            { id = 19002, name = "Head of Nefarian", note = "Drops from Nefarian in Blackwing Lair (Horde version)", blurb = "His head: Deathwing's eldest son, who took command of Rend and Maim Blackhand in Beyond the Dark Portal.", gear = false },
            { id = 19003, name = "Head of Nefarian", note = "Drops from Nefarian in Blackwing Lair (Alliance version)", blurb = "His head: Deathwing's eldest son, who took command of Rend and Maim Blackhand in Beyond the Dark Portal.", gear = false },
            { id = 21138, name = "Red Scepter Shard", note = "Drops from Nefarian in Blackwing Lair if he dies within five hours of the raid start", blurb = "In the novel Beyond the Dark Portal Deathwing sends him to Blackrock Spire, where he commands the Blackhand brothers.", gear = false },
            { id = 21142, name = "From the Desk of Lord Victor Nefarius", note = "Drops from Nefarian in Blackwing Lair if he dies more than five hours in", blurb = "In the novel Beyond the Dark Portal Deathwing sends him to Blackrock Spire, where he commands the Blackhand brothers.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Nefarian",
            "https://warcraft.wiki.gg/wiki/Beyond_the_Dark_Portal",
            "https://www.wowhead.com/classic/npc=11583/nefarian",
        },
        confidence = "confirmed",
    },
    -- ===================================================================== Onyxia's Lair
    [10184] = {
        name = "Onyxia",
        zone = "Onyxia's Lair",
        coords = "",
        related = { 1749 },
        appearances = {
            {
                game = "BOOK",
                campaign = "Beyond the Dark Portal",
                missions = { "Chapter 8" },
                role = "Ordered by Deathwing, together with her brother Nefarian, to secure the Blackrock orcs of Blackrock Spire as their new force",
            },
            {
                game = "BOOK",
                campaign = "Visage Day",
                missions = {},
                role = "Tells the young bronze dragon Chronormu that a mortal visage is a tool to control mortals, then attends his Visage Day ceremony at Wyrmrest Temple",
            },
        },
        story = "Right after the Second War, in the novel Beyond the Dark Portal, Deathwing tasked his daughter Onyxia and her brother Nefarian with seizing control of the Blackrock orcs inside Blackrock Spire. "
             .. "While Nefarian claimed the mountain, Onyxia chose subtler prey—slipping into Stormwind's court in human guise as Lady Katrana Prestor, seeing mortal forms as nothing more than a tool for hunting and control (as she tells Chronormu in Visage Day).\n\n"
             .. "Between trips to Blackrock Mountain and her schemes in Stormwind Keep, the broodmother of the black dragonflight keeps her true sanctuary in a fiery cavern beneath Dustwallow Marsh's Dragonmurk. "
             .. "There she guards the eggs of her new brood, ready to incinerate anyone who uncovers her disguise and dares enter Onyxia's Lair.",
        items = {
            { id = 18423, name = "Head of Onyxia", note = "Drops from Onyxia in Onyxia's Lair (Alliance version)", blurb = "Her head: Deathwing's daughter, sent with Nefarian to secure the Blackrock orcs in Beyond the Dark Portal.", gear = false },
            { id = 18422, name = "Head of Onyxia", note = "Drops from Onyxia in Onyxia's Lair (Horde version)", blurb = "Her head: Deathwing's daughter, sent with Nefarian to secure the Blackrock orcs in Beyond the Dark Portal.", gear = false },
            { id = 17966, name = "Onyxia Hide Backpack", note = "Drops from Onyxia in Onyxia's Lair", blurb = "In the novel Beyond the Dark Portal Deathwing sends her and Nefarian to secure the Blackrock orcs as his new force.", gear = false },
            { id = 18705, name = "Mature Black Dragon Sinew", note = "Drops from Onyxia in Onyxia's Lair (Classic)", blurb = "In the novel Beyond the Dark Portal Deathwing sends her and Nefarian to secure the Blackrock orcs as his new force.", gear = false },
            { id = 21108, name = "Draconic for Dummies", note = "Drops from Onyxia in Onyxia's Lair", blurb = "In the novel Beyond the Dark Portal Deathwing sends her and Nefarian to secure the Blackrock orcs as his new force.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Onyxia",
            "https://warcraft.wiki.gg/wiki/Beyond_the_Dark_Portal",
            "https://warcraft.wiki.gg/wiki/Visage_Day_(short_story)",
            "https://www.wowhead.com/classic/npc=10184/onyxia",
        },
        confidence = "confirmed",
    },
    -- ===================================================================== Blackrock Depths
    [8929] = {
        name = "Princess Moira Bronzebeard",
        zone = "Blackrock Depths",
        coords = "",
        related = { 2784 },
        appearances = {
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Returns to Ironforge with her infant son to claim the throne, and is spared by Varian Wrynn when Anduin pleads for her life",
            },
            {
                game = "BOOK",
                campaign = "Fire and Iron",
                missions = {},
                role = "Plans to reforge the Hammer of the High King as a symbol of dwarven unity, but is outmaneuvered when Kurdran Wildhammer smashes the Wildhammer piece",
            },
            {
                game = "BOOK",
                campaign = "War Crimes",
                missions = { "Chapter 1", "Chapter 30" },
                role = "Travels to Pandaria for Garrosh Hellscream's trial, where a vision shows how Varian almost executed her",
            },
            {
                game = "BOOK",
                campaign = "The Lilac and the Stone",
                missions = {},
                role = "Broods over dwarven politics and her son Dagran's future in Shadowforge City, and tells him the time for learning is over",
            },
        },
        story = "Princess Moira Bronzebeard is the only daughter and heir of King Magni Bronzebeard of Ironforge. "
             .. "While riding south to aid Lakeshire, she was captured in the Burning Steppes by Dark Iron dwarves and carried off to Shadowforge City—where, to her father's horror, she fell in love with Emperor Dagran Thaurissan.\n\n"
             .. "When Alliance forces sent by Magni storm Blackrock Depths and slay Dagran, Moira refuses to return home, revealing she carries the Emperor's child. "
             .. "Deep inside Shadowforge City, she stands fiercely at Thaurissan's side, caught between the mountain kingdom she left and the Dark Iron throne she has made her own.",
        items = {
            { id = 12545, name = "Eye of Orgrimmar", note = "Quest reward from The Princess Saved?, given by Moira (ends at Thrall)", blurb = "In the novel The Shattering she returns to Ironforge with her infant son to claim the throne; Varian spares her.", gear = true },
            { id = 12548, name = "Magni's Will", note = "Quest reward from The Princess's Surprise, given by Moira (ends at King Magni)", blurb = "In the novel The Shattering she returns to Ironforge with her infant son to claim the throne; Varian spares her.", gear = true },
            { id = 12543, name = "Songstone of Ironforge", note = "Quest reward from The Princess's Surprise, given by Moira (ends at King Magni)", blurb = "In the novel The Shattering she returns to Ironforge with her infant son to claim the throne; Varian spares her.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Moira_Thaurissan",
            "https://warcraft.wiki.gg/wiki/The_Shattering:_Prelude_to_Cataclysm",
            "https://warcraft.wiki.gg/wiki/Fire_and_Iron",
            "https://warcraft.wiki.gg/wiki/War_Crimes",
            "https://warcraft.wiki.gg/wiki/The_Lilac_and_the_Stone",
            "https://www.wowhead.com/classic/npc=8929/princess-moira-bronzebeard",
        },
        confidence = "confirmed",
    },
    -- ===================================================================== Scholomance
    [10508] = {
        name = "Ras Frostwhisper",
        zone = "Scholomance",
        coords = "",
        appearances = {
            {
                game = "WC3",
                campaign = "The Scourge of Lordaeron (Human)",
                missions = { "March of the Scourge" },
                role = "Enemy lich hero among the Scourge commanders in the assault on Hearthglen (Warcraft III: Reforged only)",
            },
            {
                game = "FK",
                campaign = "The Last Days of Lordaeron (Human)",
                missions = { "Siege" },
                role = "Boss: leads cultists out of Andorhal against the Lordaeron bases and is cornered by Garek Bandarion and the Silver Hand before he teleports away to Stratholme",
            },
            {
                game = "FK",
                campaign = "The Last Days of Lordaeron (Human)",
                missions = { "Vengeance" },
                role = "Boss: raised as a lich in the Stratholme slaughterhouse, then defeated by Garek Bandarion and Ilastar Songbreeze",
            },
        },
        story = "You fought Ras Frostwhisper across both Warcraft III: Reforged's Human campaign—where he can appear among the Scourge liches assaulting Hearthglen—and the Forsaken Kingdom prologue. "
             .. "Once a hedge mage from Stromgarde who joined the Cult of the Damned early, he led cultists out of Andorhal until Garek Bandarion cornered him; fleeing to Stratholme, Ras slit his own throat to be reborn as a lich, swearing vengeance even as Garek and Ilastar Songbreeze struck him down.\n\n"
             .. "Restored by his master's power, Kel'Thuzad's favored pupil now oversees the dark necromancy academy of Scholomance in the Western Plaguelands, twisting living and dead alike to the will of the Scourge.",
        items = {
            { id = 13626, name = "Human Head of Ras Frostwhisper", note = "Drops from Ras Frostwhisper (Classic)", blurb = "His head: the Cult of the Damned mage who led cultists out of Andorhal before teleporting away to Stratholme.", gear = false },
            { id = 13624, name = "Soulbound Keepsake", note = "Used on Ras in The Lich, Ras Frostwhisper (Classic)", blurb = "Cult of the Damned mage who rose as a lich; he led the cultists out of Andorhal until Garek Bandarion cornered him.", gear = false },
            { id = 13585, name = "Keepsake of Remembrance", note = "Objective of Menethil's Gift and The Dying, Ras Frostwhisper", blurb = "Cult of the Damned mage who rose as a lich; he led the cultists out of Andorhal until Garek Bandarion cornered him.", gear = false },
            { id = 13314, name = "Alanna's Embrace", note = "Drops from Ras Frostwhisper (loot table)", blurb = "Cult of the Damned mage who rose as a lich; he led the cultists out of Andorhal until Garek Bandarion cornered him.", gear = true },
            { id = 14487, name = "Bonechill Hammer", note = "Drops from Ras Frostwhisper (loot table)", blurb = "Cult of the Damned mage who rose as a lich; he led the cultists out of Andorhal until Garek Bandarion cornered him.", gear = true },
            { id = 14525, name = "Boneclenched Gauntlets", note = "Drops from Ras Frostwhisper (loot table)", blurb = "Cult of the Damned mage who rose as a lich; he led the cultists out of Andorhal until Garek Bandarion cornered him.", gear = true },
            { id = 14503, name = "Death's Clutch", note = "Drops from Ras Frostwhisper (loot table)", blurb = "Cult of the Damned mage who rose as a lich; he led the cultists out of Andorhal until Garek Bandarion cornered him.", gear = true },
            { id = 14340, name = "Freezing Lich Robes", note = "Drops from Ras Frostwhisper (loot table)", blurb = "Cult of the Damned mage who rose as a lich; he led the cultists out of Andorhal until Garek Bandarion cornered him.", gear = true },
            { id = 14502, name = "Frostbite Girdle", note = "Drops from Ras Frostwhisper (loot table)", blurb = "Cult of the Damned mage who rose as a lich; he led the cultists out of Andorhal until Garek Bandarion cornered him.", gear = true },
            { id = 13952, name = "Iceblade Hacker", note = "Drops from Ras Frostwhisper (loot table)", blurb = "Cult of the Damned mage who rose as a lich; he led the cultists out of Andorhal until Garek Bandarion cornered him.", gear = true },
            { id = 18696, name = "Intricately Runed Shield", note = "Drops from Ras Frostwhisper (loot table)", blurb = "Cult of the Damned mage who rose as a lich; he led the cultists out of Andorhal until Garek Bandarion cornered him.", gear = true },
            { id = 14522, name = "Maelstrom Leggings", note = "Drops from Ras Frostwhisper (loot table)", blurb = "Cult of the Damned mage who rose as a lich; he led the cultists out of Andorhal until Garek Bandarion cornered him.", gear = true },
            { id = 16689, name = "Magister's Mantle", note = "Drops from Ras Frostwhisper (loot table)", blurb = "Cult of the Damned mage who rose as a lich; he led the cultists out of Andorhal until Garek Bandarion cornered him.", gear = true },
            { id = 18694, name = "Shadowy Mail Greaves", note = "Drops from Ras Frostwhisper (loot table)", blurb = "Cult of the Damned mage who rose as a lich; he led the cultists out of Andorhal until Garek Bandarion cornered him.", gear = true },
            { id = 18693, name = "Shivery Handwraps", note = "Drops from Ras Frostwhisper (loot table)", blurb = "Cult of the Damned mage who rose as a lich; he led the cultists out of Andorhal until Garek Bandarion cornered him.", gear = true },
            { id = 18695, name = "Spellbound Tome", note = "Drops from Ras Frostwhisper (loot table)", blurb = "Cult of the Damned mage who rose as a lich; he led the cultists out of Andorhal until Garek Bandarion cornered him.", gear = true },
            { id = 13521, name = "Recipe: Flask of Supreme Power", note = "Drops from Ras Frostwhisper (loot table)", blurb = "Cult of the Damned mage who rose as a lich; he led the cultists out of Andorhal until Garek Bandarion cornered him.", gear = false },
            { id = 273112, name = "Blueprint: Alchemy Laboratory", note = "Drops from Ras Frostwhisper in Scholomance (WoW Forever only)", blurb = "Kel'Thuzad's favored pupil, a lich who oversees the necromancy school of Scholomance.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Ras_Frostwhisper",
            "https://warcraft.wiki.gg/wiki/Siege_(WC3_Human)",
            "https://warcraft.wiki.gg/wiki/Vengeance_(WC3_Human)",
            "https://www.wowhead.com/classic/npc=10508/ras-frostwhisper",
        },
        confidence = "confirmed",
    },
    -- ===================================================================== Stratholme
    [10439] = {
        name = "Ramstein the Gorger",
        zone = "Stratholme",
        coords = "",
        related = { 10440 },
        appearances = {
            {
                game = "FK",
                campaign = "The Last Days of Lordaeron (Human)",
                missions = { "Vengeance" },
                role = "Scourge abomination who stands among the undead forces in Stratholme as Garek Bandarion and Ilastar Songbreeze hunt Baron Rivendare",
            },
        },
        story = "The towering abomination guarding Slaughter Square in Stratholme is the very monster that killed Nathanos Marris in life. "
             .. "Stitched together from countless corpses and responsible for the deaths of thousands, Ramstein the Gorger was already stalking Stratholme's burning streets in Warcraft III: Reforged's Forsaken Kingdom campaign when Garek Bandarion and Ilastar Songbreeze came hunting Baron Rivendare.\n\n"
             .. "After Nathanos rose as the Forsaken champion Nathanos Blightcaller, he hunted Ramstein across the Plaguelands for months until the brute fled behind Stratholme's walls. "
             .. "Today Ramstein still waits in the city's slaughterhouse, standing between invading heroes and Baron Rivendare's sanctum.",
        items = {
            { id = 15880, name = "Head of Ramstein the Gorger", note = "Ramstein's own head, linked to the Ramstein (quest).", blurb = "His head: the abomination who stood among the Scourge forces in Stratholme as Garek hunted Baron Rivendare.", gear = false },
            { id = 13515, name = "Ramstein's Lightning Bolts", note = "Drops from Ramstein, listed in his loot table.", blurb = "Stitched Scourge abomination who stands among the undead in Stratholme as Garek Bandarion hunts Baron Rivendare.", gear = true },
            { id = 13372, name = "Slavedriver's Cane", note = "Drops from Ramstein the Gorger in Stratholme.", blurb = "Stitched Scourge abomination who stands among the undead in Stratholme as Garek Bandarion hunts Baron Rivendare.", gear = true },
            { id = 13375, name = "Crest of Retribution", note = "Drops from Ramstein the Gorger in Stratholme.", blurb = "Stitched Scourge abomination who stands among the undead in Stratholme as Garek Bandarion hunts Baron Rivendare.", gear = true },
            { id = 18723, name = "Animated Chain Necklace", note = "Drops from Ramstein the Gorger in Stratholme.", blurb = "Stitched Scourge abomination who stands among the undead in Stratholme as Garek Bandarion hunts Baron Rivendare.", gear = true },
            { id = 13374, name = "Soulstealer Mantle", note = "Drops from Ramstein the Gorger in Stratholme.", blurb = "Stitched Scourge abomination who stands among the undead in Stratholme as Garek Bandarion hunts Baron Rivendare.", gear = true },
            { id = 13373, name = "Band of Flesh", note = "Drops from Ramstein the Gorger in Stratholme.", blurb = "Stitched Scourge abomination who stands among the undead in Stratholme as Garek Bandarion hunts Baron Rivendare.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Ramstein_the_Gorger",
            "https://warcraft.wiki.gg/wiki/Vengeance_(WC3_Human)",
        },
        confidence = "confirmed",
    },

    [10440] = {
        name = "Baron Rivendare",
        zone = "Stratholme",
        coords = "",
        related = { 10508 },
        appearances = {
            {
                game = "FK",
                campaign = "The Last Days of Lordaeron (Human)",
                missions = { "Treachery", "Vengeance" },
                role = "Boss: reveals himself as a Cult of the Damned traitor in the Capital City sewers and raises captives as ghouls (Treachery); is killed by Garek Bandarion in his Stratholme slaughterhouse (Vengeance)",
            },
            {
                game = "FK",
                campaign = "Forsaken Kingdom (Undead)",
                missions = { "War of the Damned" },
                role = "Boss: Kel'Thuzad's champion in Naxxramas, who fights Garek Bandarion, Anya and Leonid Barthalomew and is raised again",
            },
        },
        story = "Before Stratholme burned, Baron Titus Rivendare was a wealthy landowner and close friend of Kel'Thuzad—who drew him into the Cult of the Damned. "
             .. "In Warcraft III: Reforged's Forsaken Kingdom campaign, he revealed himself as a traitor torturing prisoners beneath Capital City before Garek Bandarion cut him down in his Stratholme slaughterhouse; raised as a death knight, he later fought Garek, Anya, and Leonid again as Kel'Thuzad's champion inside Naxxramas.\n\n"
             .. "Bound forever to the Lich King's service, Baron Rivendare now commands the Scourge forces holding the burning ruins of Stratholme against the Scarlet Crusade and coordinating the undead war across the Plaguelands.",
        items = {
            { id = 13335, name = "Deathcharger's Reins", note = "Drops from Baron Rivendare in Stratholme (Classic)", blurb = "Cult of the Damned traitor who tortured captive soldiers in the Capital City sewers; Garek kills him in Stratholme.", gear = false },
            { id = 13505, name = "Runeblade of Baron Rivendare", note = "Drops from Baron Rivendare in Stratholme (Classic)", blurb = "Cult of the Damned traitor who tortured captive soldiers in the Capital City sewers; Garek kills him in Stratholme.", gear = true },
            { id = 13251, name = "Head of Baron Rivendare", note = "Drops from Baron Rivendare; objective of the quest Above and Beyond", blurb = "His head: the cult champion killed by Garek Bandarion in his Stratholme slaughterhouse.", gear = false },
            { id = 13368, name = "Bonescraper", note = "Drops from Baron Rivendare in Stratholme (Classic)", blurb = "Cult of the Damned traitor who tortured captive soldiers in the Capital City sewers; Garek kills him in Stratholme.", gear = true },
            { id = 13340, name = "Cape of the Black Baron", note = "Drops from Baron Rivendare in Stratholme (Classic)", blurb = "Cult of the Damned traitor who tortured captive soldiers in the Capital City sewers; Garek kills him in Stratholme.", gear = true },
            { id = 13344, name = "Dracorian Gauntlets", note = "Drops from Baron Rivendare in Stratholme (Classic)", blurb = "Cult of the Damned traitor who tortured captive soldiers in the Capital City sewers; Garek kills him in Stratholme.", gear = true },
            { id = 22411, name = "Helm of the Executioner", note = "Drops from Baron Rivendare in Stratholme (Classic)", blurb = "Cult of the Damned traitor who tortured captive soldiers in the Capital City sewers; Garek kills him in Stratholme.", gear = true },
            { id = 22410, name = "Gauntlets of Deftness", note = "Drops from Baron Rivendare in Stratholme (Classic)", blurb = "Cult of the Damned traitor who tortured captive soldiers in the Capital City sewers; Garek kills him in Stratholme.", gear = true },
            { id = 22408, name = "Ritssyn's Wand of Bad Mojo", note = "Drops from Baron Rivendare in Stratholme (Classic)", blurb = "Cult of the Damned traitor who tortured captive soldiers in the Capital City sewers; Garek kills him in Stratholme.", gear = true },
            { id = 13346, name = "Robes of the Exalted", note = "Drops from Baron Rivendare in Stratholme (Classic)", blurb = "Cult of the Damned traitor who tortured captive soldiers in the Capital City sewers; Garek kills him in Stratholme.", gear = true },
            { id = 13349, name = "Scepter of the Unholy", note = "Drops from Baron Rivendare in Stratholme (Classic)", blurb = "Cult of the Damned traitor who tortured captive soldiers in the Capital City sewers; Garek kills him in Stratholme.", gear = true },
            { id = 13345, name = "Seal of Rivendare", note = "Drops from Baron Rivendare in Stratholme (Classic)", blurb = "Cult of the Damned traitor who tortured captive soldiers in the Capital City sewers; Garek kills him in Stratholme.", gear = true },
            { id = 13361, name = "Skullforge Reaver", note = "Drops from Baron Rivendare in Stratholme (Classic)", blurb = "Cult of the Damned traitor who tortured captive soldiers in the Capital City sewers; Garek kills him in Stratholme.", gear = true },
            { id = 22412, name = "Thuzadin Mantle", note = "Drops from Baron Rivendare in Stratholme (Classic)", blurb = "Cult of the Damned traitor who tortured captive soldiers in the Capital City sewers; Garek kills him in Stratholme.", gear = true },
            { id = 22409, name = "Tunic of the Crescent Moon", note = "Drops from Baron Rivendare in Stratholme (Classic)", blurb = "Cult of the Damned traitor who tortured captive soldiers in the Capital City sewers; Garek kills him in Stratholme.", gear = true },
            { id = 16678, name = "Beaststalker's Pants", note = "Drops from Baron Rivendare in Stratholme (Dungeon Set 1)", blurb = "Cult of the Damned traitor who tortured captive soldiers in the Capital City sewers; Garek kills him in Stratholme.", gear = true },
            { id = 16694, name = "Devout Skirt", note = "Drops from Baron Rivendare in Stratholme (Dungeon Set 1)", blurb = "Cult of the Damned traitor who tortured captive soldiers in the Capital City sewers; Garek kills him in Stratholme.", gear = true },
            { id = 16699, name = "Dreadmist Leggings", note = "Drops from Baron Rivendare in Stratholme (Dungeon Set 1)", blurb = "Cult of the Damned traitor who tortured captive soldiers in the Capital City sewers; Garek kills him in Stratholme.", gear = true },
            { id = 16668, name = "Kilt of Elements", note = "Drops from Baron Rivendare in Stratholme (Dungeon Set 1)", blurb = "Cult of the Damned traitor who tortured captive soldiers in the Capital City sewers; Garek kills him in Stratholme.", gear = true },
            { id = 16732, name = "Legplates of Valor", note = "Drops from Baron Rivendare in Stratholme (Dungeon Set 1)", blurb = "Cult of the Damned traitor who tortured captive soldiers in the Capital City sewers; Garek kills him in Stratholme.", gear = true },
            { id = 16728, name = "Lightforge Legplates", note = "Drops from Baron Rivendare in Stratholme (Dungeon Set 1)", blurb = "Cult of the Damned traitor who tortured captive soldiers in the Capital City sewers; Garek kills him in Stratholme.", gear = true },
            { id = 16687, name = "Magister's Leggings", note = "Drops from Baron Rivendare in Stratholme (Dungeon Set 1)", blurb = "Cult of the Damned traitor who tortured captive soldiers in the Capital City sewers; Garek kills him in Stratholme.", gear = true },
            { id = 16709, name = "Shadowcraft Pants", note = "Drops from Baron Rivendare in Stratholme (Dungeon Set 1)", blurb = "Cult of the Damned traitor who tortured captive soldiers in the Capital City sewers; Garek kills him in Stratholme.", gear = true },
            { id = 16719, name = "Wildheart Kilt", note = "Drops from Baron Rivendare in Stratholme (Dungeon Set 1)", blurb = "Cult of the Damned traitor who tortured captive soldiers in the Capital City sewers; Garek kills him in Stratholme.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Baron_Rivendare",
            "https://warcraft.wiki.gg/wiki/Treachery_(WC3_Human)",
            "https://warcraft.wiki.gg/wiki/Vengeance_(WC3_Human)",
            "https://warcraft.wiki.gg/wiki/War_of_the_Damned_(WC3_Undead)",
            "https://www.wowhead.com/classic/npc=10440/baron-rivendare",
        },
        confidence = "confirmed",
    },
    [10813] = {
        name = "Balnazzar",
        zone = "Stratholme",
        coords = "",
        related = { 2425, 10181 },
        appearances = {
            {
                game = "TFT",
                campaign = "Legacy of the Damned (Undead)",
                missions = { "King Arthas", "The Flight from Lordaeron", "A Kingdom Divided", "A New Power in Lordaeron" },
                role = "Dreadlord villain: with his brothers he seizes the Capital City from Arthas and asks Sylvanas to join the coup; is the final enemy commander in A New Power in Lordaeron",
            },
        },
        story = "You knew Balnazzar from The Frozen Throne's Undead campaign as one of the three dreadlords who seized Lordaeron's capital after Arthas left for Northrend. "
             .. "When Sylvanas Windrunner rallied the Forsaken against him and ordered Varimathras to execute his own brother, the cunning nathrezim faked his death and slipped away into the shadows.\n\n"
             .. "Seizing the body of the fallen Silver Hand leader Saidan Dathrohan, Balnazzar infiltrated the Scarlet Crusade from within and bent its zealots to his will. "
             .. "Today he lurks inside the Scarlet Bastion of Stratholme, hiding behind Dathrohan's face while steering the Crusade's bloodiest campaigns.",
        items = {
            { id = 13348, name = "Demonshear", note = "Drops from Balnazzar in Stratholme (Classic)", blurb = "The dreadlord who seized Lordaeron's capital from Arthas with his brothers, then lost it to Sylvanas.", gear = true },
            { id = 13359, name = "Crown of Tyranny", note = "Drops from Balnazzar in Stratholme (Classic)", blurb = "The dreadlord who seized Lordaeron's capital from Arthas with his brothers, then lost it to Sylvanas.", gear = true },
            { id = 13353, name = "Book of the Dead", note = "Drops from Balnazzar in Stratholme (Classic)", blurb = "The dreadlord who seized Lordaeron's capital from Arthas with his brothers, then lost it to Sylvanas.", gear = true },
            { id = 13360, name = "Gift of the Elven Magi", note = "Drops from Balnazzar in Stratholme (Classic)", blurb = "The dreadlord who seized Lordaeron's capital from Arthas with his brothers, then lost it to Sylvanas.", gear = true },
            { id = 18718, name = "Grand Crusader's Helm", note = "Drops from Balnazzar in Stratholme (Classic)", blurb = "The dreadlord who seized Lordaeron's capital from Arthas with his brothers, then lost it to Sylvanas.", gear = true },
            { id = 18717, name = "Hammer of the Grand Crusader", note = "Drops from Balnazzar in Stratholme (Classic)", blurb = "The dreadlord who seized Lordaeron's capital from Arthas with his brothers, then lost it to Sylvanas.", gear = true },
            { id = 18720, name = "Shroud of the Nathrezim", note = "Drops from Balnazzar in Stratholme (Classic)", blurb = "The dreadlord who seized Lordaeron's capital from Arthas with his brothers, then lost it to Sylvanas.", gear = true },
            { id = 12103, name = "Star of Mystaria", note = "Classic drop from Balnazzar in Stratholme", blurb = "The dreadlord who seized Lordaeron's capital from Arthas with his brothers, then lost it to Sylvanas.", gear = true },
            { id = 13358, name = "Wyrmtongue Shoulders", note = "Drops from Balnazzar in Stratholme (Classic)", blurb = "The dreadlord who seized Lordaeron's capital from Arthas with his brothers, then lost it to Sylvanas.", gear = true },
            { id = 13369, name = "Fire Striders", note = "Drops from Balnazzar in Stratholme (Classic)", blurb = "The dreadlord who seized Lordaeron's capital from Arthas with his brothers, then lost it to Sylvanas.", gear = true },
            { id = 16725, name = "Lightforge Boots", note = "Drops from Balnazzar in Stratholme (Classic)", blurb = "The dreadlord who seized Lordaeron's capital from Arthas with his brothers, then lost it to Sylvanas.", gear = true },
            { id = 14512, name = "Pattern: Truefaith Vestments", note = "Drops from Balnazzar in Stratholme (Classic)", blurb = "The dreadlord who seized Lordaeron's capital from Arthas with his brothers, then lost it to Sylvanas.", gear = false },
            { id = 13520, name = "Recipe: Flask of Distilled Wisdom", note = "Non-soulbound copy drops from Balnazzar in Stratholme", blurb = "The dreadlord who seized Lordaeron's capital from Arthas with his brothers, then lost it to Sylvanas.", gear = false },
            { id = 13250, name = "Head of Balnazzar", note = "Drops from Balnazzar in Stratholme (Classic); starts the quest The Truth Comes Crashing Down", blurb = "His head: the dreadlord who seized Lordaeron's capital from Arthas with his brothers, then lost it to Sylvanas.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Balnazzar",
            "https://warcraft.wiki.gg/wiki/King_Arthas_(WC3_Undead)",
            "https://warcraft.wiki.gg/wiki/The_Flight_from_Lordaeron_(WC3_Undead)",
            "https://warcraft.wiki.gg/wiki/A_Kingdom_Divided_(WC3_Undead)",
            "https://warcraft.wiki.gg/wiki/A_New_Power_in_Lordaeron_(WC3_Undead)",
            "https://www.wowhead.com/classic/npc=10813/balnazzar",
        },
        confidence = "confirmed",
    },
    [10812] = {
        name = "Grand Crusader Dathrohan",
        zone = "Stratholme",
        coords = "",
        related = { 10813, 10435, 1855 },
        appearances = {
            {
                game = "BOOK",
                campaign = "Tides of Darkness",
                missions = {},
                role = "Lordaeron knight chosen by Archbishop Faol, with Uther, Tirion, Turalyon and Gavinrad, as one of the first Knights of the Silver Hand",
            },
            {
                game = "BOOK",
                campaign = "Of Blood and Honor",
                missions = { "Chapter 5", "Chapter 7" },
                role = "As Lord Commander he has his friend Tirion Fordring tried for treason after the orc Eitrigg is captured, and watches the planned execution in Stratholme",
            },
        },
        story = "Saidan Dathrohan was once one of the original five Knights of the Silver Hand—chosen by Archbishop Alonsus Faol alongside Uther, Tirion, Turalyon, and Gavinrad during the Second War (in the novel Tides of Darkness). "
             .. "As Lord Commander based in Stratholme (in Of Blood and Honor), he even had his old friend Tirion Fordring put on trial for treason over the orc Eitrigg.\n\n"
             .. "After the Third War tore Lordaeron apart, the dreadlord Balnazzar slew Dathrohan and possessed his body to hijack the Scarlet Crusade from the top. "
             .. "Today the corrupted shell of Grand Crusader Dathrohan commands the Crimson Legion inside Stratholme's Scarlet Bastion—until adventurers force the demon within to reveal his true face.",
        items = {
            { id = 18718, name = "Grand Crusader's Helm", note = "Drops from Balnazzar, who wore Dathrohan's form in the Scarlet Bastion.", blurb = "Silver Hand knight who put his friend Tirion Fordring on trial in Of Blood and Honor; Balnazzar later took his body.", gear = true },
            { id = 18717, name = "Hammer of the Grand Crusader", note = "Drops from Balnazzar in the Scarlet Bastion.", blurb = "Silver Hand knight who put his friend Tirion Fordring on trial in Of Blood and Honor; Balnazzar later took his body.", gear = true },
            { id = 13353, name = "Book of the Dead", note = "Drops from Balnazzar in the Scarlet Bastion.", blurb = "Silver Hand knight who put his friend Tirion Fordring on trial in Of Blood and Honor; Balnazzar later took his body.", gear = true },
            { id = 13359, name = "Crown of Tyranny", note = "Drops from Balnazzar in the Scarlet Bastion.", blurb = "Silver Hand knight who put his friend Tirion Fordring on trial in Of Blood and Honor; Balnazzar later took his body.", gear = true },
            { id = 13348, name = "Demonshear", note = "Drops from Balnazzar in the Scarlet Bastion.", blurb = "Silver Hand knight who put his friend Tirion Fordring on trial in Of Blood and Honor; Balnazzar later took his body.", gear = true },
            { id = 18720, name = "Shroud of the Nathrezim", note = "Drops from Balnazzar in the Scarlet Bastion.", blurb = "Silver Hand knight who put his friend Tirion Fordring on trial in Of Blood and Honor; Balnazzar later took his body.", gear = true },
            { id = 13250, name = "Head of Balnazzar", note = "Balnazzar's head, delivered to Duke Zverenhoff in The Truth Comes Crashing Down.", blurb = "Silver Hand knight who put his friend Tirion Fordring on trial in Of Blood and Honor; Balnazzar later took his body.", gear = false },
            { id = 13360, name = "Gift of the Elven Magi", note = "Drops from Balnazzar in Stratholme (Classic encounter loot table).", blurb = "Silver Hand knight who put his friend Tirion Fordring on trial in Of Blood and Honor; Balnazzar later took his body.", gear = true },
            { id = 13358, name = "Wyrmtongue Shoulders", note = "Drops from Balnazzar in Stratholme (Classic encounter loot table).", blurb = "Silver Hand knight who put his friend Tirion Fordring on trial in Of Blood and Honor; Balnazzar later took his body.", gear = true },
            { id = 16725, name = "Lightforge Boots", note = "Drops from Balnazzar in Stratholme (Classic encounter loot table).", blurb = "Silver Hand knight who put his friend Tirion Fordring on trial in Of Blood and Honor; Balnazzar later took his body.", gear = true },
            { id = 13369, name = "Fire Striders", note = "Drops from Balnazzar in Stratholme (Classic encounter loot table).", blurb = "Silver Hand knight who put his friend Tirion Fordring on trial in Of Blood and Honor; Balnazzar later took his body.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Saidan_Dathrohan",
            "https://warcraft.wiki.gg/wiki/Of_Blood_and_Honor",
            "https://warcraft.wiki.gg/wiki/Tides_of_Darkness",
            "https://www.wowhead.com/classic/npc=10812/grand-crusader-dathrohan",
        },
        confidence = "confirmed",
    },
    [10435] = {
        name = "Magistrate Barthilas",
        zone = "Stratholme",
        coords = "",
        related = { 3144 },
        appearances = {
            {
                game = "BOOK",
                campaign = "Of Blood and Honor",
                missions = { "Chapter 5", "Chapter 7" },
                role = "Tirion Fordring's second at Mardenholde Keep: finds and captures the orc Eitrigg together with Saidan Dathrohan, oversees Tirion's prosecution and plans Eitrigg's torture and execution",
            },
        },
        story = "In the pre-WoW novel Of Blood and Honor, Barthilas was a bitter young paladin serving under Tirion Fordring at Mardenholde Keep—having hated orcs ever since the Second War took his parents. "
             .. "When Tirion defended the orc Eitrigg, Barthilas helped Saidan Dathrohan capture Eitrigg, pushed Tirion's prosecution, and planned Eitrigg's torture until Thrall's New Horde raided Stratholme and an orc ran Barthilas through with a spear.\n\n"
             .. "He survived the wound, took over Mardenholde after Tirion's exile, and eventually rose to become Magistrate of Stratholme—only to be cut down alongside his people during Arthas's Culling. "
             .. "Now he stalks the burning gates of Stratholme as a vengeful undead wight in the Scourge's service.",
        items = {
            { id = 23198, name = "Idol of Brutality", note = "Drops from Magistrate Barthilas in Stratholme", blurb = "In Of Blood and Honor he is Tirion Fordring's second, who oversees his prosecution and plans Eitrigg's execution.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Magistrate_Barthilas",
            "https://warcraft.wiki.gg/wiki/Of_Blood_and_Honor",
            "https://www.wowhead.com/classic/npc=10435/magistrate-barthilas",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== WoW Forever (new NPCs)
    [250660] = {
        name = "The Baron",
        zone = "Ruins of Lordaeron",
        coords = "",
        forever = true,
        related = { 5734 },
        appearances = {
            {
                game = "TFT",
                campaign = "Curse of the Blood Elves (Alliance)",
                missions = { "Misconceptions", "The Dungeons of Dalaran" },
                role = "As Grand Marshal Garithos, commands the Alliance remnants at Dalaran, then condemns Kael'thas and his blood elves to death for allying with the naga",
            },
            {
                game = "TFT",
                campaign = "Legacy of the Damned (Undead)",
                missions = { "Dreadlord's Fall", "A New Power in Lordaeron" },
                role = "Enemy commander under Detheroc's mind control, then Sylvanas' uneasy ally against Balnazzar; she has him killed once Lordaeron's capital falls",
            },
            {
                game = "FK",
                campaign = "Forsaken Kingdom (Undead)",
                missions = { "City of the Dead" },
                role = "His remains are gathered by Garek Bandarion and Dark Ranger Anya and stitched into a new abomination by Apothecary Keever",
            },
        },
        story = "The hulking abomination roaming King's Alley in the Ruins of Lordaeron was once Grand Marshal Othmar Garithos. "
             .. "In The Frozen Throne, he commanded the last human forces of Lordaeron, condemned Prince Kael'thas and the blood elves to death, and reluctantly fought beside Sylvanas against Balnazzar—right up until she had Varimathras execute him once the city fell.\n\n"
             .. "In Warcraft III: Reforged's Forsaken Kingdom campaign, Garek Bandarion and Dark Ranger Anya delivered his corpse to Apothecary Keever, who stitched him into an abomination. "
             .. "Cut down and sewn back together more than once, \"The Baron\" has now gone rogue in the Ruins of Lordaeron—still served by his former officer Captain Truman, neither realizing what they have become—until you bring his head to Master Apothecary Faranell and learn who the monster truly was.",
        items = {
            { id = 280438, name = "Abominable Head", note = "Horde drop from him; starts \"Unending Torment\", handed to Master Apothecary Faranell", blurb = "Grand Marshal Garithos, who condemned Kael'thas; Sylvanas had him killed and the Forsaken stitched him back together.", gear = false },
            { id = 268518, name = "Head of the Baron", note = "Alliance drop from him; Captain Truman wants it for \"Abominable Creatures\"", blurb = "Grand Marshal Garithos, who condemned Kael'thas; Sylvanas had him killed and the Forsaken stitched him back together.", gear = false },
            { id = 271204, name = "Meathook Slicer", note = "Drops from The Baron in Ruins of Lordaeron.", blurb = "Grand Marshal Garithos, who condemned Kael'thas; Sylvanas had him killed and the Forsaken stitched him back together.", gear = true },
            { id = 271205, name = "Abomination Bones", note = "Drops from The Baron in Ruins of Lordaeron.", blurb = "Grand Marshal Garithos, who condemned Kael'thas; Sylvanas had him killed and the Forsaken stitched him back together.", gear = true },
            { id = 271206, name = "Leftover Abomination Skin", note = "Drops from The Baron in Ruins of Lordaeron.", blurb = "Grand Marshal Garithos, who condemned Kael'thas; Sylvanas had him killed and the Forsaken stitched him back together.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Othmar_Garithos",
            "https://warcraft.wiki.gg/wiki/Abominable_Head",
            "https://warcraft.wiki.gg/wiki/Head_of_the_Baron",
            "https://warcraft.wiki.gg/wiki/The_Baron",
            "https://warcraft.wiki.gg/wiki/Unending_Torment",
            "https://warcraft.wiki.gg/wiki/Misconceptions_(WC3_Blood_Elf)",
            "https://warcraft.wiki.gg/wiki/A_New_Power_in_Lordaeron_(WC3_Undead)",
        },
        confidence = "confirmed",
    },

    [272526] = {
        name = "Glix Xizzix",
        zone = "Undercity",
        coords = "69.8, 47.0",
        forever = true,
        appearances = {
            {
                game = "FK",
                campaign = "Forsaken Kingdom (Undead)",
                missions = { "City of the Dead" },
                role = "Goblin merchant whose caravan is robbed by gnolls in Tirisfal Glades; Garek Bandarion and Dark Ranger Anya recover his wares in the optional quest \"Highway Robbery\"",
            },
        },
        story = "You first helped Glix Xizzix in Warcraft III: Reforged's Forsaken Kingdom campaign, when the fast-talking goblin merchant led his Xizzix Caravan through Tirisfal Glades while the Forsaken were still carving out their kingdom. "
             .. "After Rot Hide gnolls robbed his wagons, he struck a deal with Garek Bandarion and Dark Ranger Anya to get his cargo back.\n\n"
             .. "Now comfortably set up in the Trade Quarter of the Undercity, Glix loves telling anyone who will listen that he single-handedly fed the Undercity and armed the Forsaken resistance against the Scourge.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Glix_Xizzix",
            "https://warcraft.wiki.gg/wiki/City_of_the_Dead_(WC3_Undead)",
        },
        confidence = "confirmed",
    },

    [269127] = {
        name = "Image of Archmage Modera",
        zone = "Silverpine Forest",
        coords = "68.6, 45.1",
        forever = true,
        related = { 2543, 15990 },
        appearances = {
            {
                game = "BOOK",
                campaign = "Road to Damnation",
                missions = {},
                role = "Sits on the Kirin Tor council that confronts Kel'Thuzad and warns him that his necromancy would see them condemned as heretics",
            },
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "Leads the exhausted mages in the Violet Citadel who hold back the Emerald Nightmare when Malfurion contacts her",
            },
            {
                game = "BOOK",
                campaign = "Jaina Proudmoore: Tides of War",
                missions = {},
                role = "Insists at the Council of Six that Dalaran stays neutral when Jaina asks for help against Orgrimmar",
            },
        },
        story = "Archmage Modera is one of the longest-serving members of Dalaran's Council of Six. "
             .. "Before the Third War she confronted Kel'Thuzad over his forbidden necromancy (in the short story Road to Damnation), and she stayed loyal to the Kirin Tor even after Archimonde shattered the city.\n\n"
             .. "With Dalaran's violet shield lowered while the city is still being rebuilt, Modera oversees the Kirin Tor from inside the Violet Citadel. "
             .. "Outside the walls, by the Silverpine Forest sewer exit, she projects this magical image of herself to dispatch adventurers on Dalaran's errands.",
        items = {
            { id = 279837, name = "Fallen Guard's Pendant", note = "Reward of Starving Arcane, a quest for her image", blurb = "Council of Six archmage who warned Kel'Thuzad of heresy; in the novel Stormrage she holds back the Nightmare.", gear = true },
            { id = 279838, name = "Arcane Infused Rod", note = "Reward of Starving Arcane, a quest for her image", blurb = "Council of Six archmage who warned Kel'Thuzad of heresy; in the novel Stormrage she holds back the Nightmare.", gear = true },
            { id = 279839, name = "Spellguard Pauldrons", note = "Reward of Heart of Disruption (Alliance), a quest for her image", blurb = "Council of Six archmage who warned Kel'Thuzad of heresy; in the novel Stormrage she holds back the Nightmare.", gear = true },
            { id = 279840, name = "Renewing Footpads", note = "Reward of Heart of Disruption (Alliance), a quest for her image", blurb = "Council of Six archmage who warned Kel'Thuzad of heresy; in the novel Stormrage she holds back the Nightmare.", gear = true },
            { id = 279841, name = "Defender of Dalaran", note = "Reward of Heart of Disruption (Alliance), a quest for her image", blurb = "Council of Six archmage who warned Kel'Thuzad of heresy; in the novel Stormrage she holds back the Nightmare.", gear = true },
            { id = 277507, name = "Dalaran Sewer Key", note = "Provided by her image for Heart of Disruption (permanent key, not a quest item)", blurb = "Council of Six archmage who warned Kel'Thuzad of heresy; in the novel Stormrage she holds back the Nightmare.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Image_of_Archmage_Modera_(Forever)",
            "https://warcraft.wiki.gg/wiki/Archmage_Modera",
            "https://warcraft.wiki.gg/wiki/Road_to_Damnation",
        },
        confidence = "confirmed",
    },

    [40833] = {
        name = "Tiala Whitemane",
        zone = "Mount Hyjal",
        coords = "68.8, 50.4",
        forever = true,
        appearances = {
            {
                game = "BOOK",
                campaign = "Shadows Rising",
                missions = {},
                role = "Assures Yukha of the Earthen Ring that the druids guarding the World Tree will keep a safe passage open for Thrall to meet Tyrande",
            },
        },
        story = "Tiala Whitemane is a devoted tauren druid who answers the call of the Guardians of Hyjal on the sacred slopes of Mount Hyjal. "
             .. "Bound to the protection of the World Tree Nordrassil and the scarred lands surrounding it, she stands watch where night elf and tauren druids work side by side.\n\n"
             .. "Amid the ancient forests of Hyjal, she helps keep the mountain's pathways safe and guards the delicate balance of the summit.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Tiala_Whitemane",
            "https://warcraft.wiki.gg/wiki/Shadows_Rising",
            "https://www.wowhead.com/forever/npc=40833",
        },
        confidence = "confirmed",
    },

    [253471] = {
        name = "Mordent Evenshade",
        zone = "Shen'dralas",
        coords = "",
        forever = true,
        appearances = {
            {
                game = "BOOK",
                campaign = "Wolfheart",
                missions = {},
                role = "Leads the Highborne mages of Darnassus, who are murdered one by one, until Maiev's trap catches him and his followers and Malfurion and Jarod Shadowsong free them",
            },
        },
        story = "Archmage Mordent Evenshade is the proud leader of the Shen'dralar Highborne, the ancient night elf mages who once served Prince Tortheldrin in the gleaming city of Eldre'Thalas—known to outsiders today as Dire Maul. "
             .. "Deeply protective of his people's ten-thousand-year heritage, he bristles whenever travelers reduce his fallen home to a crude name.\n\n"
             .. "You find him at Evenshade's Overlook in Shen'dralas, north of Dire Maul, gazing quietly toward a mass grave of his kin and mourning the madness and ruin that destroyed his city.",
        items = {
            { id = 282404, name = "Narassin's Tome", note = "Handed to Mordent in the Befouled Water Globe secret (WoW Forever only)", blurb = "Leader of the Shen'dralar Highborne, who in WoW Forever mourns his kin at Evenshade's Overlook north of Dire Maul.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Mordent_Evenshade",
            "https://warcraft.wiki.gg/wiki/Wolfheart",
        },
        confidence = "confirmed",
    },

    [253957] = {
        name = "Muln Earthfury",
        zone = "Mulgore",
        coords = "33.4, 22.6",
        forever = true,
        foreverIDs = { 256620, 259118 },
        alsoIn = { "Zephras Isle" },
        appearances = {
            {
                game = "BOOK",
                campaign = "Thrall: Twilight of the Aspects",
                missions = {},
                role = "Worries about Thrall at the Maelstrom while the former Warchief cannot focus on his shamanic duty, and is glad to see him calmer when he returns",
            },
            {
                game = "BOOK",
                campaign = "Charge of the Aspects",
                missions = {},
                role = "Joins Nobundo and Aggra in rescuing Thrall while Deathwing torments him",
            },
            {
                game = "BOOK",
                campaign = "Jaina Proudmoore: Tides of War",
                missions = {},
                role = "Steps down as leader of the Earthen Ring in favor of Thrall, and urges the shaman to go help the enslaved water elementals",
            },
        },
        story = "Muln Earthfury is a respected tauren shaman and one of the foremost leaders of the Earthen Ring, dedicated to keeping Azeroth's elemental forces in balance. "
             .. "When Ayessa Dawnsinger of the skyborne Windshapers reached out for aid as their home island in Skywall began to collapse, Muln led Earthen Ring shamans into the plane of air to confront the elemental lord Rohash.\n\n"
             .. "Now camped at Camp Gev'rek on Skywatcher Plateau in northwestern Mulgore, he coordinates the alliance between the Earthen Ring and the Windshapers—and meets skyborne heroes again during their final trials on Zephras Isle.",
        items = {
            { id = 270866, name = "Titan Relic", note = "Turn-in: brought to Muln in Earthen Echo (Horde); drops from the Relic Guardian; Forever only", blurb = "In Thrall: Twilight of the Aspects the Earthen Ring shaman worries about Thrall, then helps rescue him.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Muln_Earthfury",
            "https://warcraft.wiki.gg/wiki/Thrall:_Twilight_of_the_Aspects",
            "https://warcraft.wiki.gg/wiki/Charge_of_the_Aspects",
            "https://warcraft.wiki.gg/wiki/Jaina_Proudmoore:_Tides_of_War",
        },
        confidence = "confirmed",
    },

    [246748] = {
        name = "Archmage Modera",
        zone = "Dalaran",
        coords = "",
        forever = true,
        foreverIDs = { 276235 },
        related = { 269127, 2543 },
        appearances = {
            {
                game = "BOOK",
                campaign = "Day of the Dragon",
                missions = {},
                role = "Council of Six member who travels with Drenden to Lordaeron's capital to meet King Terenas and Lord Daval Prestor, the noble rumored to be Deathwing",
            },
            {
                game = "BOOK",
                campaign = "Road to Damnation",
                missions = {},
                role = "Sits on the Kirin Tor council that confronts Kel'Thuzad and warns him that his necromancy would see them condemned as heretics",
            },
            {
                game = "BOOK",
                campaign = "Stormrage",
                missions = {},
                role = "Leads the exhausted mages in the Violet Citadel who hold back the Emerald Nightmare when Malfurion contacts her",
            },
            {
                game = "BOOK",
                campaign = "Quest for Pandaria",
                missions = {},
                role = "Arrives near Booty Bay with Ansirem Runeweaver to save his daughter Catelyn and her crew from the Bloodsail Buccaneers",
            },
            {
                game = "BOOK",
                campaign = "Jaina Proudmoore: Tides of War",
                missions = {},
                role = "Insists at the Council of Six that Dalaran stays neutral when Jaina asks for help against Orgrimmar",
            },
        },
        story = "Archmage Modera is one of the longest-serving members of the Council of Six, the archmages who lead the Kirin Tor of Dalaran. "
             .. "After the Second War she traveled with Archmage Drenden to Lordaeron's capital to meet King Terenas and the mysterious Lord Daval Prestor (in Day of the Dragon), and before the Third War she stood on the council that warned Kel'Thuzad his necromancy would brand them all as heretics (in Road to Damnation).\n\n"
             .. "Having endured Dalaran's destruction by Archimonde, she now works inside the Violet Citadel as the city lowers its shield to rebuild—welcoming adventurers who have aided the Kirin Tor and insisting Dalaran owes them at least that much.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Archmage_Modera",
            "https://warcraft.wiki.gg/wiki/Day_of_the_Dragon",
            "https://warcraft.wiki.gg/wiki/Road_to_Damnation",
            "https://warcraft.wiki.gg/wiki/Stormrage",
            "https://warcraft.wiki.gg/wiki/Quest_for_Pandaria",
            "https://warcraft.wiki.gg/wiki/Jaina_Proudmoore:_Tides_of_War",
        },
        confidence = "confirmed",
    },

    [272203] = {
        name = "Perith Stormhoof",
        zone = "Mulgore",
        coords = "33.1, 65.9",
        forever = true,
        related = { 3057, 2993 },
        appearances = {
            {
                game = "BOOK",
                campaign = "Sylvanas",
                missions = {},
                role = "Escorts Sylvanas Windrunner to her meeting with Cairne Bloodhoof in Thunder Bluff after the Third War",
            },
            {
                game = "BOOK",
                campaign = "The Shattering: Prelude to Cataclysm",
                missions = {},
                role = "Slips past the Grimtotem patrols to tell Baine that Cairne is dead, then travels to Garadar to bring the news to Thrall",
            },
            {
                game = "BOOK",
                campaign = "Jaina Proudmoore: Tides of War",
                missions = {},
                role = "Carries Baine's secret warning to Jaina Proudmoore that the Horde will march on Theramore, and hands her the mace Fearbreaker",
            },
            {
                game = "BOOK",
                campaign = "War Crimes",
                missions = {},
                role = "Testifies at Garrosh Hellscream's trial and, on Baine's order, reveals the secret meetings between Baine and Jaina",
            },
            {
                game = "BOOK",
                campaign = "Before the Storm",
                missions = {},
                role = "Tells Baine that Magni Bronzebeard has come to Mulgore, and delivers the letter that ends Baine's friendship with Anduin",
            },
        },
        story = "Perith Stormhoof is one of the Longwalkers, the swift and fearless scouts loyal to High Chieftain Cairne Bloodhoof. "
             .. "Right after the Third War, in the novel Sylvanas, it was Perith who escorted Sylvanas Windrunner to her pivotal meeting with Cairne in Thunder Bluff—helping open the door for the Forsaken to join the Horde.\n\n"
             .. "Today you find Cairne's most trusted scout deep inside Palemane Rock in Mulgore, where he was sent to parley with the gnolls only to be met with violence, forcing him to fight his way back out with your help.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Perith_Stormhoof",
            "https://www.wowhead.com/forever/npc=272203/perith-stormhoof",
            "https://www.wowhead.com/forever/quest=98430/the-longwalkers",
        },
        confidence = "confirmed",
    },

    [256372] = {
        name = "Windle Sparkshine",
        zone = "Alterac Mountains",
        coords = "14.4, 66.7",
        forever = true,
        alsoIn = { "Dalaran" },
        appearances = {
            {
                game = "BOOK",
                campaign = "Jaina Proudmoore: Tides of War",
                missions = {},
                role = "Father of Jaina's apprentice Kinndy; after her death in the attack on Theramore he lights the lamps of Dalaran with her glowing image",
            },
        },
        story = "Windle Sparkshine is a gentle, dedicated gnome mage of the Kirin Tor who serves as the official lamplighter of Dalaran. "
             .. "As the city rebuilds after the devastation of the Third War, he walks its quiet streets bringing warmth and golden glow back to every corner.\n\n"
             .. "Walking the avenues of Dalaran, Windle even sells Windle's Lighter—a small magical tool that lets passing travelers ignite the city's streetlamps themselves.",
        items = {
            { id = 285104, name = "Windle's Lighter", note = "Sold by Windle in Dalaran; turns on the lights of the city (WoW Forever only)", blurb = "Dalaran's lamplighter, who in the novel Tides of War lights the lamps with the image of his lost daughter Kinndy.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Windle_Sparkshine",
            "https://warcraft.wiki.gg/wiki/Kinndy_Sparkshine",
            "https://www.wowhead.com/forever/npc=256372",
        },
        confidence = "confirmed",
    },

    [257558] = {
        name = "Demar Brant",
        zone = "Riverglades",
        coords = "66.6, 79.9",
        forever = true,
        appearances = {
            {
                game = "BOOK",
                campaign = "Cost of Honor",
                missions = {},
                role = "Tells young listeners at a campfire how Doomhammer killed Anduin Lothar at Blackrock Spire and how Turalyon rallied the Alliance and won",
            },
        },
        story = "Demar Brant is the grim Knight Commander of the Brotherhood of the Horse, holding the garrison of Farholde Keep in the Riverglades. "
             .. "In the short story Cost of Honor, he gathers young listeners around a campfire to tell them what truly happened at Blackrock Spire in the Second War—how Orgrim Doomhammer slew Anduin Lothar, and how Turalyon seized Lothar's broken blade to rally the Alliance and break the Horde, before the brotherhood split from Stormwind to hunt the fleeing orcs on its own.\n\n"
             .. "Still bitter toward Stormwind for hiding behind its walls, Brant now fights a desperate holding action at Farholde Keep against both the Horde and the Twilight's Hammer, calling on passing adventurers to help keep the garrison from falling.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Demar_Brant",
            "https://warcraft.wiki.gg/wiki/Cost_of_Honor",
            "https://worldofwarcraft.blizzard.com/en-us/news/24316096",
        },
        confidence = "confirmed",
    },

    [250079] = {
        name = "Valdrus Blackthorne",
        zone = "Hyjal Summit",
        coords = "",
        forever = true,
        related = { 259944 },
        appearances = {
            {
                game = "BOOK",
                campaign = "The Road to Eternity",
                missions = {},
                role = "Calls himself the Wild King and rallies his followers at a fire on Mount Hyjal with the promise of true immortality",
            },
        },
        story = "In the short story The Road to Eternity, Valdrus Blackthorne—calling himself the Wild King—rallies his followers around a fire on Mount Hyjal, blaming Malfurion Stormrage for costing their people immortality and promising to win eternal life back. "
             .. "Already tearing himself apart from within by absorbing the essence of Wild Gods, he hides his agony so his followers will not abandon him as he prepares to tap Nordrassil and the second Well of Eternity.\n\n"
             .. "Atop the sacred mountain inside Hyjal Summit, Blackthorne makes his desperate stand—unleashing the stolen powers of multiple Wild Gods until his own ambition overwhelms him.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/The_Road_to_Eternity",
            "https://warcraft.wiki.gg/wiki/Hyjal_Summit_(instance)",
            "https://worldofwarcraft.blizzard.com/en-us/news/24315648",
            "https://www.wowhead.com/forever/npc=250079",
        },
        confidence = "confirmed",
    },

    [259944] = {
        name = "Jereman",
        zone = "Mount Hyjal",
        coords = "63, 25.8",
        forever = true,
        foreverIDs = { 267158 },
        appearances = {
            {
                game = "BOOK",
                campaign = "The Road to Eternity",
                missions = {},
                role = "Raven Wild God who watches Blackthorne's speech unseen from a tree and whispers a single word: Fool",
            },
        },
        story = "Jereman is an ancient Wild God who takes the form of a great dread raven on the slopes of Mount Hyjal. "
             .. "In the short story The Road to Eternity, she perches unseen in the shadows of a tree while Valdrus Blackthorne promises his followers immortality around his campfire. "
             .. "Quietly shaking her head, she whispers a single word—\"Fool\"—that nobody hears.\n\n"
             .. "Weakened by the turmoil gripping the mountain, she now rests in the Cradle of Tranquility on Mount Hyjal. "
             .. "There she asks adventurers to help restore her strength so she can fly to the summit and learn what became of the other Wild Gods.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Jereman",
            "https://warcraft.wiki.gg/wiki/The_Road_to_Eternity",
            "https://worldofwarcraft.blizzard.com/en-us/news/24315648",
            "https://www.wowhead.com/forever/npc=267158",
        },
        confidence = "confirmed",
    },

    [246378] = {
        name = "Danitha Morr",
        zone = "Tirisfal Glades",
        coords = "22.1, 44.7",
        forever = true,
        appearances = {
            {
                game = "BOOK",
                campaign = "Unbowed",
                missions = {},
                role = "Finds the undead paladin Cormack at his own open grave, reminds him of his father Gavinrad and helps him reach the Light again",
            },
        },
        story = "Danitha Morr was once a Knight of the Silver Hand who fell with Lordaeron—and lost her connection to the Holy Light when she rose in undeath. "
             .. "Moved by Garek Bandarion's sacrifice, she sought the Light again, gathered other lost undead knights, and founded an order of Forsaken paladins at Dawn's Watch, renaming it Bandarion Keep in his honor.\n\n"
             .. "In the short story Unbowed, she finds the undead paladin Cormack beside his own open grave, reminding him of his father Gavinrad and telling him, \"I chose to fill my grave, not return to it\"—showing him the Light still answers, even when it burns. "
             .. "Today she leads her fellow Forsaken paladins from Bandarion Keep in Tirisfal Glades.",
        items = {},
        sources = {
            "https://warcraft.wiki.gg/wiki/Danitha_Morr",
            "https://warcraft.wiki.gg/wiki/Unbowed",
            "https://worldofwarcraft.blizzard.com/en-us/news/24313105",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== Silverpine Forest
    [1938] = {
        name = "Dalar Dawnweaver",
        zone = "Silverpine Forest",
        coords = "44.2, 39.8",
        appearances = {
            {
                game = "WC3",
                campaign = "Path of the Damned (Undead)",
                missions = { "Under the Burning Sky" },
                role = "One of seven randomly named enemy archmage heroes (six on normal difficulty, all seven on hard) who oppose Arthas outside Dalaran while Kel'Thuzad summons Archimonde (Warcraft III: Reforged only)",
            },
        },
        story = "In Warcraft III: Reforged's Undead campaign, Dalar Dawnweaver can appear among the Kirin Tor archmages who ride out to stop Arthas outside Dalaran while Kel'Thuzad summons Archimonde. "
             .. "Cut down in the Scourge assault on his city, he was raised into the Lich King's army—until Sylvanas Windrunner's rebellion broke the Scourge's hold and gave him back his will.\n\n"
             .. "Now serving the Forsaken at the Sepulcher in Silverpine Forest, the former Dalaran mage turns his arcane knowledge against a rival closer to home, sending Horde adventurers to deal with the mad Archmage Arugal.",
        items = {
            { id = 5442, name = "Head of Arugal", note = "Turn-in: Arugal's head brought to Dalar in Arugal Must Die; drops from Arugal", blurb = "One of the randomly named enemy archmage heroes who oppose Arthas outside Dalaran while Kel'Thuzad summons Archimonde.", gear = false },
            { id = 3634, name = "Head of Grimson", note = "Turn-in: Grimson's head brought to Dalar in Arugal's Folly (3)", blurb = "One of the randomly named enemy archmage heroes who oppose Arthas outside Dalaran while Kel'Thuzad summons Archimonde.", gear = false },
            { id = 3157, name = "Darksoul Shackle", note = "Turn-in: brought to Dalar in Arugal's Folly (2)", blurb = "One of the randomly named enemy archmage heroes who oppose Arthas outside Dalaran while Kel'Thuzad summons Archimonde.", gear = false },
            { id = 3156, name = "Glutton Shackle", note = "Turn-in: brought to Dalar in Arugal's Folly (2)", blurb = "One of the randomly named enemy archmage heroes who oppose Arthas outside Dalaran while Kel'Thuzad summons Archimonde.", gear = false },
            { id = 3218, name = "Pyrewood Shackle", note = "Turn-in: brought to Dalar in Arugal's Folly (4)", blurb = "One of the randomly named enemy archmage heroes who oppose Arthas outside Dalaran while Kel'Thuzad summons Archimonde.", gear = false },
            { id = 3353, name = "Rune-inscribed Pendant", note = "Turn-in: taken to Dalar in Dalar's Analysis", blurb = "One of the randomly named enemy archmage heroes who oppose Arthas outside Dalaran while Kel'Thuzad summons Archimonde.", gear = false },
            { id = 3155, name = "Remedy of Arugal", note = "Retrieved for Dalar in Arugal's Folly", blurb = "One of the randomly named enemy archmage heroes who oppose Arthas outside Dalaran while Kel'Thuzad summons Archimonde.", gear = false },
            { id = 280375, name = "Worgen Bits", note = "Turn-in: brought to Dalar in Arugal's Folly (5); Forever only", blurb = "One of the randomly named enemy archmage heroes who oppose Arthas outside Dalaran while Kel'Thuzad summons Archimonde.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Dalar_Dawnweaver",
            "https://warcraft.wiki.gg/wiki/Under_the_Burning_Sky_(WC3_Undead)",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== Tirisfal Glades
    [1499] = {
        name = "Magistrate Sevren",
        zone = "Tirisfal Glades",
        coords = "60, 50",
        appearances = {
            {
                game = "FK",
                campaign = "Forsaken Kingdom (Undead)",
                missions = { "A Scarlet Flame" },
                role = "Asks the player to deal with the goblins near Brill during the Assess the Damage quest, then takes the report",
            },
        },
        story = "You first met Magistrate Sevren in Warcraft III: Reforged's Forsaken Kingdom campaign, when Bernd sent you out to survey the villages battered by the Scarlet Crusade and Brill was your very first stop. "
             .. "Already trying to hold the ruined town together, Sevren asked you to drive off the goblins causing trouble nearby before taking your report.\n\n"
             .. "Now stationed inside the Town Hall of Brill in Tirisfal Glades, Sevren oversees the day-to-day duties of the newly risen Forsaken and coordinates the defense of the surrounding countryside.",
        items = {
            { id = 3017, name = "Sevren's Orders", note = "Given by Sevren in The Prodigal Lich.", blurb = "Brill's Forsaken magistrate; in Forsaken Kingdom his village is the first stop on Bernd's survey of the damage.", gear = false },
            { id = 3234, name = "Deliah's Ring", note = "Brought to Sevren in The Engraved Ring.", blurb = "Brill's Forsaken magistrate; in Forsaken Kingdom his village is the first stop on Bernd's survey of the damage.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Magistrate_Sevren",
            "https://warcraft.wiki.gg/wiki/A_Scarlet_Flame_(WC3_Undead)",
        },
        confidence = "confirmed",
    },

    [1570] = {
        name = "Executor Arren",
        zone = "Tirisfal Glades",
        coords = "32, 66",
        appearances = {
            {
                game = "FK",
                campaign = "Forsaken Kingdom (Undead)",
                missions = { "A Scarlet Flame" },
                role = "Sends the player to defeat the Essence of Fear for Deathknell during the Assess the Damage quest, then takes the report",
            },
        },
        story = "In Warcraft III: Reforged's Forsaken Kingdom campaign, Executor Arren was the commanding officer at Deathknell when Bernd sent you to inspect the villages damaged by the Scarlet Crusade. "
             .. "He tasked you with destroying the Essence of Fear haunting the town before taking your report.\n\n"
             .. "Today he remains the stern commander of Deathknell in Tirisfal Glades. "
             .. "As the very first leader newly risen Forsaken meet, he sends them out on their earliest trials with a reminder that every Forsaken must do their part for their brothers and sisters.",
        items = {
            { id = 2885, name = "Scarlet Crusade Documents", note = "Recovered for Arren in The Red Messenger; he sends them on in Vital Intelligence", blurb = "The Forsaken commander of Deathknell, the first leader newly risen Forsaken meet, who sends them on their first tasks.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Executor_Arren",
            "https://warcraft.wiki.gg/wiki/A_Scarlet_Flame_(WC3_Undead)",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== Azshara
    [8379] = {
        name = "Archmage Xylem",
        zone = "Azshara",
        coords = "",
        appearances = {
            {
                game = "WC3",
                campaign = "The Invasion of Kalimdor (Orc)",
                missions = { "Cry of the Warsong", "Where Wyverns Dare" },
                role = "One of the randomly named enemy archmage heroes defending the human bases in the Stonetalon Mountains against Grom Hellscream's Warsong clan (Warcraft III: Reforged only)",
            },
        },
        story = "In Warcraft III: Reforged's Orc campaign, Archmage Xylem can appear among the human archmages of Jaina Proudmoore's expedition defending the bases in the Stonetalon Mountains against Grom Hellscream's Warsong clan. "
             .. "Surviving the Third War in Kalimdor, he eventually withdrew to a secluded tower perched high in the mountains of northern Azshara.\n\n"
             .. "There he nurses a bitter grudge against the green drake Morphaz, who long ago devoured one of his apprentices along with a precious arcane shard—enlisting skilled adventurers to hunt the drake down and reclaim what was lost.",
        items = {
            { id = 20022, name = "Azure Key", note = "Given by Xylem to start The Azure Key.", blurb = "One of the randomly named enemy archmage heroes defending human bases in Stonetalon against Grom's Warsong clan.", gear = false },
            { id = 20023, name = "Encoded Fragment", note = "Turned in to Xylem in Encoded Fragments.", blurb = "One of the randomly named enemy archmage heroes defending human bases in Stonetalon against Grom's Warsong clan.", gear = false },
            { id = 20085, name = "Arcane Shard", note = "Brought to Xylem in Destroy Morphaz.", blurb = "One of the randomly named enemy archmage heroes defending human bases in Stonetalon against Grom's Warsong clan.", gear = false },
            { id = 19775, name = "Sealed Azure Bag", note = "Brought to Xylem in Sealed Azure Bag.", blurb = "One of the randomly named enemy archmage heroes defending human bases in Stonetalon against Grom's Warsong clan.", gear = false },
            { id = 10541, name = "Tablet of Sael'hai", note = "Delivered to Xylem in Delivery to Archmage Xylem.", blurb = "One of the randomly named enemy archmage heroes defending human bases in Stonetalon against Grom's Warsong clan.", gear = false },
            { id = 10681, name = "Xylem's Note", note = "Given by Xylem for Xylem's Payment to Jediga.", blurb = "One of the randomly named enemy archmage heroes defending human bases in Stonetalon against Grom's Warsong clan.", gear = false },
            { id = 20036, name = "Fire Ruby", note = "Reward of Destroy Morphaz, which Xylem starts.", blurb = "One of the randomly named enemy archmage heroes defending human bases in Stonetalon against Grom's Warsong clan.", gear = true },
            { id = 20035, name = "Glacial Spike (dagger)", note = "Reward of Destroy Morphaz, which Xylem starts.", blurb = "One of the randomly named enemy archmage heroes defending human bases in Stonetalon against Grom's Warsong clan.", gear = true },
            { id = 20037, name = "Arcane Crystal Pendant", note = "Reward of Destroy Morphaz, which Xylem starts.", blurb = "One of the randomly named enemy archmage heroes defending human bases in Stonetalon against Grom's Warsong clan.", gear = true },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Archmage_Xylem",
            "https://warcraft.wiki.gg/wiki/Cry_of_the_Warsong_(WC3_Orc)",
            "https://warcraft.wiki.gg/wiki/Where_Wyverns_Dare_(WC3_Orc)",
        },
        confidence = "confirmed",
    },

    -- ===================================================================== Western Plaguelands
    [1852] = {
        name = "Araj the Summoner",
        zone = "Western Plaguelands",
        coords = "",
        appearances = {
            {
                game = "WC3",
                campaign = "The Scourge of Lordaeron (Human)",
                missions = { "March of the Scourge" },
                role = "Scourge lich who commands the Undead Ravagers in their attack on Hearthglen, replacing the randomly named lich hero of the original (Warcraft III: Reforged only)",
            },
        },
        story = "In Warcraft III: Reforged's Human campaign, Araj the Summoner is the dreaded Scourge lich commanding the Undead Ravagers in the relentless assault on Hearthglen. "
             .. "Once the master of the necromancy school of Scholomance, he survived the Third War and tightened the Scourge's grip over the shattered heart of Lordaeron.\n\n"
             .. "Today Araj rules the burning ruins of Andorhal in the Western Plaguelands, spreading the Plague of Undeath through cursed cauldrons while holding off both the Forsaken at the Bulwark and the Alliance at Chillwind Camp—until heroes claim his phylactery scarab to unlock the gates of Scholomance.",
        items = {
            { id = 14610, name = "Araj's Scarab", note = "Contained in Araj's Phylactery, which Araj guards in Andorhal", blurb = "Scourge lich who commanded the Undead Ravagers in their attack on Hearthglen.", gear = false },
        },
        sources = {
            "https://warcraft.wiki.gg/wiki/Araj_the_Summoner",
            "https://warcraft.wiki.gg/wiki/March_of_the_Scourge_(WC3_Human)",
        },
        confidence = "confirmed",
    },
}
