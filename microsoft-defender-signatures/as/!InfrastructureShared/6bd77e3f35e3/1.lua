-- Threat: !InfrastructureShared
-- Name: 6bd77e3f35e3
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 14 then
  return mp.CLEAN
end
local l_0_2 = string.lower(l_0_1)
if 25 <= #l_0_1 and string.find(l_0_2, "/dev/shm/", 1, true) and string.find(l_0_2, "base64", 1, true) and MpCommon.StringRegExpSearch("(?i)\\bbase64\\s+(?:-d|--decode)\\s*>>?\\s*/dev/shm/", l_0_1) then
  return mp.INFECTED
end
if (string.find(l_0_1, "/tmp/arx_", 1, true) or string.find(l_0_1, "/tmp/jetty/artexq/", 1, true)) and MpCommon.StringRegExpSearch("(^\\s*|[\\s\"'=;|&<>])/tmp/(?:arx_[a-z0-9_]{1,24}\\.sh|jetty/artexq/[A-Za-z0-9._-]{1,40}\\.(?:b64|java|class|jar))(?:$|[\\s\"';|&<>)])", l_0_1) then
  return mp.INFECTED
end
if 30 <= #l_0_1 and string.find(l_0_1, "/webapps/", 1, true) and string.find(l_0_1, "/artx", 1, true) and string.find(l_0_1, ".jspx", 1, true) and MpCommon.StringRegExpSearch("(?:^|[\\s\"'=;|&<>])/(?:[A-Za-z0-9._-]+/){0,6}[A-Za-z0-9._-]*tomcat[A-Za-z0-9._-]*/webapps/[A-Za-z0-9._-]+/artx[0-9]{4,8}_[A-Za-z0-9_-]{1,24}\\.jspx(?:$|[\\s\"';|&<>)])", l_0_1) then
  return mp.INFECTED
end
return mp.CLEAN
