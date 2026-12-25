-- Threat: !InfrastructureShared
-- Name: 180b364f8aec1
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0 = bm.get_imagepath()
if l_0_0 == nil then
  return mp.CLEAN
end
bm.add_related_file(l_0_0)
TrackPidAndTechniqueBM("BM", "T1036.005", "DefenseEvasion_MasqueradeApplePath")
addRelatedProcess()
return mp.INFECTED
