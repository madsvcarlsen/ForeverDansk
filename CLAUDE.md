# ForeverDansk

A World of Warcraft: Forever addon that shows the standard Blizzard UI in Danish: menus, buttons, panels, stats and system messages. Quest text and dialogue are out of scope.

## Constraints
- Addon only (Lua, XML, TOC). Never modify game files.
- Target World of Warcraft: Forever (TACT product `wowf`, `## Interface: 16001`). Do not assume Retail or Classic APIs exist.
- Must be free. Code reused from `zyaga/wow-forever-japanese` (GPL-2.0) makes this project GPL-2.0.
- Never assign Blizzard globals (`_G.X = ...`) or replace Blizzard functions: it taints secure code on Forever.

## Skills
- The `wow-addon-dev` plugin is enabled in `.claude/settings.json` from the fork `madsvcarlsen/WoWAddonAPIAgents` of `JBurlison/WoWAddonAPIAgents`. Use its `wow-client-targets` and `wow-api-index` skills with the `forever` target for API questions.
- To advance the fork's Forever snapshot: in a fork checkout run `npm run check:upstream`, copy the `forever` candidate from `.cache/upstream-report.json` into `plugins/wow-addon-dev/skills/wow-client-targets/references/targets.json`, run `node scripts/prepare-api-sources.mjs` and `node scripts/generate-api-references.mjs`, assign new files in `config/api-owners.json`, update the build rows in `CURRENT-REFERENCES.md`, `RETAIL-BASELINE.md` and `SOURCE-EVIDENCE.md`, run `npm run version:bump -- patch`, `npm run build`, `npm run check` and `npm test`, then open a PR in the fork. Sync upstream with `gh repo sync madsvcarlsen/WoWAddonAPIAgents`.

## Sources
- UI source: `Gethe/wow-ui-source`, branch `forever`.
- The plugin's API catalog is pinned to one Forever build. Compare its `targets.json` `forever.version` with `gh api 'repos/Gethe/wow-ui-source/contents/version.txt?ref=forever' -H 'Accept: application/vnd.github.raw'`. If they differ, read UI code from the `forever` branch head: `gh api 'repos/Gethe/wow-ui-source/contents/<path>?ref=forever' -H 'Accept: application/vnd.github.raw'`.
- `16001` matches `version.txt` (1.60.1) and the TOC of `zyaga/wow-forever-japanese`. Confirm it in game with `/dump select(4, GetBuildInfo())`.
- English strings: `https://wago.tools/db2/GlobalStrings/csv?build=<build>&locale=enUS`, newest `wowf` build from `https://wago.tools/api/builds`.
