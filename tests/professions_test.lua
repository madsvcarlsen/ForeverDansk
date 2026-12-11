local client = dofile("tests/client.lua")
local region = client.region

TRADE_SKILLS, PROFESSIONS_SECOND_PROFESSION, APPRENTICE = "Professions", "Second Profession", "Apprentice"

local function frame(regions, children, protected)
  return {
    GetRegions = function() return unpack(regions or {}) end,
    GetChildren = function() return unpack(children or {}) end,
    IsProtected = function() return protected, protected end,
  }
end

local title, header, name, rank = region(TRADE_SKILLS), region(PROFESSIONS_SECOND_PROFESSION), region("First Aid"), region(APPRENTICE)
local spell = region("Apprentice")
local card = frame({ name, rank }, { frame({ spell }, nil, true) })
local book = frame({ header }, { card })
function book:FormatProfession() end
ProfessionsFrame = frame({ title }, { book })
ProfessionsFrame.BookPage = book
function ProfessionsFrame:HookScript(_, fn) self.onShow = fn end
function ProfessionsFrame:SelectBookPage() end

client.load("Windows/Professions.lua")
client.loadAddOn("Blizzard_Professions")

ProfessionsFrame:SelectBookPage()
assert(title.text == "Håndværk", title.text)
assert(header.text == "Andet Håndværk", header.text)
assert(name.text == "Førstehjælp", name.text)
assert(rank.text == "Lærling", rank.text)
assert(spell.text == "Apprentice", "text in a secure button stays as written")
print("ok professions")
