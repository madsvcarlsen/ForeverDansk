# ForeverDansk

A World of Warcraft: Forever addon that shows the game in Danish: menus, windows, tooltips, spells, items and system messages. Install it from CurseForge or copy the `ForeverDansk` folder into `Interface/AddOns`.

- Hold Alt over a tooltip to see the English original.
- `/fdansk dialekt vendelbo` and `/reload` switch to the Vendsyssel dialect; `/fdansk dialekt standard` switches back.

## Translated so far

<!-- coverage -->
| | Translated | Total | % |
|---|---:|---:|---:|
| All English text | 32,354 | 166,587 | 19.4% |
| Client data | 32,354 | 100,686 | 32.1% |
| Server text | 0 | 65,901 | 0.0% |
| GlobalStrings in a hooked window | 8,218 | 22,389 | 36.7% |
<!-- /coverage -->

Unique English strings in the game's client data and in the text the server sends. [COVERAGE.txt](COVERAGE.txt) has the count per table and column, made with `make report`.

## Data

- Client data from [wago.tools](https://wago.tools) and Blizzard's UI source ([Gethe/wow-ui-source](https://github.com/Gethe/wow-ui-source)).
- Server text from [Efficient Games](https://efficient.games), licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) ([EG Link output](https://github.com/JIVESCORP/eg-link-output-wowf)), and the Classic world database of [cmangos](https://github.com/cmangos/classic-db). Both are used to count text; the addon ships neither.
