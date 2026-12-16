---
name: dialekter
description: Registers for the mixed dialect setting in ForeverDansk (royal Danish, light Jutlandic, orc, Amager, Bornholmsk, tauren). Use before writing or changing how a race speaks, and before adding a race to the mixed setting. Vendelbomål has its own skill, vendelbo.
---

# Dialekter

In the mixed setting (`/fdansk dialekt blandet`) what an NPC says follows the speaker's race; menus, items, names, objectives and titles stay rigsdansk. `ForeverDansk_Dialekt/Speakers.lua` maps creature id and quest text to a race code; how a text gets its speaker is in the `vendelbo` skill (section "How the dialect is applied").

## How the rules run

- Vendelbomål (dwarves) is the only register applied in the addon: `ForeverDansk/Locales/Dialect.lua` swaps whole words and fixed phrases at load (`vendelbo` skill).
- Every other register is applied at build time. A build step writes the finished Danish text per speaker race: first the program rules, which may have conditions (the word before or after, sentence position, a fixed phrase), then the model rewrite. The rewritten text is reviewed like a translation. The addon only looks the finished text up.
- In the reference files, "rules a program can apply" are these build-time program rules; "rules that need a person or a model" belong to the rewrite.

## Who speaks what

| Race code | Race | Register | Reference |
|---|---|---|---|
| d | Dwarves (also Dark Iron, Wildhammer) | Vendelbomål | `vendelbo` skill |
| e | Night elves, high elves | Royal Danish | [royal.md](royal.md) |
| g | Gnomes | Light Jutlandic | [letjysk.md](letjysk.md) |
| o | Orcs; wise orcs separately | Light Sønderjysk; wise orcs rigsdansk with gravity | [ork.md](ork.md) |
| b | Goblins | Amager | [amagerkansk.md](amagerkansk.md) |
| t | Trolls | Bornholmsk | [bornholmsk.md](bornholmsk.md) |
| u | Tauren | Calm rigsdansk | [tauren.md](tauren.md) |
| | Humans, undead and all others | Rigsdansk | |

Wise orcs: race data cannot tell them from common orcs. A list of wise-orc NPC ids, to be agreed with the user, marks them; until that list exists every orc is common.

Non-player races (kobolds, ogres, gnolls) have no race in their model; the broken speech already in their rigsdansk text stays. A race code is written by `tools/speakers.py` only when it is in its `USED` set, so a register goes live by adding its code there and to `RACE_DIALECT` in `ForeverDansk/Locales/Dialect.lua`.

## Statuses

Every form in a reference file has exactly one of these statuses; a qualifier in brackets may follow it, such as "attested (stub)":

- **attested**: a source prints the form with this meaning.
- **derived**: it follows from a rule in the file.
- **open**: neither; an open word stays rigsdansk.
- **user decision**: the user chose the form in this project.

## Workflow

1. Read the register's reference file.
2. Show the user a sample before anything is built: ten real quest texts from `data/quests_daDK.tsv` whose speaker is of the race, as a table English | Rigsdansk | register, and the rules list.
3. Program rules go into the build step with their conditions; rules that need a person or a model (sentence splitting for orcs, calm for tauren, word order after thi) go into the model rewrite.
4. Every changed form or rule goes into the reference file in the same change, with its source and status.

The step is done when the user has accepted the sample table and every form in it is attested, derived, open or a user decision.

## Shared rules

- Tokens stay as written: `$n`, `$c`, `$r`, `$b`, `$B`, `$g…;`, `%s`, `\n`, colour codes, `<…>` stage directions and text in quotation marks. No word inside a `$g…;` token is swapped, and tokens never count as words.
- Samples keep every token exactly as in column 3 of `data/quests_daDK.tsv` (`$b$b`, `\n\n`).
- Short forms are written without apostrophes (ka, ska, ha, ik, hva).
- Rough words are varied and placed by tone: never in grief, wounds, begging or next to a kill order.
- The registers differ by tone as much as by words: orcs slow and heavy, goblins fast, gnomes chatty, elves elevated, tauren calm.
