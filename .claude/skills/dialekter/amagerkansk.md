# Amagerkansk (goblins)

## Who speaks it

Goblins speak modern Amager speech: the everyday Copenhagen speech of Amagerbro, as merchants and hustlers talk it. The register is fast, rough and friendly, full of small curses and money talk; the old Dragør farm dialect is a different thing and is not used.

## What the sources describe

Researchers describe modern Copenhagen speech almost only by sounds, and the sound features do not survive ordinary spelling. The features below are the ones that work in writing, and each row says who describes it.

| Feature | Described by |
|---|---|
| ik, ikk for ikke, also as a tag at the end of a sentence | DDO *ikke* (header: "talesprogsefterlignende", forms ik', ikk'; sense 3: tag after a statement); personal accounts on Lyden af hovedstaden (Rikke b. 1995 "ikk'", Stine b. 1984 "ikk" at sentence end) |
| hva for hvad, also as a tag ("..., hva?") | DDO *hvad* (form hva'; sense 1.d "efterhængt spørgeord", especially spoken) |
| ka for kan, ska for skal | DDO *kunne* and *skulle* ("talesprogsefterlignende også: ku', ka'" and "sku', ska'") |
| mand as an exclamation in a sentence | DDO *mand* sense 5 ("bruges som udråb for at udtrykke en stærk følelse"; examples "hold nu op, mand", "kan du så forstå det, mand?") |
| sgu, fandme as intensifying curses | DDO *sgu* ("især talesprog"); DDO *fandeme* (variants fandme, fa'me) |
| much slang and swearing on Amager | personal accounts only (Louise b. 1987, Rikke b. 1995, Stine b. 1984) |
| si'r for siger | personal account only (Rikke b. 1995) |

The project writes short forms without apostrophes: ik, hva, ka, ska, ha, sir.

Not used, by the user's decision: lengthened short vowels written with r (snarke, karffe; Maegaard 2008 and Stine's account) and "arj" for aj (larje; Maegaard 2008 finds it almost gone among young speakers). Dragør features (no stød, other a-vowels; dialekt.ku.dk) belong to the old dialect.

## Rules a program can apply

Build-time program rules (see "How the rules run" in SKILL.md), word by word on the Danish text, case kept (Ikke → Ik). Tokens follow the shared rule in SKILL.md.

| Rigsdansk | Amager | Condition |
|---|---|---|
| ikke | ik | always, except in ikke- compounds (ikke-frosne, ikke-legemlige) |
| hvad | hva | always |
| kan | ka | always |
| skal | ska | always |
| har | ha | always |
| siger | sir | always |
| , ikke? / , ikke. at the end of a sentence | , ik? / , ik. | follows from the row above |

These replacements make every goblin text sound Amager without changing meaning. Everything else needs a rewrite.

## Rules that need a person or a model

Rewrite each goblin text whole, the way a fast Amager trader says it. Keep every fact, number, name, place and token of the rigsdansk text.

1. Sentence end: put "mand" after an exclamation or a complaint, and "ik" or "hva" after a statement that asks for agreement. At most one of these per sentence; two or three per paragraph is normal.
2. Curses: sgu and fandme inside the sentence (after the verb: "jeg har sgu", "du får fandme"), "for helvede" at the end of an angry sentence. Several per text is fine. Swap formal curses for these (Forbandede trolde! → Forbandede trolde, for helvede!).
3. Run-on: join short sentences with "og så", "og", "men" and "vel" ("det er vel vores vand"). A paragraph may be one long sentence.
4. Plain words: drop formal phrasing. Hilsner → Hej / Goddag; belønne dig godt → du får en god skilling; Jeg ville være villig til → jeg vil gerne; Sådan her er aftalen → Aftalen er sådan her.
5. Money and deals: make the gain explicit where the text has one (der er penge i det, halvt og halvt, en god handel).
6. Keep "jeg", "du", "dig" and the grammar of rigsdansk. Amager speech differs in sound, words and rhythm, not in grammar.

## Words

| Rigsdansk | Amager | Status | Source |
|---|---|---|---|
| ikke | ik | attested | DDO *ikke* |
| hvad | hva | attested | DDO *hvad* |
| kan | ka | attested | DDO *kunne* |
| skal | ska | attested | DDO *skulle* |
| har | ha | derived | same pattern as ka, ska; user's list |
| siger | sir | attested (personal account) | Lyden af hovedstaden (Rikke: si'r) |
| (exclamation) | mand | attested | DDO *mand* 5 |
| (intensifier) | sgu | attested | DDO *sgu* |
| (intensifier) | fandme | attested | DDO *fandeme* |
| (angry end) | for helvede | user decision | user |
| (filler, hedge) | vel | user decision | user |

## Samples

Kebok, Booty Bay (Byttebugten), `data/quests_daDK.tsv` row 5683:

| English | Rigsdansk | Proposal |
|---|---|---|
| Damn trolls! They've been killing off our agents in the jungle! I've already lost a good number of my best guards to skirmishes with them. The costs are piling up! How will I explain this to Baron Revilgaz? | Forbandede trolde! De har slået vores agenter ihjel i junglen! Jeg har allerede mistet et godt antal af mine bedste vagter i sammenstød med dem. Udgifterne hober sig op! Hvordan skal jeg forklare det til Baron Revilgaz? | Forbandede trolde, for helvede! De ha slået vores agenter ihjel ude i junglen, og jeg ha sgu allerede mistet en hel bunke af mine bedste vagter til dem, og udgifterne hober sig op, mand! Hvordan ska jeg forklare det til Baron Revilgaz, hva? |
| ...You'll help me, won't you? There's money to be had!$b$bHere's the deal... you bring me the ears of fifteen Bloodscalp Trolls, and I'll compensate you well. | ...Du vil hjælpe mig, ikke? Der er penge at tjene!$b$bSådan her er aftalen: du bringer mig femten ører fra femten Blodskalptrolde, og jeg vil belønne dig godt! | ...Du vil sgu da hjælpe mig, ik? Der er penge i det, mand!$b$bAftalen er sådan her: du skaffer mig femten ører fra femten Blodskalptrolde, og så får du fandme en god skilling. |

Wharfmaster Dizzywig, Ratchet (Spærhjul), row 5573:

| English | Rigsdansk | Proposal |
|---|---|---|
| Being Wharfmaster of a busy port like Ratchet, I keep my finger on the pulse of information. I know all about the exchange of goods and money between here and Booty Bay. | Som havnefoged i en travl havn som Spærhjul holder jeg fingeren på informationens puls. Jeg ved alt om udvekslingen af varer og penge mellem her og Byttebugten. | Når man er havnefoged i en travl havn som Spærhjul, så holder man fingeren på pulsen, ik? Jeg ved sgu alt om hvem der flytter varer og penge mellem her og Byttebugten. |
| ...I know a few buyers who'd be interested in getting their hands on something like that, and I'd be willing to go half and half on its sale. | ...Jeg kender et par købere, der ville være interesserede i at få fat i noget lignende, og jeg ville være villig til at dele salget halvt og halvt. | ...Jeg kender et par købere, der fandme gerne vil have fingrene i sådan en, og så deler vi salget halvt og halvt, mand. |

Spigot Operator Luglunket, Gadgetzan, row 5948:

| English | Rigsdansk | Proposal |
|---|---|---|
| Greetings $n - the name's Luglunket, and we've got an important job for you if you're up for it! Huzzah! | Hilsner $n - jeg hedder Luglunket, og vi har et vigtigt job til dig, hvis du er med på det! Hurra! | Hej $n - jeg hedder Luglunket, og vi ha et vigtigt job til dig, hvis du er med, mand! Hurra! |
| That's our water anyway - the nomads have just stolen it is all! The Gadgetzan Water Company will offer you an official care package for every five you turn in. | Det er jo vores vand - nomaderne har bare stjålet det! Gadgetzan Vandselskab vil tilbyde dig en officiel pakke for hver fem, du afleverer. | Det er sgu vores vand, ik, nomaderne ha bare stjålet det, og så giver Gadgetzan Vandselskab dig en officiel pakke for hver fem, du afleverer. |

## Sources

- Den Danske Ordbog (ordnet.dk): *ikke* https://ordnet.dk/ddo/ordbog?query=ikke , *hvad* https://ordnet.dk/ddo/ordbog?query=hvad , *kunne* https://ordnet.dk/ddo/ordbog?query=kunne , *skulle* https://ordnet.dk/ddo/ordbog?query=skulle , *mand* https://ordnet.dk/ddo/ordbog?query=mand , *sgu* https://ordnet.dk/ddo/ordbog?query=sgu , *fandeme* https://ordnet.dk/ddo/ordbog?query=fandeme
- Københavnerhistorier, Lyden af hovedstaden (Københavns Universitet): personal accounts of Amager speech (flat a, ikk', si'r, slang and swearing). https://lydenafhovedstaden.ku.dk/koebenhavnerhistorier/
- Pia Quist, "Lyden af København", dialekt.ku.dk: researchers find the social difference (high and low Copenhagen), not neighbourhood differences; the concrete features in the article are residents' accounts. https://dialekt.ku.dk/maanedens_emne/lyden-af-koebenhavn/
- Pia Quist and Bjarne Simmelkjær Sandgaard Hansen, "Dialekterne i den københavnske omegn: Amager og Skovshoved", dialekt.ku.dk: the old Dragør dialect (no stød, other a-vowels). https://dialekt.ku.dk/maanedens_emne/dialekterne-i-den-koebenhavnske-omegn-amager-og-skovshoved
- Marie Maegaard, "Nye udtaler i københavnsk?", *Nyt fra Sprognævnet* 2008/2, pp. 1–4: low Copenhagen sound features (short vowel lengthening "snarke", retracted "arj"). https://test.dsn.dk/wp-content/uploads/2021/01/juni-2008-pdf.pdf
