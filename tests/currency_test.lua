local client = dofile("tests/client.lua")
local region = client.region

local function mixin() local m = {} function m:Initialize() end return m end
TokenEntryMixin, TokenHeaderMixin, TokenSubHeaderMixin = mixin(), mixin(), mixin()
client.load("Windows/Currency.lua")
client.loadAddOn("Blizzard_TokenUI")

local scripts = {}
local row = { Content = { Name = region("Honor Points") }, elementData = { name = "Honor Points" } }
function row:HookScript(event, fn) scripts[event] = fn end
row.Initialize = TokenEntryMixin.Initialize
row:Initialize()
assert(row.Content.Name.text == "Ærepoint", row.Content.Name.text)
scripts.PreClick(row)
assert(row.Content.Name.text == "Honor Points", "a click reads the English name")
scripts.PostClick(row)
assert(row.Content.Name.text == "Ærepoint", row.Content.Name.text)
print("ok currency")
