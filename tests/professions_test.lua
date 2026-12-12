local client = dofile("tests/client.lua")
local region = client.region

TRADE_SKILLS, PROFESSIONS_SECOND_PROFESSION, APPRENTICE, JOURNEYMAN, ARTISAN = "Professions", "Second Profession", "Apprentice", "Journeyman", "Artisan"
CREATE_PROFESSION, CREATE_ALL, PROFESSIONS_CREATE_ALL_FORMAT = "Create", "Create All", "%s [%d]"
TRADESKILL_NAME_RANK = "%s %d/%d"

local function frame(regions, children, protected)
  return {
    GetRegions = function() return unpack(regions or {}) end,
    GetChildren = function() return unpack(children or {}) end,
    IsProtected = function() return protected, protected end,
  }
end

local title, header, name, rank = region(TRADE_SKILLS), region(PROFESSIONS_SECOND_PROFESSION), region("First Aid"), region(APPRENTICE)
local spell = region("Apprentice")
local bar = region("Leatherworking 300/300")
local card = frame({ name, rank, bar }, { frame({ spell }, nil, true) })
local book = frame({ header }, { card })
function book:FormatProfession() end
local spellName, spellRank = region("Fishing"), region("Journeyman")
book.SecondaryProfession1 = { spellButtons = { { spellString = spellName, subSpellString = spellRank } } }
ProfessionsFrame = frame({ title }, { book })
ProfessionsFrame.BookPage = book
local create, createAll = region(CREATE_PROFESSION), region("Create All [0]")
local craftingPage = { CreateButton = create, CreateAllButton = createAll }
function craftingPage:ValidateControls() end
ProfessionsFrame.CraftingPage = craftingPage
local listInit
ScrollUtil = { AddInitializedFrameCallback = function(_, fn) listInit = fn end }
craftingPage.RecipeList = { ScrollBox = {} }
local output = region(nil)
output.SetText = function(self, t) self.text = t end
local form = { OutputText = output }
function form:OnReagentSlotCreated() end
craftingPage.SchematicForm = form
function ProfessionsFrame:HookScript(_, fn) self.onShow = fn end
function ProfessionsFrame:SelectBookPage() end

client.load("Windows/Professions.lua")
client.loadAddOn("Blizzard_Professions")

local row = { Label = region("Linen Cloth") }
listInit(nil, row)
assert(row.Label.text == "Hørstof", row.Label.text)
output:SetText("|cff1eff00Linen Cloth|r")
assert(output.text == "|cff1eff00Hørstof|r", output.text)
local slot = { Name = region(nil) }
function slot:Update() self.Name:SetText("|cffffffff0/2 Linen Cloth|r") end
form:OnReagentSlotCreated(slot)
slot:Update()
assert(slot.Name.text == "|cffffffff0/2 Hørstof|r", slot.Name.text)

ProfessionsFrame:SelectBookPage()
assert(title.text == "Håndværk", title.text)
assert(header.text == "Andet Håndværk", header.text)
assert(name.text == "Førstehjælp", name.text)
assert(rank.text == "Lærling", rank.text)
assert(bar.text == "Læderarbejde 300/300", bar.text)
assert(spell.text == "Apprentice", "text in a secure button stays as written")
assert(spellName.text == "Fiskeri", spellName.text)
assert(spellRank.text == "Svend", spellRank.text)
spellRank:SetText("Artisan")
assert(spellRank.text == "Fagmand", spellRank.text)
craftingPage:ValidateControls()
assert(create.text == "Lav", create.text)
assert(createAll.text == "Lav alle [0]", createAll.text)
print("ok professions")
