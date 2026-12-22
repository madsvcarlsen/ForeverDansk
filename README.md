# ForeverDansk

A World of Warcraft: Forever addon that shows the game in Danish: menus, windows, tooltips, spells, items and system messages. Install it from CurseForge or copy the `ForeverDansk` folder into `Interface/AddOns`.

- Hold Alt over a tooltip to see the English original.
- `/fdansk dialekt østvendelbo` and `/reload` switch to East Vendelbo (østvendelbomål), the dialect of eastern Vendsyssel; `/fdansk dialekt rigsdansk` switches back to rigsdansk. `/fdansk dialekt blandet` keeps everything in rigsdansk except what NPCs say, which follows the speaker's race: dwarves speak østvendelbomål. The setting is also in the addon's options page.

## Translated so far (Based on known strings, some may be missing)

<!-- coverage -->
| | Translated | Total | % |
|---|---:|---:|---:|
| All English text | 120,442 | 166,587 | 72.3% |
| Client data | 64,721 | 100,686 | 64.3% |
| Server text | 55,721 | 65,901 | 84.6% |
| GlobalStrings in a hooked window | 8,084 | 22,389 | 36.1% |
| Østvendelbomål (Danish words that differ from rigsdansk) | 33,895 | 56,700 | 59.8% |
<!-- /coverage -->

Unique English strings in the game's client data and in the text the server sends. [COVERAGE.txt](COVERAGE.txt) has the count per table and column, made with `make report`.

## Data

- Client data from [wago.tools](https://wago.tools) and Blizzard's UI source ([Gethe/wow-ui-source](https://github.com/Gethe/wow-ui-source)).
- Server text from [Efficient Games](https://efficient.games), licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) ([EG Link output](https://github.com/JIVESCORP/eg-link-output-wowf)), and the Classic world database of [cmangos](https://github.com/cmangos/classic-db). Both are used to count text. The mixed dialect setting ships facts derived from both in `ForeverDansk_Dialekt/Speakers.lua`: the race of each NPC (EG creature data with wago.tools display tables) and who says each quest text (EG quest texts, else the quest givers in cmangos).
