-- Threat: !InfrastructureShared
-- Name: 28bd74942f8cd
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 8 then
  return mp.CLEAN
end
local l_0_2 = string.lower(l_0_1)
if string.find(l_0_2, "artx_attach_already", 1, true) or string.find(l_0_2, "artx_msg_pre_existed", 1, true) or string.find(l_0_2, "artx_msg_upload_end", 1, true) then
  return mp.INFECTED
end
if MpCommon.StringRegExpSearch("(?i)(?:^|[^a-z0-9_])(?:artex[-_]?i?|artx)[0-9]+[-_](?:ok|marker)(?:$|[^a-z0-9])", l_0_1) then
  return mp.INFECTED
end
if (string.find(l_0_2, "user.dll", 1, true) or string.find(l_0_2, "module.dll", 1, true)) and MpCommon.StringRegExpSearch("(?i)(?:^|[^a-z0-9_])(?:artx|artex)[0-9]+(?:user|module)\\.dll(?:$|[^a-z0-9_])", l_0_1) then
  return mp.INFECTED
end
if MpCommon.StringRegExpSearch("(?i)(?:^|[^a-z0-9_])(?:(?:artx|artex)[0-9]+_(?:cmd_[a-z0-9_-]+|ask\\.(?:sh|py|out|log|txt)|out_(?:launch|poll|probe|recon|harvest)[a-z0-9_-]*|(?:root|shadow)[a-z0-9_.-]*)|artx_probe_(?:plain|abs|trav)\\.py)(?:$|[^a-z0-9_])", l_0_1) then
  return mp.INFECTED
end
if string.find(l_0_2, "echo", 1, true) and MpCommon.StringRegExpSearch("(?i)(?:^|[\\s\"&|;])echo[ \\t]+[\"']?artx(?:chk|aff|ok|ping|probe)[0-9]{5,14}[\"']?(?:$|[\\s\"'&|;>])", l_0_1) then
  return mp.INFECTED
end
if string.find(l_0_2, ".aspx", 1, true) and MpCommon.StringRegExpSearch("(?i)(?:^|[\\s\"'=,>])[a-z]:[\\\\/](?:[^\\\\/\\r\\n\"'<>|]{1,80}[\\\\/]){0,6}(?:inetpub|wwwroot|htdocs|webapps)[\\\\/](?:[^\\\\/\\r\\n\"'<>|]{1,80}[\\\\/]){0,8}artex(?:[0-9]{1,8}(?:_(?:t|td|sb|sh|cmd|shell[0-9]?|alt[0-9]?|test[0-9]?))?|(?:shell|alt|cmd)[0-9]?)\\.aspx(?:$|[\\s\"'&,;|)>])", l_0_1) then
  return mp.INFECTED
end
if string.find(l_0_2, "artx_i", 1, true) and not string.find(l_0_2, ".hiv", 1, true) and not MpCommon.StringRegExpSearch("(?i)^\\s*(?:[\"']?(?:[a-z]:[\\\\/][^\"'\\r\\n\\s]+[\\\\/])?cmd(?:\\.exe)?[\"']?\\s+/[sc]\\s+[\"']?)?dir(?:\\s|$)", l_0_1) and MpCommon.StringRegExpSearch("(?i)(?:^|[\\s\"'=\\\\/:;,+()&|])artx_i[0-9]{4,10}(?:_[a-z0-9._-]{1,32}|[a-z](?:$|[\\s\"'&|;,)])|[\\\\/]|(?:$|[\\s\"'&|;,)]))", l_0_1) then
  return mp.INFECTED
end
if 20 <= #l_0_1 and (string.find(l_0_2, "\\artex", 1, true) or string.find(l_0_2, "/artex", 1, true)) then
  if MpCommon.StringRegExpSearch("(?i)(?:^|[\\s\"'=;|&<>])[a-z]:[\\\\/](?:[^\\\\/\\r\\n\"'<>|]{1,80}[\\\\/]){0,6}artex[0-9]{4,8}[\\\\/][^\\\\/\\r\\n\"'<>|]{1,80}\\.(?:py|b64|ps1|exe|dll|aspx|ashx|php|jsp|bat|cmd|zip|jar|java|class)(?:$|[\\s\"'&|;,)>])", l_0_1) then
    return mp.INFECTED
  end
  if MpCommon.StringRegExpSearch("(?i)(?:^|[\\s\"'=;|&<>])/(?:tmp|var/tmp|dev/shm)/artex[0-9]{4,8}/[^\\s\"'&|;<>]+", l_0_1) then
    return mp.INFECTED
  end
end
return mp.CLEAN
