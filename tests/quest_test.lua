local client = dofile("tests/client.lua")
local region = client.region

function UnitName() return "Mads" end
function UnitClass() return "Warrior", "WARRIOR" end
function UnitRace() return "Dwarf" end
function UnitSex() return 2 end
QuestInfoTitleHeader, QuestInfoDescriptionText, QuestProgressText = region(nil), region(nil), region(nil)

local ns = client.load("Windows/Quest.lua")
client.loadAddOn("Blizzard_UIPanels_Game")
ns.QUEST_TEXT["Wanted: Test"] = "Efterlyst: Test"
ns.QUEST_TEXT["Greetings, $c. Well met, $n!$b$bAre you a $glad:lass;?"] = "Hilsner, $c. Godt mødt, $n!$b$bEr du en $gknægt:pige;?"

QuestInfoTitleHeader:SetText("Wanted: Test")
assert(QuestInfoTitleHeader.text == "Efterlyst: Test", QuestInfoTitleHeader.text)
QuestInfoDescriptionText:SetText("Greetings, warrior. Well met, Mads!\n\nAre you a lad?")
assert(QuestInfoDescriptionText.text == "Hilsner, kriger. Godt mødt, Mads!\n\nEr du en knægt?", QuestInfoDescriptionText.text)
QuestProgressText:SetText("Some unknown quest text.")
assert(QuestProgressText.text == "Some unknown quest text.", "unknown quest text stays English")
print("ok quest")
ns.ITEM_NAMES["SI:7 Insignia (Rutger)"] = "SI:7-Insignie (Rutger)"
ns.NPC_NAMES["Kobold Vermin"] = "Kobold Utøj"
assert(ns.objectiveText("0/1 SI:7 Insignia (Rutger)") == "0/1 SI:7-Insignie (Rutger)", tostring(ns.objectiveText("0/1 SI:7 Insignia (Rutger)")))
assert(ns.objectiveText("3/10 Kobold Vermin slain") == "3/10 Kobold Utøj dræbt", tostring(ns.objectiveText("3/10 Kobold Vermin slain")))
assert(ns.objectiveText("Kobold Vermin slain: 3/10") == "Kobold Utøj dræbt: 3/10", tostring(ns.objectiveText("Kobold Vermin slain: 3/10")))
assert(ns.objectiveText("0/2 Unknown Thing") == nil, "unknown objectives stay English")
print("ok quest objectives")
ns.QUEST_TEXT["Healthy Dragon Scale"] = "Sund Drageskæl"
assert(ns.questListText("[58] Healthy Dragon Scale (Dungeon)") == "[58] Sund Drageskæl (Dungeon)", tostring(ns.questListText("[58] Healthy Dragon Scale (Dungeon)")))
assert(ns.questListText("[60+] Healthy Dragon Scale") == "[60+] Sund Drageskæl", tostring(ns.questListText("[60+] Healthy Dragon Scale")))
assert(ns.questListText("Healthy Dragon Scale (Elite)") == "Sund Drageskæl (Elite)", tostring(ns.questListText("Healthy Dragon Scale (Elite)")))
print("ok quest list")
assert(ns.questListText("|cffffd100[58] Healthy Dragon Scale (Dungeon)|r") == "|cffffd100[58] Sund Drageskæl (Dungeon)|r", tostring(ns.questListText("|cffffd100[58] Healthy Dragon Scale (Dungeon)|r")))
ns.QUEST_TEXT["Win 10 duels."] = "Vind 10 dueller."
assert(ns.objectiveText("0/10 Win 10 duels") == "0/10 Vind 10 dueller", tostring(ns.objectiveText("0/10 Win 10 duels")))
print("ok quest colours")
ns.NPC_NAMES["Master Telmius Dreamseeker"] = "Mester Telmius Drømmesøger"
assert(ns.objectiveText("Master Telmius Dreamseeker Found") == "Mester Telmius Drømmesøger fundet", tostring(ns.objectiveText("Master Telmius Dreamseeker Found")))
print("ok quest found")
