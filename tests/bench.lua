-- Tooltip refresh cost with the full data: luajit tests/bench.lua
local client = dofile("tests/client.lua")
local region = client.region

local probe = { L = {} }
assert(loadfile("ForeverDansk/Locales/daDK.lua"))("ForeverDansk", probe)
for key, entry in pairs(probe.L) do _G[key] = entry.en end

local calls = {}
Enum = { TooltipDataType = { Item = 0, Spell = 1, Unit = 2, UnitAura = 7, Macro = 25 } }
TooltipDataProcessor = { AddTooltipPostCall = function(kind, fn) calls[kind] = calls[kind] or fn end }
C_PlayerInfo = { GUIDIsPlayer = function(guid) return guid:find("^Player") ~= nil end }
client.load("Windows/ItemTooltip.lua", "Windows/SpellTooltip.lua", "Windows/UnitTooltip.lua")

local function bench(label, kind, rows, data)
  local tip = { NumLines = function() return #rows end, GetName = function() return "Bench" end }
  local lines = {}
  for i, row in ipairs(rows) do
    lines[i] = { region(row[1]), region(row[2]) }
    _G["BenchTextLeft" .. i], _G["BenchTextRight" .. i] = lines[i][1], lines[i][2]
  end
  local n = 20000
  local function refresh()
    for i, row in ipairs(rows) do lines[i][1].text, lines[i][2].text = row[1], row[2] end
    calls[kind](tip, data)
  end
  refresh()
  collectgarbage("collect")
  collectgarbage("stop")
  local kb, t = collectgarbage("count"), os.clock()
  for _ = 1, n do refresh() end
  local us = (os.clock() - t) / n * 1e6
  local bytes = (collectgarbage("count") - kb) * 1024 / n
  collectgarbage("restart")
  print(("%-6s %6.2f us  %7.0f bytes per refresh"):format(label, us, bytes))
end

bench("item", Enum.TooltipDataType.Item, {
  { "Robe of the Archmage", nil }, { "Binds when equipped", nil }, { "Chest", "Cloth" }, { "64 Armor", nil },
  { "+10 Intellect", nil }, { "+12 Stamina", nil }, { "Durability 34 / 50", nil }, { "Requires Level 60", nil },
  { "Equip: Increases damage and healing done by magical spells and effects by up to 23.", nil },
  { "Sell Price: ", nil },
})
bench("spell", Enum.TooltipDataType.Spell, {
  { "Fireball", "Rank 11" }, { "425 Mana", "35 yd range" }, { "3.5 sec cast", nil },
  { "Hurls a fiery ball that causes 596 to 760 Fire damage and an additional 76 Fire damage over 8 sec.", nil },
})
bench("unit", Enum.TooltipDataType.Unit, {
  { "Ironforge Guard", nil }, { "Level 55 (Elite)", nil }, { "Ironforge", nil }, { "PvP", nil },
}, { guid = "Creature-1" })
