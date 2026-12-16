# ForeverDansk

A World of Warcraft: Forever addon that shows World of Warcraft: Forever in Danish: menus, buttons, panels, stats, system messages, and the text the server sends (quests, gossip, books, NPC and object names). Player chat and other addons' text stay as written.

## Constraints
- Addon only (Lua, XML, TOC). Never modify game files.
- Target World of Warcraft: Forever (TACT product `wowf`, `## Interface: 16001`). Do not assume Retail or Classic APIs exist.
- Must be free. Code reused from `zyaga/wow-forever-japanese` (GPL-2.0) makes this project GPL-2.0.
- Never assign Blizzard globals (`_G.X = ...`) or replace Blizzard functions: it taints secure code on Forever.

## Performance
Hooks run inside the game's frame loop: tooltip post-calls fire on every tooltip refresh (every 0.2 seconds while an item or action button is hovered), ScrollBox hooks on every scroll. Code on these paths must be cheap.
- Look up by key. Exact text goes in a table keyed by the English text. Text with values (numbers, ranges, durations) is normalized to its template and looked up by that key. Never scan a list of patterns for each line.
- State the cost. A loop on a hot path needs a bound that does not grow with the data (the number of translations, spells or keys). Build indexes once at load, not per call.
- Cache per input text where the same text repeats, including misses, and make sure translated Danish text is not translated again. A cache keyed by text the game can produce without limit needs a size bound.
- No per-line garbage: no new tables, closures or string concatenations for each line when a reused local or a precomputed key does the job. Garbage causes collector stutter.
- New hot-path code gets a LuaJIT benchmark run against `tests/client.lua` with the full data, and the numbers go in the commit message.

## Commands
- Verify: `make check` (runs `tests/*_test.lua` with LuaJIT against a stubbed client).
- Coverage: `make coverage` prints translated/total per category for build `BUILD`; `make coverage CATEGORY=<name>` also lists what is missing. Sources are cached in `.cache/<build>`.
- Full coverage: `make report` counts every English string against the addon's tables: the client data of build `BUILD` (GlobalStrings and every DB2 text column) and the server text Forever players have recorded (quests, gossip, books, NPC and object names). `make report COLUMN=<column>` also lists the untranslated strings. `data/coverage/<build>.tsv` and `data/coverage/server.tsv` fix the sources and their hashes; `python3 -I tools/report.py fetch <build>` and `python3 -I tools/report.py fetch-server <commit>` write them.
- Windows: `make windows` rewrites `ForeverDansk/Windows/WindowKeys.lua` from the pinned UI source (the windows of each Blizzard addon and the GlobalStrings tags it mentions). `Windows/Generic.lua` hooks each window's OnShow and swaps those texts; `/fdansk windows` in game lists the hooked windows and how many texts each changed. A window with its own module keeps it for text that changes while open.
- Spell tooltips: rows to translate come from `python3 -I tools/spells.py list <db2 dir> <skill line id>...`; Danish goes in `data/spells_daDK.tsv`, then `python3 -I tools/spells.py lua data/spells_daDK.tsv > ForeverDansk_Trolddomme/Spells_daDK.lua`.
- NPC titles: Danish goes in `data/titles_daDK.tsv`, then `python3 -I tools/spells.py titles data/titles_daDK.tsv > ForeverDansk_Navne/Titles_daDK.lua`; `ns.NPC_TITLES` in `daDK.lua` takes precedence.
- Place names: Danish goes in `data/places_daDK.tsv` (kind, English, Danish, source), then `python3 -I tools/spells.py places data/places_daDK.tsv > ForeverDansk_Stednavne/Places_daDK.lua`. Place names follow the `translate` skill (the Danish Ringenes Herre translation as model: ordinary words are translated, invented names stay).
- Reference texts: `python3 -I tools/reference.py <build>` writes Blizzard's English, German and French texts to `data/reference/<Table>.<Column>.tsv`. Every translation batch given to an agent includes them. They are not part of the addon.
- Install into the game: `make install` copies `ForeverDansk/` and every `ForeverDansk_*` part to `$(WOW_DIR)/Interface/AddOns/`. Override the game folder with `make install WOW_DIR=...`.

## Layout
- `ForeverDansk/Locales/daDK.lua`: `L.KEY = { en = ..., da = ..., by = ... }`. `en` is the English for the current build; a key whose live English differs stays English. `by` names the source of the wording (see the `translate` skill); the addon does not read it.
- Parts: the generated tables live in load-on-demand addons next to `ForeverDansk/`, one per part the options can turn off (`ForeverDansk_Navne`, `_Stednavne`, `_Genstande`, `_Trolddomme`, `_Hverv`) and `ForeverDansk_Dialekt` for the dialect. `ForeverDansk/Locales/Load.lua` loads only the parts the settings use; each part's `Bridge.lua` writes into ForeverDansk's namespace. `make install` and the release zip take every `ForeverDansk*` folder.
- `ForeverDansk/Windows/*.lua`: one file per translated window, with the keys it uses. Each file is listed in the TOC.
- `GLOSSARY.md`: the agreed Danish terms. Translation rules and the review workflow are in the `translate` skill (`.claude/skills/translate/SKILL.md`); load it before translating.
- `/fdansk` in game lists translations whose stored English differs from the client's.
- Dialects: `data/vendelbo_daDK.tsv` holds the saved Vendelbomål form of every Danish word; `make vendelbo` adds rows for new words from the rules in `ForeverDansk_Dialekt/Vendelbo.lua` and writes `ForeverDansk_Dialekt/VendelboWords.lua`, and `ForeverDansk/Locales/Dialect.lua` looks the words up at load. The mixed setting (`blandet`) gives quest texts, gossip greetings and NPC chat the dialect of the speaker's race from `ForeverDansk_Dialekt/Speakers.lua`, written by `tools/speakers.py`. Rules, the user's findings and the review workflow are in the `vendelbo` skill; the other races' registers in the `dialekter` skill.

## Skills
- The `wow-addon-dev` plugin is enabled in `.claude/settings.json` from the fork `madsvcarlsen/WoWAddonAPIAgents` of `JBurlison/WoWAddonAPIAgents`. Use its `wow-client-targets` and `wow-api-index` skills with the `forever` target for API questions.
- To advance the fork's Forever snapshot: in a fork checkout run `npm run check:upstream`, copy the `forever` candidate from `.cache/upstream-report.json` into `plugins/wow-addon-dev/skills/wow-client-targets/references/targets.json`, run `node scripts/prepare-api-sources.mjs` and `node scripts/generate-api-references.mjs`, assign new files in `config/api-owners.json`, update the build rows in `CURRENT-REFERENCES.md`, `RETAIL-BASELINE.md` and `SOURCE-EVIDENCE.md`, run `npm run version:bump -- patch`, `npm run build`, `npm run check` and `npm test`, then open a PR in the fork. Sync upstream with `gh repo sync madsvcarlsen/WoWAddonAPIAgents`.

## Sources
- UI source: `Gethe/wow-ui-source`, branch `forever`.
- The plugin's API catalog is pinned to one Forever build. Compare its `targets.json` `forever.version` with `gh api 'repos/Gethe/wow-ui-source/contents/version.txt?ref=forever' -H 'Accept: application/vnd.github.raw'`. If they differ, read UI code from the `forever` branch head: `gh api 'repos/Gethe/wow-ui-source/contents/<path>?ref=forever' -H 'Accept: application/vnd.github.raw'`.
- `16001` is confirmed in game: `/dump select(4, GetBuildInfo())` returns 16001.
- English strings: `https://wago.tools/db2/GlobalStrings/csv?build=<build>&locale=enUS`, newest `wowf` build from `https://wago.tools/api/builds`.
- Server text: EG Link output (`JIVESCORP/eg-link-output-wowf`, CC BY 4.0, data from Efficient Games), recorded by Forever players' clients, one folder per build. Credit it wherever its data is used. Quest text keeps the client's tokens (`$n`, `$c`, `$r`, `$b`, `$g…;`), so it holds no player names.
