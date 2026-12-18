-- Threat: !InfrastructureShared
-- Name: 4dd76edcee4d
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 30 or 65536 < #l_0_1 then
  return mp.CLEAN
end
local l_0_2 = string.lower(l_0_1)
if string.find(l_0_2, "/dev/tcp/127.0.0.1/", 1, true) and string.find(l_0_2, "printf", 1, true) and MpCommon.StringRegExpSearch("(?i)\\bognl\\s+[0-9@#(]", l_0_1) then
  return mp.INFECTED
end
if string.find(l_0_2, "curl", 1, true) and (string.find(l_0_2, "//127.0.0.1", 1, true) or string.find(l_0_2, "//localhost", 1, true)) and MpCommon.StringRegExpSearch("(?i)rememberme=(?:garbage|deleteme|invalid|test|x|1|[a-z0-9+/=]{40,})\\b", l_0_1) then
  return mp.INFECTED
end
return mp.CLEAN
