-- Threat: !InfrastructureShared
-- Name: abd7a8416436
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or l_0_1 == "" or 32768 < #l_0_1 then
  return mp.CLEAN
end
l_0_1 = string.lower(l_0_1)
if not MpCommon.StringRegExpSearch("(?:^|[^a-z0-9_])getproperty\\s*\\(", l_0_1) or not MpCommon.StringRegExpSearch("(?:^|[^a-z0-9_])getvalue\\s*\\(", l_0_1) then
  return mp.CLEAN
end
if not IsProcNameInParentProcessTree("cmdhstr", "\\w3wp.exe") then
  return mp.CLEAN
end
return mp.INFECTED
