-- Threat: !InfrastructureShared
-- Name: 2d7d7674db87c
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 12 then
  return mp.CLEAN
end
local l_0_2 = string.lower(l_0_1)
if (string.find(l_0_2, "/tasks/", 1, true) or string.find(l_0_2, "\\tasks\\", 1, true)) and not string.find(l_0_2, "\\system32\\tasks\\", 1, true) and not string.find(l_0_2, "\\syswow64\\tasks\\", 1, true) and not string.find(l_0_2, "\\windows\\tasks\\", 1, true) and MpCommon.StringRegExpSearch("(?i)[\\\\/]tasks[\\\\/][0-9]{1,6}[\\\\/]i[0-9]{2,8}(?:[\\\\/]|$|[^a-z0-9_])", l_0_1) then
  return mp.INFECTED
end
if 16 <= #l_0_1 and MpCommon.StringRegExpSearch("(?i)(?:zcxt-[0-9]+\\.[0-9]+|centry-data[\\\\/]tasks[\\\\/][0-9]+|[\\\\/]tasks[\\\\/][0-9]{1,6}[\\\\/]supervisor[\\\\/]exploit-[0-9]{6,})", l_0_1) then
  return mp.INFECTED
end
if 16 <= #l_0_1 and MpCommon.StringRegExpSearch("(?i)(?:tasks[\\\\/][0-9]+|cairn|tmp_i[0-9]{2,}_|/tmp/|\\\\windows\\\\temp\\\\|\\\\users\\\\public\\\\|\\\\programdata\\\\|artex|artx|zcxt|centry|sylph|[\\\\/]i[0-9]{3,}[\\\\/])", l_0_1) and MpCommon.StringRegExpSearch("(?i)(?:^|[^a-z0-9])(?:tmp_)?i[0-9]{2,}_(?:scan|probe|recon|cmd|gp|ldr|enc|loader|dump|drop)[0-9]*(?:[_-][a-z0-9_-]+)?\\.(?:exe|dat|dll|ps1|cmd|bat|sh|py)(?:$|[^a-z0-9_])", l_0_1) then
  return mp.INFECTED
end
if 16 <= #l_0_1 and (string.find(l_0_2, "swagger-ui", 1, true) or string.find(l_0_2, "inetpub", 1, true) or string.find(l_0_2, "wwwroot", 1, true) or string.find(l_0_2, "kycuploads", 1, true) or string.find(l_0_2, "data/tasks", 1, true) or string.find(l_0_2, "data\\tasks", 1, true) or string.find(l_0_2, "--data-urlencode", 1, true) or string.find(l_0_2, "-usebasicparsing", 1, true) or string.find(l_0_2, "artex_i", 1, true) or string.find(l_0_2, "curl.exe -sk", 1, true) or string.find(l_0_2, "curl -sk", 1, true) or string.find(l_0_2, "/var/www", 1, true)) and MpCommon.StringRegExpSearch("(?i)(?:^|[^a-z0-9])i[0-9]{3,}(?:[a-z]|log|probe)?(?:_[a-z0-9_-]+)?\\.(?:aspx?|ashx|asmx|jsp|php)(?:$|[^a-z0-9_])", l_0_1) then
  return mp.INFECTED
end
return mp.CLEAN
