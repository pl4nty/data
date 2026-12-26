-- Threat: !InfrastructureShared
-- Name: 57d7afc2b837
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or 2048 < #l_0_1 or l_0_1:find("[\r\n]") then
  return mp.CLEAN
end
local l_0_2 = "[a-z]:\\\\temp\\\\artx\\\\[a-z0-9_-][a-z0-9._-]{0,127}"
local l_0_3 = "^\\s*\"?(?:[a-z]:\\\\windows\\\\(?:system32|syswow64)\\\\)?cmd(?:\\.exe)?\"?\\s+/c\\s+"
local l_0_4 = "powershell(?:\\.exe)?\\s+-nop\\s+-noni\\s+-exec(?:utionpolicy)?\\s+" .. "bypass\\s+-file\\s+" .. l_0_2 .. "\\.ps1"
local l_0_5 = l_0_2 .. "\\.exe\\s+\"cmd(?:\\.exe)?\\s+/c\\s+"
local l_0_6 = "\\s+>\\s+" .. l_0_2 .. "\\s+2>&1\""
local l_0_7 = l_0_3 .. "(?:" .. l_0_4 .. "|" .. l_0_5 .. l_0_4 .. l_0_6 .. ")\\s*$"
if not MpCommon.StringRegExpSearch(l_0_7, string.lower(l_0_1)) then
  return mp.CLEAN
end
return mp.INFECTED
