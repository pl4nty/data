-- Threat: !InfrastructureShared
-- Name: 32b380af27a6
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
TrackPidAndTechniqueBM("BM", "T1555.001", "CredentialAccess_TmpBinaryKeychainGrab")
addRelatedProcess()
return mp.INFECTED
