local client = dofile("tests/client.lua")
local region = client.region
function CreateFrame() return { CreateFontString = function() local r = region(nil) r.SetPoint = function() end r.SetJustifyH = function() end return r end, RegisterEvent = function() end, SetScript = function() end } end

local checkboxes, dropdowns, headers, registered = {}, {}, {}, false
Settings = {
  VarType = { Boolean = "boolean", String = "string" },
  RegisterVerticalLayoutCategory = function(name) return { name = name, GetID = function() return 1 end }, { AddInitializer = function(_, i) headers[#headers + 1] = i end } end,
  RegisterAddOnSetting = function(_, _, key, tbl, _, name) return { key = key, tbl = tbl, name = name } end,
  RegisterProxySetting = function(_, _, _, name, _, get, set) return { name = name, get = get, set = set } end,
  CreateCheckbox = function(_, setting) checkboxes[#checkboxes + 1] = setting end,
  CreateDropdown = function(_, setting, options) dropdowns[#dropdowns + 1] = { setting = setting, options = options } end,
  CreateControlTextContainer = function()
    local data = {}
    return { Add = function(_, value, label) data[#data + 1] = { value = value, label = label } end, GetData = function() return data end }
  end,
  RegisterAddOnCategory = function() registered = true end,
  RegisterCanvasLayoutSubcategory = function() end,
}
StaticPopupDialogs = {}
local buttons = {}
function CreateSettingsButtonInitializer(name, text, click) buttons[#buttons + 1] = { name = name, click = click } return name end
C_AddOns.DisableAddOn = function(name) client.disabled = name end
local shown
function StaticPopup_Show(name) shown = name end
function StaticPopup_Hide(name) if shown == name then shown = nil end end
local alt = false
function IsAltKeyDown() return alt end

local ns = client.load("Windows/Options.lua")
assert(registered and checkboxes[1].name == "Hold Alt for originaltekst", "the options page is registered with the Alt checkbox")
alt = true
assert(ns.showEnglish() == true, "Alt shows English by default")
ForeverDanskDB.altToggle = false
assert(ns.showEnglish() == false, "Alt does nothing when the option is off")
local d = dropdowns[1].setting
assert(d.get() == "rigsdansk")
d.set("vendelbo")
assert(ForeverDanskDB.dialect == "vendelbo")
assert(shown == "FOREVERDANSK_RELOAD" and StaticPopupDialogs.FOREVERDANSK_RELOAD.button1 == "Genindlæs", "changing the language asks to reload")
d.set("rigsdansk")
assert(ForeverDanskDB.dialect == nil)
assert(ns.statusText.text:find("github.com/madsvcarlsen/ForeverDansk", 1, true), "the feedback link is shown")
assert(buttons[1] and buttons[1].name == "Slå ForeverDansk fra", "the options page has a turn-off button")
buttons[1].click()
assert(shown == "FOREVERDANSK_DISABLE", "turning off asks first")
local names = checkboxes[2]
assert(names.name == "Navne (Names)" and names.get() == true, "names are translated by default")
shown = nil
names.set(false)
assert(ForeverDanskDB.off.names == true and shown == "FOREVERDANSK_RELOAD", "turning a part off asks to reload")
names.set(true)
assert(ForeverDanskDB.off.names == nil and shown == nil, "turning a part back on before a reload closes the reload question")
assert(checkboxes[5].name == "Trolddomme (Spells)" and checkboxes[6].name == "Hverv og tale (Quests)")
ForeverDanskDB = { off = "broken" }
assert(client.load("Windows/Options.lua").off, "a broken saved value is ignored")
ForeverDanskDB = { off = { places = true, quests = true, names = true, spells = true } }
local parts = client.load("Windows/Options.lua", "Windows/UnitTooltip.lua", "Windows/Quest.lua")
assert(parts.PAGE_TEXT.Stormwind == nil and parts.FACTION_NAMES.Stormwind == nil and parts.FACTION_NAMES["Darkspear Trolls"], "city factions follow the places part")
assert(next(parts.PAGE_TEXT), "character page texts stay translated")
assert(parts.npcName("Stormwind Guard") == nil and parts.npcName("Captain Foo") == nil, "ranks and roles follow the names part")
assert(parts.objectiveText("0/10 Kobold Vermin slain") == nil, "objectives follow the quests part")
assert(next(parts.PLACE_NAMES) == nil and next(parts.SPEECH) == nil and next(parts.QUEST_TEXT) == nil, "parts turned off are empty")
assert(next(parts.SPELL_NAMES) == nil and next(parts.ITEM_NAMES), "spells and items are separate parts")
print("ok options")
