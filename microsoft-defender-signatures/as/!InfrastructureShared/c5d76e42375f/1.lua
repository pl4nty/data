-- Threat: !InfrastructureShared
-- Name: c5d76e42375f
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 32 then
  return mp.CLEAN
end
local l_0_2 = string.lower(l_0_1)
if 96 <= #l_0_1 and string.find(l_0_2, "curl", 1, true) and not string.find(l_0_2, "\"messages\"", 1, true) and not string.find(l_0_2, "/v1/chat/completions", 1, true) and not string.find(l_0_2, "/v1/responses", 1, true) and MpCommon.StringRegExpSearch("(?i)^[\"']?(?:[a-z]:[\\\\/][^\"'\\r\\n\\s]+[\\\\/])?curl(?:\\.exe)?[\"']?[ \\t]+", l_0_1) and MpCommon.StringRegExpSearch("(?i)\\bhttps?://", l_0_1) and MpCommon.StringRegExpSearch("(?i)\\b(?:powershell|pwsh)(?:\\.exe)?\\b[^\\r\\n]{0,120}[ \\t]-(?:encodedcommand|enc|ec|e)[ \\t]+[\"']?[A-Za-z0-9+/_-]{64,}", l_0_1) then
  return mp.INFECTED
end
if string.find(l_0_2, "tar", 1, true) and not string.find(l_0_2, "\\temp\\claude\\", 1, true) and not string.find(l_0_2, "/temp/claude/", 1, true) and not string.find(l_0_2, "scratchpad", 1, true) and MpCommon.StringRegExpSearch("(?i)^[\"']?(?:[a-z]:[\\\\/][^\"'\\r\\n\\s]+[\\\\/])?tar(?:\\.exe)?[\"']?[ \\t]+", l_0_1) and MpCommon.StringRegExpSearch("(^-|[ \\t]-)[a-zA-Z]*x[a-zA-Z]*([ \\t]|$)", l_0_1) and MpCommon.StringRegExpSearch("(^-|[ \\t]-)[a-zA-Z]*f[a-zA-Z]*[ \\t]+", l_0_1) and MpCommon.StringRegExpSearch("(?i)(?:^|[ \\t])-[a-z]*f[a-z]*[ \\t]+[\"']?[a-z]:[\\\\/](?:[^\\\\/\\r\\n\"'<>|]{1,80}[\\\\/]){0,8}(?:inetpub|wwwroot|htdocs|webapps)[\\\\/][^\\r\\n\"'&|;]{1,220}\\.(?:zip|tar|tgz|gz)[\"']?(?:[ \\t]|$)", l_0_1) and MpCommon.StringRegExpSearch("(^-|[ \\t])-C[ \\t]+", l_0_1) and MpCommon.StringRegExpSearch("(?i)(?:^|[ \\t])-C[ \\t]+[\"']?(?:[a-z]:[\\\\/](?:windows[\\\\/]temp|temp|tmp|users[\\\\/]public|users[\\\\/][^\\\\/\\r\\n\\s\"']+[\\\\/]appdata[\\\\/]local[\\\\/]temp|programdata[\\\\/][^\\\\/\\r\\n\\s\"']+[\\\\/]temp)|%temp%|%tmp%)(?:[\\\\/]|[\"']|$|[ \\t])", l_0_1) then
  return mp.INFECTED
end
return mp.CLEAN
