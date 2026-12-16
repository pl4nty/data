-- Threat: !InfrastructureShared
-- Name: 1b29e0d3e023
-- Type: 21

local l_0_0 = tostring(headerpage or "")
if #l_0_0 == 0 then
  return mp.CLEAN
end
local l_0_1 = string.lower(string.sub(l_0_0, 1, 2048))
l_0_1 = string.gsub(l_0_1, "^\239\187\191", "")
if not string.find(l_0_1, "^%s*<") then
  return mp.CLEAN
end
local l_0_2 = 1
for l_0_3 = 1, 8 do
  local l_0_4, l_0_5 = string.find(l_0_1, "^%s*<%%%-%-.-%-%-%%>", l_0_2)
  if l_0_5 == nil then
    break
  end
  l_0_2 = l_0_5 + 1
end
if string.find(l_0_1, "^%s*<%%@%s*application", l_0_2) then
  return mp.INFECTED
end
return mp.CLEAN
