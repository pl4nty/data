-- Threat: !InfrastructureShared
-- Name: 1fd782467ad6
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or 8192 < #l_0_1 then
  return mp.CLEAN
end
local l_0_2 = "(?i)^[ \\t]*(?:\"(?:[^\"\\r\\n]*\\\\)?cmd\\.exe\"|(?:[^\\s\"]*\\\\)?cmd\\.exe)[ \\t]+/c[ \\t]+\"echo[ \\t]+:OSPROBE_%OS%:END\"[ \\t]*$"
if not MpCommon.StringRegExpSearch(l_0_2, l_0_1) then
  return mp.CLEAN
end
local l_0_3 = mp.GetParentProcInfo()
if l_0_3 == nil or type(l_0_3.image_path) ~= "string" then
  return mp.CLEAN
end
local l_0_4 = string.match(string.lower(l_0_3.image_path), "([^\\/]+)$")
local l_0_5 = {
  ["w3wp.exe"] = true,
  ["httpd.exe"] = true,
  ["nginx.exe"] = true,
  ["tomcat.exe"] = true,
  ["tomcat9.exe"] = true,
  ["tomcat10.exe"] = true,
  ["node.exe"] = true,
  ["php-cgi.exe"] = true
}
if not l_0_5[l_0_4] then
  return mp.CLEAN
end
return mp.INFECTED
