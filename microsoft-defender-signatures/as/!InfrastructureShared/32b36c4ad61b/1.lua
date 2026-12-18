-- Threat: !InfrastructureShared
-- Name: 32b36c4ad61b
-- Type: 21

if not this_sigattrlog[1].matched then
  return mp.CLEAN
end
local l_0_0 = this_sigattrlog[1].utf8p2
if l_0_0 == nil or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = string.match(l_0_0, ";Uri=(.*);$")
if l_0_1 == nil or l_0_1 == "" then
  return mp.CLEAN
end
if not string.find(l_0_1, "%S") then
  return mp.CLEAN
end
if string.lower(l_0_1) == "n/a" then
  return mp.CLEAN
end
return mp.INFECTED
