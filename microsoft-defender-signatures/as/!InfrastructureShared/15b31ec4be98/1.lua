-- Threat: !InfrastructureShared
-- Name: 15b31ec4be98
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = IsProcNameInParentProcessTree("BM", "w3wp.exe")
if not l_0_0 then
  return mp.CLEAN
end
return mp.INFECTED
