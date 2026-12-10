-- Threat: !InfrastructureShared
-- Name: 15d784567a9a
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 20 then
  return mp.CLEAN
end
local l_0_2 = string.lower(l_0_1)
if not string.find(l_0_2, "decode", 1, true) and not string.find(l_0_2, "frombase64string", 1, true) and not string.find(l_0_2, "copy /b", 1, true) and not string.find(l_0_2, "b64decode", 1, true) and not string.find(l_0_2, "base64 -d", 1, true) and not string.find(l_0_2, "readalltext", 1, true) and not string.find(l_0_2, "appendalltext", 1, true) and not string.find(l_0_2, "writealltext", 1, true) then
  return mp.CLEAN
end
local l_0_3 = "(?i)(?:^|[\\\\/\\s\"'_+])(?:[a-z]{2,6}_)?i[0-9]{3,7}[a-z0-9_]{0,24}\\.(?:[a-z]{2,4}\\.)?b64(?:\\.part[0-9]+)?(?:$|[\\s\"'+;&|)])"
local l_0_4 = "(?i)[\\\\/](?:zz|zzq|pm)_[a-z0-9]{1,8}[\\\\/][^\\\\/\\s\"']{1,40}\\.b64(?:$|[\\s\"'+;&|),])"
if not MpCommon.StringRegExpSearch(l_0_3, l_0_1) and not MpCommon.StringRegExpSearch(l_0_4, l_0_1) then
  return mp.CLEAN
end
local l_0_5 = {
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
local l_0_6 = l_0_0
for l_0_7 = 1, 4 do
  local l_0_8
  if l_0_7 == 1 then
    l_0_8 = mp.GetParentProcInfo()
  else
    l_0_8 = mp.GetParentProcInfo(l_0_6)
  end
  if l_0_8 == nil or l_0_8.image_path == nil then
    return mp.CLEAN
  end
  local l_0_9 = string.match(string.lower(l_0_8.image_path), "([^\\]+)$")
  if l_0_9 ~= nil and l_0_5[l_0_9] then
    return mp.INFECTED
  end
  if l_0_8.ppid == nil then
    return mp.CLEAN
  end
  l_0_6 = l_0_8.ppid
end
return mp.CLEAN
