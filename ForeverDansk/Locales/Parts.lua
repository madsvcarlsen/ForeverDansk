local _, ns = ...

-- A part turned off in the options is not loaded (Load.lua); the entries of its tables that daDK.lua holds are emptied here, before
-- the dialect and the windows read them. A city faction ("Stormwind") is in the place names only, so it follows the places part.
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
for part, tables in pairs(parts) do
  if off[part] then
    for _, name in ipairs(tables) do
      local tbl = ns[name]
      if tbl then for key in pairs(tbl) do tbl[key] = nil end end
    end
  end
end
