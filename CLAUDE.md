# ForeverDansk

A World of Warcraft: Forever addon that shows the standard Blizzard UI in Danish: menus, buttons, panels, stats and system messages. Quest text and dialogue are out of scope.

## Constraints
- Addon only (Lua, XML, TOC). Never modify game files.
- Target World of Warcraft: Forever (TACT product `wowf`, `## Interface: 16001`). Do not assume Retail or Classic APIs exist.
- Must be free. Code reused from `zyaga/wow-forever-japanese` (GPL-2.0) makes this project GPL-2.0.
- Never assign Blizzard globals (`_G.X = ...`) or replace Blizzard functions: it taints secure code on Forever.

## Skills
- The `wow-addon-dev` plugin (JBurlison/WoWAddonAPIAgents) is enabled in `.claude/settings.json`. Use its `wow-client-targets` and `wow-api-index` skills with the `forever` target for API questions.

## Sources
- UI source: `Gethe/wow-ui-source`, branch `forever`.
- English strings: `https://wago.tools/db2/GlobalStrings/csv?build=<build>&locale=enUS`, newest `wowf` build from `https://wago.tools/api/builds`.
