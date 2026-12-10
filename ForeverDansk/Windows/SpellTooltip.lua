local _, ns = ...

local KEYS = {
  "SPELL_CAST_TIME_SEC", "SPELL_CAST_TIME_MIN", "SPELL_CAST_TIME_INSTANT", "SPELL_CAST_TIME_INSTANT_NO_MANA",
  "SPELL_CAST_CHANNELED", "SPELL_RANGE", "SPELL_RANGE_UNLIMITED", "SPELL_RANGE_AREA", "MELEE_RANGE",
  "SPELL_RECAST_TIME_SEC", "SPELL_RECAST_TIME_MIN", "SPELL_RECAST_TIME_HOURS", "SPELL_RECAST_TIME_INSTANT",
  "MANA_COST_PER_TIME", "MANA_COST_PER_TIME_NO_BASE", "SPELL_PASSIVE", "SPELL_PASSIVE_EFFECT", "SPELL_REQUIRED_FORM",
  "SPELL_ON_NEXT_SWING", "TOOLTIP_TALENT_RANK", "TOOLTIP_TALENT_RANK_CURRENT_ONLY", "MANA_COST", "MANA_COST_LARGE",
  "MANA_COST_LARGE_PER_TIME", "MANA_COST_LARGE_PER_TIME_NO_BASE", "SPELL_CAST_TIME_RANGED", "SPELL_ON_NEXT_RANGED",
  "SPELL_PASSIVE_SECOND", "SPELL_RECAST_TIME_DAYS",
  "RAGE_COST", "ENERGY_COST", "FOCUS_COST", "HEALTH_COST", "RAGE_COST_PER_TIME", "ENERGY_COST_PER_TIME",
  "FOCUS_COST_PER_TIME", "HEALTH_COST_PER_TIME", "RAGE_COST_PER_TIME_NO_BASE", "ENERGY_COST_PER_TIME_NO_BASE",
  "FOCUS_COST_PER_TIME_NO_BASE", "HEALTH_COST_PER_TIME_NO_BASE",
}
-- Reagents and tools are followed by item names, which stay as written.
local PREFIX_KEYS = { "SPELL_REAGENTS", "SPELL_TOTEMS" }

-- Required forms are spell names joined by commas ("Bear Form, Dire Bear Form").
local translate = ns.translator(KEYS, function(text)
  local out, all = {}, true
  for name in (text .. ", "):gmatch("(.-), ") do
    out[#out + 1] = ns.SPELL_NAMES[name] or name
    all = all and ns.SPELL_NAMES[name] ~= nil
  end
  return all and table.concat(out, ", ") or nil
end)
local rank = ns.lookup({ "RANK" })[RANK]
local prefixes = {}
for en, da in pairs(ns.lookup(PREFIX_KEYS)) do
  prefixes[en:gsub("|n$", ""):gsub(" $", "")] = da:gsub("|n$", ""):gsub(" $", "")
end

-- A spell's subtext, shown to the right of its name (Spell.NameSubtext_lang).
-- An aura tooltip shows the dispel type at the right of its first line.
local SUBTEXTS = { Magic = "Magi", Curse = "Forbandelse", Disease = "Sygdom", Poison = "Gift", Shapeshift = "Hamskifte", Summon = "Tilkaldelse", Racial = "Raceevne", ["Racial Passive"] = "Passiv Raceevne" }

-- Values the client writes into a description: numbers, ranges and durations.
local UNITS = { sec = "sek", secs = "sek", second = "sekund", seconds = "sekunder", minute = "minut", minutes = "minutter",
  hour = "time", hours = "timer", hrs = "timer", day = "dag", days = "dage" }

local function value(text)
  if UNITS[text] then return UNITS[text] end
  return (text:gsub(" to ", " til "):gsub("(%d) sec$", "%1 sek"):gsub("^1 hours?$", "1 time"):gsub("^1 hrs?$", "1 time")
    :gsub("(%d) hours?$", "%1 timer"):gsub("(%d) hrs?$", "%1 timer"))
end

-- An aura's time left ("29 minutes remaining", SPELL_TIME_REMAINING_*), whose plural form the client has already chosen.
local function remaining(text)
  local n, unit = text:match("^(%d+) (%a+) remaining$")
  if n and UNITS[unit] then return n .. " " .. UNITS[unit] .. " tilbage" end
end

-- SPELL_TEXTS grouped by the first four letters their pattern requires, so a line is only tried against the few that can match. Patterns that start with a value are tried for every line.
local buckets, anywhere
local function index()
  buckets, anywhere = {}, {}
  local keys = {}
  for i, entry in ipairs(ns.SPELL_TEXTS) do
    local literal = entry[1]:match("^%^([^%(%)%.%%%[%]%*%+%-%?%$]*)")
    keys[i] = #literal >= 4 and literal:sub(1, 4) or nil
    if keys[i] then buckets[keys[i]] = buckets[keys[i]] or {} end
  end
  for i, entry in ipairs(ns.SPELL_TEXTS) do
    if keys[i] then
      table.insert(buckets[keys[i]], entry)
    else
      table.insert(anywhere, entry)
      for _, bucket in pairs(buckets) do table.insert(bucket, entry) end
    end
  end
end

-- Tooltips are rebuilt often, so each text is matched once and remembered (false when it has no translation).
local described = {}
local function describe(text)
  if not ns.SPELL_TEXTS then return end
  local cached = described[text]
  if cached ~= nil then return cached or nil end
  if not buckets then index() end
  local clean = text:gsub("\r\n", "\n")
  local result = false
  for _, entry in ipairs(buckets[clean:sub(1, 4)] or anywhere) do
    local found = { clean:match(entry[1]) }
    if found[1] then
      result = (entry[2]:gsub("{(%d+)}", function(i) return ns.number(value(found[tonumber(i)])) end))
      break
    end
  end
  described[text] = result
  return result or nil
end

ns.describeSpell = describe

local function translateLine(region, first, extra)
  local text = region:GetText()
  if not text or (issecretvalue and issecretvalue(text)) then return end
  if extra and extra(region) then return end
  local da = (first and ns.SPELL_NAMES[text]) or SUBTEXTS[text] or (text:match("^Tier %d+$") and text:gsub("^Tier", "Trin"))
  if not da and rank then
    local n = text:match("^" .. RANK .. " (%d+)$")
    da = n and (rank .. " " .. n)
  end
  if not da then
    for en, prefix in pairs(prefixes) do
      if text:sub(1, #en) == en then da = prefix .. text:sub(#en + 1) break end
    end
  end
  da = da or remaining(text) or describe(text)
  if da then
    region:SetText(da)
  else
    translate(region)
  end
end

-- `extra` translates lines that are not spell text, such as a talent tooltip's own lines.
local function translateTooltip(tooltip, extra)
  local name = tooltip:GetName()
  if not name or ns.showEnglish() then return end
  for i = 1, tooltip:NumLines() do
    for _, side in ipairs({ "Left", "Right" }) do
      local line = _G[name .. "Text" .. side .. i]
      if line then translateLine(line, i == 1 and side == "Left", extra) end
    end
  end
end

ns.translateSpellTooltip = translateTooltip

if TooltipDataProcessor and Enum.TooltipDataType then
  TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Spell, function(tooltip) translateTooltip(tooltip) end)
  TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.UnitAura, function(tooltip) translateTooltip(tooltip) end)
  -- A macro with #showtooltip shows its spell's tooltip under the Macro type.
  if Enum.TooltipDataType.Macro then
    TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Macro, function(tooltip) translateTooltip(tooltip) end)
  end
end
