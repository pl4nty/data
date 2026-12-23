-- Threat: !InfrastructureShared
-- Name: 81d78642371e
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = {"cmd.exe", "curl.exe"}
if not IsProcNameInParentProcessTree("cmdhstr", l_0_0) then
  return mp.CLEAN
end
return mp.INFECTED
