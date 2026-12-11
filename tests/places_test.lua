local client = dofile("tests/client.lua")
local region = client.region

ZoneTextString, SubZoneTextString, MinimapZoneText = region("Eastern Plaguelands"), region("Orgrimmar"), region("Ironforge")

client.load("Windows/Places.lua")
client.lastEvent(nil, "ZONE_CHANGED_NEW_AREA")
assert(ZoneTextString.text == "Østlige Pestlande", ZoneTextString.text)
assert(MinimapZoneText.text == "Jernsmedje", MinimapZoneText.text)
assert(SubZoneTextString.text == "Orgrimmar", "an invented name stays as written")
print("ok places")
