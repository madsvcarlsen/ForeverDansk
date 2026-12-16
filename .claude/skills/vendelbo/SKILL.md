---
name: vendelbo
description: Rules and workflow for the Vendelbomål dialect in ForeverDansk. Use before adding or changing a Vendelbo word, ending or phrase, and before changing how the dialect is applied.
---

# Vendelbo

ForeverDansk offers East Vendelbo (østvendelbomål), the dialect of eastern Vendsyssel in North Jutland, as a setting on top of standard Danish: `/fdansk dialekt østvendelbo` (or `vendelbo`), then `/reload`; `/fdansk dialekt rigsdansk` switches back. The lookup order is Vendelbo, then standard Danish, then English.

The user grew up with East Vendelbo and understands it but does not speak it. Where sources differ by area, the East Vendelbo form wins, and the user's memory of East Vendelbo (tjøj, awekat) outranks a source from elsewhere in Vendsyssel. The internal key stays `vendelbo` so saved settings keep working. The user is the ear; sources are the evidence. Every form needs one of the two.

## Workflow

1. Collect the standard Danish words or phrases that sound too standard. The user gives examples from the game; for a sweep, list the most frequent Danish words in the data (`data/*.tsv` column 3 and the `da` values in `ForeverDansk/Locales/daDK.lua`) that have no dialect form yet.
2. Find each form in `sources.md` (rules R1–R33, word list in section 3) or a new source. Mark it **attested** when a source prints it, **derived** when it comes from a sound rule, **open** when neither gives it. Open words take the form the tool proposes from the rules.
3. Show the user a table: Danish | Vendelbo | attested, derived or open | source or rule. Recommend a form where sources disagree, and wait for the user's choice.
4. Add the approved forms to `ForeverDansk_Dialekt/Vendelbo.lua`, run `make check`, install with the `test-ingame` skill, and let the user read them in game.
5. Commit after the user accepts. Put new sources and rules in this skill in the same commit.

The step is done when every word in the table is attested, derived or open, and the user has accepted the table.

Whole texts translated into Vendelbo by agents follow "Translating with agents" in the `translate` skill.

## How the dialect is applied

- Every Danish word has a saved Vendelbo form in `data/vendelbo_daDK.tsv` (Danish word as written in the text, Vendelbo form). That file is the source of truth: corrections are made in it, by hand or by review agents. The addon computes nothing; it only looks words up.
- `make vendelbo` runs `luajit tools/vendelbo.lua`, which adds a row for every Danish word in the addon's text that the file does not have yet and never changes a saved row, and then writes `ForeverDansk_Dialekt/VendelboWords.lua` (the rows whose form differs). Run it after adding translations, then review the new rows. `luajit tools/vendelbo.lua redo` also proposes again for saved rows that are still the standard word and not on the keep list.
- The tool proposes a form for a new word in this order: whole word, prefix, word ending, compound with a word-list part, sound rules. An all-caps word takes the saved form of its lowercase word in capitals (DETTE, not DET). The rules live in `ForeverDansk_Dialekt/Vendelbo.lua`:
  - `ns.DIALECTS.vendelbo`: whole words, lower case (`vand = "wåj"`). The capitalized form follows by itself (Vand → Wåj).
  - `ns.DIALECTS.vendelbo_prefixes`: prefixes with a fixed form (over- → øwer-, ind- → ej-, efter- → etter-, gen- → jen-, på- → på-). The rest of the word is proposed like a word of its own, without the vowel rules (Overdommer → Øwerdommer, Overtid → Øwertij).
  - `ns.DIALECTS.vendelbo_endings`: word endings as Lua patterns (`{ "vand$", "wåj" }` turns Kildevand into Kildewåj). Each pattern ends in a plain letter before `$`. The ending's form is final; the part before it gets the sound and vowel rules (følgende → følgi, not følji). A third value is a pattern the part before the ending must match: the -ig rules need a vowel there, so roots keep their g (rig, kig → tjig, pligt → plitj). A rule that returns the ending unchanged keeps it as written (`{ "[sS]vende$", "%0" }`: følgesvende → føljesvende); anchored at the start (`^[hH]ende$`) it keeps the whole word.
  - `ns.DIALECTS.vendelbo_sounds`: sound rules as Lua patterns, applied in order.
  - `ns.DIALECTS.vendelbo_vowels`: the vowel rules R7, R11–R15 and R23 on the first syllable, applied after the sound rules to words that are not split as compounds. The final -e stays after a consonant with l or r (bitre, knogle, klistrede → klistre). The rules cannot see stress or vowel length, so their proposals need review.
  - `ns.DIALECTS.vendelbo_stressed`: word endings of loanwords and -ere verbs, which carry the stress on a later syllable. Words with these endings get no vowel rules (metal, musik, energisk, studere, melodi).
  - `ns.DIALECTS.vendelbo_phrases`: whole phrases in standard Danish, replaced at load before the word lookup, as plain text and only as whole words (`{ "mens du spiser", "…" }`). The phrase's form is final and does not go through the word list, so "ved siden" → "we siden" keeps siden. A phrase is searched only in texts that hold its key word.
- A compound is split only when its first part is a word of the text, alone or with a linking -s or -e (Kastetid, Ansigtshår), and the last part is not a function word, a possessive or a verb form (på, mens, siden, mine, gøre). This keeps -lord, -rum, -skår, -klæder and -kvinde from being read as ord, rum, år, æder and vinde.
- Gender: `data/vendelbo_gender.tsv` holds the gender of each word that follows en, min, din or sin in the text (m, f, n, adj, or - when unknown), with its Jysk Ordbog entry, or the printed source for a gender set by hand (dør, hånd, ild and bog feminine, G p. 266–270; tid feminine, T l. 6). `python3 -I tools/vendelbo_gender.py` fills new rows from Jysk Ordbog (`https://jyskordbog.dk/jyskordbog/servlet?func=search&str=<word>`, then `func=entry&id=<id>`), reading the genus line and preferring a gender marked Vends; `retry` looks up the rows marked -. A compound takes the gender of its last part when its first part has an entry too, so a word ending is not read as a noun (modstander is not ander). `make vendelbo` then writes `data/vendelbo_pairs.tsv` ("en hest" → "i hest"; "en af" keeps the numeral, "jej af"); an adjective between article and noun is skipped, and an unknown noun is taken as masculine, the most common gender (J §316–318). Correct a gender in the TSV by hand.
- `data/vendelbo_keep.txt` lists Danish words that also occur in English text, alone or with a genitive -s: names and loanwords such as Varian, Archimondes and mana. The tool leaves them as written. Regenerate it with `python3 -I tools/spells.py keep > data/vendelbo_keep.txt` after `make report` has filled `.cache`, which supplies the names from quests and dialogue.
- `ForeverDansk/Locales/Dialect.lua` runs once at load, after all locale files and before the windows. It rewrites every Danish string in `ns.L`, the name tables (spells, pages, items, places, factions, NPC titles, ranks and roles, classes, talent trees, spell subtexts) and `SPELL_TEXTS` by word lookup, so lookups while playing are unchanged. Article pairs (`ns.DIALECT_PAIRS`) are looked up before the words. Colour codes, `|n`, `|r` and `%s`/`{1}` values are kept.
- The setting lives in `ForeverDanskDB.dialect`, a SavedVariable that the TOC loads before the addon's files (`LoadSavedVariablesFirst`).
- `blandet` (mixed) leaves every table in standard Danish except the quest texts whose speaker the data knows: `ns.TEXT_SPEAKERS` in `ForeverDansk_Dialekt/Speakers.lua` maps the English text to the speaker's race, and `Dialect.lua` gives those texts the dialect once at load. Chat lines and gossip greetings get it when shown, from the speaker's GUID in the chat event or the gossip NPC (`ns.speak`, cached per text). Objectives, titles and emotes stay standard. `tools/speakers.py` writes only the race codes in its `USED` set. `tools/speakers.py <build>` writes the file: the race of each creature from the EG creature data and the display tables pinned in `data/speakers.tsv` (`tools/speakers.py fetch <build>`), and each text's speaker from the EG quest and gossip texts, else the quest's giver or hand-in NPC from cmangos. Only race code `d` (dwarves) speaks Vendelbomål so far.
- Cost: loading the full data in `tests/client.lua` takes about 190 ms without the dialect, about 205 ms and 4 MB more in the mixed setting, and 600 ms with the full dialect (`luajit -joff`).

## Reviewing rows with agents

Rows the tool proposed are unreviewed. Split them into batches and give each agent this skill, `sources.md`, `Vendelbo.lua` and its batch. Every agent checks each row against the user's findings below and the rules, and writes the corrected form. Merge the results into `data/vendelbo_daDK.tsv` and run `make vendelbo`.

## Findings from the user

The user hears the dialect in game and reports forms that sound wrong. Each finding is a rule for every word it covers, and goes in this list in the same change:
- -hed ends in -hej: Udholdenhed → Uwholdenhej, Adræthed → Adræthej.
- The prefix ud- is uw- (Udholdenhed → Uwholdenhej), and op- is åp- (opgør → åpjør), as op = åp.
- g before e, i, y, æ, ø becomes j inside a word too, not only at the start: Intelligens → Intellijens, Bevægelse → Bewæjelse. After n and g it stays (penge, lægge).
- A compound takes the word-list form of each part: tid = tij and kaste = kæst give Kastetid → Kæsttij; the linking -e of the first part falls away.
- nd > j does not cross a compound or prefix boundary: Gendanner = gen + danner → Jendanner.
- Words that look like a word-list word without being one keep their own form: vandre and forvandle are not vand.
- NPC ranks and roles are translated (Malmsøger, not Prospektør).
- The genitive and the suffixed article are dialect too, by the noun's gender (R16, R19, R34): masculine -i / -is (præstens → præjstis, Naturens → Naturis), feminine -en / -ens, neuter -e / -es (husets → huvses), definite plural -en / -ern (pigerne → pigern). The gender comes from `data/vendelbo_gender.tsv` and the compound's last part; -hed and -dom are feminine; otherwise masculine. Participles in -et (pakket) and Latin -ens words (intelligens, licens) are not definite forms. A new word on -en, -ens, -et, -ets, -ene or -erne gets these endings in review.
- Every word gets dialect, UI terms included; leave a word standard only when it is a name or an English game word. "No rule matched" is not a reason: check every rule, the vowel rules included, against every word.

## Rules and words

`sources.md` in this folder is the reference: 34 rules (sound rules, the genitive, gender and articles, pronouns, verb paradigms, negation, adjectives), a word list of 223 rows and the composed phrases, each with source and page. Read the rule or row before proposing a form.

Decisions the sources and the user made:
- Negation is entj; ikki comes only from Wikipedia.
- vand is wåj (Grønborg vòj), also as the ending of compounds (Kildewåj).
- kød is tjøj, also in compounds (Krawlertjøj, Tjøjprøwe); kødet is tjøt (N p. 30). tjøj is the user's East Vendelbo form.
- ud is uw (Grønborg uv, Nielsen uw); the user rejected Thise's uk.
- abe is aw (awen, awer, awekat), from the user's memory; the sources keep b after a long vowel elsewhere (tab, tjyb).
- -ig, -igt, -lig, -ligt end in -i, -li (muligt → muli); sigt and krig keep their ending, and so do roots without a vowel before -ig (rig, lig, kig → tjig, pligt → plitj, sige → sæj, rige → rije, Prestige).
- "mens du spiser" is "mæn do eer" (æde, printed by Jensen); the present tense of spise is not printed anywhere.
- at stays å, also as the conjunction; jo stays jow. These are the user's decisions.
- ved is we as a preposition. The verb is wæ (J p. 228) only in the phrases jeg/du/vi ved and ved ikke; "ved at", "ved hjælp", "ved et uheld", "ved en fejl" and "ved et mirakel" stay prepositions.
- siden is sin as a time word (G p. 283); in "ved siden", "på siden", "til siden", "fra siden" and "af siden" it means the side and stays siden. Compounds such as bagsiden keep -siden.
- The prefixes over-, ind-, efter-, gen- and på- have fixed forms: øwer- (T l. 24), ej- (G p. 259), etter- (T l. 3), jen- (the user's Jendanner) and på- (åpå is only the preposition, G p. 135). ind- in loanwords and names stays (industri, Indikator, Indaris).
- Loanwords keep the vowels of their unstressed first syllable (metal, weteran, musik, enerji, lejionen); g → j still applies (enerji, jenerel). Loanwords in -ant and -ent keep -nt (Foliant, talent).
- Where two accepted forms disagreed, the one that matches the saved rows of the same word family is used: rige → rije (Rige → Rije), begynde → bejyj (begynder → bejyjer), orden → owrden (torden → towrden), foliant → foliant (Adjudant, Brigant).
- Nouns that only look like a past tense keep -ede: vrede → wrede in every compound (Dybwrede, Arkanwrede), allerede, and hede → hi (G p. 261).
- det is de; dæ is der. vil is wel; wil is the past tense.
- The article and possessives follow the noun's gender (R16, R21): et, mit, dit, sit are e, met, det, set; den is dæj; mine, dine, sine are min, din, sin. The article en, min, din and sin take i/en/e (R16; jej/jæn/jet is only the numeral "én", R17), mej/min/met, dej/din/det, sej/sin/set by the gender of the noun after them. The suffixed article follows the gender too (see the findings).
- Present participles end in -i (R27: stående → stoi, levende → lævi), adjectives and nouns from participles too (følgende → følgi). Words where -ende is not a participle keep it: hende, rende, følgesvende through keep rules in the endings table; fjende is fjej, also in compounds (Jernfjej); sende is sej, also with a prefix (ejsej, uwsej, hjemsej); nouns and ordinals such as Andragende, legende, Begblende and Sywende get their saved rows by hand. The genitive -endes ends in -is (Rasendes → Rasis).
- The user wants dialect on every string, including UI terms: a word without a source form gets the sound rules rather than staying standard Danish.

## Spelling

Write for a reader, not for a phonetician: å rather than aa, w and tj as the rules give them, no apostrophes for stød, no length marks. Keep the capitalization of the standard Danish word.

## Sources

Listed with URLs and readability in section 1 of `sources.md`. The main ones are J. M. Jensen, "Et Vendelbomåls Lyd- og Formlære" (1902, archive.org `etvendelbomlsly00jensgoog`), O. L. Grønborg, "Optegnelser på Vendelbomål" (1884, archive.org `optegnelserpven01grgoog`), Bent Jul Nielsen, "Signalement af vendelbomålet" (Ord & Sag 4, 1984) and Inger Schoonderbeek Hansen on Jens Thise (Ord & Sag 23, 2003). Jysk Ordbog works at https://jyskordbog.dk/jyskordbog/ for entries up to about H. Grønborg's printed è and æ are swapped (Jensen p. VII).
