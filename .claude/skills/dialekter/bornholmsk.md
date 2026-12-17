# Bornholmsk (trolls)

## Who speaks it

Trolls speak Bornholmsk, the East Danish dialect of the island of Bornholm, as the Danish island counterpart of the Caribbean accent Blizzard gives them. It is written as the dialect itself, from printed Bornholmsk, and never as a foreign accent or broken Danish. Every attested form is used, even where the text gets hard to read (user decision): the trolls sound heavy on purpose.

## Spelling

The base is J. P. Kuhre's spelling (K, 1938), which writes Bornholmsk with ordinary letters and gives a Danish translation of every tale. Rohmann's preface (K pp. 8–9) explains it; this project normalises it as follows:

- å is the dark a (båran, gå) and the å in åu (låua, love); a is the ordinary Danish a.
- nj, jl, gj, kj are the palatal n, l, g and k: manj (mand), trojll (trold), stygj (grim), kjærka (kirke). They are kept: they are the most visible feature and use ordinary letters (K p. 9; MMS p. 95).
- w is a u-like v after a long vowel (swær, læwa); z is a voiced s (huz). Both are kept as K prints them.
- K's ö (long open ø) is written ø: höra → høra, dö → dø, öjen → øjen.
- Nouns are written in lower case and aa is å, as in modern Danish. OCR errors in the scan are corrected from the Danish translation.
- Not used: Prince's phonetic signs, the â of the KU machine-translation examples (V), and Espersen's phonetic spelling.

Source keys: **K** Kuhre 1938 (printed page), **MMS** Monka, Maegaard and Scheuer 2015, **P** Prince 1924, **V** videnskab.dk 2019. Espersen's *Bornholmsk Ordbog* (1908) and bornholmskordbog.ku.dk could not be read (see Sources), so no form below is checked against Espersen; K's preface refers readers to Espersen and to Thomsen's and Wimmer's grammar in it for every form.

## Grammar

- **Three genders** (MMS p. 95; P pp. 200–201). Indefinite article: masculine enj (K p. 9; MMS writes inj), feminine en, neuter ed (K writes ed and et). Suffixed article: masculine -(i)nj, feminine -(e)n, neuter -ed: konginj (kongen), skåuinj (skoven), konnan (konen), huzed (huset). Plural definite -na / -arna, neuter -en (P p. 201: armana, ogarna, huzen; K: trojlln, troldene, p. 31). A pronoun follows the gender: kattinj – hanj, skudan – hon, huzed – ded (MMS p. 95).
- **Adjectives** (MMS p. 95; P p. 203): masculine -er, feminine no ending, neuter -t, plural -a: enj bruner katt, en brun skuda, ed brunt huz; goer / go / gott (god); styggjer / stygj (grim, K p. 9); stora (store, K p. 17).
- **Infinitive -a** (MMS p. 95): many verbs and nouns end in an unstressed -a: skriva, konna, varra, komma, snakka.
- **Present plural** (P p. 205): the singular has -r, the plural -a or no ending: ja biner, vi bina; hån I (have I, K p. 17); di saja (de siger, K p. 48). K's text follows this (Rohmann, K p. 8).
- **Negation** is inte (K 168 times, from p. 17; P pp. 197–198 inte, jante = jå inte, dunte = du inte). K also has ikkje (40 times, p. 17); use inte.
- **Man** is enj / ijn (P p. 199: "The indef. man is never used in true B."); a person decides where it fits.

## Rules a program can apply

Build-time program rules (see "How the rules run" in SKILL.md), word by word on the Danish text, keeping capitals (Jeg → Jå). Tokens follow the shared rule in SKILL.md. Words joined by an apostrophe are names and stay (Var'Taka, Dag'rosh).

1. Every row of the word table marked attested that gives one form per word. Rows with several forms for one word (god → goer, go, gott; stor → stor, stora; det → de, ded) are model-only: the program uses none of them, and det → de comes from rule 2 alone. Rows with a qualifier in brackets (der (place), ved (verb), at (conj.), hvis (conj.)) only apply under the condition in rules 2–3 or go to the model.
2. de → di for both the pronoun and the plural article (di to fæle trojlln, K p. 31). det → de. The model then writes ded where det stands alone as a pronoun (MMS p. 95: huzed – ded): "Bring det til mig" → "Bring ded te maj".
3. at → a as the conjunction; "til at" → "te å" and "for at" → "for å" (K throughout). Any other infinitive at is for the model.
4. Infinitive -e → -a (derived from MMS p. 95). The rule reads the rigsdansk words, before og and af become å. A word ending in -e gets -a only directly after the infinitive marker at (rendered "å", "te å", "for å") or after a modal verb: kan, kunne, skal, skulle, vil, ville, må, måtte, lad (inte may stand between a modal and the verb): kanj inte fiske → kanj inte fiska. It never fires after og or af and never on an adverb (gerne, måske, længere, lige, stadig); "mig og folkene" (line 5734), "og vilde" and "vil gerne" stay. Words in the word table keep their table form. The result is reviewed like a Vendelbo proposal.
5. Definite nouns get the gender ending only for words in the table. Without a known gender the noun and en keep their rigsdansk form.

## Rules that need a person or a model

1. Verb agreement: present plural after vi, I, di and plural nouns (vi kanja, di saja).
2. Adjective gender endings (-er masculine) where the noun's gender is known.
3. de / ded and at / å where the program cannot tell.
4. hvis (conj.) → om, only as the conditional conjunction (K p. 21: "om du gjorr, som jå sajer" = "dersom du vil gøre, som jeg siger"). The relative hvis stays: "Den, hvis hånd jeg" (line 16860).
5. Sound rules that are described but not safe to apply blindly (K p. 9; MMS p. 95): nd → nj (finde → finja, binde → binja), ld and ll → jl (kalde → kajla, fuld → fujller), k and g before front vowels → kj, gj (kirke → kjærka). Each result is checked against K's text.
6. Blizzard's "mon": the rigsdansk text says makker. K has "minj horra" (min dreng) as a friendly address (p. 24); the user decides whether trolls use it.
7. Keep the troll's own short sentences and the meaning of the rigsdansk text. Add no foreign-accent features.

## Words

Statuses as defined in SKILL.md (attested, derived, open, user decision); open words stay rigsdansk.

| Rigsdansk | Bornholmsk | Status | Source |
|---|---|---|---|
| jeg | jå | attested | K p. 18 (P p. 205 ja; V jâ) |
| mig / dig / sig | maj / daj / saj | attested | K pp. 18, 20, 16 |
| du | du | attested | K p. 17; P p. 196 |
| han / ham | hanj / hannem | attested | K pp. 15, 22 (also -nj after a word: me'nj) |
| hun / hende | hon / hænna | attested | K pp. 16, 25 (also -na: på'na) |
| vi / os | vi / voss | attested | K pp. 18, 18 |
| I / jer | I / jer | attested | K pp. 17, 19 |
| de / dem | di / dom | attested | K pp. 15, 16 |
| den / det / dette | dænj / de, ded / dætta | attested | K pp. 15, 16, 19 |
| min / mit / mine | minj / mitt / mina | attested | K pp. 24, 21, 25 |
| din / sin / deres | dinn / sinj / dorra | attested | K pp. 21, 16, 17 |
| ikke | inte | attested | K p. 17 |
| og | å | attested | K throughout; P p. 199 |
| at (conj.) | a | attested | K p. 15; P p. 199 |
| til / med / af / fra | te / me / å / frå | attested | K pp. 15, 15, 17, 19 |
| efter / over | ætte / åuer | attested | K pp. 15, 18 |
| hvad / hvor / hvem | va / vår / væm | attested | K pp. 15, 19, 26 |
| hvordan / hvorfor | voddan / voffor | attested | K pp. 17, 60 |
| men / også | mæn / åu | attested | K pp. 15, 16 |
| meget / lidt / mange | majed / lid / monga | attested | K pp. 15, 16, 22 |
| aldrig / altid | alri / alti | attested | K p. 16 |
| sådan / ingen / nogen / noget | seddan / injinj / nånj / nåd | attested | K p. 15 |
| hjem / igen / her / der (place) | jemm / ijænn / hær / dær | attested | K pp. 15, 17, 19, 15 |
| jo / bare / alle / selv | ju / båran / ajle / sæl | attested | K pp. 20, 17, 15, 16 |
| nej / rigtig / lad / hele | naj / ræjti / la / hela | attested | K pp. 25, 25, 45, 18 |
| er / var / været | e / va / vad | attested | K pp. 17, 15, 17 |
| være | varra | attested | K p. 15 |
| har / have / havde | hår / hå / hadde | attested | K pp. 21, 15, 15 |
| blev, blive / bliver | ble / bler | attested | K p. 15 ble (both blev and blive); bler only in V |
| går / gik / gået | går / gjik / gåd | attested | K pp. 22, 15, 16 |
| komme / kommer / kom | komma / kommer / kom | attested | K pp. 17, 18, 15 |
| siger / sagde / sagt | sajer / så / sajt | attested | K pp. 17, 19, 18 |
| sige | saja | derived | program rule 4; K prints saja only as plural present "di saja" (pp. 48, 61, 87, 98) |
| kan / kunne | kanj / kunje | attested | K pp. 17, 15 |
| skal / skulle | ska / skujlle | attested | K pp. 17, 15 |
| vil / ville | vil / vijlle | attested | K pp. 21, 15 |
| får / fik | får / fikj | attested | K p. 38 |
| tage / tog / taget | tå / tåu / tad | attested | K pp. 16, 15, 17; P p. 199 |
| give / se | gje / se | attested | K pp. 21, 15 |
| vide / ved (verb) / vidste | vedda / vedd / visste | attested | K pp. 20, 20, 17 |
| tro / tænkte / høre | tro / tænjte / høra | attested | K pp. 17, 18, 21 |
| gøre / gjorde | gjorra / gjore | attested | K pp. 19, 21 |
| hjælpe / hjalp | jælpa / jolp | attested | K pp. 18, 16 |
| tale / spørge / kalde | snakka / sporra / kajla | attested | K pp. 18, 24, 9 |
| dræbe | dånka | attested | K p. 21 (Danish "dræbe"); V dânka (aflive) |
| æder / drikke / døde | æder / drikka / dø | attested | K pp. 31, 65, 39 |
| finde | finja | derived | nd → nj, -a (MMS p. 95 binja) |
| konge / kongen / dronningen | konge / konginj / dronninjen | attested | K pp. 39, 17, 75 |
| drage / dragen | draga / draganj | attested | K pp. 21, 22 |
| trold / troldene | trojll / trojlln | attested | K pp. 31, 31 |
| skov / skoven | skåu / skåuinj | attested | K pp. 30, 20 |
| sværd / krig / hoved | swær / kri / håud | attested | K pp. 30, 33, 25 |
| mand / kone / dreng / pige | manj / konna / horra / pibel | attested | K pp. 15, 17, 24, 66; MMS p. 95 |
| børn | bælla | attested | MMS p. 95 (P p. 199 baella) |
| vand / guld / penge / ild | vann / gujll / pænja / ijll | attested | K pp. 15, 34, 89, 9 |
| vej / vejen | vaj / vænj | attested | K pp. 16, 15 |
| dag / dagen / aften / morgen | då / dånj / aftan / mårninj | attested | K pp. 16, 15, 19, 15 |
| hus / huset / slot | huz / huzed / slott | attested | MMS p. 95; K p. 21 |
| øjne / hund | øjen / hunj | attested | K pp. 8, 7 |
| mad | mad | open | K prints no indefinite form |
| maden | mådinj | attested | K p. 18 |
| god / stor / grim | goer, go, gott / stor, stora / styggjer, stygj | attested | K pp. 18 (go, gott), 23 (goer), 17 (stora), 9 |
| hvis (conj.) | om | attested | K p. 21; model rule 4 |
| død (adj.) / ånd / magt / kraft | — | open | not found in K |

du and ikke as dåu, ente or inja are not used: they are not found in K, P or MMS, and K's inja means inde (p. 22).

## Samples

Searn Firewarder, Sen'jin Village (Sen'jin Landsby), `data/quests_daDK.tsv` row 5839:

| English | Rigsdansk | Proposal |
|---|---|---|
| Fire be witcha, mon. I see you be strong in da ways of earth already, an' me tinkin' you be ready to talk to Kranal. | Ild være med dig, makker. Jeg kan se, du allerede er stærk i jordens veje, og jeg tror, du er klar til at tale med Kranal. | Ijll varra me daj, makker. Jå kanj se, du allerede e stærk i jordens veje, å jå tror, du e klar te å snakka me Kranal. |
| He be easy ta find, just don' go too far--ya go too far an' ya find yerself in da elves' lands. | Han er let at finde, bare gå ikke for langt - hvis du går for langt, ender du i alvernes lande. | Hanj e let å finja, båran gå inte for langt - om du går for langt, ender du i alvernes lande. |

Master Gadrin, Sen'jin Village, row 6389:

| English | Rigsdansk | Proposal |
|---|---|---|
| I hear the voice of my brother, Minshina, calling to me in my dreams.$b$bHe was taken by Zalazane, the warlock on the Echo Isles to the east. And he is dead. | Jeg hører min bror, Minshinas, stemme kalde på mig i mine drømme.$b$bHan blev taget af Zalazane, heksemesteren på Ekkoøerne mod øst. Og han er død. | Jå hører minj bror, Minshinas, stemme kajla på maj i mina drømme.$b$bHanj ble tad å Zalazane, heksemesteren på Ekkoøerne mod øst. Å hanj e død. |
| Please, $n. Find the circle and retrieve Minshina's skull. Bring it to me.$b$bFree him! | Vær venlig, $n. Find cirklen og hent Minshinas kranium. Bring det til mig.$b$bBefri ham! | Vær venlig, $n. Find cirklen å hent Minshinas kranium. Bring ded te maj.$b$bBefri hannem! |

Fisherman at Revantusk Village (Revantand Landsby), row 5734:

| English | Rigsdansk | Proposal |
|---|---|---|
| Don't let their big eyes fool you, mon! Those saltwater snapjaws be a menace. I can't fish for five minutes without getting a broken line... | Lad dig ikke narre af deres store øjne, makker! De saltvandssnapper er en plage. Jeg kan ikke fiske i fem minutter uden at få en knækket line... | La daj inte narra å dorra stora øjen, makker! Di saltvandssnapper e en plage. Jå kanj inte fiska i fem minutter uden å få en knækket line... |
| Do me and the people of Revantusk Village a service and kill em, mon.$b$bKill the whole lot of em! | Gør mig og folkene i Revantand Landsby en tjeneste og dræb dem, makker.$b$bDræb hele flokken! | Gør maj å folkene i Revantand Landsby en tjeneste å dånk dom, makker.$b$bDånk hela flokken! |

Derived in the samples: fiska (program rule 4); finja (nd → nj and -a, model rule 5); narra (from Kuhre's -a infinitives in general, MMS p. 95; program rule 4 does not reach it, since daj stands between lad and narre); dånk (imperative of dånka). ded in "Bring ded te maj" is the model's form of det as a pronoun (program rule 2). Open and kept: død, hent, gør (imperative), ender.

## Sources

| Key | Source | Read | Use |
|---|---|---|---|
| K | J. P. Kuhre, *Borrinjholmska Sansåger. Bornholmske folkeæventyr og dyrefabler*, Danmarks Folkeminder 45, 1938; preface on spelling by Aage Rohmann (pp. 5–10). https://slaegtsbibliotek.dk/2024/948010.pdf | Yes, whole text (OCR, checked against the Danish translation) | Main source: tales with trolls, a dragon and a king, each with a Danish translation. Page numbers are the printed pages (PDF page minus 3). |
| MMS | Malene Monka, Marie Maegaard and Jann Scheuer, "Den autentiske dialekttalende – bornholmsk dialekt som vare i turistindustrien", in *Hvad ved vi nu – om danske talesprog?*, Sprogforandringscentret 2015, ch. 4, pp. 93–96. https://dgcss.hum.ku.dk/online-ressourcer/hvad-ved-vi-nu-om-danske-talesprog/2015/hvad-ved-vi-nu-alle-filer/Kap4.pdf | Yes | Researcher description: three genders, articles, adjective endings, -a, palatals, bælla, pibel, horra. |
| P | John Dyneley Prince, "The Danish Dialect of Bornholm", *Proceedings of the American Philosophical Society* 63:2, 1924, pp. 190–207. https://bornholmske-samlinger.dk/wp-content/uploads/2016/01/1924-The-danish-dialect-of-Bornholm.pdf | Yes (poor OCR) | Grammar sketch based on Wimmer's grammar in Espersen's dictionary: pronouns, articles, plural verb forms. Second-hand; used where K and MMS agree or are silent. |
| V | "Kunstig intelligens skal redde det bornholmske sprog", videnskab.dk (Alex Speed Kjeldsen, Leon Derczynski). https://videnskab.dk/kultur-samfund/kunstig-intelligens-skal-redde-det-bornholmske-sprog-om-et-par-generationer-er-det-uddoedt/ | Yes | Modern example sentences (jâ, bler, dânka). |
| — | Alex Speed Kjeldsen, "Bornholmsk ordbog. Metaordbogen som sproglig ressource", slides, KU 2021. https://nors.ku.dk/kalender/2021/oemaal-oestdansk/powerpoints-og-handouts/Kjeldsen_I.pdf | Yes | Describes bornholmskordbog.ku.dk; no forms. |
| — | J. C. S. Espersen, *Bornholmsk Ordbog*, Det Kgl. Danske Videnskabernes Selskab, 1908 (with Thomsen's and Wimmer's grammar) | No: no scan on archive.org; https://onpweb.nfi.sc.ku.dk/espersen/ and https://bornholmskordbog.ku.dk return 403; https://bornholmskordbog.dk has an invalid certificate | The standard dictionary. Check open and derived words here when access is possible. |
