-- Threat: !InfrastructureShared
-- Name: 61d78c6f32e6
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or 1024 < #l_0_1 or l_0_1:find("[\r\n]") then
  return mp.CLEAN
end
local l_0_2 = "^\\s*\"?(?:[a-z]:\\\\windows\\\\(?:system32|syswow64)\\\\)?schtasks(?:\\.exe)?\"?\\s+" .. "/create\\s+/tn\\s+(?:\"[^\"\\r\\n&|<>]{1,238}\"|[^\"\\s&|<>]{1,238})\\s+/tr\\s+" .. "\"powershell(?:\\.exe)?\\s+-ep\\s+bypass\\s+-f\\s+" .. "[a-z]:\\\\temp\\\\artx\\\\[a-z0-9_-][a-z0-9._-]{0,127}\\.ps1\"\\s+" .. "/sc\\s+once\\s+/st\\s+(?:[01][0-9]|2[0-3]):[0-5][0-9](?::[0-5][0-9])?\\s+" .. "/ru\\s+system\\s+/f\\s*$"
if not MpCommon.StringRegExpSearch(l_0_2, string.lower(l_0_1)) then
  return mp.CLEAN
end
return mp.INFECTED
