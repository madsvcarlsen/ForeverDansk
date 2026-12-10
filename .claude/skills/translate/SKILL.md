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

## Wording

- Use the terms in `GLOSSARY.md`. A term that is not there is new and goes through review.
- Keep the precise meaning of the English word. Pick the Danish word that means the same, not a looser word that sounds better (Abolish is not Ophæv, Brilliance is not Klarsyn).
- When a word is uncertain, compare Blizzard's German, French and Spanish texts for the same string (`https://wago.tools/db2/<table>/csv?build=<build>&locale=deDE`, also `frFR` and `esES`) and show them in the review table.
- Classic, plain Danish with a role-playing tone. Loanwords that are common in Danish are fine (barriere, portal, talent, energi). Use an English word only when no good Danish word exists or players use it themselves (Boss, Bartender).
- Capitalization follows the English text: "Food & Drink" is "Mad & Drikke". Sentences follow Danish spelling rules.
- Noun + noun is one word (Arkaneksplosion, Ildkugle, Arkanskade, Togtboss). Adjective + noun is two words (Levende Bombe).
- Genitive of a name: Xs, and X' after s, x or z. Use `%G` in a Danish format for a name the client fills in.
- Units in values: yards become meter, sec becomes sek, hours become timer.
- Place names and the names of people stay English.

## Where text comes from

- GlobalStrings: add `L.KEY = { en = ..., da = ... }` to `ForeverDansk/Locales/daDK.lua` with `en` copied from the wago.tools GlobalStrings CSV for the current build. A key whose live English differs stays English; `/fdansk` lists such keys in game.
- Client data (race, class, creature type, item subclass, NPC title): word tables in `daDK.lua` (`ns.UNIT_WORDS`, `ns.ITEM_WORDS`, `ns.NPC_TITLES`, `ns.CLASSES`).
- Spell names, spell descriptions, aura descriptions and item effects: DB2 data. List rows with `python3 -I tools/spells.py list .cache/<build> <skill line id>...`, add the Danish to `data/spells_daDK.tsv` with the same `{n}` values, and regenerate `ForeverDansk/Locales/Spells_daDK.lua` with `tools/spells.py lua`.
- `make coverage` shows translated/total per category; `make coverage CATEGORY=<name>` lists what is missing.

## Code

- Tooltips are safe to translate. Use a `TooltipDataProcessor` post-call for item, spell, unit and aura tooltips, and `ns.tooltipOwner` for tooltips that a frame builds itself.
- Window text: post-hook the function that writes it with `hooksecurefunc` and translate with `ns.translator` or `ns.translate`. Never assign Blizzard globals or replace Blizzard functions.
- Never write into the spellbook's text: Blizzard measures it on a protected path, which taints the spellbook. Check the Forever UI source for secure templates before translating a new window.
- Names on line 1 of unit and item tooltips stay as written.
- Each window module has a test in `tests/` that loads it with `client.load` and checks the Danish output.
