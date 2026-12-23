-- Threat: !InfrastructureShared
-- Name: 3bd79b15c5d9
-- Type: 21
-- Includes: TechniqueTracker

if not mp.get_mpattribute("MpCmdLineFoundB64") then
  return mp.CLEAN
end
local l_0_0 = {
  "sqlservr.exe"
}
if not IsProcNameInParentProcessTree("cmdhstr", l_0_0) then
  return mp.CLEAN
end
return mp.INFECTED
