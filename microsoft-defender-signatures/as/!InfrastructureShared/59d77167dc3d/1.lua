-- Threat: !InfrastructureShared
-- Name: 59d77167dc3d
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 40 or 65536 < #l_0_1 then
  return mp.CLEAN
end
local l_0_2 = string.lower(l_0_1)
if not MpCommon.StringRegExpSearch("(?i)/tn\\s+\"?\\\\microsoft\\\\windows\\\\", l_0_1) then
  return mp.CLEAN
end
local l_0_3 = string.match(l_0_2, "/tr%s+(.*)$")
if l_0_3 == nil or not string.find(l_0_3, "powershell", 1, true) and not string.find(l_0_3, "pwsh", 1, true) then
  return mp.CLEAN
end
if not string.find(l_0_3, "hidden", 1, true) and not string.find(l_0_3, "-enc", 1, true) and not string.find(l_0_3, "-w h", 1, true) and not string.find(l_0_3, "bypass", 1, true) then
  return mp.CLEAN
end
local l_0_4 = {
  ["w3wp.exe"] = true,
  ["sqlservr.exe"] = true,
  ["sqlagent.exe"] = true,
  ["iisexpress.exe"] = true,
  ["java.exe"] = true,
  ["javaw.exe"] = true,
  ["tomcat9.exe"] = true,
  ["tomcat10.exe"] = true,
  ["php-cgi.exe"] = true,
  ["httpd.exe"] = true,
  ["nginx.exe"] = true,
  ["postgres.exe"] = true
}
local l_0_5 = l_0_0
for l_0_6 = 1, 4 do
  local l_0_7
  if l_0_6 == 1 then
    l_0_7 = mp.GetParentProcInfo()
  else
    l_0_7 = mp.GetParentProcInfo(l_0_5)
  end
  if l_0_7 == nil or l_0_7.image_path == nil then
    return mp.CLEAN
  end
  local l_0_8 = string.match(string.lower(l_0_7.image_path), "([^\\]+)$")
  if l_0_8 ~= nil and l_0_4[l_0_8] then
    return mp.INFECTED
  end
  if l_0_7.ppid == nil then
    return mp.CLEAN
  end
  l_0_5 = l_0_7.ppid
end
return mp.CLEAN
