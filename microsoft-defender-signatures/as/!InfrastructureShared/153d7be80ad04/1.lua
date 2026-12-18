-- Threat: !InfrastructureShared
-- Name: 153d7be80ad04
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
if 40 <= #l_0_1 and string.find(l_0_2, "metadata/identity/oauth2/token", 1, true) then
  local function l_0_3(l_1_0)
    if type(l_1_0) ~= "string" then
      return false
    end
    local l_1_1 = string.match(string.lower(l_1_0), "([^\\/]+)$")
    if not l_1_1 then
      return false
    end
    return l_1_1 == "w3wp.exe" or l_1_1 == "php-cgi.exe" or l_1_1 == "php.exe" or l_1_1 == "iisexpress.exe" or l_1_1 == "httpd.exe" or l_1_1 == "nginx.exe" or l_1_1 == "sqlservr.exe" or l_1_1 == "sqlagent.exe" or l_1_1 == "java.exe" or l_1_1 == "javaw.exe" or l_1_1 == "postgres.exe" or l_1_1 == "arcsoc.exe" or l_1_1 == "sapxpg.exe" or string.match(l_1_1, "^tomcat%d*%.exe$") ~= nil
  end
  
  local l_0_4, l_0_5 = pcall(mp.GetParentProcInfo, l_0_0)
  if not l_0_4 or type(l_0_5) ~= "table" then
    l_0_4, l_0_5 = pcall(mp.GetParentProcInfo)
  end
  if l_0_4 and type(l_0_5) == "table" and type(l_0_5.image_path) == "string" then
    if l_0_3(l_0_5.image_path) then
      return mp.INFECTED
    end
    local l_0_6 = string.match(string.lower(l_0_5.image_path), "([^\\/]+)$")
    if (l_0_6 == "cmd.exe" or l_0_6 == "powershell.exe" or l_0_6 == "pwsh.exe") and type(l_0_5.ppid) == "string" and l_0_5.ppid ~= "" and l_0_5.ppid ~= l_0_0 then
      local l_0_7, l_0_8 = pcall(mp.GetParentProcInfo, l_0_5.ppid)
      if l_0_7 and type(l_0_8) == "table" and l_0_3(l_0_8.image_path) then
        return mp.INFECTED
      end
    end
  end
end
if (string.find(l_0_2, "azureprofile.json", 1, true) or string.find(l_0_2, "tokencache.dat", 1, true)) and MpCommon.StringRegExpSearch("(?i)(?:\\.pubxml|\\.publishsettings)", l_0_1) then
  return mp.INFECTED
end
if 45 <= #l_0_1 and (string.find(l_0_2, " -c powershell", 1, true) or string.find(l_0_2, " -command powershell", 1, true)) and not MpCommon.StringRegExpSearch("(?i)^\\s*\"?(?:[a-z]:\\\\windows\\\\system32\\\\)?conhost\\.exe\"?\\s+--headless\\b", l_0_1) and MpCommon.StringRegExpSearch("(?i)powershell(?:\\.exe)?\"?\\s+-(?:c|command)\\s+powershell(?:\\.exe)?\\s+-(?:e|ec|enc|encodedcommand)\\s+[a-z0-9+/=]{20,}", l_0_1) then
  if MpCommon.StringRegExpSearch("(?i)^\\s*\"?[a-z]:\\\\windows\\\\system32\\\\cmd\\.exe\"?\\s+/c\\s+\"*c:\\\\xbvt\\\\tools\\\\psexecshim\\.cmd\"?\\s+powershell\\.exe\\s+-command\\s+\"?powershell\\.exe\\s+-encodedcommand\\s+[a-z0-9+/=]+(?:\\s+\\*>\\s+\\$env:temp\\\\[a-z0-9]{6,12}\\.[a-z0-9]{2,4})?\"*\\s*$", l_0_1) or MpCommon.StringRegExpSearch("(?i)^\\s*\"?[a-z]:\\\\batch\\\\tasks\\\\applications\\\\testvalidator[0-9a-z_-]+\\\\tools\\\\psexec\\.exe\"?\\s+\\\\\\\\[^\\r\\n\\s&|;<>]+\\s+-accepteula\\s+[^\\r\\n&|;<>]+\\bc:\\\\xbvt\\\\tools\\\\psexecshim\\.cmd\"?\\s+powershell\\.exe\\s+-command\\s+\"?powershell\\.exe\\s+-encodedcommand\\s+[a-z0-9+/=]+(?:\\s+\\*>\\s+\\$env:temp\\\\[a-z0-9]{6,12}\\.[a-z0-9]{2,4})?\"*\\s*$", l_0_1) then
    return mp.CLEAN
  end
  if MpCommon.StringRegExpSearch("(?i)^\\s*\"?(?:[a-z]:\\\\[^\"\\s&|;<>]*\\\\)?powershell\\.exe\"?\\s+-command\\s+\"?powershell\\.exe\\s+-encodedcommand\\s+(?:qwa6afwaeabiahyadabcahqabwbvagwacwbc|jgagaccaqwa6afwaeabiahyadabcahqabwbvagwacwbc)[a-z0-9+/=]+(?:\\s+\\*>\\s+\\$env:temp\\\\[a-z0-9]{6,12}\\.[a-z0-9]{2,4})?\"?\\s*$", l_0_1) then
    local function l_0_9(l_2_0)
      return type(l_2_0) == "table" and type(l_2_0.image_path) == "string" and l_2_0.image_path ~= "" and type(l_2_0.ppid) == "string" and l_2_0.ppid ~= ""
    end
    
    local l_0_10, l_0_11 = pcall(mp.GetParentProcInfo)
    if not l_0_10 or not l_0_9(l_0_11) then
      l_0_10, l_0_11 = pcall(mp.GetParentProcInfo, l_0_0)
    end
    if l_0_10 and l_0_9(l_0_11) and string.match(string.lower(l_0_11.image_path), "([^\\/]+)$") == "cmd.exe" then
      local l_0_12 = mp.GetProcessCommandLine(l_0_11.ppid)
      if type(l_0_12) == "string" and string.find(string.lower(l_0_12), "c:\\xbvt\\tools\\psexecshim.cmd", 1, true) then
        return mp.CLEAN
      end
    end
  end
  return mp.INFECTED
end
return mp.CLEAN
