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

-- In combat inside a raid instance the client marks frames and values as forbidden or secret; the addon stays out of the way there.
local inCombat, inRaid = false, false
function ns.paused() return inCombat and inRaid end

function ns.translate(region, map)
  if inCombat and inRaid then return end
  local text = region:GetText()
  if text == nil or (issecretvalue and issecretvalue(text)) then return end
  local da = map[text]
  if da then region:SetText(da) return true end
end

-- The Danish for text found in map, also when Blizzard wraps it in a colour code and adds more after it ("|cff..Guild|r (/5)").
function ns.colored(text, map)
  local da = map[text]
  if da then return da end
  local color, inner, rest = text:match("^(|c%x%x%x%x%x%x%x%x)(.-)(|r.*)$")
  da = inner and map[inner]
  if da then return color .. da .. rest end
end

-- A Lua pattern for text written with the format `fmt`, capturing each value (%s, %d, %.2f, %1$d and the like), and the argument number of each capture.
-- %d only matches a number, so "%d Charges" does not match an item name like "Large Seaforium Charge".
local NUMBER = "(%-?[%d,.]+)"
-- A pattern capture for each format letter: %d, %f and %g a number, %c one character (the sign in "%c%s Stamina"), anything else text.
local CAPTURE = { d = NUMBER, f = NUMBER, g = NUMBER, c = "(.)" }
local function formatPattern(fmt)
  local out, args, i = { "^" }, {}, 1
  while i <= #fmt do
    local arg, kind, after = fmt:match("^%%(%d+)%$[-%d.]*([sdfgc])()", i)
    local spec = not arg and fmt:match("^%%[-%d.]*[sdfgc%%]", i)
    if arg then
      out[#out + 1], args[#args + 1], i = CAPTURE[kind] or "(.-)", tonumber(arg), after
    elseif spec then
      if spec == "%%" then
        out[#out + 1] = "%%"
      else
        out[#out + 1], args[#args + 1] = CAPTURE[spec:sub(-1)] or "(.-)", #args + 1
      end
      i = i + #spec
    else
      local c = fmt:sub(i, i)
      out[#out + 1] = c:find("^[%^%$%(%)%%%.%[%]%*%+%-%?]") and "%" .. c or c
      i = i + 1
    end
  end
  return table.concat(out) .. "$", args
end
ns.formatPattern = formatPattern

-- The singular (1) or plural (2) form of each "|4day:days;" in `text`; 0 keeps the raw code, which a font string resolves only when drawn.
local function pluralForm(text, n)
  if n == 0 then return text end
  return (text:gsub("|4([^:;]*):([^;]*);", function(one, many) return n == 1 and one or many end))
end

-- English formats among `keys` as { pattern, args, da }, longest first so a specific format wins over a short one. A format with "|4" adds its singular and its plural form.
function ns.formats(keys)
  local list = {}
  for en, da in pairs(ns.lookup(keys)) do
    if en:find("%", 1, true) then
      for n = en:find("|4", 1, true) and 0 or 1, en:find("|4", 1, true) and 2 or 1 do
        local form = pluralForm(en, n)
        local pattern, args = formatPattern(form)
        list[#list + 1] = { pattern = pattern, args = args, da = pluralForm(da, n), size = #form, short = form:find("^%a") and #form:gsub("%%[%d$]*[-%d.]*[sdfgc]", "") < 8 }
      end
    end
  end
  table.sort(list, function(a, b) return a.size > b.size end)
  return list
end

-- Numbers in Danish style: "1,240" becomes "1.240" and "3.5" becomes "3,5".
function ns.number(text)
  return (text:gsub("%d[%d,.]*%d", function(n) return (n:gsub("[,.]", { [","] = ".", ["."] = "," })) end))
end

-- Danish genitive of a name: an apostrophe after s, x or z ("Klaus'"), otherwise an s ("Rexxars").
function ns.genitive(name)
  return name:find("[sxzSXZ]$") and name .. "'" or name .. "s"
end

-- Rewrites text made with one of `formats` in Danish (a Danish %G writes the value in the genitive, %2$s the second argument), reusing the values as Blizzard wrote them; `values(value)` may return a Danish value (such as "ild" for "fire"). Returns nil when no format matches.
local NONE = {}
function ns.reformat(text, formats, values)
  for _, f in ipairs(formats) do
    -- The capture table is only built for a format that matches, so a miss costs no garbage.
    local found = text:find(f.pattern) and { text:find(f.pattern) } or NONE
    -- A format that starts with a little fixed text ("Honor %s") also matches plain names ("Honor Points"), so it applies only when every word value has a translation.
    if found[1] and f.short then
      for i = 3, #found do
        if found[i]:find("%a") and not (values and values(found[i])) then found[1] = nil break end
      end
    end
    if found[1] then
      local byArg = {}
      for i, arg in ipairs(f.args) do byArg[arg] = found[i + 2] end
      local n = 0
      return (f.da:gsub("%%([%d%$]*[-%d.]*[sdfgcG%%])", function(spec)
        if spec == "%" then return "%" end
        local arg = tonumber(spec:match("^(%d+)%$"))
        if not arg then n = n + 1 arg = n end
        local value = byArg[arg]
        if spec:sub(-1) == "G" then return ns.genitive(values and values(value) or value) end
        return ns.number(values and values(value) or value)
      end))
    end
  end
end

-- Wraps `translate(region)` so each English text is translated once and its result (or a miss) is remembered; the Danish result is remembered as a miss, so it is never translated again. The cache is emptied when it holds `limit` texts.
function ns.cachedLine(translate, limit)
  limit = limit or 2000
  local done, count = {}, 0
  return function(region)
    if inCombat and inRaid then return end
    local text = region:GetText()
    if text == nil or (issecretvalue and issecretvalue(text)) then return end
    local cached = done[text]
    if cached == nil then
      translate(region)
      local after = region:GetText()
      cached = after ~= text and after or false
      if count >= limit then done, count = {}, 0 end
      done[text], count = cached, count + 1
      if cached then done[cached], count = false, count + 1 end
    elseif cached then
      region:SetText(cached)
    end
    return cached and true or nil
  end
end

-- The left and right line regions of a tooltip by line number, looked up once per name instead of building the global name for each line.
local tooltipLines = {}
function ns.tooltipLines(name)
  local lines = tooltipLines[name]
  if not lines then
    local function side(prefix)
      return setmetatable({}, { __index = function(t, i)
        local region = _G[prefix .. i]
        if region then rawset(t, i, region) end
        return region
      end })
    end
    lines = { side(name .. "TextLeft"), side(name .. "TextRight") }
    tooltipLines[name] = lines
  end
  return lines[1], lines[2]
end

-- A function that translates a region whose text is one of `keys`, either the exact string or written with it as a format. Values inside a format are swapped when they are one of `keys` or when `value(text)` returns Danish.
function ns.translator(keys, value)
  local map, formats = ns.lookup(keys), ns.formats(keys)
  local function values(text) return map[text] or (value and value(text)) end
  local done, count = {}, 0
  return function(region)
    if inCombat and inRaid then return end
    local text = region:GetText()
    if text == nil or (issecretvalue and issecretvalue(text)) then return end
    local da = map[text] or done[text]
    if da == nil then
      da = ns.reformat(text, formats, values) or false
      if da == text then da = false end
      if count >= 2000 then done, count = {}, 0 end
      done[text], count = da, count + 1
    end
    if da then
      region:SetText(da)
      return true
    end
  end
end

-- Translates a frame's own font strings, for labels that Blizzard's XML leaves without a name. `translate` is a function(region).
function ns.translateLabels(frame, translate)
  if not frame then return end
  for _, region in ipairs({ frame:GetRegions() }) do
    if region.GetText then translate(region) end
  end
end

-- True for a secure frame itself. A parent of a secure frame is protected only implicitly (the second value of IsProtected is false); its own text is safe to change.
local function isSecure(frame)
  if frame.IsForbidden and frame:IsForbidden() then return true end
  if not frame.IsProtected then return false end
  local protected, explicit = frame:IsProtected()
  return explicit or (protected and explicit == nil)
end
ns.isSecure = isSecure

-- Runs `translate` on every font string under `frame`, skipping secure frames, whose text Blizzard may read on a protected path. Varargs keep the walk free of tables, so it can repeat while a window is open.
local sweepChildren
local function sweepRegions(translate, ...)
  for i = 1, select("#", ...) do
    local region = select(i, ...)
    if region.GetText then translate(region) end
  end
end
-- With `shownOnly`, hidden frames (other tabs, unused pooled rows) are skipped.
function ns.sweep(frame, translate, shownOnly)
  if (inCombat and inRaid) or isSecure(frame) or (shownOnly and frame.IsShown and not frame:IsShown()) then return end
  sweepRegions(translate, frame:GetRegions())
  sweepChildren(translate, shownOnly, frame:GetChildren())
end
function sweepChildren(translate, shownOnly, ...)
  for i = 1, select("#", ...) do ns.sweep((select(i, ...)), translate, shownOnly) end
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

-- Holding Alt shows a tooltip's English original.
function ns.showEnglish()
  if inCombat and inRaid then return true end
  if ForeverDanskDB and ForeverDanskDB.altToggle == false then return false end
  return IsAltKeyDown ~= nil and IsAltKeyDown()
end

-- Tooltip post-calls by data type, so a change of the Alt key can translate a shown tooltip again.
local postCalls = {}
function ns.tooltipPostCall(kind, fn)
  if not (TooltipDataProcessor and kind) then return end
  postCalls[kind] = fn
  TooltipDataProcessor.AddTooltipPostCall(kind, function(tip, data)
    fn(tip, data)
    if ns.debug then ns.debugTooltip("post-call " .. tostring(kind), tip) end
  end)
end

-- The tooltip's data keeps each line's English text and the line it was written to.
local function switchLanguage(tip)
  local data = tip.GetTooltipData and tip:GetTooltipData()
  local fn = data and postCalls[data.type]
  if not (fn and data.lines) then return end
  if ns.showEnglish() then
    local name = tip:GetName()
    for i, line in ipairs(data.lines) do
      local index = line.lineIndex or i
      local left, right = _G[name .. "TextLeft" .. index], _G[name .. "TextRight" .. index]
      if left and line.leftText then left:SetText(line.leftText) end
      if right and line.rightText then right:SetText(line.rightText) end
    end
  else
    fn(tip, data)
  end
  tip:Show()
end

local events = CreateFrame("Frame")
events:RegisterEvent("ADDON_LOADED")
events:RegisterEvent("MODIFIER_STATE_CHANGED")
events:RegisterEvent("PLAYER_REGEN_DISABLED")
events:RegisterEvent("PLAYER_REGEN_ENABLED")
events:RegisterEvent("PLAYER_ENTERING_WORLD")
events:SetScript("OnEvent", function(_, event, name)
  if event == "PLAYER_REGEN_DISABLED" then inCombat = true return end
  if event == "PLAYER_REGEN_ENABLED" then inCombat = false return end
  if event == "PLAYER_ENTERING_WORLD" then
    inRaid = IsInInstance ~= nil and select(2, IsInInstance()) == "raid"
    return
  end
  if event == "MODIFIER_STATE_CHANGED" then
    -- shortcut: only data tooltips (spells, items, units) switch at once; a window's own tooltip switches the next time it is shown.
    if (name == "LALT" or name == "RALT") and GameTooltip:IsShown() then switchLanguage(GameTooltip) end
    return
  end
  local fns = pending[name]
  pending[name] = nil
  for _, fn in ipairs(fns or {}) do fn() end
end)

local tooltipOwners = setmetatable({}, { __mode = "k" })

-- Translates GameTooltip's lines whenever the tooltip is shown for `frame`. `translate` is a function(region) or an English-to-Danish map.
function ns.tooltipOwner(frame, translate)
  if type(translate) == "table" then
    local map = translate
    translate = function(region) ns.translate(region, map) end
  end
  tooltipOwners[frame] = translate
end

local refitting = false
hooksecurefunc(GameTooltip, "Show", function(tip)
  local owner = tip:GetOwner()
  local translate = not refitting and not ns.showEnglish() and (tooltipOwners[owner] or (ns.windowTooltip and ns.windowTooltip(owner)))
  if not translate then return end
  local left, right = ns.tooltipLines("GameTooltip")
  -- Shown again to fit the new text, only when a line changed.
  local changed = false
  for i = 1, tip:NumLines() do
    for side = 1, 2 do
      local region = side == 1 and left[i] or right[i]
      if region then
        local before = region:GetText()
        if not (issecretvalue and issecretvalue(before)) then
          translate(region)
          if region:GetText() ~= before then changed = true end
        end
      end
    end
  end
  if not changed then return end
  refitting = true
  tip:Show() -- resizes the tooltip to the new text
  refitting = false
end)

-- /fdansk lists translations whose stored English differs from the client's, which therefore stay English.
-- "/fdansk debug" prints each tooltip's type and first line, to find tooltips that are not translated.
function ns.debugTooltip(where, tip)
  local name = tip and tip.GetName and tip:GetName()
  local line = name and _G[name .. "TextLeft1"]
  local text = line and line:GetText()
  if issecretvalue and issecretvalue(text) then text = "(hemmelig)" end
  local data = tip and tip.GetTooltipData and tip:GetTooltipData()
  local id = data and data.id
  local idText = (issecretvalue and issecretvalue(id)) and "(hemmelig)" or tostring(id)
  local spell = idText ~= "(hemmelig)" and id and C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(id)
  if issecretvalue and issecretvalue(spell) then spell = "(hemmelig)" end
  local inInstance = IsInInstance and IsInInstance()
  print(("ForeverDansk: %s, %s, type %s, %s, id %s %s, instans %s, kamp %s"):format(where, tostring(name),
    tostring(data and data.type), tostring(text), idText, tostring(spell), tostring(inInstance),
    tostring(InCombatLockdown and InCombatLockdown())))
end
hooksecurefunc(GameTooltip, "Show", function(tip) if ns.debug then ns.debugTooltip("Show", tip) end end)

SLASH_FOREVERDANSK1 = "/fdansk"
SlashCmdList.FOREVERDANSK = function(arg)
  local dialect = arg and arg:match("^dialekt%s*([%a\128-\255]*)$")
  if dialect == "østvendelbo" then dialect = "vendelbo" end
  if dialect then
    ForeverDanskDB = ForeverDanskDB or {}
    if dialect == "blandet" or dialect == "vendelbo" then
      ForeverDanskDB.dialect = dialect
    elseif dialect == "rigsdansk" or dialect == "standard" then
      ForeverDanskDB.dialect = nil
    else
      print("ForeverDansk: /fdansk dialekt østvendelbo, /fdansk dialekt blandet eller /fdansk dialekt rigsdansk")
      return
    end
    local shown = { vendelbo = "østvendelbo", blandet = "blandede dialekter" }
    print("ForeverDansk: dialekt " .. (shown[ForeverDanskDB.dialect] or "rigsdansk") .. ". Skriv /reload for at skifte.")
    return
  end
  if arg == "indstillinger" then
    if ns.optionsCategory then Settings.OpenToCategory(ns.optionsCategory:GetID()) end
    return
  end
  if arg == "forslag" then
    local list = ForeverDanskDB and ForeverDanskDB.suggestions or {}
    print(("ForeverDansk: %d forslag"):format(#list))
    for _, s in ipairs(list) do print(("  %s: %s -> %s"):format(s.en, tostring(s.da), s.suggestion)) end
    return
  end
  if arg == "windows" then
    print("ForeverDansk: vinduer")
    if ns.printWindowStatus then ns.printWindowStatus() end
    return
  end
  if arg == "debug" then
    ns.debug = not ns.debug
    print("ForeverDansk: fejlsøgning " .. (ns.debug and "til" or "fra"))
    return
  end
  local total, stale = 0, {}
  for key, entry in pairs(ns.L) do
    total = total + 1
    if _G[key] ~= entry.en then stale[#stale + 1] = key end
  end
  table.sort(stale)
  print(("ForeverDansk: %d oversættelser, %d passer ikke med spillets engelske tekst."):format(total, #stale))
  for _, key in ipairs(stale) do print("  " .. key) end
end
