-- Threat: !InfrastructureShared
-- Name: 201d7323ecba5
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 10 then
  return mp.CLEAN
end
local l_0_2 = string.lower(l_0_1)
if string.find(l_0_2, "_probe_unset", 1, true) then
  if string.find(l_0_2, "artex_probe_unset", 1, true) then
    return mp.INFECTED
  end
  if MpCommon.StringRegExpSearch("(?i)(?:[0-9a-f]{4,}%[a-z0-9_]{1,16}_probe_unset%[0-9a-f]{4,}|\\becho\\s+[^\\r\\n]{0,40}%[a-z0-9_]{2,16}_probe_unset%)", l_0_1) then
    return mp.INFECTED
  end
end
if not string.find(l_0_2, "git grep", 1, true) and MpCommon.StringRegExpSearch("(?i)(?:^|[^a-z0-9_])(?:artex[-_]?i?|artx|i)[0-9]+[-_](?:aspx_ok|asp_ok|cmd_ok|selftest|sqlbeacon)(?:$|[^a-z0-9])", l_0_1) then
  return mp.INFECTED
end
if 20 <= #l_0_1 and string.find(l_0_2, "echo", 1, true) and not string.find(l_0_2, "scratchpad", 1, true) and MpCommon.StringRegExpSearch("(?i)\\becho\\s+[\"']?[0-9a-f]{6,}[\"']?(?:\\.\\(\\s*20\\s*\\+\\s*22\\s*\\)\\.[\"']?|\\$\\(\\(40\\s*\\+\\s*2\\)\\))[0-9a-f]{6,}", l_0_1) then
  return mp.INFECTED
end
if string.find(l_0_2, "arx", 1, true) and MpCommon.StringRegExpSearch("(?i)(?:^|[\\\\/\\s\"'=])arx(?:[0-9]{1,6}[a-z0-9_-]{0,16}|cmd[0-9]+|ps_[a-z0-9_-]{1,16})\\.(?:aspx|asp|ashx|asmx|jsp|php|jspx)(?:$|[\\s\"'&?;])", l_0_1) then
  return mp.INFECTED
end
return mp.CLEAN
