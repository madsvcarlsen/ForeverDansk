# Light Jutlandic (gnomes)

## Who speaks it

Gnomes speak light Jutlandic in the mixed setting (`blandet`): quest texts, gossip greetings and chat lines whose speaker is a gnome. The text stays readable as rigsdansk; the flavour comes from Jutlandic small words, short verb forms and understatement, never from changed spelling of ordinary words.

## Rules a program can apply

Build-time program rules (see "How the rules run" in SKILL.md), applied to the Danish text of a gnome speaker only. Tokens follow the shared rule in SKILL.md.

| Rigsdansk | Form | Condition |
|---|---|---|
| kan | ka | the verb; Kan at the start of a sentence becomes Ka |
| skal | ska | the verb; Skal becomes Ska |
| kunne | ku | after jeg, du, han, hun, vi, I, de, man, det, der, or in inverted order (kunne jeg → ku jeg, Kunne du → Ku du). Never when a modal verb (burde, vil, skal, må, kan) stands earlier in the same clause, also with the subject or ikke between, and never after at; this wins over the pronoun condition: "burde jeg kunne give" (line 8293) stays |
| have | ha | the infinitive after a modal verb or at (ska ha, at ha); the noun have (garden) stays |
| jeg | jeg | unchanged; gnomes never say a |

Short forms are written without apostrophes: ka, ska, ku, ha. Everything else in the text stays rigsdansk: no æ article, no -er/-e endings dropped, har stays har, ikke stays ikke.

## Rules that need a person or a model rewrite

- Add at most two small words per paragraph, where a Danish speaker would put them: da (mild insistence: "det ka da godt være"), lige (softens a request: "fyld lige denne flaske"), nok (confidence or doubt: "det går nok"), jo (shared knowledge).
- sgu: at most once per text. Never in sad, grieving or solemn lines, never in a line about death or loss, and never in the same sentence as a kill order (slå ihjel, dræb, udryd).
- Understatement replaces praise and excitement where the English is cheerful: "fantastisk", "virkelig kraftig", "utrolig" may become "ikke så ringe", "slet ikke så tosset"; "måske" may become "det ka da godt være". Keep the meaning: a real warning or a number stays exact.
- Exclamations stay; gnomes are lively. Understatement tones down the adjective, not the punctuation.
- Sad or frightened gnomes (refugees, wounded, mourning) get only the program rules and at most one lige or da.

## Word table

Entries are at `https://jyskordbog.dk/jyskordbog/servlet?func=entry&id=<id>` (JO). JO edits entries up to about H; later headwords are stubs that only state where the word is used ("alm." = common across Jutland).

| Rigsdansk | Form | Status | Source |
|---|---|---|---|
| kan | ka | attested | JO kunne (id 23469--0-kunne): unstressed present "ka alm." |
| kunne | ku | attested | JO kunne: unstressed past "ku alm." |
| skal | ska | attested | JO ikke (id 18104--0-ikke), example "a ska jør m så liə som a ka" (AarbVends. 1929.284); JO skulle is a stub |
| have | ha | attested | JO have 4 verb (id 14517--3-have): unstressed present ha(r), past ha; infinitive in note 25 "vi ska ha …" (Jelling) |
| sgu | sgu | attested (stub) | JO sgu interj. (id 31950--0-sgu): "alm." |
| da | da | user decision | the user chose da for gnomes; JO da 1 adv. (id 5591--0-da), meaning 5–6 = dog |
| lige | lige | user decision | the user chose lige for gnomes; JO lige 1 (id 24852--0-lige) is the noun; the adverb is not checked |
| nok | nok | user decision | the user chose the small words for gnomes; JO nok 1 (id 28209--0-nok) is the noun "ryk"; the adverb is a stub |
| jo | jo | attested | JO jo 2 adv. (id 18774--1-jo): "(altid tryksvagt:) jo alm.", 1 "= selvfølgelig; som bekendt" |
| ikke så ringe | ikke så ringe | user decision | the user chose understatement for gnomes; JO ringe 1 adj. (id 30875--0-ringe) is a stub "alm." |
| det ka da godt være | det ka da godt være | derived | built from ka and da above; the phrase is the user's choice |

## Samples

Excerpts of real quest descriptions from `data/quests_daDK.tsv` (column 2 English, column 3 Danish).

**Gnome in a Westfall stable, line 7383.** A frightened gnome: program rules and one lige, no sgu. The text has kunne after a pronoun, in inverted order and at the start of a question.

| English | Rigsdansk | Proposal |
|---|---|---|
| Oh no... I'm in for it now!\n\nI heard about the harvesters terrorizing the fields of Westfall, so I traveled all the way from Ironforge to see if I could recalibrate them. But they're far more aggressive than my calculations anticipated, and they chased me into this stable!\n\nIf I had some isosprings and gyrostabilizers from the harvesters, I could build a device to cover my escape. Could you gather the parts for me? | Åh nej ... nu er jeg i knibe!\n\nJeg hørte om høsterne, der hærger markerne i Vesterfald, så jeg rejste hele vejen fra Jernsmedje for at se, om jeg kunne kalibrere dem igen. Men de er langt mere aggressive, end mine beregninger forudså, og de jagtede mig ind i denne stald!\n\nHvis jeg havde nogle isfjedre og gyrostabilisatorer fra høsterne, kunne jeg bygge en indretning til at dække min flugt. Kunne du skaffe delene til mig? | Åh nej ... nu er jeg i knibe!\n\nJeg hørte om høsterne, der hærger markerne i Vesterfald, så jeg rejste hele vejen fra Jernsmedje for at se, om jeg ku kalibrere dem igen. Men de er langt mere aggressive, end mine beregninger forudså, og de jagtede mig ind i denne stald!\n\nHvis jeg havde nogle isfjedre og gyrostabilisatorer fra høsterne, ku jeg bygge en indretning til at dække min flugt. Ku du lige skaffe delene til mig? |

**Ozzie Togglevolt, Kharanos.** Cheerful: understatement and the one sgu.

| English | Rigsdansk | Proposal |
|---|---|---|
| Luckily, Razzle and I are close to some kind of cure - either that or the recipe for a really powerful rum. We won't know until we test! [...] Fill up this phial with the green glow and bring it back! | Heldigvis er Razzle og jeg tæt på en slags kur - eller ellers opskriften på en virkelig kraftig rom. Vi ved det først, når vi tester! [...] Fyld denne flaske med det grønne skær og bring den tilbage! | Heldigvis er Razzle og jeg tæt på en slags kur - eller ellers opskriften på en rom, der sgu ikke er så ringe. Vi ved det først, når vi tester! [...] Fyld lige denne flaske med det grønne skær og bring den tilbage! |

**Gnoarn, Dun Morogh.** Angry, then hopeful: no sgu next to the curse, da in the hopeful part.

| English | Rigsdansk | Proposal |
|---|---|---|
| Perhaps it's not too late, $n. We may still be able to save it - the city I mean! Speak to Ozzie Togglevolt in Kharanos. He and his partner Razzle are working on a solution. | Måske er det ikke for sent, $n. Vi kan måske stadig redde det - byen mener jeg! Tal med Ozzie Togglevolt i Kharanos. Han og hans makker Razzle arbejder på en løsning. | Måske er det ikke for sent, $n. Det ka da godt være, vi stadig ka redde det - byen mener jeg! Tal med Ozzie Togglevolt i Kharanos. Han og hans makker Razzle arbejder på en løsning. |

## Sources

- Jysk Ordbog, Peter Skautrup Centret, Aarhus Universitet: https://jyskordbog.dk/jyskordbog/ (search: `servlet?func=search&str=<word>`, entry: `servlet?func=entry&id=<id>`). Entries used: kunne, ikke, have 4, sgu, da 1, lige 1, nok 1, jo 1, ringe 1.
- The user's decisions for the gnome register: jeg stays jeg, no æ article, sgu at most once, the small words da, lige and nok, understatement, short forms without apostrophes.
- Quest texts: `data/quests_daDK.tsv`, English from EG Link output (`JIVESCORP/eg-link-output-wowf`, CC BY 4.0, data from Efficient Games).
