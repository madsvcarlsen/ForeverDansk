local _, ns = ...

-- Vendelbomål: whole Danish words and their dialect form. Words without a known form stay standard Danish.
ns.DIALECTS = ns.DIALECTS or {}
ns.DIALECTS.vendelbo = {
  vand = "wåj", var = "war", ["være"] = "wær", vil = "wel", vis = "wis",
  ["våben"] = "wåben", varer = "warer", velsignelse = "welsignelse", verden = "werden", ["væk"] = "wæk",
  ["gør"] = "jør", giver = "jijer", gift = "jift", genstand = "jenstaj", genstande = "jenstaje",
  ["ånd"] = "åj", ["hånd"] = "håj", sekund = "sekuj", ["kæledyr"] = "tjæledyr", ["kæmper"] = "tjæmper",
  hver = "hwer", hvert = "hwert", hvis = "dæsom", hvor = "hvar", hvid = "hwitj",
  du = "do", det = "de", har = "har", fik = "fæk", kom = "kam", bliver = "blywe", ["færdig"] = "faere", jeg = "a",
  meget = "møj", hun = "hon", nu = "no", til = "te", og = "å", at = "å", ikke = "entj", eller = "helle", der = "dæ",
  alle = "oll", efter = "etter", selv = "siel", sammen = "sammel", kunne = "ku", skulle = "skul", alligevel = "ilywal",
  med = "mæ", ["på"] = "åpå", af = "å", fra = "frå", ved = "we", ud = "uk", ind = "ej", op = "åp", ned = "nir", over = "øwer",
  ["også"] = "åsse", ["når"] = "nær", mens = "mæn", hvad = "hons", hvordan = "hwant", igen = "ijen", endnu = "ino",
  aldrig = "oller", mere = "mier", noget = "nue", nogen = "non", sig = "sæ", mig = "mæ", dig = "dæ",
  tager = "tæer", kommer = "komer", ["går"] = "goer", ["får"] = "fåer", siger = "sier", ser = "sitjer", kan = "ka", ["må"] = "ma",
  drikker = "dreker", ["æder"] = "eer", spise = "spijs", ["købe"] = "tjyb", ["sælge"] = "sæl", lukke = "lok",
  lille = "bette", stor = "stuer", god = "gu", gammel = "gamæl", hoved = "hu", guld = "gul", ["sølv"] = "søl",
  penge = "pæng", sten = "stin", drage = "drag", heks = "hægs", trold = "trål", konge = "kong", hest = "hæjst", mand = "maj", hund = "huj",
}
-- Word endings: "vand" ends compounds (Kildevand), and -ig, -igt, -lig, -ligt end in -i, -li (muligt → muli); sigt and krig keep their ending.
ns.DIALECTS.vendelbo_endings = { { "vand$", "wåj" }, { "([sS]igt)$", "%1" }, { "([kK]rig)$", "%1" }, { "igt$", "i" }, { "ig$", "i" } }
-- Whole phrases in standard Danish and their Vendelbo form; the result still goes through the word list.
ns.DIALECTS.vendelbo_phrases = {
  { "mens du spiser", "mæn do eer" },
}
