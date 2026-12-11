-- Threat: !InfrastructureShared
-- Name: a7d731395e26
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 20 then
  return mp.CLEAN
end

local function l_0_2(l_1_0)
  if type(l_1_0) ~= "string" then
    return nil
  end
  local l_1_1 = string.match(string.lower(l_1_0), "([^\\/]+)$")
  if not l_1_1 then
    return nil
  end
  if l_1_1 == "java.exe" or l_1_1 == "javaw.exe" then
    return "java"
  end
  if l_1_1 == "w3wp.exe" or l_1_1 == "php-cgi.exe" or l_1_1 == "php.exe" or l_1_1 == "iisexpress.exe" or l_1_1 == "httpd.exe" or l_1_1 == "nginx.exe" or l_1_1 == "sqlservr.exe" or l_1_1 == "sqlagent.exe" or l_1_1 == "wsmprovhost.exe" or l_1_1 == "winrshost.exe" or l_1_1 == "postgres.exe" or l_1_1 == "arcsoc.exe" or l_1_1 == "sapxpg.exe" or string.match(l_1_1, "^tomcat%d*%.exe$") ~= nil then
    return "server"
  end
  return nil
end

local function l_0_3(l_2_0)
  local l_2_1, l_2_2 = pcall(mp.GetParentProcInfo, l_2_0)
  if not l_2_1 or type(l_2_2) ~= "table" then
    l_2_1, l_2_2 = pcall(mp.GetParentProcInfo)
  end
  if not l_2_1 or type(l_2_2) ~= "table" or type(l_2_2.image_path) ~= "string" then
    return nil
  end
  local l_2_3 = l_0_2(l_2_2.image_path)
  if l_2_3 then
    return l_2_3
  end
  local l_2_4 = string.match(string.lower(l_2_2.image_path), "([^\\/]+)$")
  if (l_2_4 == "cmd.exe" or l_2_4 == "powershell.exe" or l_2_4 == "pwsh.exe") and type(l_2_2.ppid) == "string" and l_2_2.ppid ~= "" and l_2_2.ppid ~= l_2_0 then
    local l_2_5, l_2_6 = pcall(mp.GetParentProcInfo, l_2_2.ppid)
    if l_2_5 and type(l_2_6) == "table" then
      return l_0_2(l_2_6.image_path)
    end
  end
  return nil
end

local l_0_4 = l_0_3(l_0_0)
if not l_0_4 then
  return mp.CLEAN
end
local l_0_5 = string.lower(l_0_1)
local l_0_7 = MpCommon.StringRegExpSearch("(?i)(?:^|\\s)-i\\s+\\S+", l_0_1) or string.find(l_0_5, "stricthostkeychecking=no", 1, true) ~= nil or string.find(l_0_5, "batchmode=yes", 1, true) ~= nil
if not l_0_7 then
  return mp.CLEAN
end
local l_0_8 = MpCommon.StringRegExpSearch("(?i)(?:[^\\s@]+@[^\\s\"']+|\\b\\d{1,3}\\.\\d{1,3}\\.\\d{1,3}\\.\\d{1,3}\\b)", l_0_1)
if not l_0_8 then
  return mp.CLEAN
end
if l_0_4 == "java" then
  local l_0_9 = MpCommon.StringRegExpSearch("(?i)-i\\s+[\"']?[^\\s\"']*(?:\\\\temp\\\\|\\\\tmp\\\\|\\\\public\\\\|\\\\programdata\\\\)", l_0_1)
  local l_0_11 = string.find(l_0_5, "stricthostkeychecking=no", 1, true) ~= nil and MpCommon.StringRegExpSearch("(?i)\\b(?:whoami|hostname|id|uname|powershell|pwsh|-encodedcommand|-enc|cmd\\.exe)\\b", l_0_1)
  if not l_0_9 and not l_0_11 then
    return mp.CLEAN
  end
end
return mp.INFECTED
