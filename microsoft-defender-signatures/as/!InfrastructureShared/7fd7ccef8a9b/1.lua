-- Threat: !InfrastructureShared
-- Name: 7fd7ccef8a9b
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or 1024 < #l_0_1 or l_0_1:find("[\r\n]") then
  return mp.CLEAN
end
local l_0_2 = MpCommon.CommandLineToArgv(string.lower(l_0_1))
if type(l_0_2) ~= "table" or #l_0_2 ~= 8 then
  return mp.CLEAN
end
local l_0_3 = "^(?:[a-z]:\\\\windows\\\\(?:system32|syswow64)\\\\windowspowershell\\\\v1\\.0\\\\)?" .. "powershell(?:\\.exe)?$"
if not MpCommon.StringRegExpSearch(l_0_3, l_0_2[1]) or l_0_2[2] ~= "-noprofile" then
  return mp.CLEAN
end
local l_0_4 = table.concat(l_0_2, " ", 3, 6)
if l_0_4 ~= "-windowstyle hidden -executionpolicy bypass" and l_0_4 ~= "-executionpolicy bypass -windowstyle hidden" then
  return mp.CLEAN
end
local l_0_5 = "^[a-z]:\\\\programdata\\\\artx\\\\[a-z0-9_-][a-z0-9._-]{0,127}\\.ps1$"
if l_0_2[7] ~= "-file" or not MpCommon.StringRegExpSearch(l_0_5, l_0_2[8]) then
  return mp.CLEAN
end
return mp.INFECTED
