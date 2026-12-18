-- Threat: !InfrastructureShared
-- Name: 6bd73ffa2ef1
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
if 45 <= #l_0_1 and string.find(l_0_2, "mshta", 1, true) and string.find(l_0_2, "javascript:", 1, true) and string.find(l_0_2, "activexobject", 1, true) and MpCommon.StringRegExpSearch("(?i)\\bmshta(?:\\.exe)?\\b[^\\r\\n]{0,120}javascript:[^\\r\\n]{0,160}activexobject[^\\r\\n]{0,80}(?:xmlhttp|winhttprequest)[^\\r\\n]{0,140}\\.open\\s*\\([^\\r\\n]{0,180}\\.send\\s*\\(", l_0_1) then
  return mp.INFECTED
end
if 35 <= #l_0_1 and string.find(l_0_2, "appcmd", 1, true) and string.find(l_0_2, "apppool", 1, true) and string.find(l_0_2, "processmodel.password", 1, true) and not MpCommon.StringRegExpSearch("(?i)^\\s*\"?(?:[a-z]:\\\\windows\\\\(?:system32|syswow64)\\\\inetsrv\\\\)?appcmd(?:\\.exe)?\"?[ \\t]+list[ \\t]+apppool[ \\t]+\"?smartsearch4\"?[ \\t]+[/-]text:\"?processmodel\\.password\"?\\s*$", l_0_1) and MpCommon.StringRegExpSearch("(?i)(?:^|[\\s\"'\\\\/&|;(])appcmd(?:\\.exe)?[\"']?[ \\t]+list[ \\t]+apppool[ \\t]+(?:[^\\r\\n&|;<>]{1,160}[ \\t]+)?[\"']?[/-]text:[\"']?processmodel\\.password(?:$|[ \\t\"'&|;<>)])", l_0_1) then
  return mp.INFECTED
end
if string.find(l_0_2, ":osprobe_", 1, true) and string.find(l_0_2, ":end", 1, true) and MpCommon.StringRegExpSearch("(?i)(?:^|[\\s\"&|;])echo[ \\t]+[\"']?[a-z0-9_-]{2,16}probe[0-9a-f]{6,16}:osprobe_(?:%os%|windows_nt|[a-z0-9_.-]{2,20}):end(?:$|[\\s\"'&|;>])", l_0_1) then
  return mp.INFECTED
end
return mp.CLEAN
