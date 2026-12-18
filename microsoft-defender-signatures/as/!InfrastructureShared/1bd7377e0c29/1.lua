-- Threat: !InfrastructureShared
-- Name: 1bd7377e0c29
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
local l_0_3, l_0_4 = string.gsub(l_0_2, "echo%s*\"?==+%s*%a", "")
if l_0_4 < 3 then
  return mp.CLEAN
end
local l_0_5 = {
  "whoami",
  "hostname",
  "ipconfig",
  "netstat",
  "route print",
  "systeminfo",
  "net user",
  "net localgroup",
  "tasklist",
  "nltest",
  "quser",
  "arp -a",
  "query user",
  "wmic"
}
local l_0_6 = 0
for l_0_7, l_0_8 in ipairs(l_0_5) do
  if string.find(l_0_2, l_0_8, 1, true) then
    l_0_6 = l_0_6 + 1
  end
  if 2 <= l_0_6 then
    break
  end
end
if l_0_6 < 2 then
  return mp.CLEAN
end
local l_0_9 = {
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
local l_0_10 = l_0_0
for l_0_11 = 1, 4 do
  local l_0_12
  if l_0_11 == 1 then
    l_0_12 = mp.GetParentProcInfo()
  else
    l_0_12 = mp.GetParentProcInfo(l_0_10)
  end
  if l_0_12 == nil or l_0_12.image_path == nil then
    return mp.CLEAN
  end
  local l_0_13 = string.match(string.lower(l_0_12.image_path), "([^\\]+)$")
  if l_0_13 ~= nil and l_0_9[l_0_13] then
    return mp.INFECTED
  end
  if l_0_12.ppid == nil then
    return mp.CLEAN
  end
  l_0_10 = l_0_12.ppid
end
return mp.CLEAN
