local _, ns = ...

-- Vendelbomål: whole Danish words and their dialect form. Words without a known form stay standard Danish.
ns.DIALECTS = ns.DIALECTS or {}
ns.DIALECTS.vendelbo = {
  vand = "wøj", var = "war", ["være"] = "wær", vil = "wil", vis = "wis",
  ["våben"] = "wåben", varer = "warer", velsignelse = "welsignelse", verden = "werden", ["væk"] = "wæk",
  ["gør"] = "jør", giver = "jiwer", gift = "jift", genstand = "jenstaj", genstande = "jenstaje",
  ["ånd"] = "åj", ["hånd"] = "håj", sekund = "sekuj", ["kæledyr"] = "tjæledyr", ["kæmper"] = "tjæmper",
  hver = "hwer", hvert = "hwert", hvis = "hwis", hvor = "hwor", hvid = "hwitj",
  du = "do", det = "dæ", har = "ha", fik = "fæk", kom = "kam", bliver = "blywe", ["færdig"] = "faere", jeg = "a",
}
