local client = dofile("tests/client.lua")
local region = client.region

ZoneTextString, SubZoneTextString, MinimapZoneText = region("Eastern Plaguelands"), region("Orgrimmar"), region("Ironforge")
FACTION_CONTROLLED_TERRITORY, FACTION_ALLIANCE, SANCTUARY_TERRITORY = "(%s Territory)", "Alliance", "(Sanctuary)"
PVPInfoTextString, PVPArenaTextString = region("(Alliance Territory)"), region("(Sanctuary)")

local menuShow
EventRegistry = { RegisterCallback = function(_, event, fn) if event == "MenuProxy.OnShow" then menuShow = fn end end }
local ns = client.load("Windows/Places.lua")
client.lastEvent(nil, "ZONE_CHANGED_NEW_AREA")
assert(ZoneTextString.text == "Østlige Pestlande", ZoneTextString.text)
assert(PVPInfoTextString.text == "(Alliancens territorie)", PVPInfoTextString.text)
assert(PVPArenaTextString.text == "(Fristed)", PVPArenaTextString.text)
assert(MinimapZoneText.text == "Jernsmedje", MinimapZoneText.text)
assert(SubZoneTextString.text == "Orgrimmar", "an invented name stays as written")
local mapName = client.region("Dun Morogh")
local mapLabel = { Name = mapName }
function mapLabel:EvaluateLabels() end
WorldMapFrame = { dataProviders = { [{ Label = mapLabel }] = true } }
client.loadAddOn("Blizzard_WorldMap")
mapName.text = "Ironforge"
mapLabel:EvaluateLabels()
assert(mapName.text == "Jernsmedje", mapName.text)
mapName.text = "Westfall|cffffff00 (10-20)|r"
mapLabel:EvaluateLabels()
assert(mapName.text == "Vesterfald|cffffff00 (10-20)|r", mapName.text)
print("ok places")
assert(ns.flightName("Southshore, Hillsbrad") == "Sønderstrand, Bakkebred", tostring(ns.flightName("Southshore, Hillsbrad")))
assert(ns.flightName("Ironforge, Dun Morogh") == "Jernsmedje, Dun Morogh", tostring(ns.flightName("Ironforge, Dun Morogh")))
assert(ns.flightName("Nowhere, Noplace") == nil, "an unknown flight point stays English")
function GetMinimapZoneText() return "Ironforge" end
local alt = false
function IsAltKeyDown() return alt end
alt = true; client.lastEvent(nil, "MODIFIER_STATE_CHANGED", "LALT")
assert(MinimapZoneText.text == "Ironforge", MinimapZoneText.text)
alt = false; client.lastEvent(nil, "MODIFIER_STATE_CHANGED", "LALT")
assert(MinimapZoneText.text == "Jernsmedje", MinimapZoneText.text)

local entry = region("Wetlands")
local menu = { IsProtected = function() return false end, GetRegions = function() return entry end, GetChildren = function() end }
menuShow(nil, menu)
assert(entry.text == "Vådlandene", entry.text)
