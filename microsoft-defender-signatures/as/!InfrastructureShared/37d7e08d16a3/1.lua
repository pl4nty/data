-- Threat: !InfrastructureShared
-- Name: 37d7e08d16a3
-- Type: 21
-- Includes: LuaFuncHelper, TechniqueTracker

if not mp.get_mpattribute("MpCmdLineFoundB64") then
  return mp.CLEAN
end
local l_0_0, l_0_1 = IsProcNameInParentProcessTree("CMDHSTR", "w3wp.exe")
if not l_0_0 then
  return mp.CLEAN
end
local l_0_2 = IsKeyInRollingQueue("SuspiciousWebServerEnum", l_0_1, true)
if l_0_2 then
  return mp.INFECTED
end
return mp.CLEAN
