# Story Style Guide (Warcraft Lore)

How Håkon wants the `story` field in `WarcraftLore/Data.lua` to be written. Follow this for all new veterans and all
remaining story rewrites (see `.kritikk/STORY_REWRITE_TRACKER.md` for which NPCs are already done).

## Core principles

1. **The bridge is the most important part.**
   The whole point of the addon is connecting *where the player met this character in the older RTS games / pre-WoW
   novels* to *what they are doing in WoW right now*. Name the game/campaign naturally (e.g., *"In The Frozen Throne's
   Orc bonus campaign..."*, *"You first fought beside Shandris in Warcraft III's Night Elf campaign..."*) so players
   immediately recognize the connection.

2. **Warm, lively tone — never dry Wikipedia style.**
   - Avoid encyclopedia openings like *"X is a [race] [class/quest giver] located in [zone]..."*.
   - Avoid the mechanical ending *"In World of Warcraft he/she is..."* — use *"Today..."*, *"Now..."*, or let the
     present flow naturally.
   - Avoid meta-gaming words like *"quest giver"* or *"boss"*.
   - Never use validator-banned phrases (`wiki`, `Classic`, `listed`, `game files`, `Season of Discovery`, etc.).

3. **1–2 paragraphs, 3–10 sentences — concise, but never choppy.**
   - As short as possible, *without* skipping what happened in between so the player is left guessing.
   - Two short paragraphs (`\n\n` in Lua) work great:
     - **Paragraph 1:** Where you know them from (WC1/WC2/WC3/TFT/FK and/or pre-WoW novels) and what happened in between.
     - **Paragraph 2:** How that leads directly to where they are and what they are doing in WoW right now.

4. **Keep the timeline crystal clear — stop at Forever/Classic.**
   - Always place pre-WoW books clearly on the timeline (e.g., *"Long before the Third War, in the novel..."* or
     *"Between Warcraft III and WoW, in the novel Cycle of Hatred..."*).
   - **Leave books set *after* Forever/Classic to `appearances`.** Do not summarize *The Shattering*, *Stormrage*,
     *Tides of War*, *War Crimes*, *Before the Storm*, *Elegy*, etc. inside `story`.
   - For veterans whose *only* book appearance is post-Forever/Classic (e.g., Stormwind NPCs from *Before the Storm*),
     write their in-world background and current role in WoW cleanly, and let `appearances` show the later book.

5. **Never invent facts.**
   Every claim must come from `Data.lua` or a verified lore source.

## Good examples

### Nazgrel (RTS + pre-WoW novel -> WoW)
> If you played The Frozen Throne's Orc bonus campaign, you met Nazgrel as the hardened captain guarding the young city
> of Orgrimmar. Freed from an Alliance internment camp by Thrall himself, he sent Rexxar to stop Queen Bloodfeather's
> harpies from raiding the supply caravans—and rode out beside the beastmaster when human raiders burned his watch
> post.
>
> Between Warcraft III and WoW, in the novel Cycle of Hatred, Nazgrel stayed on high alert as tensions flared near
> Northwatch Hold, never quite sharing Thrall's hope for peace with the Alliance. Now he stands at Thrall's side in
> Grommash Hold, still Orgrimmar's chief of security and ever-watchful for the next betrayal.

### Shandris Feathermoon (RTS + ancient-era novels -> WoW; later novels left to `appearances`)
> You first fought beside Shandris Feathermoon in Warcraft III's Night Elf campaign, where she stood at Tyrande
> Whisperwind's side as orcs and humans pushed into Ashenvale. She warned Tyrande when the undead struck her village
> and held the line all the way to the Battle of Mount Hyjal. Long before the Third War, during the War of the Ancients
> (told in the novels The Demon Soul and The Sundering), she was an orphaned girl who slipped past her elders into
> battle and loosed the arrow that wounded the satyr lord Xavius, giving Malfurion the opening to defeat him.
>
> Raised by Tyrande and forged by ten thousand years of war, Shandris rose to become General of the Sentinel Army.
> Today she commands the island fortress of Feathermoon Stronghold on Sardor Isle in Feralas—named in her honor—where
> she sends Alliance adventurers to investigate the Hatecrest naga creeping out of the Ruins of Solarsal.
