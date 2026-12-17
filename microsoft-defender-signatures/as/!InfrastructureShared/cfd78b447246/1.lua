-- Threat: !InfrastructureShared
-- Name: cfd78b447246
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 35 then
  return mp.CLEAN
end
local l_0_2 = string.lower(l_0_1)
if 45 <= #l_0_1 and string.find(l_0_2, "frombase64string", 1, true) and not string.find(l_0_2, "posh-ssh", 1, true) and not string.find(l_0_2, "@deepseek-ai", 1, true) and MpCommon.StringRegExpSearch("(?i)(?:writeallbytes|writealltext|appendalltext)\\s*\\([^)\\r\\n]{0,180}(?:inetpub|wwwroot|windows[\\\\/]temp|users[\\\\/]public|app_data|cmspages|cmsfrontend|iapps|htdocs|webapps|webs[\\\\/]|kycuploads|upload|approot)[^)\\r\\n]{0,140}\\.(?:aspx?|ashx|asmx|jsp|php)[^)\\r\\n]{0,80}frombase64string", l_0_1) then
  return mp.INFECTED
end
if string.find(l_0_2, "escapedatastring", 1, true) and not MpCommon.StringRegExpSearch("(?i)\\badd-type\\b[^\\r\\n]{0,60}system\\.windows\\.forms\\b", l_0_1) and (MpCommon.StringRegExpSearch("(?i)(?:downloadstring|\\biwr\\b|invoke-webrequest)[^\\r\\n]{0,220}[?/][^\\r\\n]{0,40}escapedatastring\\s*\\([^\\r\\n]{0,120}(?:whoami|hostname|computername|app_pool_id|\\(pwd\\)\\.path)", l_0_1) or MpCommon.StringRegExpSearch("(?i)escapedatastring\\s*\\([^\\r\\n]{0,120}(?:whoami|hostname|computername|app_pool_id|\\(pwd\\)\\.path)[^\\r\\n]{0,140}(?:downloadstring|\\biwr\\b|invoke-webrequest)", l_0_1)) then
  return mp.INFECTED
end
if 60 <= #l_0_1 and string.find(l_0_2, "net.sockets.tcpclient", 1, true) and string.find(l_0_2, "getstream", 1, true) and string.find(l_0_2, "ascii", 1, true) and not MpCommon.StringRegExpSearch("(?i)^\\s*\"?[^\"\\r\\n]*codex-computer-use\\.exe\"?\\s+turn-ended\\b", l_0_1) and MpCommon.StringRegExpSearch("(?i)net\\.sockets\\.tcpclient[^\\r\\n]{0,160}getstream\\s*\\([^\\r\\n]{0,240}(?:asciiencoding|encoding\\]::ascii)[^\\r\\n]{0,240}\\b(?:iex|invoke-expression)\\b", l_0_1) then
  return mp.INFECTED
end
if string.find(l_0_2, "appendalltext", 1, true) and string.find(l_0_2, ".b64", 1, true) and not string.find(l_0_2, "ssm-after-each-", 1, true) and not string.find(l_0_2, "smartctl.exe.b64", 1, true) and MpCommon.StringRegExpSearch("(?i)appendalltext\\s*\\([^\\r\\n]{0,120}(?:windows\\\\+temp|c:\\\\+temp|users\\\\+public)\\\\+[^\\r\\n]{0,80}\\.b64\\b", l_0_1) then
  return mp.INFECTED
end
if 45 <= #l_0_1 and string.find(l_0_2, "net.webclient", 1, true) and string.find(l_0_2, ".proxy", 1, true) and string.find(l_0_2, "downloadstring", 1, true) and not MpCommon.StringRegExpSearch("(?i)downloadstring\\s*\\(\\s*[\"']https?://(?:127\\.0\\.0\\.1|localhost)[:/]", l_0_1) and MpCommon.StringRegExpSearch("(?i)net\\.webclient[^\\r\\n]{0,120}\\.proxy\\s*=\\s*\\$null[^\\r\\n]{0,120}downloadstring\\s*\\([^\\r\\n]{0,200}(?:len=[^\\r\\n]{0,80}(?:head=|err=|apc=)|err=[^\\r\\n]{0,80}exception\\.message)", l_0_1) then
  return mp.INFECTED
end
if 36 <= #l_0_1 and string.find(l_0_2, "hsc_send", 1, true) and string.find(l_0_2, ".b64.part", 1, true) and MpCommon.StringRegExpSearch("(?i)\\b(?:writealltext|appendalltext|writeallbytes)[ \\t]*\\([ \\t]*[\"'](?:[a-z]:[\\\\/](?:[^\\\\/\\r\\n\"'<>|]{1,60}[\\\\/]){0,4}(?:temp|tmp|programdata|public)|\\$env:temp)[\\\\/](?:[^\\\\/\\r\\n\"'<>|]{1,60}[\\\\/]){0,4}hsc_send_?[0-9]{1,8}(?:_[0-9]{1,8})?\\.b64\\.part[0-9]{1,6}(?:\\.txt)?[\"'][ \\t]*,", l_0_1) then
  return mp.INFECTED
end
return mp.CLEAN
