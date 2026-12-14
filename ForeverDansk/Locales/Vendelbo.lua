local _, ns = ...

-- Vendelbomål: whole Danish words and their dialect form. Words without a known form stay standard Danish.
ns.DIALECTS = ns.DIALECTS or {}
ns.DIALECTS.vendelbo = {
  -- Neuter and plural forms of the article and the possessives (R17, R20, R21); en, min, din and sin go by data/vendelbo_pairs.tsv.
  et = "jet", mit = "met", dit = "det", sit = "set", den = "dæj", mine = "min", dine = "din", sine = "sin",
  vand = "wåj", var = "war", ["være"] = "wær", vil = "wel", vis = "wis",
  ["våben"] = "wåben", varer = "warer", velsignelse = "welsignelse", verden = "werden", ["væk"] = "wæk",
  ["gør"] = "jør", giver = "jijer", gift = "jift", genstand = "jenstaj", genstande = "jenstaje",
  ["ånd"] = "åj", ["hånd"] = "håj", sekund = "sekuj", ["kæledyr"] = "tjæledyr", ["kæmper"] = "tjæmper",
  hver = "hwer", hvert = "hwert", hvis = "dæsom", hvor = "hwar", hvid = "hwitj",
  du = "do", det = "de", har = "har", fik = "fæk", kom = "kam", bliver = "blywe", ["færdig"] = "faere", jeg = "a",
  meget = "møj", hun = "hon", nu = "no", til = "te", og = "å", at = "å", ikke = "entj", eller = "helle", der = "dæ",
  alle = "oll", efter = "etter", selv = "siel", sammen = "sammel", kunne = "ku", skulle = "skul", alligevel = "ilywal",
  med = "mæ", ["på"] = "åpå", af = "å", fra = "frå", ved = "we", ud = "uw", ind = "ej", op = "åp", ned = "nir", over = "øwer",
  ["også"] = "åsse", ["når"] = "nær", mens = "mæn", hvad = "hons", hvordan = "hwant", igen = "ijen", endnu = "ino",
  aldrig = "oller", mere = "mier", noget = "nue", nogen = "non", sig = "sæ", mig = "mæ", dig = "dæ",
  tager = "tæer", kommer = "komer", ["går"] = "goer", ["får"] = "fåer", siger = "sier", ser = "sitjer", kan = "ka", ["må"] = "ma",
  drikker = "dreker", ["æder"] = "eer", spise = "spijs", ["købe"] = "tjyb", ["sælge"] = "sæl", lukke = "lok",
  lille = "bette", stor = "stuer", god = "gu", gammel = "gamæl", hoved = "hu", guld = "gul", ["sølv"] = "søl",
  penge = "pæng", sten = "stin", drage = "drag", heks = "hægs", trold = "trål", konge = "kong", hest = "hæjst", mand = "maj", hund = "huj",
  ad = "a", ["afhængigt"] = "afhængi", afvist = "afwist", alt = "oltj", altid = "ålstens", anden = "an",
  andet = "ontj", bedre = "ber", bedste = "bæjst", besejret = "besejre", bidrag = "birag", blev = "bløw",
  blevet = "bløwen", bliv = "blyw", blive = "blyw", blod = "blåw", ["blå"] = "blo", bommede = "bomme", bruge = "brug",
  brun = "bruwn", ["brænder"] = "bræjer", ["brød"] = "brøj", bytte = "bytt", dag = "da", dage = "daw", de = "di",
  dem = "dæm", deres = "djæs", drikke = "drek", dyr = "dyjr", ["død"] = "døj", ["dødt"] = "døt", enhver = "enhwer",
  er = "ær", farvel = "farwel", fem = "fæm", finde = "fej", finder = "fejær", fire = "fijr", fjende = "fjej",
  flamme = "flam", ["for"] = "fovr", forkert = "fortjert", ["fremhæv"] = "fremhæw", fremmanet = "fremmane",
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
  ["rød"] = "røj", ["rødder"] = "røjer", samlede = "samle", samme = "sam", se = "sitj", send = "sej", sende = "sej",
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
  virker = "wirtjer", vise = "wis", viser = "wiser", visse = "wisse", vist = "wist", vogter = "wogter",
  ["vælg"] = "wælg", ["vælge"] = "wæl", ["vær"] = "wær", ["været"] = "wat", ["væsen"] = "wæsen", ynde = "yj",
  ["åbn"] = "åben", ["åbne"] = "åben", ["år"] = "or", ["ændre"] = "æjr", ["ændrer"] = "æjrer", ["øger"] = "yger",
}
-- Word endings: "vand" ends compounds (Kildevand), and -ig, -igt, -lig, -ligt end in -i, -li (muligt → muli); sigt and krig keep their ending.
-- -hed ends in -hej (Udholdenhed > Uwholdenhej). Present participles end in -i (R27: stående → stoi, levende → lævi); words where -ende is not a participle (fjende, sende, hende) keep it.
ns.DIALECTS.vendelbo_endings = { { "vand$", "wåj" }, { "kød$", "tjøj" }, { "mester$", "mejster" }, { "kødet$", "tjøt" }, { "([sS]igt)$", "%1" }, { "([kK]rig)$", "%1" }, { "igt$", "i" }, { "ige$", "i" }, { "ig$", "i" },
  { "^[eE]nde$", "%0" }, { "^[hH]ende$", "%0" }, { "^[rR]ende$", "%0" }, { "^[kK]ende$", "%0" }, { "^[gG]enkende$", "%0" }, { "^[gG]odkende$", "%0" }, { "^[hH]jemsende$", "%0" }, { "^[iI]ndsende$", "%0" }, { "^[aA]nvende$", "%0" }, { "^[fF]oretagende$", "%0" }, { "^[gG]algeende$", "%0" }, { "[fF]jende$", "%0" }, { "[sS]vende$", "%0" },
  { "levende$", "lævi" }, { "ående$", "oi" }, { "ende$", "i" }, { "hed$", "hej" }, { "heder$", "hejer" },
}
-- Whole phrases in standard Danish and their Vendelbo form; the result still goes through the word list.
ns.DIALECTS.vendelbo_phrases = {
  { "mens du spiser", "mæn do eer" },
}
-- Sound rules for every other word, in order (sources.md): v > w (R1), nd > j (R4), the prefix ud- > uw- (R13),
-- g > j between other letters before e, i, y, æ, ø, but not after n or g (R3; Intelligens > Intellijens), -gt > -tj and -lt, -nt > -ltj, -ntj (R5),
-- g > j and k > tj at the start of a word before e, i, y, æ, ø (R3, R2).
ns.DIALECTS.vendelbo_sounds = {
  { "v", "w" }, { "V", "W" }, { "nd", "j" }, { "^([uU])d([bcdfghjklmnpqrstwz])", "%1w%2" }, { "^op([bcdfghjklmnpqrstwz])", "åp%1" }, { "^Op([bcdfghjklmnpqrstwz])", "Åp%1" },
  { "([^ngGN])g([eiy])", "%1j%2" }, { "([^ngGN])g(\195[\166\184])", "%1j%2" }, { "gt$", "tj" }, { "([ln])t$", "%1tj" },
  { "^g([eiy])", "j%1" }, { "^g(\195[\166\184])", "j%1" }, { "^G([eiy])", "J%1" }, { "^G(\195[\166\184])", "J%1" },
  { "^k([eiy])", "tj%1" }, { "^k(\195[\166\184])", "tj%1" }, { "^K([eiy])", "Tj%1" }, { "^K(\195[\166\184])", "Tj%1" },
}

ns.DIALECTS.vendelbo_vowels = {
  { "^([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ]*)u([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ])$", "%1uw%2" }, { "^([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ]*)u([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ][aeiouy\195])", "%1uw%2" },
  { "^([bB])e", "%1\1" }, { "^([fF])or(%a%a%a)", "%1\2r%2" }, { "([aeiouy])d$", "%1" }, { "(\195[\166\184\165])d$", "%1" }, { "ede$", "e" },
  { "^([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ]*)e(s[tk])", "%1ej%2" }, { "^([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ]*)\195\166(s[tk])", "%1\195\166j%2" },
  { "^([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ]*)e([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ][aeiouy\195])", "%1i%2" }, { "^([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ]*)o([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ][aeiouy\195])", "%1u%2" }, { "^([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ]*)\195\184([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ][aeiouy\195])", "%1y%2" },
  { "^E([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ][aeiouy\195])", "I%1" }, { "^O([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ][aeiouy\195])", "U%1" }, { "^\195\152([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ][aeiouy\195])", "Y%1" },
  { "^([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ]*)or([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ])", "%1owr%2" }, { "^([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ]*)or$", "%1owr" },
  { "^([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ]*[aeiouy\195][\128-\191]?)([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ])%2e$", "%1%2" }, { "^([bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ]*[aeiouy\195][\128-\191]?[bcdfghjklmnpqrstvwxzBCDFGHJKLMNPQRSTVWXZ]+)e$", "%1" },
  { "\1", "e" }, { "\2", "o" }, { "entj$", "ent" },
}
