-- Threat: !InfrastructureShared
-- Name: 6ab3a409b9eb
-- Type: 21

local l_0_0 = this_sigattrlog[2]
if not (l_0_0 ~= nil and l_0_0.matched) or type(l_0_0.utf8p1) ~= "string" or type(l_0_0.utf8p2) ~= "string" then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0.utf8p1)
local l_0_2 = string.lower(l_0_0.utf8p2)
if not string.match(l_0_1, "%.tmpa[bc]$") or string.sub(l_0_2, -6) ~= ".sorry" then
  return mp.CLEAN
end
return mp.INFECTED
