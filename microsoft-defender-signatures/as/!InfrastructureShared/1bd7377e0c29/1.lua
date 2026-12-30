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
local l_0_2 = string.lower(string.match(l_0_1, "^%s*\"([^\"]+)\"") or string.match(l_0_1, "^%s*(%S+)") or "")
local l_0_3 = string.gsub(string.match(l_0_2, "([^\\/]+)$") or l_0_2, "%.exe$", "")
local l_0_4 = {
  cmd = true,
  powershell = true,
  pwsh = true
}
if not l_0_4[l_0_3] then
  return mp.CLEAN
end
local l_0_5 = string.lower(l_0_1)
local l_0_6, l_0_7 = string.gsub(l_0_5, "echo%s*\"?==+%s*%a", "")
if l_0_7 < 3 then
  return mp.CLEAN
end
local l_0_8 = {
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
local l_0_9 = 0
for l_0_10, l_0_11 in ipairs(l_0_8) do
  if string.find(l_0_5, l_0_11, 1, true) then
    l_0_9 = l_0_9 + 1
  end
  if 2 <= l_0_9 then
    break
  end
end
if l_0_9 < 2 then
  return mp.CLEAN
end
local l_0_12 = false
for l_0_13, l_0_14 in ipairs({
  "whoami",
  "net user",
  "net localgroup",
  "net group",
  "quser",
  "query user"
}) do
  if string.find(l_0_5, l_0_14, 1, true) then
    l_0_12 = true
    break
  end
end
if not l_0_12 then
  return mp.CLEAN
end
local l_0_15 = {
  ["w3wp.exe"] = true,
  ["sqlservr.exe"] = true,
  ["tomcat9.exe"] = true,
  ["tomcat10.exe"] = true,
  ["php-cgi.exe"] = true,
  ["httpd.exe"] = true,
  ["nginx.exe"] = true,
  ["postgres.exe"] = true
}
local l_0_16 = l_0_0
for l_0_17 = 1, 4 do
  local l_0_18
  if l_0_17 == 1 then
    l_0_18 = mp.GetParentProcInfo()
  else
    l_0_18 = mp.GetParentProcInfo(l_0_16)
  end
  if l_0_18 == nil or l_0_18.image_path == nil then
    return mp.CLEAN
  end
  local l_0_19 = string.match(string.lower(l_0_18.image_path), "([^\\]+)$")
  if l_0_19 == "sqlagent.exe" or l_0_19 == "java.exe" or l_0_19 == "javaw.exe" then
    return mp.CLEAN
  end
  if l_0_19 ~= nil and l_0_15[l_0_19] then
    return mp.INFECTED
  end
  if l_0_18.ppid == nil then
    return mp.CLEAN
  end
  l_0_16 = l_0_18.ppid
end
return mp.CLEAN
