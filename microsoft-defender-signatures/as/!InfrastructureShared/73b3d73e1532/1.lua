-- Threat: !InfrastructureShared
-- Name: 73b3d73e1532
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0, l_0_1 = IsProcNameInParentProcessTree("BM", "w3wp.exe")
if not l_0_0 then
  return mp.CLEAN
end
return mp.INFECTED
