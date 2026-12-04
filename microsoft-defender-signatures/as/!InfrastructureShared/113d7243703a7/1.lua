-- Threat: !InfrastructureShared
-- Name: 113d7243703a7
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
if 50 <= #l_0_1 and string.find(l_0_2, "tcpclient", 1, true) and string.find(l_0_2, "openread", 1, true) and string.find(l_0_2, "getstream", 1, true) and MpCommon.StringRegExpSearch("(?i)tcpclient[^\\r\\n]{0,180}openread\\s*\\([^\\r\\n]{0,140}\\\\(?:windows\\\\temp|users\\\\public|inetpub)\\\\[^\\r\\n]{0,120}copyto\\s*\\([^\\r\\n]{0,60}getstream", l_0_1) then
  return mp.INFECTED
end
if 50 <= #l_0_1 and string.find(l_0_2, "web.config", 1, true) and string.find(l_0_2, "lastwritetime", 1, true) and string.find(l_0_2, "creationtime", 1, true) and MpCommon.StringRegExpSearch("(?i)web\\.config[^\\r\\n]{0,260}lastwritetime[^\\r\\n]{0,260}\\.(?:aspx?|ashx|asmx|jsp|php)[^\\r\\n]{0,260}creationtime", l_0_1) then
  return mp.INFECTED
end
if 50 <= #l_0_1 and string.find(l_0_2, "readallbytes", 1, true) and string.find(l_0_2, "reflection.assembly", 1, true) and string.find(l_0_2, "entrypoint", 1, true) and MpCommon.StringRegExpSearch("(?i)readallbytes\\s*\\([^\\r\\n]{0,160}\\\\(?:windows\\\\temp|users\\\\public)\\\\[^\\r\\n]{0,160}reflection\\.assembly[^\\r\\n]{0,120}entrypoint", l_0_1) then
  return mp.INFECTED
end
if 45 <= #l_0_1 and string.find(l_0_2, "defaultwebproxy", 1, true) and MpCommon.StringRegExpSearch("(?i)defaultwebproxy\\s*=\\s*\\$null[^\\r\\n]{0,240}(?:169\\.254\\.169\\.254|metadata/identity/oauth2/token|x-aws-ec2-metadata-token)", l_0_1) then
  return mp.INFECTED
end
if (string.find(l_0_2, "azureprofile.json", 1, true) or string.find(l_0_2, "tokencache.dat", 1, true)) and MpCommon.StringRegExpSearch("(?i)(?:\\.pubxml|\\.publishsettings)", l_0_1) then
  return mp.INFECTED
end
if 45 <= #l_0_1 and (string.find(l_0_2, " -c powershell", 1, true) or string.find(l_0_2, " -command powershell", 1, true)) and not MpCommon.StringRegExpSearch("(?i)^\\s*\"?(?:[a-z]:\\\\windows\\\\system32\\\\)?conhost\\.exe\"?\\s+--headless\\b", l_0_1) and MpCommon.StringRegExpSearch("(?i)powershell(?:\\.exe)?\"?\\s+-(?:c|command)\\s+powershell(?:\\.exe)?\\s+-(?:e|ec|enc|encodedcommand)\\s+[a-z0-9+/=]{20,}", l_0_1) then
  return mp.INFECTED
end
return mp.CLEAN
