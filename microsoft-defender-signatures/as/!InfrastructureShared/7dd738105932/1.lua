-- Threat: !InfrastructureShared
-- Name: 7dd738105932
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = mp.GetScannedPPID()
if not l_0_0 then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if not mp.get_mpattribute("MpCmdLineFoundB64") then
  return mp.CLEAN
end
l_0_1 = string.lower(l_0_1)
local l_0_2 = {
  "sqlservr.exe"
}
if not IsProcNameInParentProcessTree("cmdhstr", l_0_2) then
  return mp.CLEAN
end
return mp.INFECTED
