-- Threat: !InfrastructureShared
-- Name: 175d719e70b4d
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 16 then
  return mp.CLEAN
end
local l_0_2 = string.lower(l_0_1)
local l_0_3 = MpCommon.StringRegExpSearch("\\s-T\\s+\"?[^\\s\"]*[\\\\/.][^\\s\"]*", l_0_1) or string.find(l_0_2, "--upload-file", 1, true) or string.find(l_0_2, "--data-binary", 1, true) or string.find(l_0_2, " -d @", 1, true) or MpCommon.StringRegExpSearch("\\s-F\\s+\"?[^\"\\s=]+=@[^\"\\s]+", l_0_1) or string.find(l_0_2, "-infile", 1, true) or string.find(l_0_2, "uploadfile", 1, true) or string.find(l_0_2, "uploadstring", 1, true)
local l_0_4 = string.find(l_0_2, "nslookup", 1, true) or string.find(l_0_2, "resolve-dnsname", 1, true) or string.find(l_0_2, "ping ", 1, true)
if not l_0_3 and not l_0_4 then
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
