-- Threat: !InfrastructureShared
-- Name: 47d7fe07b80f
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 24 then
  return mp.CLEAN
end

local function l_0_2(l_1_0)
  if type(l_1_0) ~= "string" then
    return false
  end
  local l_1_1 = string.match(string.lower(l_1_0), "([^\\/]+)$")
  if not l_1_1 then
    return false
  end
  return l_1_1 == "w3wp.exe" or l_1_1 == "php-cgi.exe" or l_1_1 == "php.exe" or l_1_1 == "iisexpress.exe" or l_1_1 == "httpd.exe" or l_1_1 == "nginx.exe" or l_1_1 == "sqlservr.exe" or l_1_1 == "sqlagent.exe" or l_1_1 == "java.exe" or l_1_1 == "javaw.exe" or l_1_1 == "wsmprovhost.exe" or l_1_1 == "winrshost.exe" or l_1_1 == "postgres.exe" or l_1_1 == "arcsoc.exe" or l_1_1 == "sapxpg.exe" or string.match(l_1_1, "^tomcat%d*%.exe$") ~= nil
end

local function l_0_3(l_2_0)
  local l_2_1, l_2_2 = pcall(mp.GetParentProcInfo, l_2_0)
  if not l_2_1 or type(l_2_2) ~= "table" then
    l_2_1, l_2_2 = pcall(mp.GetParentProcInfo)
  end
  if not l_2_1 or type(l_2_2) ~= "table" or type(l_2_2.image_path) ~= "string" then
    return false
  end
  if l_0_2(l_2_2.image_path) then
    return true
  end
  local l_2_3 = string.match(string.lower(l_2_2.image_path), "([^\\/]+)$")
  if (l_2_3 == "cmd.exe" or l_2_3 == "powershell.exe" or l_2_3 == "pwsh.exe") and type(l_2_2.ppid) == "string" and l_2_2.ppid ~= "" and l_2_2.ppid ~= l_2_0 then
    local l_2_4, l_2_5 = pcall(mp.GetParentProcInfo, l_2_2.ppid)
    if l_2_4 and type(l_2_5) == "table" and l_0_2(l_2_5.image_path) then
      return true
    end
  end
  return false
end

if not l_0_3(l_0_0) then
  return mp.CLEAN
end
local l_0_4 = string.lower(l_0_1)
if string.find(l_0_4, "://127.0.0.1", 1, true) or string.find(l_0_4, "://localhost", 1, true) or string.find(l_0_4, "://[::1]", 1, true) or string.find(l_0_4, "/health", 1, true) or string.find(l_0_4, "/ready", 1, true) or string.find(l_0_4, "/metrics", 1, true) or string.find(l_0_4, "/v1/chat/completions", 1, true) or string.find(l_0_4, "/v1/responses", 1, true) then
  return mp.CLEAN
end
if MpCommon.StringRegExpSearch("(?i)(?:^|\\s)(?:-o|-O|--output)\\b", l_0_1) and (string.find(l_0_4, "\\temp\\", 1, true) or string.find(l_0_4, "/temp/", 1, true) or string.find(l_0_4, "\\tmp\\", 1, true) or string.find(l_0_4, "\\public\\", 1, true) or string.find(l_0_4, "\\programdata\\", 1, true) or string.find(l_0_4, "\\inetpub\\", 1, true) or string.find(l_0_4, "\\wwwroot\\", 1, true) or string.find(l_0_4, "\\uploads\\", 1, true) or MpCommon.StringRegExpSearch("(?i)\\.(?:exe|dll|ps1|bat|cmd|vbs|aspx?|ashx|asmx|jsp|php|zip|7z|b64)(?:$|[\\s\"'&|;])", l_0_1)) then
  return mp.INFECTED
end
if MpCommon.StringRegExpSearch("(?i)(?:^|\\s)(?:-T|--upload-file|-F|--form|-d|--data-binary|--data-urlencode)\\s+[^\\r\\n]{0,120}@", l_0_1) or string.find(l_0_4, "--data-urlencode", 1, true) and MpCommon.StringRegExpSearch("(?i)\\b(?:whoami|hostname|ipconfig)\\b", l_0_1) then
  return mp.INFECTED
end
if MpCommon.StringRegExpSearch("(?i)https?://\\d{1,3}\\.\\d{1,3}\\.\\d{1,3}\\.\\d{1,3}(?:[:/\\s\"']|$)", l_0_1) and MpCommon.StringRegExpSearch("(?i)(?:^|\\s)-[a-z]*[sklodf]", l_0_1) then
  return mp.INFECTED
end
return mp.CLEAN
