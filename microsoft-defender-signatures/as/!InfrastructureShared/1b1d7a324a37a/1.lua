-- Threat: !InfrastructureShared
-- Name: 1b1d7a324a37a
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 8 then
  return mp.CLEAN
end
local l_0_2 = "(?i)(?:^|[\\s\"'=(&|;>])(?:[a-z]{2,10}_){0,3}i[0-9]{3,7}[_-](?:ok|okay|hello|done|live|ready|bye|mark|marker|alive)(?:$|[\\s\"'&|;)<>])"
local l_0_3 = "(?i)(?:^|[\\s\"'=(&|;>])(?:pm|zz|zzq|artx|artex)[0-9]{4,7}(?:unique|[-_](?:hello|mark|marker|ok|live|ready))"
local l_0_4 = "(?i)(?:^|[^a-z0-9])artx_(?:live[0-9_]*|ready|bye|revshell_ok)(?:$|[^a-z0-9])"
if not MpCommon.StringRegExpSearch(l_0_2, l_0_1) and not MpCommon.StringRegExpSearch(l_0_3, l_0_1) and not MpCommon.StringRegExpSearch(l_0_4, l_0_1) then
  return mp.CLEAN
end
local l_0_5 = string.lower(string.match(l_0_1, "^%s*\"([^\"]+)\"") or string.match(l_0_1, "^%s*(%S+)") or "")
local l_0_6 = string.match(l_0_5, "([^\\/]+)$") or l_0_5
if string.find(l_0_6, "setup", 1, true) or string.find(l_0_6, "install", 1, true) or string.match(l_0_6, "^pm%d+%-running") then
  return mp.CLEAN
end
local l_0_7 = {
  ["w3wp.exe"] = true,
  ["sqlservr.exe"] = true,
  ["sqlagent.exe"] = true,
  ["java.exe"] = true,
  ["javaw.exe"] = true,
  ["tomcat.exe"] = true,
  ["tomcat7.exe"] = true,
  ["tomcat8.exe"] = true,
  ["tomcat9.exe"] = true,
  ["tomcat10.exe"] = true,
  ["php-cgi.exe"] = true,
  ["php.exe"] = true,
  ["httpd.exe"] = true,
  ["nginx.exe"] = true,
  ["postgres.exe"] = true,
  ["coldfusion.exe"] = true,
  ["node.exe"] = true
}
local l_0_8 = l_0_0
for l_0_9 = 1, 4 do
  local l_0_10
  if l_0_9 == 1 then
    l_0_10 = mp.GetParentProcInfo()
  else
    l_0_10 = mp.GetParentProcInfo(l_0_8)
  end
  if l_0_10 == nil or l_0_10.image_path == nil then
    return mp.CLEAN
  end
  local l_0_11 = string.match(string.lower(l_0_10.image_path), "([^\\]+)$")
  if l_0_11 ~= nil and l_0_7[l_0_11] then
    return mp.INFECTED
  end
  if l_0_10.ppid == nil then
    return mp.CLEAN
  end
  l_0_8 = l_0_10.ppid
end
return mp.CLEAN
