-- Threat: !InfrastructureShared
-- Name: 1dd719c61d9e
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
local l_0_2 = "(?:^|[^a-z0-9_])(?:(?:__nemesiis_done__|nemesiisend9f3a|" .. "nemesiis_[a-z0-9]{5}_0[0-3]|nemesiis-cmd-(?:begin|end)-[a-f0-9]{8})(?:$|[^a-z0-9_])|" .. "nemesiis-rce:[a-z0-9]{8}-)"
if not MpCommon.StringRegExpSearch(l_0_2, l_0_1) then
  return mp.CLEAN
end
if not IsProcNameInParentProcessTree("cmdhstr", "\\w3wp.exe") then
  return mp.CLEAN
end
return mp.INFECTED
