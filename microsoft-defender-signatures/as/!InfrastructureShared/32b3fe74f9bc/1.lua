-- Threat: !InfrastructureShared
-- Name: 32b3fe74f9bc
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0 = this_sigattrlog[1]
if l_0_0 == nil or not l_0_0.matched then
  return mp.CLEAN
end
local l_0_1 = bm.get_imagepath()
if l_0_1 == nil then
  return mp.CLEAN
end
local l_0_2 = l_0_1:lower()
if not l_0_2:find("^/private/tmp/", 1, false) and not l_0_2:find("^/tmp/", 1, false) and not l_0_2:find("^/private/var/folders/[^/]+/[^/]+/t/", 1, false) and not l_0_2:find("^/private/var/tmp/", 1, false) and not l_0_2:find("^/users/shared/", 1, false) then
  return mp.CLEAN
end
bm.add_related_file(l_0_1)
if l_0_0.utf8p2 ~= nil and l_0_0.utf8p2 ~= "" then
  bm.add_related_file(l_0_0.utf8p2)
end
TrackPidAndTechniqueBM("BM", "T1543.001", "Persistence_TmpAdhocLaunchAgent")
addRelatedProcess()
return mp.INFECTED
