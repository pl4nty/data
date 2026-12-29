-- Threat: !InfrastructureShared
-- Name: f0b3a54b7966
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0 = this_sigattrlog[4]
if not (l_0_0 ~= nil and l_0_0.matched) or l_0_0.utf8p2 == nil then
  return mp.CLEAN
end
local l_0_1 = l_0_0.utf8p2:lower()
if not l_0_1:find("chrome", 1, true) and not l_0_1:find("edge", 1, true) and not l_0_1:find("brave", 1, true) then
  return mp.CLEAN
end
local l_0_2 = bm.get_imagepath()
if l_0_2 == nil then
  return mp.CLEAN
end
bm.add_related_file(l_0_2)
TrackPidAndTechniqueBM("BM", "T1539", "CredentialAccess_BrowserDebugLaunchViaOpen")
addRelatedProcess()
return mp.INFECTED
