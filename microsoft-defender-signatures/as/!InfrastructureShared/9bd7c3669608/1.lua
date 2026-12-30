-- Threat: !InfrastructureShared
-- Name: 9bd7c3669608
-- Type: 21
-- Includes: BMLuaLib, LuaFuncHelper

local l_0_0 = mp.GetParentProcInfo()
if isnull(l_0_0) or isnull(l_0_0.image_path) or isnull(l_0_0.ppid) then
  return mp.CLEAN
end
local l_0_1
local l_0_2 = {
  ["/java"] = true,
  ["/postgres"] = true,
  ["/httpd"] = true,
  ["/apache2"] = true,
  ["/nginx"] = true,
  ["/tomcat"] = true,
  ["/redis-server"] = true,
  ["/freeswitch"] = true,
  ["/jspawnhelper"] = true,
  ["/disp+work"] = true,
  ["/forkhelper"] = true,
  ["/frankenphp"] = true,
  ["/php-cgi"] = true
}
local l_0_3 = string.match(string.lower(l_0_0.image_path), "(/[^/]+)$")
if l_0_3 ~= nil and (l_0_2[l_0_3] or string.find(l_0_3, "/php-fpm", 1, true)) then
  l_0_1 = l_0_3
else
  local l_0_4 = mp.GetParentProcInfo(l_0_0.ppid)
  if not isnull(l_0_4) and not isnull(l_0_4.image_path) then
    local l_0_5 = string.match(string.lower(l_0_4.image_path), "(/[^/]+)$")
    if l_0_5 ~= nil and (l_0_2[l_0_5] or string.find(l_0_5, "/php-fpm", 1, true)) then
      l_0_1 = l_0_5
    end
  end
end
if l_0_1 then
  if GetRollingQueue("AIAttackToolkitXplat") then
    return mp.CLEAN
  end
  local l_0_6 = mp.GetScannedPPID()
  local l_0_7 = mp.GetProcessCommandLine(l_0_6)
  if not l_0_7 then
    return mp.CLEAN
  end
  l_0_7 = string.lower(l_0_7)
  local l_0_8 = {
    "echo [\"']?%-%-%s?[%a_ ]+[\"']?;",
    "echo [\"']?%-%-%s?[%a_ ]+%s?%-%-[\"']?;",
    "echo [\"']?%-%-%-%s?[%a_ ]+[\"']?;",
    "echo [\"']?%-%-%-%s?[%a_ ]+%s?%-%-%-[\"']?;",
    "echo [\"']?==%s?[%a_ ]+[\"']?;",
    "echo [\"']?==%s?[%a_ ]+%s?==[\"']?;",
    "echo [\"']?===%s?[%a_ ]+[\"']?;",
    "echo [\"']?===%s?[%a_ ]+%s?===[\"']?;"
  }
  local l_0_9 = 0
  for l_0_10, l_0_11 in ipairs(l_0_8) do
    for l_0_12 in l_0_7:gmatch(l_0_11) do
      l_0_9 = l_0_9 + 1
    end
  end
  if 2 <= l_0_9 then
    local l_0_13 = "AIAttackToolkitXplat"
    local l_0_14 = 7200
    AppendToRollingQueue(l_0_13, l_0_1, "LinuxShieldingEnabled", l_0_14)
    return mp.INFECTED
  end
end
return mp.CLEAN
