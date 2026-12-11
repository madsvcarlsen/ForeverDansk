---
name: vendelbo
description: Rules and workflow for the Vendelbomål dialect in ForeverDansk. Use before adding or changing a Vendelbo word, ending or phrase, and before changing how the dialect is applied.
---

# Vendelbo

Vendelbomål is the dialect of Vendsyssel in North Jutland. ForeverDansk offers it as a setting on top of standard Danish: `/fdansk dialekt vendelbo`, then `/reload`; `/fdansk dialekt standard` switches back. The lookup order is Vendelbo, then standard Danish, then English.

The user understands Vendelbomål from their grandparents but does not speak it. The user is the ear; sources are the evidence. Every form needs one of the two.

## Workflow

1. Collect the standard Danish words or phrases that sound too standard. The user gives examples from the game; for a sweep, list the most frequent Danish words in the data (`data/*.tsv` column 3 and the `da` values in `ForeverDansk/Locales/daDK.lua`) that have no dialect form yet.
2. Find each form in `sources.md` (rules R1–R33, word list in section 3) or a new source. Mark it **attested** when a source prints it, **derived** when it comes from a sound rule, **open** when neither gives it. Open words stay standard Danish.
3. Show the user a table: Danish | Vendelbo | attested, derived or open | source or rule. Recommend a form where sources disagree, and wait for the user's choice.
4. Add the approved forms to `ForeverDansk/Locales/Vendelbo.lua`, run `make check`, install with the `test-ingame` skill, and let the user read them in game.
5. Commit after the user accepts. Put new sources and rules in this skill in the same commit.

The step is done when every word in the table is attested, derived or open, and the user has accepted the table.

Whole texts translated into Vendelbo by agents follow "Translating with agents" in the `translate` skill.

## How the dialect is applied

- `ForeverDansk/Locales/Vendelbo.lua` holds three tables:
  - `ns.DIALECTS.vendelbo`: whole words, lower case (`vand = "wåj"`). The capitalized form follows by itself (Vand → Wåj).
  - `ns.DIALECTS.vendelbo_endings`: word endings as Lua patterns, applied when the whole word has no entry (`{ "vand$", "wåj" }` turns Kildevand into Kildewåj).
  - `ns.DIALECTS.vendelbo_phrases`: whole phrases in standard Danish, replaced before the words, as plain text (`{ "mens du spiser", "…" }`). The result still goes through the word list.
- `ForeverDansk/Locales/Dialect.lua` runs once at load, after all locale files and before the windows. It rewrites every Danish string in `ns.L`, the name tables and `SPELL_TEXTS`, so lookups while playing are unchanged. Colour codes and `%s`/`{1}` values are kept.
- The setting lives in `ForeverDanskDB.dialect`, a SavedVariable that the TOC loads before the addon's files (`LoadSavedVariablesFirst`).
- Cost: login is about 11 ms without the dialect and 41 ms with it (`luajit -joff` on the full data). A new rule type that runs per word gets the same benchmark, with the numbers in the commit message.

## Rules and words

`sources.md` in this folder is the reference: 33 rules (sound rules, gender and articles, pronouns, verb paradigms, negation, adjectives), a word list of 223 rows and the composed phrases, each with source and page. Read the rule or row before proposing a form.

Decisions the sources and the user made:
- Negation is entj; ikki comes only from Wikipedia.
- vand is wåj (Grønborg vòj), also as the ending of compounds (Kildewåj).
- -ig, -igt, -lig, -ligt end in -i, -li (muligt → muli); sigt and krig keep their ending.
- "mens du spiser" is "mæn do eer" (æde, printed by Jensen); the present tense of spise is not printed anywhere.
- det is de; dæ is der. vil is wel; wil is the past tense.
- Gender-dependent words (en/et, the suffixed article, min/din) stay standard Danish, because the data does not know the gender of a noun.
- Present participles (-ende → -i) stay standard Danish, because the ending cannot be told apart from infinitives in -nde.

## Spelling

Write for a reader, not for a phonetician: å rather than aa, w and tj as the rules give them, no apostrophes for stød, no length marks. Keep the capitalization of the standard Danish word.

## Sources

Listed with URLs and readability in section 1 of `sources.md`. The main ones are J. M. Jensen, "Et Vendelbomåls Lyd- og Formlære" (1902, archive.org `etvendelbomlsly00jensgoog`), O. L. Grønborg, "Optegnelser på Vendelbomål" (1884, archive.org `optegnelserpven01grgoog`), Bent Jul Nielsen, "Signalement af vendelbomålet" (Ord & Sag 4, 1984) and Inger Schoonderbeek Hansen on Jens Thise (Ord & Sag 23, 2003). Jysk Ordbog works at https://jyskordbog.dk/jyskordbog/ for entries up to about H. Grønborg's printed è and æ are swapped (Jensen p. VII).
