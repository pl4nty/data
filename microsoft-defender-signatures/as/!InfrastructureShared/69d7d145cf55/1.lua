-- Threat: !InfrastructureShared
-- Name: 69d7d145cf55
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or 32768 < #l_0_1 then
  return mp.CLEAN
end
local l_0_2 = "^/usr/local/bin/artex-exec-wrap --(?:landlock=[a-z0-9_-]+ " .. "(?:--exec-id=[a-zA-Z0-9_-]+ )?[a-zA-Z0-9_-]+|lockdown=[a-z0-9_-]+) " .. "-- (?:/(?:usr/)?bin/)?(?:bash|sh|dash) -c \\S"
if not MpCommon.StringRegExpSearch(l_0_2, l_0_1) then
  return mp.CLEAN
end
local l_0_3 = mp.GetParentProcInfo()
if type(l_0_3) ~= "table" or type(l_0_3.image_path) ~= "string" then
  return mp.CLEAN
end
local l_0_4 = string.match(l_0_3.image_path, "([^/]+)$")
if not l_0_4 or l_0_4 == "artex-exec-wrap" then
  return mp.CLEAN
end
return mp.INFECTED
