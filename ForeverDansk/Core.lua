local _, ns = ...

ns.L = {}

-- English text to Danish for the given GlobalStrings keys. A key whose live English differs from the stored English is left out, so a string Blizzard changed stays English.
function ns.lookup(keys)
  local map = {}
  for _, key in ipairs(keys) do
    local entry, live = ns.L[key], _G[key]
    if entry and type(live) == "string" and live == entry.en then
      map[live] = entry.da
    end
  end
  return map
end

function ns.translate(region, map)
  local text = region:GetText()
  if text == nil or (issecretvalue and issecretvalue(text)) then return end
  local da = map[text]
  if da then region:SetText(da) end
end

-- A Lua pattern that matches text written with the format `fmt` and captures each %s or %d value.
local function formatPattern(fmt)
  local escaped = fmt:gsub("[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0")
  return "^" .. escaped:gsub("%%%%[sd]", "(.-)") .. "$"
end

-- Rewrites text made with one of the English formats in `formats` (English format to Danish format) with the Danish format and the same values. Returns nil when no format matches.
function ns.reformat(text, formats)
  for en, da in pairs(formats) do
    local values = { text:match(formatPattern(en)) }
    if #values > 0 then return da:format(unpack(values)) end
  end
end

local pending = {}

-- Runs fn once the Blizzard addon `name` is loaded, now or on its ADDON_LOADED.
function ns.onAddOnLoaded(name, fn)
  if C_AddOns.IsAddOnLoaded(name) then
    fn()
  else
    pending[name] = pending[name] or {}
    table.insert(pending[name], fn)
  end
end

local events = CreateFrame("Frame")
events:RegisterEvent("ADDON_LOADED")
events:SetScript("OnEvent", function(_, _, name)
  local fns = pending[name]
  pending[name] = nil
  for _, fn in ipairs(fns or {}) do fn() end
end)

local tooltipOwners = setmetatable({}, { __mode = "k" })

-- Translates GameTooltip's lines with `map` whenever the tooltip is shown for `frame`.
function ns.tooltipOwner(frame, map)
  tooltipOwners[frame] = map
end

local refitting = false
hooksecurefunc(GameTooltip, "Show", function(tip)
  local map = not refitting and tooltipOwners[tip:GetOwner()]
  if not map then return end
  for i = 1, tip:NumLines() do
    ns.translate(_G["GameTooltipTextLeft" .. i], map)
    ns.translate(_G["GameTooltipTextRight" .. i], map)
  end
  refitting = true
  tip:Show() -- resizes the tooltip to the new text
  refitting = false
end)
