-- Threat: !InfrastructureShared
-- Name: 57d72826af9e
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = {"w3wp.exe"}
if not IsProcNameInParentProcessTree("cmdhstr", l_0_0) then
  return mp.CLEAN
end
return mp.INFECTED
