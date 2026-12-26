-- Threat: !InfrastructureShared
-- Name: 42d74192846d
-- Type: 21

local l_0_0 = mp.GetParentProcInfo()
if type(l_0_0) ~= "table" or type(l_0_0.image_path) ~= "string" then
  return mp.CLEAN
end
local l_0_1 = string.match(string.lower(l_0_0.image_path), "([^\\/]+)$")
if l_0_1 ~= "powershell.exe" and l_0_1 ~= "pwsh.exe" then
  return mp.CLEAN
end
local l_0_2 = mp.GetScannedPPID()
if type(l_0_2) ~= "string" or l_0_2 == "" then
  return mp.CLEAN
end
local l_0_3 = mp.GetProcessCommandLine(l_0_2)
if type(l_0_3) ~= "string" or 260 < #l_0_3 or l_0_3:find("[\r\n]") then
  return mp.CLEAN
end
local l_0_4 = string.match(l_0_3, "^%s*\"([^\"]+)\"%s*$") or string.match(l_0_3, "^%s*(%S+)%s*$")
local l_0_5 = "^(?:[a-z]:\\\\programdata\\\\artx5v\\\\)?[a-z0-9_-][a-z0-9._-]{0,127}\\.exe$"
if not l_0_4 or not MpCommon.StringRegExpSearch(l_0_5, string.lower(l_0_4)) then
  return mp.CLEAN
end
return mp.INFECTED
