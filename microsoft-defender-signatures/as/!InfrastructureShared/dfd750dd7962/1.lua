-- Threat: !InfrastructureShared
-- Name: dfd750dd7962
-- Type: 21
-- Includes: BMLuaLib, LuaFuncHelper

local l_0_0 = mp.GetParentProcInfo()
if isnull(l_0_0) or isnull(l_0_0.image_path) or isnull(l_0_0.ppid) then
  return mp.CLEAN
end
local l_0_1, l_0_2
local l_0_3 = {
  ["/java"] = true,
  ["/postgres"] = true,
  ["/httpd"] = true,
  ["/apache2"] = true,
  ["/nginx"] = true,
  ["/tomcat"] = true,
  ["/redis-server"] = true,
  ["/freeswitch"] = true,
  ["/disp+work"] = true,
  ["/forkhelper"] = true,
  ["/frankenphp"] = true,
  ["/php-cgi"] = true
}
local l_0_4 = string.match(string.lower(l_0_0.image_path), "(/[^/]+)$")
if l_0_4 ~= nil and (l_0_3[l_0_4] or string.find(l_0_4, "/php-fpm", 1, true)) then
  l_0_1 = l_0_4
  l_0_2 = l_0_0.image_path
else
  local l_0_5 = mp.GetParentProcInfo(l_0_0.ppid)
  if not isnull(l_0_5) and not isnull(l_0_5.image_path) then
    local l_0_6 = string.match(string.lower(l_0_5.image_path), "(/[^/]+)$")
    if l_0_6 ~= nil and (l_0_3[l_0_6] or string.find(l_0_6, "/php-fpm", 1, true)) then
      l_0_1 = l_0_6
      l_0_2 = l_0_5.image_path
    end
  end
end
if l_0_2 and l_0_1 == "/java" and string.find(l_0_2, "/home/", 1, true) then
  return mp.CLEAN
end
if l_0_1 then
  if GetRollingQueue("AIAttackToolkitXplat") then
    return mp.CLEAN
  end
  local l_0_7 = mp.GetScannedPPID()
  local l_0_8 = mp.GetProcessCommandLine(l_0_7)
  if not l_0_8 then
    return mp.CLEAN
  end
  l_0_8 = string.lower(l_0_8)
  local l_0_9 = {
    "echo [\"']?%-%-%s?[%a_ ]+[\"']?;",
    "echo [\"']?%-%-%s?[%a_ ]+%s?%-%-[\"']?;",
    "echo [\"']?%-%-%-%s?[%a_ ]+[\"']?;",
    "echo [\"']?%-%-%-%s?[%a_ ]+%s?%-%-%-[\"']?;",
    "echo [\"']?==%s?[%a_ ]+[\"']?;",
    "echo [\"']?==%s?[%a_ ]+%s?==[\"']?;",
    "echo [\"']?===%s?[%a_ ]+[\"']?;",
    "echo [\"']?===%s?[%a_ ]+%s?===[\"']?;"
  }
  local l_0_10 = 0
  for l_0_11, l_0_12 in ipairs(l_0_9) do
    for l_0_13 in l_0_8:gmatch(l_0_12) do
      l_0_10 = l_0_10 + 1
    end
  end
  if 2 <= l_0_10 then
    local l_0_14 = "AIAttackToolkitXplat"
    local l_0_15 = 7200
    AppendToRollingQueue(l_0_14, l_0_1, "LinuxShieldingEnabled", l_0_15)
    return mp.INFECTED
  end
end
return mp.CLEAN
