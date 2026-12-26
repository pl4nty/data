-- Threat: !InfrastructureShared
-- Name: 6dd7271dd29f
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or l_0_1 == "" or 32768 < #l_0_1 then
  return mp.CLEAN
end
if l_0_1:find("[\r\n]") then
  return mp.CLEAN
end
local l_0_2 = "(?:[a-z]:\\\\windows\\\\(?:system32|syswow64)\\\\)?"
local l_0_3 = "^\\s*(?:\"?" .. l_0_2 .. "cmd(?:\\.exe)?\"?\\s+(?:/d\\s+)?/c\\s+\"?)?" .. "\"?" .. l_0_2 .. "schtasks(?:\\.exe)?\"?\\s+/create\\s+/tn\\s+" .. "(?:\"[^\"\\r\\n&|<>]{1,238}\"|[^\"\\s&|<>]{1,238})\\s+/tr\\s+" .. "\"?[a-z]:\\\\programdata\\\\artx5v\\\\[a-z0-9_-][a-z0-9._-]{0,127}\\.exe\"?" .. "\\s+/sc\\s+onlogon\\s+/ru\\s+system\\s+/rl\\s+highest\\s+/f\\s*\"?\\s*$"
if not MpCommon.StringRegExpSearch(l_0_3, string.lower(l_0_1)) then
  return mp.CLEAN
end
return mp.INFECTED
