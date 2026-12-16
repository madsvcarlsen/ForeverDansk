---
name: translate
description: Rules and workflow for adding or changing Danish translations in ForeverDansk. Use before translating any window, tooltip, spell, item or other game text, and before changing an existing Danish word.
---

# Translate

## Review with the user

1. Every new or changed Danish word goes to the user as a table: English | Dansk, with alternatives where the word is uncertain. For sentence-length text, show the key terms instead of whole sentences.
2. When the user objects to a word, give several alternatives with a short note each, recommend one, and wait for the choice.
3. Install with the `test-ingame` skill so the user can see the text. Commit and push only after the user has accepted the table.
4. Every agreed term goes in `GLOSSARY.md` in the same change.

## Translating with agents

A translation agent is a translator: it reads each row, understands it in context and writes the Danish itself. Word swaps by rule already exist in the addon (`ForeverDansk/Locales/Dialect.lua`), so text produced by a script adds nothing.

- Split the rows into chunks of at most 150 short rows or 60 long texts (spell and item descriptions), so an agent can write every row in one session.
- Give every agent the same terms: `GLOSSARY.md`, and `sources.md` for Vendelbo. Consistency comes from the shared terms.
- Put this paragraph in every brief: "Translate every row yourself, one row at a time, and write the output file with the Write tool. Word maps, regular expressions and generator scripts do not count as translation and the chunk will be rerun. The only script you may run is a check that ids, column count and placeholders match the input. List the rows you are unsure of in your report."
- When merging a chunk, write the model ID of the agent you launched (for example `claude-haiku-5-5`) in the `by` field of every row it translated, unless the user changes the row (see the provenance rule above).
- When a chunk comes back, check ids and placeholders, and read 20 rows. A chunk whose report or output shows a script (the same mechanical change on every row, a script file in the scratchpad) is rerun with the same brief.

## Cross-check every name

A changed or new name (item, NPC, place, object, spell, faction, quest title) is changed in every text that uses it, in the same change:
1. Search the English name in every `data/*_daDK.tsv` and `ForeverDansk/Locales/daDK.lua` (`rg -n '<English name>' data ForeverDansk/Locales/daDK.lua`), and the old Danish form the same way.
2. In each hit, the Danish must use the new name: the same word, bent for the sentence (definite after "the", plural, genitive). Recipes, quest objectives, quest titles and descriptions count.
3. Show these rows in the review table with the name itself.

The step is done when both searches show no row with the old Danish form and every English hit has the new name.

## Wording

- Use the terms in `GLOSSARY.md`. A term that is not there is new and goes through review.
- Keep the precise meaning of the English word. Pick the Danish word that means the same, not a looser word that sounds better (Abolish is not Ophæv, Brilliance is not Klarsyn).
- Compare Blizzard's German and French texts for the same row and show them in the review table. `data/reference/<Table>.<Column>.tsv` holds the English, German and French side by side (written by `python3 -I tools/reference.py <build> [Table.Column ...]`; add a column to `COLUMNS` in that script to get another table). Every batch of names or titles given to an agent carries the German and French text beside each English line, and the agent uses them for the meaning (Forlorn Cavern is "düstere" and "lugubre", not abandoned).
- Classic, plain Danish with a role-playing tone. Loanwords that are common in Danish are fine (barriere, portal, talent, energi). Use an English word only when no good Danish word exists or players use it themselves (Boss, Bartender).
- Capitalization follows the English text: "Food & Drink" is "Mad & Drikke". Sentences follow Danish spelling rules.
- Item names are indefinite unless the English has "the" (Dark Iron Map = Mørkjern-kort). Places and named weapons may be definite (Golakka-krateret, Udsletteren).
- Noun + noun is one word (Arkaneksplosion, Ildkugle, Arkanskade, Togtboss). Adjective + noun is two words (Levende Bombe).
- Genitive of a name: Xs, and X' after s, x or z. Use `%G` in a Danish format for a name the client fills in.
- Units in values: yards become meter, sec becomes sek, hours become timer.
- Names of people follow the Danish translations of Ringenes Herre and Harry Potter: a name made of ordinary words is translated (Sparkfingers is Gnistfingre, Shadowspear is Skyggespyd), and an invented name gets a Danish-looking spelling where the sound stays the same (Raena is Ræna, Pomeroy is Pomeroj, Lawry is Lavri). Common first names that Danish uses too stay as written (Michael, Christopher).
- Place names follow the Danish translation of Ringenes Herre: a name made of ordinary words is translated (Rivendell is Kløvedal, Misty Mountains is Tågebjergene), and an invented name stays (Mordor, Orgrimmar, Teldrassil).
  - A name without "The" has no ending: Ironforge is Jernsmedje, as Rivendell is Kløvedal.
  - "The X" takes the definite ending on the noun: The Cauldron is Kedlen, The Dragonmurk is Dragemørket.
  - An adjective with a noun keeps its article: Den Svidende Kløft, De Golde Sletter.
  - A place name built from a name plus an ordinary noun is one word: Elwynnskoven, Arathihøjlandet, Orgrimmarportene. A clan, faction or city name before a noun that is not a place is decided case by case (Sortklippe-orkerne, Defias Broderskabet). A name of a person in the genitive has no hyphen: Featherbeards Hytte.
  - A name that the game uses in a text with other words (a quest, a spell) follows the same table.

## Where text comes from

- Every translation records its source in a `by` field, which names where the wording came from, not who typed it into the file: the GitHub username of the user (for example `madsvcarlsen`) when the user wrote, chose or corrected the word, even if an agent entered it; the model ID (for example `claude-haiku-5-5`) when a model produced the wording and the user did not change it; `unknown` when neither is known. In `data/*_daDK.tsv` it is the fourth column; in `daDK.lua` it is `L.KEY = { en = ..., da = ..., by = ... }`. A changed translation gets the new source. `make report` counts translations per source.

- GlobalStrings: add `L.KEY = { en = ..., da = ... }` to `ForeverDansk/Locales/daDK.lua` with `en` copied from the wago.tools GlobalStrings CSV for the current build. A key whose live English differs stays English; `/fdansk` lists such keys in game.
- Client data (race, class, creature type, item subclass, NPC title): word tables in `daDK.lua` (`ns.UNIT_WORDS`, `ns.ITEM_WORDS`, `ns.NPC_TITLES`, `ns.CLASSES`).
- Spell names, spell descriptions, aura descriptions and item effects: DB2 data. List rows with `python3 -I tools/spells.py list .cache/<build> <skill line id>...`, add the Danish to `data/spells_daDK.tsv` with the same `{n}` values, and regenerate `ForeverDansk_Trolddomme/Spells_daDK.lua` with `tools/spells.py lua`.
- `make coverage` shows translated/total per tooltip category; `make coverage CATEGORY=<name>` lists what is missing. `make report` counts every English string in the client data; `make report COLUMN=<Table.Column>` lists what is missing there.

## Code

- Tooltips are safe to translate. Use a `TooltipDataProcessor` post-call for item, spell, unit and aura tooltips, and `ns.tooltipOwner` for tooltips that a frame builds itself.
- Window text: post-hook the function that writes it with `hooksecurefunc` and translate with `ns.translator` or `ns.translate`. Never assign Blizzard globals or replace Blizzard functions.
- Drop-down and context menus (`Blizzard_Menu`) stay English. Any addon code inside the menu system taints it, and the menu then fails on secret values (`IsMouseOver`, `GetRect`), also out of combat.
- Never write into the spellbook's text: Blizzard measures it on a protected path, which taints the spellbook. Check the Forever UI source for secure templates before translating a new window.
- Names on line 1 of unit and item tooltips stay as written.
- Each window module has a test in `tests/` that loads it with `client.load` and checks the Danish output.
