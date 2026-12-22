-- Threat: !InfrastructureShared
-- Name: bdb3e5558507
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0 = bm.get_imagepath()
if l_0_0 == nil then
  return mp.CLEAN
end
local l_0_1 = l_0_0:lower()
if not string.find(l_0_1, "^/private/var/folders/", 1, false) and not string.find(l_0_1, "^/private/var/tmp/", 1, false) and not string.find(l_0_1, "^/private/tmp/", 1, false) and not string.find(l_0_1, "^/users/shared/", 1, false) and not string.find(l_0_1, "/%.[^/]+$", 1, false) then
  return mp.CLEAN
end
bm.add_related_file(l_0_0)
TrackPidAndTechniqueBM("BM", "T1548.003", "PrivilegeEscalation_SudoStdinPasswordReuse")
addRelatedProcess()
return mp.INFECTED
