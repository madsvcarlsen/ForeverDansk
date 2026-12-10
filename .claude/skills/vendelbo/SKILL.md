---
name: vendelbo
description: Rules and workflow for the Vendelbomål dialect in ForeverDansk. Use before adding or changing a Vendelbo word, ending or phrase, and before changing how the dialect is applied.
---

# Vendelbo

Vendelbomål is the dialect of Vendsyssel in North Jutland. ForeverDansk offers it as a setting on top of standard Danish: `/fdansk dialekt vendelbo`, then `/reload`; `/fdansk dialekt standard` switches back. The lookup order is Vendelbo, then standard Danish, then English.

The user understands Vendelbomål from their grandparents but does not speak it. The user is the ear; sources are the evidence. Every form needs one of the two.

## Workflow

1. Collect the standard Danish words or phrases that sound too standard. The user gives examples from the game; for a sweep, list the most frequent Danish words in the data (`data/*.tsv` column 3 and the `da` values in `ForeverDansk/Locales/daDK.lua`) that have no dialect form yet.
2. Find each form in a source (see Sources). Mark it **attested** when a source prints it, **derived** when it comes from a sound rule, **open** when neither gives it. Open words stay standard Danish.
3. Show the user a table: Danish | Vendelbo | attested, derived or open | source or rule. Recommend a form where sources disagree, and wait for the user's choice.
4. Add the approved forms to `ForeverDansk/Locales/Vendelbo.lua`, run `make check`, install with the `test-ingame` skill, and let the user read them in game.
5. Commit after the user accepts. Put new sources and rules in this skill in the same commit.

The step is done when every word in the table is attested, derived or open, and the user has accepted the table.

## How the dialect is applied

- `ForeverDansk/Locales/Vendelbo.lua` holds three tables:
  - `ns.DIALECTS.vendelbo`: whole words, lower case (`vand = "wøj"`). The capitalized form follows by itself (Vand → Wøj).
  - `ns.DIALECTS.vendelbo_endings`: word endings as Lua patterns, applied when the whole word has no entry (`{ "vand$", "wøj" }` turns Kildevand into Kildewøj).
  - `ns.DIALECTS.vendelbo_phrases`: whole phrases in standard Danish, replaced before the words, as plain text (`{ "mens du spiser", "…" }`). The result still goes through the word list.
- `ForeverDansk/Locales/Dialect.lua` runs once at load, after all locale files and before the windows. It rewrites every Danish string in `ns.L`, the name tables and `SPELL_TEXTS`, so lookups while playing are unchanged. Colour codes and `%s`/`{1}` values are kept.
- The setting lives in `ForeverDanskDB.dialect`, a SavedVariable that the TOC loads before the addon's files (`LoadSavedVariablesFirst`).
- Cost: login is about 12 ms without the dialect and 35 ms with it (`luajit -joff` on the full data). A new rule type that runs per word gets the same benchmark, with the numbers in the commit message.

## Sound rules

From the Danish Wikipedia article (below). Each rule gives a derived form; an attested form always wins.

| Rule | Examples |
|---|---|
| v at the start of a word → w | var → war, vide → wæ, våben → wåben |
| g before e, i, æ, ø → j | gik → jik, gilde → jil, gæs → jæs |
| k before e, i, æ, ø, y → tj | kirke → tjerk, køn → tjøn, kende → tjej |
| written nd → j | spand → spaj, Sjælland → Sjællaj, vand → wøj |
| hv keeps the h, as hw | hvid → hwitj |
| soft d between or after vowels drops | (no attested example yet) |
| t after n, l and in place of stød → tj | salt → såltj, tænkt → tentj, vente → wentj |
| adjectives in -igt drop the t | muligt → mulig (the user's ear) |

## Attested words

From the sample text and examples in the Wikipedia article: du → do, hun → hon, nu → no, meget → møj, til → te, og/at → å (the source writes "aa"), ikke → ikki, eller → helle, der → dæ, alle → oll, efter → etter, var → war, har → ha, fik → fæk, kom → kam, bliver → blywe, færdig → faere, selv → siel, sammen → sammel, kunne → ku, skulle → skul, alligevel → ilywal, hvor → hvar. From the user: vand → wøj, jeg → a.

Grammar the article states but the data does not use yet: three genders with the indefinite articles i (masc.), an (fem.), a (neut.) and suffixed definites -i, -en, -je (katti, skåw'len, træjje); min → mej (masc.), min (fem.), met (neut.).

## Spelling

Write for a reader, not for a phonetician: å rather than aa, w and tj as the rules give them, no apostrophes for stød, no length marks. Keep the capitalization of the standard Danish word.

## Sources

- Danish Wikipedia, "Vendelbomål": https://da.wikipedia.org/wiki/Vendelbom%C3%A5l. A short overview without footnotes; the sample text is from Jens Thise, "Livet i Sognefogedgaarden" (1922–23).
- Jysk Ordbog (jyskordbog.dk) and Peter Skautrup Centret: not reachable at the last attempt.
- To look for: J. M. Jensen, "Et Vendelbomaals Lyd- og Formlære" (1902); Bent Jul Nielsen, "Bidrag til Vendelbomålets fonologi" (1984); Arne Espegaard, "Vendsysselsk ordbog" (1972–2000).
