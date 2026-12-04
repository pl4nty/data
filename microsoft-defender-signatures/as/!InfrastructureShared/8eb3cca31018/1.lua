-- Threat: !InfrastructureShared
-- Name: 8eb3cca31018
-- Type: 21

local l_0_0 = this_sigattrlog[4]
if not l_0_0.matched or not l_0_0.utf8p2 then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0.utf8p2)
l_0_1 = " " .. string.gsub(l_0_1, "%s+", " ") .. " "
if not (string.find(l_0_1, " /quiet ", 1, true) and string.find(l_0_1, " /force ", 1, true)) or not string.find(l_0_1, " /idt ", 1, true) then
  return mp.CLEAN
end
return mp.INFECTED
