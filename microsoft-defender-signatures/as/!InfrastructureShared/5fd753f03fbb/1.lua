-- Threat: !InfrastructureShared
-- Name: 5fd753f03fbb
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
if not MpCommon.StringRegExpSearch("(?i)\\bping(?:\\.exe)?\\s+-[nc]\\s+[1-5]\\s+127\\.0\\.0\\.1\\s*(?:>\\s*nul\\s*)?(?:&+|;|\\|)", l_0_1) and not MpCommon.StringRegExpSearch("(?i)\\bping(?:\\.exe)?\\s+127\\.0\\.0\\.1\\s+-[nc]\\s+[1-5]\\s*(?:>\\s*nul\\s*)?(?:&+|;|\\|)", l_0_1) then
  return mp.CLEAN
end
if MpCommon.StringRegExpSearch("(?i)(?:&+|;)\\s*(?:if\\s+exist\\s+[^\\r\\n]{0,120}\\bdel\\b|del\\s+/[fq]|sleep\\s+[0-9])", l_0_1) and not MpCommon.StringRegExpSearch("(?i)\\b(?:whoami|hostname|ipconfig|systeminfo|nltest|quser|tasklist|curl|certutil)\\b", l_0_1) then
  return mp.CLEAN
end
if MpCommon.StringRegExpSearch("(?i)(?:&+|;|\\|)\\s*[\"']?(?:whoami|hostname|ipconfig|systeminfo|net\\s+|powershell|pwsh|cmd|curl|certutil|dir\\s+|type\\s+|echo\\s+|tasklist|nltest|quser|reg\\s+)", l_0_1) then
  return mp.INFECTED
end
return mp.CLEAN
