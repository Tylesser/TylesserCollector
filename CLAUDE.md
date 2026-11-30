# Tylesser - Collector

Records WoW Forever game data while the player plays (2026-11-24; private at first, public on the stores since the
user's "lets put collector addon to store and let them post to tylesser.com"). Forever only (Interface 16001).
Players upload `SavedVariables/TylesserCollector.lua` on https://tylesser.com/collect/ (tylesser-site `upload/`); the
Tylesser - Data addon (`Addons/TylesserData`, its `build/collect.py`) is built weekly from every install's newest file.

- `Collector.lua`: the events and what each records (the header lists every kind). Rules: every value goes through
  `Plain` / `Num` / `Str` / `Bool` (secret values are skipped, never compared or joined); **never a player**: only
  Creature / Vehicle / GameObject GUIDs are parsed (`ns.ParseGUID`), mail you can reply to is a player's and skipped;
  errors inside a handler go to `TylesserCollectorDB.errors`, never on screen. Post hooks only
  (`C_Container.UseContainerItem`, `TakeTaxiNode`, `C_GossipInfo.SelectOption`).
- `DB.install`: an anonymous random ID per install (24 hex digits), so the uploads of one install replace each other
  (a growing file is never counted twice) and a player can ask for removal (`/tcollect id`).
- `UI.lua`: the `/tcollect` window (kinds, searchable list, details, Show on map, Upload, Pause).
- `Tylesser.lua` and `Media/` are the shared Tylesser look: identical in every addon (md5).
- Tests (outside the repo): `node tools/harness/run.js collector_test.lua E:/Games/Wow/Addons/TylesserCollector`
  (records a whole game-like session, prints it as `SAVEDFILE:` for the chain test) and
  `python -I tools/collector/test_collect.py` (merge + build + the data addon's API, including that saved file).
- The store IDs (`X-Curse-Project-ID`, `X-Wago-ID`) come from the user once the projects exist.
- Encounters: loot after ENCOUNTER_END ties creatures to the encounter; TylesserData keeps it and Codex's dungeon
  journal build (`tools/data/dungeon_journal.py --collected`) turns it into drops. **No positions inside instances**
  (2026-11-30, the user's test in game: `C_Map.GetBestMapForUnit` gives the zone outside, `GetPlayerMapPosition`
  nil), so nothing records spots there: an ENCOUNTER_START spot recorder was built and taken out again.
- Display IDs (2026-11-30, the journal's portraits): `ns.DisplayOf(unit)` shows the unit on a hidden PlayerModel of
  ours (alpha 0, off screen; `SetUnit` + `GetDisplayInfo`, then `ClearModel`), once per creature (`npc.display`).
