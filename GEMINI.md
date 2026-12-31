# GEMINI.md

Context for Gemini when working in this repository. The maintainer is Håkon. Reply to him in Norwegian.
Everything players see, and all code comments, are in English.

## What this is

**Warcraft Lore** (named "RTS Veterans" on CurseForge) is a World of Warcraft addon in Lua. It flags NPCs who also appear
in the Warcraft RTS games or the official novels and short stories, and tells their story.

- It supports two clients: **WoW Forever** (`WarcraftLore.toc`, interface 16001) and **Classic Era**
  (`WarcraftLore_Vanilla.toc`, interface 11509). Keep the two file lists in sync.
- Forever is built on the modern Mainline/Midnight API, **not** the Classic API.
- Addons cannot reach the internet in game, so all lore ships inside the addon.

## Open task: fix the name links in the stories

Status: **not fixed**. Found in v1.6.0 on 2026-12-31. Delete this section when the fix is merged.

The clickable names (`buildLinkIndex` and `UI.LinkifyStory` in `WarcraftLore/UI.lua`) go to the wrong character in four
stories:

| Story | Text | Links to (wrong) | Should be |
|---|---|---|---|
| Marshal Redpath (2263) | "Marcus" in "Marcus Redpath", his own name | General Marcus Jonathan (466) | No link |
| Fleet Master Seahorn (2487) | "the Baron" | The Baron, i.e. Garithos (250660) | Baron Revilgaz (2496) |
| Riggle Bassbait (15077) | "the Baron" | The Baron, i.e. Garithos (250660) | Baron Revilgaz (2496) |
| Leonid Barthalomew (11036) | "thrall" in "a mindless Scourge thrall" | Thrall (4949) | No link |

Likely causes: matching ignores upper and lower case, a first name alone counts as a match even when another surname
follows, and "The Baron" matches any "the Baron".

What to do:

1. Fix the matching so these four are right. "the Baron" in Apothecary Keever's story does mean Garithos and must keep
   its link.
2. Go through **all** the links, not just these four. `python tools/story_links.py` lists every one with the stories it
   appears in, memorials included. Read the sentence whenever a link rests on a first name, a title or a common word.
3. Add the four cases to `tests/test_story_links.py`, then run all the tests.
4. Add a line to `CHANGELOG.md` and suggest v1.6.1. Do not push a tag without Håkon's yes.

## Where things are

| Path | Contents |
|---|---|
| `WarcraftLore/` | The addon itself. The only folder that ships to players |
| `WarcraftLore/Data.lua` | The veterans database. The field format is documented at the top of the file |
| `WarcraftLore/Memorials.lua` | Tombs, plaques, monuments and books |
| `WarcraftLore/Compat.lua` | Every call that depends on the client version |
| `WarcraftLore/Style.lua` | The two themes |
| `WarcraftLore/Locale.lua`, `Locales/` | Interface text, German and French |
| `tests/` | Database validator and Lua tests, run from Python |
| `tools/uishots/` | Renders the real addon UI to PNG outside the game |
| `tools/research/` | Scripts for finding and checking NPCs |
| `.kritikk/` | Research briefs, reviews and lessons learned |
| `media/` | CurseForge description and gallery |

Read these when relevant:

- `README.md`: features and commands. Parts are old: it has a "What's new in 0.6" section and oversells WC1/WC2.
- `CHANGELOG.md`: what each version changed.
- `ROADMAP.md`, `TODO.md`: plans and zone-by-zone research status (partly in Norwegian).
- `.kritikk/LESSONS_LEARNED.md`, `.kritikk/BRIEF_zone_worker.md`: read both before any NPC research.
  In the brief, the "v4 overrides" section wins over everything below it.

## Lore rules

These are decisions already made. Do not report them as mistakes or undo them.

- **Never invent anything**: no made-up mission names, items, NPC IDs, coordinates or sources. Leave optional fields empty.
- **Only confirmed links ship.** A source must make it explicit that the NPC and the RTS/book character are the same
  person. The same name is not enough.
- **Novels and official short stories count**, with the game code `BOOK`. Never present a book event as a game appearance.
  Comics, manga, guides and RPG books do not count.
- **Event NPCs count**, including those from one-time or seasonal events. Mention the event in the story.
- **RTS cinematics and interludes count** as appearances. Say "cinematic" in the role.
- **NPCs removed from the game do not count.**
- **NPC IDs above 200000** are only allowed for Forever-only NPCs (`forever = true`) or in `foreverIDs`. Other high IDs
  are Season of Discovery content.
- **Morbent Fel stays** in the database, even though his book link is only a mention.
- **Watch the timeline.** Later expansions and books must not be written as the NPC's current state in the game. This is
  the most common research error.
- **Stories are 3–10 sentences (1–2 paragraphs)**, written for players in a lively, non-Wikipedia tone. The validator
  rejects research wording such as "wiki", "listed" and "Classic".
- **Bridge the old games/pre-WoW books to WoW:** make it clear where players met the character (WC1/WC2/WC3/TFT/FK or
  pre-WoW novels), what happened in between (no abrupt jumps), and what they are doing in WoW now. Always place books
  clearly on the timeline, and leave books set *after* Forever/Classic to `appearances`. See
  `.kritikk/STORY_STYLE_GUIDE.md` for full guidelines and `.kritikk/STORY_REWRITE_TRACKER.md` for rewrite progress.

## Code rules

- Put version-dependent API calls in `Compat.lua`. Values can be missing or "secret" on Forever, so use its helpers.
- Wrap interface text in `L["English text"]` and add it to both `Locales/deDE.lua` and `Locales/frFR.lua`. Lore texts, names
  and slash commands stay in English.
- There are two themes: `wc2` (default) and `classic`. Every UI change must look right in both. Window frames go through
  `Style.buildFrameArt`, `buildInner` and `buildHeader`.
- Never copy `Style.HEX_*` into file-level locals. The values change at `ADDON_LOADED`.
- Players' saved data must survive updates. Changes to its format need a migration in `SavedData.lua` and a test.
- Do not guess facts about Forever, such as level caps or NPC locations. Check a source or ask Håkon.
- New files or folders in the repo root must be added to `ignore` in `.pkgmeta`, or they end up in the players' download.
  This happened in v1.4.0 and v1.5.0.

## Checking your work

```
pip install lupa
python tests/validate_db.py
python tests/test_saved_data.py
```

Each test is a separate script. `.github/workflows/release.yml` has the full list; run all of it after code changes.
A new test must be added to both workflow files.

After a UI change, render it and look at the images:

```
cd tools/uishots
npm install
python shoot.py
```

The PNGs land in `tools/uishots/shots/`. `.claude/skills/verify/SKILL.md` lists the scenarios and known limits. Portraits
show as "?", and the minimap and world map are not drawn. Only Håkon can test in the game, so say what still needs an
in-game test.

## Git and releases

- `main` on GitHub is the current version. Pull before you start.
- Work on a separate branch and open a pull request. Do not push directly to `main`.
- **Never push a tag without a clear yes from Håkon.** Any tag starts a release to CurseForge.
- Håkon installs the addon through the CurseForge app. Do not copy files into his WoW folder.
- Never write API keys or tokens in files or chat. They are stored as GitHub secrets.

## If you are asked to review

Review only; do not change files unless asked. For each finding, give the file and line, what goes wrong and when, and how
sure you are. Put real bugs and lore errors first and matters of taste last. Back lore corrections with a source link.
