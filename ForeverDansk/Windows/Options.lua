local _, ns = ...

-- The addon's page in the game's Options > AddOns, built with Blizzard's Settings API.
if not (Settings and Settings.RegisterVerticalLayoutCategory) then return end

ForeverDanskDB = ForeverDanskDB or {}
local db = ForeverDanskDB
if db.altToggle == nil then db.altToggle = true end

-- Blizzard's standard yes/no box; the language is applied when the interface loads.
if StaticPopupDialogs then
  StaticPopupDialogs.FOREVERDANSK_RELOAD = {
    text = "Sproget skifter, når brugerfladen genindlæses. Genindlæs nu?",
    button1 = "Genindlæs", button2 = "Senere",
    OnAccept = function() ReloadUI() end,
    timeout = 0, whileDead = true, hideOnEscape = true,
  }
end

if StaticPopupDialogs then
  StaticPopupDialogs.FOREVERDANSK_DISABLE = {
    text = "Slå ForeverDansk fra og genindlæs? Slå det til igen under Tilføjelser.",
    button1 = "Slå fra", button2 = "Annuller",
    OnAccept = function() C_AddOns.DisableAddOn("ForeverDansk") ReloadUI() end,
    timeout = 0, whileDead = true, hideOnEscape = true,
  }
end

local category, layout = Settings.RegisterVerticalLayoutCategory("ForeverDansk")

local alt = Settings.RegisterAddOnSetting(category, "FOREVERDANSK_ALT", "altToggle", db, Settings.VarType.Boolean,
  "Hold Alt for originaltekst", true)
Settings.CreateCheckbox(category, alt, "Når Alt holdes nede, vises spillets oprindelige tekst i tooltips og navne.")

local dialect = Settings.RegisterProxySetting(category, "FOREVERDANSK_DIALECT", Settings.VarType.String, "Sprog", "rigsdansk",
  function() return db.dialect or "rigsdansk" end,
  function(value)
    local before = db.dialect
    db.dialect = value ~= "rigsdansk" and value or nil
    if db.dialect ~= before and StaticPopup_Show then StaticPopup_Show("FOREVERDANSK_RELOAD") end
  end)
Settings.CreateDropdown(category, dialect, function()
  local container = Settings.CreateControlTextContainer()
  container:Add("rigsdansk", "Rigsdansk")
  container:Add("vendelbo", "Østvendelbomål")
  return container:GetData()
end, "Skift mellem rigsdansk og østvendelbomål.")

-- Turning the addon off uses the game's own addon list, so nothing stays half translated.
if CreateSettingsButtonInitializer and C_AddOns and C_AddOns.DisableAddOn then
  layout:AddInitializer(CreateSettingsButtonInitializer("Slå ForeverDansk fra", "Slå fra",
    function() StaticPopup_Show("FOREVERDANSK_DISABLE") end, "Viser spillet uden oversættelse. Slå det til igen under Tilføjelser.", true))
end

-- Status and credits on a sub-page: one frame with plain small text.
local status = CreateFrame("Frame")
local lines = { "Oversat indtil nu (grove estimater):" }
for _, row in ipairs(ns.COVERAGE or {}) do
  lines[#lines + 1] = ("  %s: %d%%"):format(row[1], math.floor(row[2] / row[3] * 100 + 0.5))
end
lines[#lines + 1] = ""
lines[#lines + 1] = "Maskinoversat, rettes løbende."
lines[#lines + 1] = "Feedback: github.com/madsvcarlsen/ForeverDansk"
lines[#lines + 1] = "Lavet af Mads Vestergaard Carlsen"
local text = status:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
text:SetPoint("TOPLEFT", 16, -16)
text:SetJustifyH("LEFT")
text:SetText(table.concat(lines, "\n"))
ns.statusText = text
Settings.RegisterCanvasLayoutSubcategory(category, status, "Status")

Settings.RegisterAddOnCategory(category)
ns.optionsCategory = category
