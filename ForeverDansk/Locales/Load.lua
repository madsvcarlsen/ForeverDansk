local _, ns = ...

-- Each translated part and the dialect live in a load-on-demand addon, loaded here only when the settings use it; a change in
-- the settings applies after a reload, so a part that is off is never read. The load order is the order of the parts below.
local db = ForeverDanskDB
local off = db and type(db.off) == "table" and db.off or {}
local dialect = db and db.dialect
local ADDONS = {
  { "ForeverDansk_Trolddomme", not off.spells },
  { "ForeverDansk_Genstande", not off.items },
  { "ForeverDansk_Stednavne", not off.places },
  { "ForeverDansk_Navne", not off.names },
  { "ForeverDansk_Hverv", not off.quests },
  { "ForeverDansk_Dialekt", dialect == "vendelbo" or dialect == "blandet" },
}
if C_AddOns and C_AddOns.LoadAddOn then
  ForeverDanskNS = ns
  for _, addon in ipairs(ADDONS) do
    if addon[2] then C_AddOns.LoadAddOn(addon[1]) end
  end
  ForeverDanskNS = nil
end

-- The windows index these tables whether or not their part is loaded.
for _, name in ipairs({ "SPELL_NAMES", "ITEM_NAMES", "ITEM_DESCRIPTIONS", "PLACE_NAMES", "NPC_NAMES", "NPC_TITLES", "OBJECT_NAMES",
  "QUEST_TEXT", "SPEECH", "EMOTES" }) do
  ns[name] = ns[name] or {}
end
ns.SPELL_TEXTS = ns.SPELL_TEXTS or {}
