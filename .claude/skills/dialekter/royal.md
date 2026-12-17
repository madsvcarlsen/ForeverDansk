# Royal Danish (night elves, high elves)

Night elves and high elves speak royal Danish in the mixed setting (`blandet`): fine, old-fashioned written Danish that a player reads without effort. It is a register, not a parody: they address the player as De/Dem/Deres and use a small set of old words; verbs keep their modern forms (vi er, not vi ere).

The register applies only to text whose speaker is a night elf or a high elf. Text with no speaker (objectives, titles, emotes, book pages) keeps du.

## Rules a program can apply

Build-time program rules (see "How the rules run" in SKILL.md). Whole words only, with the capitalization of the matched word (De, Dem and Deres always take a capital). Tokens follow the shared rule in SKILL.md: no word inside a `$g…;` token is swapped, and `<…>` stage directions stay untouched ("<Fandral vender sig væk og taler ikke længere til dig.>", line 4820, keeps dig).

| Rigsdansk | Royal | Condition |
|---|---|---|
| du | De | always |
| dig | Dem | always (also reflexive: skynd dig → skynd Dem, pas på dig selv → pas på Dem selv) |
| din, dit, dine | Deres | always; lower-case deres (= their) stays |
| igen | atter | always ("igen og igen" → "atter og atter") |
| stadig | fremdeles | as adverb (er stadig, har stadig, "er det stadig aktivt", line 5323); not in "det stadig"/"den stadig" followed by a noun, and not before a comparative (stadig flere) |
| bror, broren, brors | broder, broderen, broders | always; brødre stays |
| kom/komme/kommer/kommet hertil | … hid | only after a verb of motion (also bringe, bragt, sende, sendt, vende); hertil = "for this, in addition" stays |
| rejse/rejser/rejste/rejst + til, mod, hen, ud, bort | drage/drager/drog/draget + same | only with the adverb or preposition, and never after a possessive, an article or an adjective ("din rejse til Darnassus", line 7393, is the noun); "rejse sig" stays |
| tage/tager/tog/taget af sted | drage/drager/drog/draget af sted | fixed phrase |
| dræb, dræbe, dræbte, dræbt | fæld, fælde, fældede, fældet | always; dræber needs review (verb or noun "killer") |
| af det + punctuation | deraf | only when det stands alone (noget af det. → noget deraf.); "af det gamle træ" stays |
| jeg beder om, vi beder om | jeg udbeder mig, vi udbeder os | user decision; fixed phrase; "beder dig om" stays (udbede sig takes no person object) |
| Ja, bestemt | Ja, visselig | fixed phrase |

## Rules that need a person or a model rewrite

- **De and Deres at the start of a sentence.** After the swap, a sentence-initial De is either "de" (they) or "De" (you), and a sentence-initial Deres is either "deres" (their) or "Deres" (your). Rewrite so the meaning is clear, usually by putting the subject as a noun ("Furbolgerne har …") or another word first.
- **hvis → dersom.** dersom only where hvis is the conditional conjunction ("…, hvis Incendius bliver ved", "hvis dit ærinde ikke var", "hvis min plan skal lykkes", "hvis dette skal lykkes"). The relative hvis (manden, hvis sværd) stays.
- **thi.** thi replaces the conjunction "for" and the causal "fordi" and takes main-clause word order: "fordi jeg ikke kan gå" → "thi jeg kan ikke gå". It stands first in its clause and never begins a subordinate clause. "for" as preposition stays.
- **vor, vort, vore.** User decision. vores before a noun becomes vor (common gender), vort (neuter) or vore (plural): vor slags, vort folk, vore brødre. Standing alone (den er vores) it stays vores. `data/vendelbo_gender.tsv` gives the gender of many nouns (m and f are common gender in rigsdansk).
- **Relative der → som.** Proposal, needs user decision. der as relative subject becomes som: "en druide, der passer æggene" → "en druide, som passer æggene". The existential der (der er, der findes) stays.
- **før.** førend only as conjunction ("før flere bliver såret" → "førend flere bliver såret"). The adverb stays: aldrig før, som før, før i tiden.
- **bestemt.** visselig only where bestemt means "certainly" as a sentence adverb. The adjective and participle (et bestemt sted, han har bestemt sig) stay.
- **I, jer, jeres** (addressing a group) stay.
- **Open forms stay rigsdansk.** Every row marked open in the word list stays rigsdansk until a source or the user decides it. These are open now:
  - **lige.** "lige nu", "lige kommet" (just now) → "netop nu", "netop kommet". "lige syd for" (right south of) and "lige" (equal) stay in any case.
  - **engang.** "engang" meaning "long ago" → "fordum". "ikke engang" and "en gang" (one time) stay in any case.
  - **så.** "så" as a clause-initial "then" in a past narrative → "da". "så" meaning "saw", "so (very)" and "therefore" stays in any case.
  - **Greetings.** "Hej", "Hilsen", "Hilsner" at the start of a text → "Vær hilset".

## Word list

| Rigsdansk | Royal | Status | Source |
|---|---|---|---|
| du, dig, din/dit/dine | De, Dem, Deres | attested; user decision | ODS: de (II), E.11 "som tiltale til personer, over for hvem du ikke kan anvendes"; Dem and Deres as its reflexive and possessive forms |
| hvis | dersom | attested | ODS: dersom, konj., 1.1 "i al alm.: hvis" (no style label on the sense; pronunciation "højtid. (sj.)") |
| for, fordi | thi | attested | ODS: thi, B "som konj. (d.v.s. forrest i sætn., uden at indvirke paa ordstillingen)"; 4 "indledende en hovedsætning", "foræld. i Talespr.", marked as written language; 3 thi = fordi is marked † |
| før (konj.) | førend | attested | ODS: førend, konj. og præp., A "som konj." (pronunciation "gldgs.") |
| igen | atter | attested | ODS: atter, 3 "om en gentagelse: igen; paa ny"; "ordet tilhører nu især skriftspr., i talespr. bruges oftest igen" |
| stadig (adv.) | fremdeles | attested | ODS: fremdeles, 1.1 "stadig (væk)", marked "skriftsprog eller litterært påvirket talesprog" |
| bror | broder | attested | ODS: Broder, "højtid." for the full pronunciation; "min bror" in address "dagl." |
| hertil (motion) | hid | attested | ODS: hid, 1 "i rigsspr. næsten kun arkais. ell. højtid." |
| rejse (til, hen) | drage | attested | ODS: drage, 13.1 "begive sig ell. rejse et sted hen", "næsten kun i forb. m. adv. ell. præp.-led"; 14.6 drage hen, 14.13 drage ud |
| tage af sted | drage af sted | derived | from ODS drage 13.1; ODS 14.1 "drage af" alone is marked "især dial." |
| dræbe | fælde | attested | ODS: fælde (II), 2.2 "m. h. t. levende væsen: dræbe", of persons killing in general "(sj.)", "dræbe i kamp" "(især højtid.)"; marked as written language |
| af det | deraf | attested | ODS: deraf, adv.; some sub-senses are marked "nu næppe br." |
| bede om | udbede sig | attested; user decision | ODS: udbede, 1.2 "m. refl. hensobj.", "(især i mere formelt spr.)" |
| bestemt (certainly) | visselig | attested | ODS: visselig, 2.2 "i sandhed; sandelig; virkelig"; "især højtid." |
| vores | vor, vort, vore | attested; user decision | ODS: vor (III), "det højere talespr. og (især) skriftspr. anvender nu formerne vor, vort, vore" |
| der (relative) | som | derived; user decision | Standard Danish relative pronoun; som chosen as the more formal |
| lige nu | netop nu | open | not checked |
| engang (long ago) | fordum | open | not checked |
| så (then) | da | open | not checked |
| Hej, Hilsen | Vær hilset | open | not checked |

## Samples

Quest texts from `data/quests_daDK.tsv` (type `desc`).

**Shadowglen, line 5995**

- English: Greetings, young $c. Can you offer me aid? I have a package of herbs that I must deliver to the town of Dolanaar. But I still have business with the druids of Shadowglen and cannot yet leave.$b$bCan you deliver this package for me? It must be sent to Innkeeper Keldamyr, at the Dolanaar inn. It lies along the road, to the south.
- Rigsdansk: Hilsner, unge $c. Kan du hjælpe mig? Jeg har en pakke med urter, som jeg skal levere til byen Dolanaar. Men jeg har stadig ærinder hos druiderne i Skyggedal og kan ikke tage af sted endnu.$b$bKan du levere denne pakke for mig? Den skal sendes til kroejer Keldamyr i kroen i Dolanaar. Den ligger ved vejen, mod syd.
- Royal: Hilsner, unge $c. Kan De hjælpe mig? Jeg har en pakke med urter, som jeg skal levere til byen Dolanaar. Men jeg har fremdeles ærinder hos druiderne i Skyggedal og kan ikke drage af sted endnu.$b$bKan De levere denne pakke for mig? Den skal sendes til kroejer Keldamyr i kroen i Dolanaar. Den ligger ved vejen, mod syd.

**Auberdine, line 6017**

- English: Hail, young $r. I am Elissa Starbreeze, and it is my charge to protect Auberdine from harm.$b$bTo this end, I sent Balthule Shadowstrike to observe the strange happenings around the Tower of Althalaxx to the northeast.$b$bIt is past time that he should have returned. I worry that he has encountered some unforeseen danger in the forest. I would be most appreciative if you would find him and see that he is doing well.
- Rigsdansk: Hilsen, unge $r. Jeg er Elissa Starbreeze, og det er min pligt at beskytte Auberdine mod skade.$b$bDerfor sendte jeg Balthule Skyggehugg for at observere de mærkelige begivenheder omkring Althalaxx Tårn mod nordøst.$b$bDet er længe siden, han skulle have været tilbage. Jeg bekymrer mig om, at han er stødt på en uforudset fare i skoven. Jeg ville sætte stor pris på, hvis du ville finde ham og sørge for, at han har det godt.
- Royal: Hilsen, unge $r. Jeg er Elissa Starbreeze, og det er min pligt at beskytte Auberdine mod skade.$b$bDerfor sendte jeg Balthule Skyggehugg for at observere de mærkelige begivenheder omkring Althalaxx Tårn mod nordøst.$b$bDet er længe siden, han skulle have været tilbage. Jeg bekymrer mig om, at han er stødt på en uforudset fare i skoven. Jeg ville sætte stor pris på, dersom De ville finde ham og sørge for, at han har det godt.

**Darkshore, line 7729**

- English: Some of my brethren were rescued from a corrupt furbolg in Teldrassil, and I've vowed to stop any more atrocities before more of our kind are injured... or worse.$b$bI have seen a couple hints of corruption in Darkshore already, but I have yet to find any widespread signs. I think it would be logical if the investigation continued with the furbolgs. Would you find one of their camps, and return to me if you see any signs of corruption?
- Rigsdansk: Nogle af mine brødre blev reddet fra en korrumperet furbolg i Teldrassil, og jeg har svoret at stoppe flere grusomheder, før flere af vores slags bliver såret... eller værre.$b$bJeg har allerede set et par tegn på fordærvelse i Mørkekysten, men jeg har endnu ikke fundet udbredte tegn. Jeg synes, det ville være logisk, hvis undersøgelsen fortsatte hos furbolgerne. Vil du finde en af deres lejre og vende tilbage til mig, hvis du ser tegn på fordærvelse?
- Royal: Nogle af mine brødre blev reddet fra en korrumperet furbolg i Teldrassil, og jeg har svoret at stoppe flere grusomheder, førend flere af vor slags bliver såret... eller værre.$b$bJeg har allerede set et par tegn på fordærvelse i Mørkekysten, men jeg har endnu ikke fundet udbredte tegn. Jeg synes, det ville være logisk, dersom undersøgelsen fortsatte hos furbolgerne. Vil De finde en af deres lejre og vende tilbage til mig, dersom De ser tegn på fordærvelse?

## Sources

- Ordbog over det danske Sprog (ODS), Det Danske Sprog- og Litteraturselskab: https://ordnet.dk/ods. Entries read at `https://ordnet.dk/ods/ordbog?query=<headword>`: dersom, thi, førend, atter, fremdeles, broder, hid, drage, fælde, deraf, udbede, visselig, vor, de.
