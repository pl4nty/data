-- Threat: !InfrastructureShared
-- Name: 51d74724f957
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = {"w3wp.exe"}
if not IsProcNameInParentProcessTree("cmdhstr", l_0_0) then
  return mp.CLEAN
end
return mp.INFECTED
