local _, ns = ...

-- Vendelbomål: whole Danish words and their dialect form. Words without a known form stay standard Danish.
ns.DIALECTS = ns.DIALECTS or {}
ns.DIALECTS.vendelbo = {
  -- Neuter and plural forms of the article and the possessives (R17, R20, R21); en, min, din and sin go by data/vendelbo_pairs.tsv.
  et = "jet", mit = "met", dit = "det", sit = "set", den = "dæj", mine = "min", dine = "din", sine = "sin",
  vand = "wåj", var = "war", ["være"] = "wær", vil = "wel", vis = "wis",
  ["våben"] = "wåben", varer = "warer", velsignelse = "welsignelse", verden = "waren", ["væk"] = "wæk",
  ["gør"] = "jør", giver = "jijer", gift = "jift", genstand = "jenstaj", genstande = "jenstaje",
  ["ånd"] = "åj", ["hånd"] = "håj", sekund = "sekuj", ["kæledyr"] = "tjæledyr", ["kæmper"] = "tjæmper",
  hver = "hwer", hvert = "hwert", hvis = "dæsom", hvor = "hwar", hvid = "hwitj",
  du = "do", det = "de", har = "har", fik = "fæk", bliver = "blywe", ["færdig"] = "faere", jeg = "a",
  meget = "møj", hun = "hon", nu = "no", til = "te", og = "å", at = "å", ikke = "entj", eller = "helle", der = "dæ",
  alle = "oll", efter = "etter", selv = "siel", sammen = "sammel", kunne = "ku", skulle = "skul", alligevel = "ilywal", gennem = "jemmel", vores = "wås", hvorfor = "honsfå", langt = "låntj",
  med = "mæ", ["på"] = "åpå", af = "å", fra = "frå", ved = "we", ud = "uw", ind = "ej", op = "åp", ned = "nir", over = "øwer",
  ["også"] = "åsse", ["når"] = "nær", mens = "mæn", hvad = "hons", hvordan = "hwant", igen = "ijen", endnu = "ino",
  aldrig = "oller", mere = "mier", noget = "nue", nogen = "non", sig = "sæ", mig = "mæ", dig = "dæ",
  tager = "tæer", kommer = "komer", ["går"] = "goer", ["får"] = "fåer", siger = "sier", ser = "sitjer", kan = "ka", ["må"] = "ma",
  drikker = "dreker", ["æder"] = "eer", spise = "spijs", ["købe"] = "tjyb", ["sælge"] = "sæl", lukke = "lok",
  lille = "bette", stor = "stuer", god = "gu", gammel = "gamæl", hoved = "hu", hovedet = "hwot", guld = "gul", ["sølv"] = "søl",
  penge = "pæng", sten = "stin", drage = "drag", heks = "hægs", trold = "trål", konge = "kong", hest = "hæjst", mand = "maj", hund = "huj",
  ad = "a", ["afhængigt"] = "afhængi", afvist = "afwist", alt = "oltj", altid = "ålstens", anden = "an",
  andet = "ontj", bedre = "ber", bedste = "bæjst", besejret = "besejre", bidrag = "birag", blev = "bløw",
  blevet = "bløwen", bliv = "blyw", blive = "blyw", blod = "blåw", ["blå"] = "blo", bommede = "bomme", bruge = "brug",
  brun = "bruwn", ["brænder"] = "bræjer", ["brød"] = "brøj", bytte = "bytt", dag = "da", dage = "daw", de = "di",
  dem = "dæm", deres = "djæs", drikke = "drek", dyr = "dyjr", ["død"] = "døj", ["dødt"] = "døt", enhver = "enhwer",
  er = "ær", farvel = "farwel", fem = "fæm", finde = "fej", finder = "fejær", fire = "fijr", fjende = "fjej",
  flamme = "flam", forkert = "fortjert", ["fremhæv"] = "fremhæw", fremmanet = "fremmane",
  ["frø"] = "frøj", fuld = "fuvld", ["fået"] = "fåt", ["føler"] = "fyler", ["første"] = "føst", gang = "gång",
  gemmer = "jemmer", gemte = "gem", gerne = "jan", gifte = "jywt", gilde = "jil", give = "ji", givet = "jij",
  godt = "gåt", grund = "gruvj", grupper = "gruwper", ["grå"] = "gro", gul = "guwl", gyldig = "gyldi",
  gyldige = "gyldi", gyldigt = "gyldi", ["gå"] = "go", ["gået"] = "goen", ["gård"] = "går", ["gøre"] = "jør",
  han = "haj", handling = "hajling", handsker = "hajsker", hastig = "hasti", havde = "ha", have = "ha",
  helbreder = "helbreer", hele = "hiele", hellig = "helli", hellige = "helli", helligt = "helli", hen = "hæn",
  hente = "hentj", ["hjælpe"] = "hjælp", hud = "huv", hurtig = "hurti", hurtigt = "hurti", hus = "huvs",
  hverv = "hwerw", hvile = "hwile", hvilket = "hwete", hvisk = "hwisk", intet = "entj", jer = "jær", jo = "jow",
  kaste = "kæst", kaster = "kæster", kender = "tjejer", klasse = "klas", komme = "kom", kommet = "komen",
  kraftig = "krafti", kraftigt = "krafti", krav = "kraw", ["krævede"] = "kræwe", kul = "kuwl", ["kæmp"] = "tjæmp",
  ["kæmpe"] = "tjæmp", ["kø"] = "tjy", ["kød"] = "tjøj", abe = "aw", aben = "awen", aber = "awer", ["kødet"] = "tjøt", ["køb"] = "tjyb", ["købt"] = "tjøbt", ledig = "ledi", ledige = "ledi",
  luk = "lok", lukker = "loker", lys = "lyjs", ["lægger"] = "legge", ["længe"] = "læng", ["længere"] = "længer",
  ["læs"] = "læjs", ["læst"] = "læjst", mad = "ma", maksimalt = "maksimaltj", man = "mæ", mange = "mang", men = "mæn",
  mindst = "mijst", muligt = "muli", ["mægtig"] = "mægti", ny = "nyj", nye = "nyj", ["nær"] = "ner",
  ["næste"] = "næjst", ord = "owr", os = "ås", pagt = "patj", pareret = "parere", personlig = "personli",
  ["prøv"] = "prøw", ramme = "ram", rammer = "ramer", rod = "ruv", rolle = "rol", rul = "ruvl", rum = "ruwm",
  ["rød"] = "røj", ["rødder"] = "røjer", samlede = "samle", samme = "sam", se = "sitj", send = "sej", sende = "sej", indsende = "ejsej", hjemsende = "hjemsej", udsende = "uwsej", erkende = "ertjej",
  sender = "sejer", sendt = "sæntj", sidde = "se", sidder = "seer", siden = "sin", sind = "sej", skadelig = "skadeli",
  skind = "skej", skole = "skule", skov = "skåw", skyd = "sku", skyder = "skuer", ["slå"] = "slo", ["slået"] = "slawe",
  ["slår"] = "sloer", sorte = "suet", spille = "spil", sporede = "spore", spring = "spreng", springer = "sprenger",
  startet = "start", sted = "ste", stille = "stel", ["stå"] = "sto", ["står"] = "stoer", ["særlig"] = "særli",
  ["særlige"] = "særli", ["sætte"] = "sæt", ["sætter"] = "sæter", tage = "ta", tid = "tij", tildelt = "tildeltj",
  ["tilfældig"] = "tilfældi", ["tilfældige"] = "tilfældi", ["tilfældigt"] = "tilfældi", tilladt = "tillat",
  tilpasse = "tilpas", to = "tow", togt = "totj", tre = "trej", tror = "trowe", ["træ"] = "træj", ude = "uw",
  ugyldigt = "ugyldi", valg = "walg", valgt = "waltj", vandet = "wåntj", vandt = "wåjt", vej = "wæj",
  velkommen = "welkommen", ven = "wen", vend = "wej", vende = "wej", vender = "wejer", venlig = "wenli",
  venligt = "wenli", venstre = "wenstre", vent = "wentj", vente = "wentj", venter = "wentjer", vi = "wi",
  vigtige = "wigti", vild = "wil", vilde = "wile", vildt = "wiltj", ville = "wil", vinde = "wej", virkelig = "wirkeli",
  virker = "wirker", vise = "wis", viser = "wiser", visse = "wisse", vist = "wist", vogter = "wogter",
  ["vælg"] = "wælg", ["vælge"] = "wæl", ["vær"] = "wær", ["været"] = "wat", ["væsen"] = "wæsen", ynde = "yj", begynde = "bejyj", ["følgende"] = "følgi",
  ["åbn"] = "åben", ["åbne"] = "åben", ["år"] = "or", ["ændre"] = "æjr", ["ændrer"] = "æjrer", ["øger"] = "yger",
}
-- Word endings, applied to the end of the word only (the part before them still gets the sound rules): "vand" ends compounds (Kildevand).
-- -ig, -igt, -lig, -ligt end in -i, -li (muligt → muli) when a vowel comes before them, so roots keep their g (rig, kig > tjig, pligt > plitj); sigt and krig keep it.
-- -hed ends in -hej (Udholdenhed > Uwholdenhej), definite -hejen, -hejens, plural -hejer, -hejern; the definite plural -erne is -ern (R19).
-- Present participles end in -i (R27: stående → stoi, levende → lævi), genitive -is; words where -ende is not a participle (hende, rende) keep it.
-- A rule with a third value applies only when the part of the word before the ending matches that pattern.
-- A rule that returns the ending unchanged keeps it as written; anchored at the start (^) it keeps the whole word.
local V = "[aeiouyAEIOUY\195]"
ns.DIALECTS.vendelbo_endings = { { "vand$", "wåj" }, { "kød$", "tjøj" }, { "knægt$", "knætj" }, { "mester$", "mejster" }, { "kødet$", "tjøt" }, { "klæder$", "klæjer" },
  { "([sS]igt)$", "%1" }, { "([kK]rig)$", "%1" }, { "[pP]restige$", "%0" }, { "([rR])ige$", "%1ije" }, { "igt$", "i", V }, { "ige$", "i", V }, { "ig$", "i", V },
  { "^[eE]nde$", "%0" }, { "^[hH]ende$", "%0" }, { "^[rR]ende$", "%0" }, { "^[kK]ende$", "%0" }, { "^[gG]enkende$", "%0" }, { "^[gG]odkende$", "%0" }, { "^[aA]nvende$", "%0" }, { "^[fF]oretagende$", "%0" }, { "^[gG]algeende$", "%0" }, { "([fF])jende$", "%1jej" }, { "[sS]vende$", "%0" },
  { "levende$", "lævi" }, { "ående$", "oi" }, { "hederne$", "hejern", V }, { "erne$", "ern", V }, { "ende$", "i" }, { "nvendes$", "%0" }, { "endes$", "is", V },
  { "hed$", "hej", V }, { "heden$", "hejen", V }, { "hedens$", "hejens", V }, { "heder$", "hejer", V },
}
-- Whole phrases in standard Danish and their Vendelbo form, matched as whole words in this order. The form is final: it does not go through the word list.
-- siden is sin as a time word, but stays siden where it means the side or page; ved is the verb wæ after a pronoun, and we where it is a preposition.
ns.DIALECTS.vendelbo_phrases = {
  { "mens du spiser", "mæn do eer" },
  { "ved siden", "we siden" }, { "Ved siden", "We siden" }, { "på siden", "åpå siden" }, { "På siden", "Åpå siden" }, { "til siden", "te siden" },
  { "fra siden", "frå siden" }, { "af siden", "å siden" },
  { "ved at", "we å" }, { "ved et uheld", "we jet uwheld" }, { "ved en fejl", "we jej fejl" }, { "ved et mirakel", "we jet mirakel" }, { "ved hjælp", "we hjælp" },
  { "ved ikke", "wæ entj" }, { "jeg ved", "a wæ" }, { "Jeg ved", "A wæ" }, { "du ved", "do wæ" }, { "Du ved", "Do wæ" }, { "vi ved", "wi wæ" }, { "Vi ved", "Wi wæ" },
}
-- Prefixes with a fixed form (over = øwer T l. 24, ind = ej G p. 259, efter = etter T l. 3, gen- = jen-, på- = på-); the rest of the word gets the
-- sound rules but not the vowel rules. ind- before i or u is part of a loanword (industri, indigo).
ns.DIALECTS.vendelbo_prefixes = { { "^over(..+)$", "øwer" }, { "^ind([^iu].+)$", "ej" }, { "^efter(..+)$", "etter" }, { "^gen(..+)$", "jen" }, { "^på(..+)$", "på" } }
-- Sound rules for every other word, in order (sources.md): v > w (R1), nd > j (R4), the prefix ud- > uw- (R13),
-- g > j between other letters before e, i, y, æ, ø, but not after n or g and not in a final -age (R3; Intelligens > Intellijens, kage > kag),
-- -gt > -tj and -lt, -nt > -ltj, -ntj (R5), but not on loanwords in -ent and -ant (talent, foliant), g > j and k > tj at the start of a word before e, i, y, æ, ø (R3, R2).
ns.DIALECTS.vendelbo_sounds = {
  { "v", "w" }, { "V", "W" }, { "nd", "j" }, { "^([uU])d([bcdfghjklmnpqrstwz])", "%1w%2" }, { "^op([bcdfghjklmnpqrstwz])", "åp%1" }, { "^Op([bcdfghjklmnpqrstwz])", "Åp%1" },
  { "age$", "a\4e" }, { "([^ngGN])g([eiy])", "%1j%2" }, { "([^ngGN])g(\195[\166\184])", "%1j%2" }, { "gt$", "tj" }, { "([ln])t$", "%1tj" },
  { "entj$", "ent" }, { "([aeiouyAEIOUY].*a)ntj$", "%1nt" },
  { "^g([eiy])", "j%1" }, { "^g(\195[\166\184])", "j%1" }, { "^G([eiy])", "J%1" }, { "^G(\195[\166\184])", "J%1" },
  { "^k([eiy])", "tj%1" }, { "^k(\195[\166\184])", "tj%1" }, { "^K([eiy])", "Tj%1" }, { "^K(\195[\166\184])", "Tj%1" }, { "\4", "g" },
}

-- Vowel rules on the first syllable (R7, R11-R15, R23). The final -e falls away after one consonant or a double one (R11), not after a consonant with l or r (bitre, knogle).
ns.DIALECTS.vendelbo_vowels = {
  { "^([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ]*)u([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ])$", "%1uw%2" }, { "^([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ]*)u([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ][aeiouy\195])", "%1uw%2" },
  { "^([bB])e", "%1\1" }, { "^([fF])or(%a%a%a)", "%1\2r%2" }, { "([aeiouy])d$", "%1" }, { "(\195[\166\184\165])d$", "%1" }, { "ede$", "e" },
  { "^([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ]*)e(s[tk])", "%1ej%2" }, { "^([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ]*)\195\166(s[tk])", "%1\195\166j%2" },
  { "^([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ]*)e([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ][aeiouy\195])", "%1i%2" }, { "^([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ]*)o([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ][aeiouy\195])", "%1u%2" }, { "^([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ]*)\195\184([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ][aeiouy\195])", "%1y%2" },
  { "^E([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ][aeiouy\195])", "I%1" }, { "^O([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ][aeiouy\195])", "U%1" }, { "^\195\152([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ][aeiouy\195])", "Y%1" },
  { "^([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ]*)or([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ])", "%1owr%2" }, { "^([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ]*)or$", "%1owr" },
  { "([bcdfgkpstvw])([lr])e$", "%1%2\3" },
  { "^([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ]*[aeiouy\195][\128-\191]?)([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ])%2e$", "%1%2" }, { "^([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ]*[aeiouy\195][\128-\191]?[bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ]+)e$", "%1" },
  { "\1", "e" }, { "\2", "o" }, { "\3", "e" },
}
-- Word endings that carry the stress on a later syllable (loanwords and -ere verbs). The vowel rules are for the stressed first syllable,
-- so they do not apply to these words (metal, musik, energisk, studere, melodi).
ns.DIALECTS.vendelbo_stressed = { "ere$", "eret$", "erer$", "erede$", "erende$", "ering", "eri$", "erier?$", "ion", "isk", "iske$", "ik$", "iker", "ika$", "ur$", "urer?$",
  "in$", "al$", "ale$", "aler$", "alt$", "an$", "ant$", "ent$", "ist$", "iste$", "ister$", "isme$", "itet$", "i$", "é$", "ær$", "ør$", "oid$", "form$", "[aeiouy].+age$" }
