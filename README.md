# ForeverDansk

A World of Warcraft: Forever addon that shows the game in Danish: menus, windows, tooltips, spells, items and system messages. Install it from CurseForge or copy the `ForeverDansk` folder into `Interface/AddOns`.

- Hold Alt over a tooltip to see the English original.
- `/fdansk dialekt vendelbo` and `/reload` switch to the Vendsyssel dialect; `/fdansk dialekt rigsdansk` switches back to rigsdansk.

## Translated so far

<!-- coverage -->
| | Translated | Total | % |
|---|---:|---:|---:|
| All English text | 74,328 | 166,587 | 44.6% |
| Client data | 64,214 | 100,686 | 63.8% |
| Server text | 10,114 | 65,901 | 15.3% |
| GlobalStrings in a hooked window | 8,246 | 22,389 | 36.8% |
| Vendelbomål (Danish words that differ from rigsdansk) | 22,774 | 33,781 | 67.4% |
<!-- /coverage -->

Unique English strings in the game's client data and in the text the server sends. [COVERAGE.txt](COVERAGE.txt) has the count per table and column, made with `make report`.

## Data

- Client data from [wago.tools](https://wago.tools) and Blizzard's UI source ([Gethe/wow-ui-source](https://github.com/Gethe/wow-ui-source)).
- Server text from [Efficient Games](https://efficient.games), licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) ([EG Link output](https://github.com/JIVESCORP/eg-link-output-wowf)), and the Classic world database of [cmangos](https://github.com/cmangos/classic-db). Both are used to count text; the addon ships neither.
