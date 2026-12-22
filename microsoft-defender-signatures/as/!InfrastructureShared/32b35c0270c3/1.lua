-- Threat: !InfrastructureShared
-- Name: 32b35c0270c3
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0 = this_sigattrlog[1]
if not (l_0_0 ~= nil and l_0_0.matched) or l_0_0.utf8p2 == nil or l_0_0.utf8p2 == "" then
  return mp.CLEAN
end
local l_0_1 = l_0_0.utf8p2
local l_0_2 = l_0_1:lower()
local l_0_3 = l_0_1:match("[^/]+$")
if l_0_3 == nil or not l_0_3:find("^%.") then
  return mp.CLEAN
end
if not string.find(l_0_2, "^/private/var/folders/[^/]+/[^/]+/t/%.[^/]+$", 1, false) and not string.find(l_0_2, "^/var/folders/[^/]+/[^/]+/t/%.[^/]+$", 1, false) and not string.find(l_0_2, "^/private/tmp/%.[^/]+$", 1, false) and not string.find(l_0_2, "^/tmp/%.[^/]+$", 1, false) and not string.find(l_0_2, "^/private/var/tmp/%.[^/]+$", 1, false) and not string.find(l_0_2, "^/var/tmp/%.[^/]+$", 1, false) and not string.find(l_0_2, "^/users/shared/%.[^/]+$", 1, false) then
  return mp.CLEAN
end
bm.add_related_file(l_0_1)
TrackPidAndTechniqueBM("BM", "T1105", "Execution_CurlDownChmodExecHiddenTmp")
addRelatedProcess()
return mp.INFECTED
