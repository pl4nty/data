-- Threat: !InfrastructureShared
-- Name: 3dd718e17aa0
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 20 then
  return mp.CLEAN
end
local l_0_2, l_0_3 = pcall(MpCommon.CommandLineToArgv, l_0_1)
if not l_0_2 or type(l_0_3) ~= "table" or type(l_0_3[1]) ~= "string" then
  return mp.CLEAN
end
local l_0_4 = string.match(string.lower(l_0_3[1]), "([^\\/]+)$") or ""
if l_0_4 ~= "reg.exe" and l_0_4 ~= "reg" then
  return mp.CLEAN
end
local l_0_5 = "(?i)\\breg(?:\\.exe)?\"?\\s+(?:save|export)\\s+\"?(?:hklm|hkey_local_machine)[\\\\/](?:sam|system|security)\\b"
if not MpCommon.StringRegExpSearch(l_0_5, l_0_1) then
  return mp.CLEAN
end
local l_0_6 = "(?i)[\\\\/](?:[a-z]{2,6}_)?(?:i|a|zz|artx|artex)?_?[0-9]{0,7}_?(?:sam|sys|system|sec|security)\\.(?:hiv|save|dat)\\b"
local l_0_7 = "(?i)[\\\\/](?:sam|sys|system|sec|security)[_-]?[0-9]{4,7}\\.(?:hiv|save)\\b"
local l_0_8 = "(?i)[\\\\/](?:[a-z]{2,6}_)?(?:i|zz|a)[0-9]{3,7}[a-z0-9_]{0,8}[\\\\/](?:sam|sys|system|sec|security)\\.(?:hiv|save)\\b"
local l_0_9 = MpCommon.StringRegExpSearch(l_0_6, l_0_1)
if l_0_9 then
  local l_0_10 = "(?i)[\\\\/](?:(?:[a-z]{2,6}_)?i[0-9]{3,7}|artx|artex|a[0-9]{4,7}|zz[0-9]{3,7})_?(?:sam|sys|system|sec|security)\\."
  l_0_9 = MpCommon.StringRegExpSearch(l_0_10, l_0_1)
end
if l_0_9 or MpCommon.StringRegExpSearch(l_0_7, l_0_1) or MpCommon.StringRegExpSearch(l_0_8, l_0_1) then
  return mp.INFECTED
end
return mp.CLEAN
