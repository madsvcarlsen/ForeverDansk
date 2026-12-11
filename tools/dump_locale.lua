-- Prints the addon's translations as TSV for tools/coverage.py and tools/report.py: "L key en da by" and "W table en da by" rows.
local ns = { L = {} }
for line in io.lines("ForeverDansk/ForeverDansk.toc") do
  if line:match("^Locales/.*%.lua$") then assert(loadfile("ForeverDansk/" .. line))("ForeverDansk", ns) end
end
local function clean(s) return (s:gsub("\r", "\\r"):gsub("\n", "\\n"):gsub("\t", "\\t")) end
for key, entry in pairs(ns.L) do print(table.concat({ "L", key, clean(entry.en), clean(entry.da), entry.by or "unknown" }, "\t")) end
for name, words in pairs(ns) do
  if type(words) == "table" and name ~= "L" and name ~= "SPELL_TEXTS" then
    for en, da in pairs(words) do
      if type(en) == "string" and type(da) == "string" then print(table.concat({ "W", name, clean(en), clean(da), "unknown" }, "\t")) end
    end
  end
end
