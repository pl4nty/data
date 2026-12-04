-- Threat: !InfrastructureShared
-- Name: 67d74f9e013d
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 30 then
  return mp.CLEAN
end
local l_0_2 = string.lower(l_0_1)
if string.find(l_0_2, "certutil", 1, true) and (string.find(l_0_2, "-decode", 1, true) or string.find(l_0_2, "/decode", 1, true)) and (MpCommon.StringRegExpSearch("(?i)\\bcertutil(?:\\.exe)?\"?\\s+[^\\r\\n]{0,20}[-/]decode\\b[^\\r\\n]{0,100}(?:\\\\+temp\\\\+|users\\\\+public\\\\+|%temp%)[^\\r\\n]{0,80}\\.b64\\b[^\\r\\n]{0,140}\\.(?:exe|dll|ashx|aspx|asp|jsp|php|ps1|bat)\\b", l_0_1) or MpCommon.StringRegExpSearch("(?i)\\bcertutil(?:\\.exe)?\"?\\s+[^\\r\\n]{0,20}[-/]decode\\b[^\\r\\n]{0,180}\\.(?:ashx|aspx|asp|jsp|php)\\b", l_0_1)) then
  return mp.INFECTED
end
if string.find(l_0_2, "xp_cmdshell", 1, true) and MpCommon.StringRegExpSearch("(?i)\\bxp_cmdshell\\b[^\\r\\n]{0,160}(?:powershell[^\\r\\n]{0,120}(?:-e\\b|-ec\\b|-enc\\b|-encodedcommand\\b|-nop\\b)|ole\\s+automation\\s+procedures)", l_0_1) then
  return mp.INFECTED
end
return mp.CLEAN
