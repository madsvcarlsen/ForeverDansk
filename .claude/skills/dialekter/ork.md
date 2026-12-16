# Orc speech

## Who speaks it

Orcs speak in two registers in the mixed setting (`blandet`). Common orcs (grunts, peons, cooks, trainers, quest givers in camps) speak light Sønderjysk: a for jeg, it for ikke, do and dæ for du and dig, short Sønderjysk verb forms, short blunt sentences. Wise orcs (Thrall, shamans, leaders, advisors, lore keepers) speak rigsdansk with orcish gravity: short firm sentences, plain words, no a and no rough words. Race data cannot tell the two apart. A list of wise-orc NPC ids, to be agreed with the user, marks them; until that list exists every orc is common.

The register is a composite. a for jeg is the northern Sønderjysk form (north of Aabenraa); most other forms come from sources in the æ area further south and east (Bov, Rise, Blans, Hostrup). Common orcs use the forms below and keep everything else rigsdansk, so the text stays readable for every Danish player.

## Rules a program can apply

Build-time program rules (see "How the rules run" in SKILL.md), for common orcs only. Wise orcs get no word swaps. Tokens follow the shared rule in SKILL.md. Case is kept (Du → Do, Hvad → Va).

| Rigsdansk | Form | Condition |
|---|---|---|
| jeg | a | the subject pronoun; Jeg at the start of a sentence becomes A. mig stays mig |
| ikke | it | everywhere except in the fixed phrase "ikke mindst", in ikke- compounds and in the tag ", ikke?" ("Lugter af jord og rødder, ikke?", line 17673 stays) |
| du | do | the pronoun |
| dig | dæ | the pronoun, also reflexive (skynd dæ) |
| har | hæ | the verb |
| have | ha | the infinitive after a modal verb or at; the noun have (garden) stays |
| kan | ka | the verb |
| skal | ska | the verb |
| kunne | ku | after jeg, du, han, hun, vi, I, de, man, det, der, or in inverted order (kunne jeg → ku a, Kunne du → Ku do). Never when a modal verb (burde, vil, skal, må, kan) stands earlier in the same clause, also with the subject or ikke between, and never after at; this wins over the pronoun condition: "han burde kunne tildele" (Kaltunk, line 5834) stays |
| hvad | va | everywhere |
| nu | nå | inside a sentence; Nu at the start of a sentence stays, because Nå there reads as the interjection |
| her | hee | the adverb as a whole word; compounds (herinde, herefter) stay |
| meget | møj | everywhere |
| mange | manne | everywhere |
| siger | saje | the verb |
| kommer | komme | the verb |
| går | gæ | the verb; "i går" (yesterday) stays |

Short forms are written without apostrophes. There is no æ article: the suffixed article stays rigsdansk (hulen, not æ hul). er stays er: the Sønderjysk æ for er is written like the æ article. Broken orc grammar already in the base text stays as it is ("Du være død snart!", "Mig knuser dig med næve!"); the swaps above still apply to the words they cover ("Do være død snart!", "Mig knuser dæ med næve!").

Spelling: forms are written as Sønderjysk writers spell them in Ord & Sag 39 where those sources print them, without apostrophes. Forms taken from the phonetic script of Jysk Ordbog are written with ordinary letters: ö → ø, w → v, ə at the end of the word dropped, length and stress marks dropped (möjə → møj, döwlən → døvlen). Quotes from JO in the word table keep its letters but drop the stress and length marks.

## Rules that need a person or a model rewrite

The build step's model rewrite, one text at a time, after the program rules.

- Common orcs: split long sentences into short blunt ones. One clause per sentence where it reads naturally; drop softeners such as "måske ville det være klogt at", "jeg tror, at". Keep every fact, place, name and number.
- Common orcs greet with mojn: a greeting at the start of a text (Hilsen, Goddag, Hej) may become "Mojn". At most once per text.
- Common orcs add no small words such as da, lige, nok or sgu; those belong to gnomes and goblins.
- Rough words: fanden (also "for fanden"), døvlen, satans, for pokker, fandme and pis (as a noun: "Jeg gider it det pis"). Rare and heavy: at most one per text, a different one from text to text, and none in lines about grief, wounds, death of a friend, or begging for help. A kill order may carry one only when the speaker is angry, never when solemn.
- Wise orcs: short firm sentences in plain rigsdansk. Questions become statements where the meaning allows ("Hvad var han, en heksemester?" stays a question; "Kan du gøre dette for mig?" becomes "Gør dette for mig."). No small words such as sgu or da, no rough words, no a.
- Orcs are slow and heavy; goblins are fast. Keep orc text free of goblin traits: no run-on sentences joined by "og så", no "mand" or "ik" at the end of a sentence, no money talk added, no strings of small curses.
- Honour and war words stay (ære, Horden, Hærkongen, kamp); they carry the orcish tone in both registers.

## Word table

Sources:
- JO: Jysk Ordbog, entries at `https://jyskordbog.dk/jyskordbog/servlet?func=entry&id=<id>`. JO covers Sønderjylland; places named in the rows (°Bov, °Rise, °Vodder, Hostrup, VisH = Vis Herred) are Sønderjysk recording places, ØSønJy is East Sønderjylland. JO edits entries up to about H; later headwords are stubs that only state where the word is used ("alm." = common).
- OS39-J: Marie Birkkjær Jacobsen, "Synnejysk å skrift", *Ord & Sag* 39 (2019), pp. 29–37: how 37 Sønderjysk speakers write the dialect.
- OS39-H: Inger Schoonderbeek Hansen, "Dialektalt skriftsprog – Rikke Thomsens Mojn Når Vi Komme", *Ord & Sag* 39 (2019), pp. 38–45: the song text of Rikke Thomsen (Blans) with glosses by a JO editor.

| Rigsdansk | Form | Status | Source |
|---|---|---|---|
| jeg | a | attested; user decision | JO a 3 pron. (id 2--2-a): "= jeg"; OS39-J p. 31: informants north of Aabenraa write a, those further south æ (Bjerrum 1953:103) |
| mig | mig | user decision | JO a 3 pron. prints the oblique case as m…, unstressed mə; rigsdansk mig is kept |
| ikke | it | attested | OS39-H p. 43: "hvis do it hæ hø' 'et 'hvis du ikke havde hørt det'"; JO have 4 (id 14517--3-have), °Bov: "te vi it skał ha … = så vi ikke skal have"; JO ikke adv. (id 18104--0-ikke) note 15: itj in Sønderjylland, "også it … (uden palatalisering), især i -Ø" |
| du | do | attested | JO du 1 pron. (id 6752--0-du): "do alm."; OS39-H p. 42: "do 'du'" |
| dig | dæ | attested | OS39-H p. 40: song title "En Goij Mand Som Dæ 'en god mand som dig'" |
| har | hæ | attested (normalised from æ hæ) | JO have 4 (id 14517--3-have), °Bov: "æ hæ så læt ve å blyw fåpust = jeg har så let ved at blive forpustet"; "de hæ svat ve å håᶅ tæt = det har svært ved at holde tæt" |
| have | ha | attested | JO have 4, °Bov: "te vi it skał ha … = så vi ikke skal have"; "di kaᶇ ha ən masə græjs = de kan have … en Masse Græs" |
| kan | ka | attested | JO kunne (id 23469--0-kunne): unstressed present "ka alm."; JO have 4, °Vodder: "do ka ha = du kan spise" |
| skal | ska | attested | OS39-H p. 43: "ja, nå ska do hø'r 'ja, nu skal du høre'" |
| kunne | ku | attested | JO kunne: unstressed past "ku alm." |
| hvad | va | attested (normalised) | JO hvad 1 pron. (id 16574--0-hvad), VisH (ØSønJy -S): "va vi ska køf ve ə kræmə de æ myə dyə = hvad vi skal købe hos kræmmeren, det er meget dyrt"; JO gå (id 13672--0-gå), Hostrup: "va gæ dær a' ham? = hvad går der af ham?"; OS39-J p. 34: the h in hvad is silent in Sønderjysk |
| nu | nå | attested | OS39-H p. 43: "ja, nå ska do hø'r 'ja, nu skal du høre'" |
| her | hee | attested | OS39-H p. 42: "hee 'her' … med den sønderjyske udtale [hæ·(r)] (jf. Jysk Ordbog her1)" |
| meget | møj | attested (normalised from möjə, møje) | JO have 4, °Bov: "hon hær ə möjə ve ə jat = hun har det meget ved Hjærtet"; JO mange, ØSønJy: "Li møje, jens manne … = lige meget"; OS39-J p. 36, informant from Blans: "æ språch ændre sæ måj" |
| mange | manne | attested | JO mange adj. (id 26223--0-mange), ØSønJy: "Li møje, jens manne … = lige meget"; OS39-J p. 36, informant from Blans: "dæ æ så manne forskell'" |
| siger | saje | attested | OS39-H p. 43: "Vi saje mojn når vi komme 'vi siger mojn, når vi kommer'" |
| kommer | komme | attested | OS39-H p. 43: "skriver Rikke komme 'kommer'"; the -r falls away in Sønderjysk |
| går | gæ | attested | JO gå: unstressed present gæ(r), "idet -r oftest bortfalder i Øst- og Sønderjy"; °Bov: "haᶇ gæə så steł mæ ət = han går så stille med det"; OS39-H p. 41: "mojn når vi gæ" |
| er | er | attested æ, not used | OS39-H pp. 42–43: "Æ svarer både til præsensformen 'er' … til foranstillet artikel … og til pronomenet 'jeg'"; written like the æ article, so er stays |
| mojn | mojn | attested; user decision | OS39-J p. 29: "den velkendte hilsen mojn"; OS39-H p. 43: "Vi saje mojn når vi komme" |
| fanden | fanden | attested | JO fanden subst. (id 8018--0-fanden): "faᶇən alm. i Sønderjy" |
| djævelen | døvlen | attested (normalised from döwlən) | JO djævel subst. (id 6101--0-djævel): "döw'(ə)l … SønJy"; definite form "döwlən °Rise, °Felsted" |
| satans | satans | user decision | the user: used in Sønderjylland |
| for pokker | for pokker | user decision | the user: used in Sønderjylland |
| for fanden | for fanden | user decision | the user: classic Danish curse |
| fandme | fandme | user decision | the user: classic Danish curse |
| pis (noun) | pis | user decision | the user: "Jeg gider ikke det pis" |

## Samples

Excerpts of real quest descriptions from `data/quests_daDK.tsv` (column 2 English, column 3 Danish).

**Kaltunk, Valley of Trials (Your Place in the World).** Common orc, light mood: one rough word. "burde kunne" stays.

| English | Rigsdansk | Proposal |
|---|---|---|
| No doubt you wish to find a great dragon or demon and strangle it with your bare hands, but perhaps it would be wise to start on something less... dangerous.$b$b<Kaltunk laughs.>$b$bReport to Gornek, he should be able to assign a task better suited to a young $c. You will find Gornek in the Den, to the west. | Du ønsker sikkert at finde en stor drage eller dæmon og kvæle den med dine blotte hænder, men det er måske klogt at starte med noget mindre... farligt.$b$b<Kaltunk griner.>$b$bMeld dig hos Gornek, han burde kunne tildele en opgave, der passer bedre til en ung $c. Du finder Gornek i Hulen mod vest. | Do vil sikkert finde en stor drage eller dæmon. Og kvæle den med dine bare hænder, for fanden. Start hellere med noget mindre... farligt.$b$b<Kaltunk griner.>$b$bMeld dæ hos Gornek. Han burde kunne tildele en opgave, der passer bedre til en ung $c. Do finder Gornek i Hulen mod vest. |

**Zureetha Fargaze, Valley of Trials (Vile Familiars).** Common orc with a kill order: a, dæ, hæ, hee, manne and do, no rough word.

| English | Rigsdansk | Proposal |
|---|---|---|
| I was sent to the Valley to guide you, but I have discovered a growing taint here...$b$b[...]$b$bAs your first task against the Burning Blade, I bid you, defeat these familiars. Slay many and, if you survive, return to me. | Jeg blev sendt til dalen for at vejlede dig, men jeg har opdaget en voksende forgiftning her...$b$b[...]$b$bSom din første opgave mod De Brændende Klinge beder jeg dig om at besejre disse familiarer. Slå mange ihjel, og hvis du overlever, så vend tilbage til mig. | A blev sendt til dalen for at vejlede dæ. Men a hæ opdaget en voksende forgiftning hee...$b$b[...]$b$bDin første opgave mod De Brændende Klinge: besejr de familiarer. Slå manne ihjel. Overlever do, så vend tilbage til mig. |

**Thrall, Orgrimmar (Hidden Enemies).** Wise orc: rigsdansk, short firm sentences.

| English | Rigsdansk | Proposal |
|---|---|---|
| Return to the Cleft of Shadow and enter Ragefire Chasm, $n. Find these two leaders of the Searing Blade, and kill them. But be careful not to let Neeru know it was you who did this. You must retain your identity as one of his $gbrothers:sisters; in arms. | Vend tilbage til Skyggens Kløft og gå ind i Raseriildskløften, $n. Find de to ledere af Svidende Klinge og dræb dem. Men vær forsigtig, så Neeru ikke får at vide, at det var dig, der gjorde det. Du skal bevare din identitet som en af hans $gbrødre:søstre; i våben. | Vend tilbage til Skyggens Kløft, og gå ind i Raseriildskløften, $n. Find de to ledere af Svidende Klinge. Dræb dem. Vær forsigtig. Neeru må ikke få at vide, at det var dig. Du skal bevare din identitet som en af hans $gbrødre:søstre; i våben. |

## Sources

- Jysk Ordbog, Peter Skautrup Centret, Aarhus Universitet: https://jyskordbog.dk/jyskordbog/ (search: `servlet?func=search&str=<word>`, entry: `servlet?func=entry&id=<id>`). Entries used: a 3, ikke, du 1, have 4, kunne, hvad 1, gå, mange, fanden, djævel.
- Marie Birkkjær Jacobsen, "Synnejysk å skrift", *Ord & Sag* 39 (2019), pp. 29–37: https://tidsskrift.dk/ordogsag/article/view/150559
- Inger Schoonderbeek Hansen, "Dialektalt skriftsprog – Rikke Thomsens Mojn Når Vi Komme", *Ord & Sag* 39 (2019), pp. 38–45: https://tidsskrift.dk/ordogsag/article/view/150560
- The user's decisions for the orc registers: common orcs in light Sønderjysk, a for jeg, mig kept, short forms without apostrophes, rare varied rough words, no æ article, wise orcs in rigsdansk, orcs distinct from goblins and gnomes, existing broken grammar kept.
- Quest texts: `data/quests_daDK.tsv`, English from EG Link output (`JIVESCORP/eg-link-output-wowf`, CC BY 4.0, data from Efficient Games).
