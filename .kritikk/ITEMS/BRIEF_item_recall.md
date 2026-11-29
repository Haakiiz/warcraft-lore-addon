# Recall brief: find WoW items we missed (item round 2, 2026-11-29)

Round 1 (`BRIEF_item_worker.md`, read it first: its KEEP/REJECT rules, blurb rules and output syntax apply unchanged)
gave these veterans NO items, or missed Forever-only items. Your job: look again, harder, and either find items or
confirm with evidence that there are none. Repo is READ ONLY except your output files.

Your veterans: `.kritikk/ITEMS/recall_groups.json` key = your group (R1 or R2). Their stories: `veterans.json`
(key = the NPC ID, or look them up by name). Round 1 reports (why they got nothing): `.kritikk/ITEMS/[A-F]_report.md` (grep the name).
Items already in the database: grep `WarcraftLore/Data.lua` for `id = <n>,` before you add anything.

## Where to look (each veteran)
1. Their wiki page AND the "(Classic)" page: sections Loot, Drops, Quests, Objective of, Quest giver, Notes.
2. Bosses / elites: the full loot table. Shared loot tables count as "drops from the NPC" (e.g. the four Emerald Dragons,
   the Four Horsemen chest) – note it as "Drops from the Emerald Dragons, including her".
3. Quests the NPC starts or ends: is an item handed to them, or from them (letters, heads, tokens, quest items they give)?
   Quest rewards only when the quest is about them (brief rule 4).
4. WoW Forever (Forever-only content, item IDs often 26xxxx–28xxxx, pages carry `{{Forever only|item}}`): pages already found
   by name match are in `.kritikk/ITEMS/forever_hits.json` (texts cached in `_cache_forever.json`, read with Python json).
   Decide each hit for your veterans. Forever items are allowed.
5. Book-only shopkeepers/innkeepers/trainers usually have nothing: one line of evidence is enough, don't burn time.

Read pages with `python tools/research/item_lookup.py .kritikk/ITEMS page "<title>"`; pages not in the cache from
`https://warcraft.wiki.gg/index.php?title=<Title>&action=raw` (1 s between requests, User-Agent "WarcraftLoreAddonResearch/0.3").
Python: `python` (not -I). Write NO other files (no dumps in the repo root, scratch goes in your temp dir).

## Output
- `.kritikk/ITEMS/<G>_items.lua`: kept items, exact syntax as round 1 (`-- [npcID] Name` then `{ id=..., name=..., note=..., blurb=..., gear=... },`).
- `.kritikk/ITEMS/<G>_report.md`: per veteran KEEP table with a quoted line + page, or "none (checked: ...)" with the pages.
- Final chat reply: max 4 lines (counts + anything you were unsure about).
