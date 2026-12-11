-- Threat: !InfrastructureShared
-- Name: 2a3d7c2fa360f
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 35 then
  return mp.CLEAN
end
if not MpCommon.StringRegExpSearch("(?i)(?:echo\\s+[\"']?|write-output\\s+[\"'])===[a-z0-9_ -]{2,20}===[^\\r\\n]{0,260}===[a-z0-9_ -]{2,20}===", l_0_1) and not MpCommon.StringRegExpSearch("(?i)(?:echo\\s+[\"']?|write-output\\s+[\"'])---[a-z0-9_ -]{2,20}---[^\\r\\n]{0,260}---[a-z0-9_ -]{2,20}---", l_0_1) then
  return mp.CLEAN
end
if not MpCommon.StringRegExpSearch("(?i)(?:\\b(?:whoami|hostname|ipconfig|tasklist|netstat|findstr)\\b|\\bdir\\s+(?:/[a-z]\\s+)*(?:\\\\\\\\|[a-z]:\\\\)|===dirc===|===ips===)", l_0_1) then
  return mp.CLEAN
end
return mp.INFECTED
