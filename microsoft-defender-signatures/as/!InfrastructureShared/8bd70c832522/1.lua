-- Threat: !InfrastructureShared
-- Name: 8bd70c832522
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = {"w3wp.exe"}
if not IsProcNameInParentProcessTree("cmdhstr", l_0_0) then
  return mp.CLEAN
end
if not mp.get_mpattribute("MpCmdLineFoundB64") then
  return mp.CLEAN
end
return mp.INFECTED
