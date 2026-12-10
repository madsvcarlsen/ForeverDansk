local _, ns = ...

-- Vendelbomål: whole Danish words and their dialect form. Words without a known form stay standard Danish.
ns.DIALECTS = ns.DIALECTS or {}
ns.DIALECTS.vendelbo = {
  vand = "wøj", var = "war", ["være"] = "wær", vil = "wil", vis = "wis",
  ["våben"] = "wåben", varer = "warer", velsignelse = "welsignelse", verden = "werden", ["væk"] = "wæk",
  ["gør"] = "jør", giver = "jiwer", gift = "jift", genstand = "jenstaj", genstande = "jenstaje",
  ["ånd"] = "åj", ["hånd"] = "håj", sekund = "sekuj", ["kæledyr"] = "tjæledyr", ["kæmper"] = "tjæmper",
  hver = "hwer", hvert = "hwert", hvis = "hwis", hvor = "hvar", hvid = "hwitj",
  du = "do", det = "dæ", har = "ha", fik = "fæk", kom = "kam", bliver = "blywe", ["færdig"] = "faere", jeg = "a",
  meget = "møj", hun = "hon", nu = "no", til = "te", og = "å", at = "å", ikke = "ikki", eller = "helle", der = "dæ",
  alle = "oll", efter = "etter", selv = "siel", sammen = "sammel", kunne = "ku", skulle = "skul", alligevel = "ilywal",
}
-- Word endings: "vand" ends compounds (Kildevand), and adjectives in -igt drop the t (muligt).
ns.DIALECTS.vendelbo_endings = { { "vand$", "wøj" }, { "igt$", "ig" } }
-- Whole phrases in standard Danish and their Vendelbo form; the result still goes through the word list.
ns.DIALECTS.vendelbo_phrases = {}
