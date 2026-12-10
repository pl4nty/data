-- Threat: !InfrastructureShared
-- Name: 67d7a797fa3f
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 20 then
  return mp.CLEAN
end
local l_0_2 = "(?i)(?:^|[^a-z0-9_])\\$?i[0-9]{3,7}\\.exception\\.(?:message|innerexception)"
if not MpCommon.StringRegExpSearch(l_0_2, l_0_1) then
  return mp.CLEAN
end
local l_0_3 = {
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
local l_0_4 = l_0_0
for l_0_5 = 1, 4 do
  local l_0_6
  if l_0_5 == 1 then
    l_0_6 = mp.GetParentProcInfo()
  else
    l_0_6 = mp.GetParentProcInfo(l_0_4)
  end
  if l_0_6 == nil or l_0_6.image_path == nil then
    return mp.CLEAN
  end
  local l_0_7 = string.match(string.lower(l_0_6.image_path), "([^\\]+)$")
  if l_0_7 ~= nil and l_0_3[l_0_7] then
    return mp.INFECTED
  end
  if l_0_6.ppid == nil then
    return mp.CLEAN
  end
  l_0_4 = l_0_6.ppid
end
return mp.CLEAN
