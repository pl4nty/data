-- Threat: !InfrastructureShared
-- Name: 32b33254ede9
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0 = this_sigattrlog[1]
if not (l_0_0 ~= nil and l_0_0.matched) or l_0_0.utf8p2 == nil then
  return mp.CLEAN
end
local l_0_1 = " " .. string.lower(l_0_0.utf8p2) .. " "
local l_0_2 = string.find(l_0_1, " -o ", 1, true) or string.find(l_0_1, " --non-unique ", 1, true)
local l_0_3 = string.find(l_0_1, " -u 0 ", 1, true) or string.find(l_0_1, " --uid 0 ", 1, true) or string.find(l_0_1, " -u0 ", 1, true)
if not l_0_2 or not l_0_3 then
  return mp.CLEAN
end
TrackPidAndTechniqueBM("BM", "T1136.001", "Uid0DuplicateUser")
add_parents()
return mp.INFECTED
