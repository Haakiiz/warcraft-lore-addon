---
name: verify
description: Verify Warcraft Lore UI changes by rendering the addon's real Lua code to PNG screenshots (fengari + WoW mock) and looking at them. Use after any change to the windows, alerts, journal, themes or texts in WarcraftLore/, and when asked to take screenshots of the addon.
---

# Verify UI changes with screenshots

Håkon wants this after every UI change: take screenshots, look at them, and say whether the change came out as intended.
The game itself only runs on Håkon's machine, so the renderer is the surface we can drive.

## Run

```bash
cd tools/uishots
npm install          # first time only (fengari)
python shoot.py                       # every scenario
python shoot.py m_both m_journal      # just some
```

Images land in `tools/uishots/shots/<scenario>.png` (gitignored). Open each relevant one with the Read tool and check it.

## How it works

- `run.js` loads `wowmock.lua`, then every file in `WarcraftLore/WarcraftLore.toc` in order, then the scenario files, and dumps the frames to JSON.
- `render.py` draws the JSON with PIL, using the addon's real textures and `--crop` (frame names or `box:x0,y0,x1,y1` on a 1920x1080 screen).
- `scenarios/common.lua` has the helpers (`startAddon`, `target`, `typeSearch`, `rowFor`, `btnWithText`, `hover`, `MOCK.click`).
  `scenarios/prog.lua` has `startProgress(theme)`: a player with 46 of 130 met and 4 memorials visited; `showAllFading()` makes fading toasts visible.
- A new scenario: add `scenarios/<name>.lua` (end with `MOCK.dump(SHOTDIR .. "/<name>.json")`) and a line in `SHOTS` in `shoot.py`.
- Classic look: `startProgress("classic")`. Default is the Warcraft II look.

## Flows worth checking

- Both themes (`m_both`, `m_classic`) for any change to Style.lua or a window.
- Long text: German/French strings, long NPC names, the lore window with many appearances.
- Empty and full states: `browser_empty`, `m_journal`, `m_memorials`.
- Probe something off the happy path (empty search, no target, a window opened twice) and say what you saw.

## Gotchas

- Portraits, 3D models and Blizzard icons render as "?" or a silhouette. Not a bug.
- Minimap and world map are not drawn (a mock green circle); map pins and the minimap button cannot be checked here.
- Timers (`C_Timer.After`) do not run, so anything that waits a frame (like the banner after meeting someone) must be triggered directly, e.g. `__NS.Toast.ShowAchievement(title, 1)`.
- Opening the list and the lore window with slash commands puts them on top of each other; click a row (`MOCK.click(rowFor(...))`) to dock the lore window next to the list.
- The renderer is not the game. Say so in the report, and list what still needs Håkon's in-game test.
