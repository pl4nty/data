-- Threat: !InfrastructureShared
-- Name: 63d73f075784
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 45 then
  return mp.CLEAN
end
if not MpCommon.StringRegExpSearch("(?i)\\bschtasks(?:\\.exe)?\"?\\s+[^\\r\\n]{0,160}/create\\b", l_0_1) then
  return mp.CLEAN
end
if not MpCommon.StringRegExpSearch("(?i)\\bschtasks(?:\\.exe)?\"?\\s+[^\\r\\n]{0,160}/s\\s+\\S+", l_0_1) then
  return mp.CLEAN
end
if not MpCommon.StringRegExpSearch("(?i)/tr\\s+[^\\r\\n]{0,180}powershell[^\\r\\n]{0,120}bypass", l_0_1) then
  return mp.CLEAN
end
if not MpCommon.StringRegExpSearch("(?i)/ru\\s+[\"']?system\\b", l_0_1) then
  return mp.CLEAN
end
return mp.INFECTED
