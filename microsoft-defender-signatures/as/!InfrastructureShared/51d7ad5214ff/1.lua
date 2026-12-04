-- Threat: !InfrastructureShared
-- Name: 51d7ad5214ff
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = {
  "w3wp.exe",
  "wsmprovhost.exe",
  "java.exe"
}
if not IsProcNameInParentProcessTree("cmdhstr", l_0_0) then
  return mp.CLEAN
end
if not mp.get_mpattribute("MpCmdLineFoundB64") then
  return mp.CLEAN
end
return mp.INFECTED
