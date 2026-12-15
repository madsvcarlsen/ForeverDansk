local _, ns = ...

-- A part turned off in the options is emptied once at load, before the dialect and the windows read it, so it costs nothing while playing.
-- ns.off is the state at load; the options change ForeverDanskDB.off, which applies after the next reload.
ns.off = {}
local off = ForeverDanskDB and ForeverDanskDB.off
if type(off) ~= "table" then return end
for part, value in pairs(off) do ns.off[part] = value end
local parts = {
  names = { "NPC_NAMES", "NPC_TITLES", "OBJECT_NAMES", "NPC_RANKS", "NPC_ROLES" },
  places = { "PLACE_NAMES" },
  items = { "ITEM_NAMES", "ITEM_DESCRIPTIONS" },
  spells = { "SPELL_NAMES", "SPELL_TEXTS" },
  quests = { "QUEST_TEXT", "SPEECH" },
}
-- A city faction ("Stormwind") is a place name, so it follows the places part.
if off.places then
  for en in pairs(ns.PLACE_NAMES) do ns.FACTION_NAMES[en], ns.PAGE_TEXT[en] = nil, nil end
end
for part, tables in pairs(parts) do
  if off[part] then
    for _, name in ipairs(tables) do
      local tbl = ns[name]
      if tbl then for key in pairs(tbl) do tbl[key] = nil end end
    end
  end
end
