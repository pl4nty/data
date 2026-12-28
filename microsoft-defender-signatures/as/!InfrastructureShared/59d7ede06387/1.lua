-- Threat: !InfrastructureShared
-- Name: 59d7ede06387
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0 = mp.GetParentProcInfo()
if isnull(l_0_0) or isnull(l_0_0.image_path) or isnull(l_0_0.ppid) then
  return mp.CLEAN
end
local l_0_1 = false
local l_0_2
local l_0_3 = {
  ["/java"] = true,
  ["/postgres"] = true,
  ["/httpd"] = true,
  ["/apache2"] = true,
  ["/nginx"] = true,
  ["/node"] = true,
  ["/tomcat"] = true,
  ["/redis-server"] = true,
  ["/freeswitch"] = true,
  ["/jspawnhelper"] = true,
  ["/sshd"] = true,
  ["/disp+work"] = true,
  ["/forkhelper"] = true,
  ["/frankenphp"] = true,
  ["/php-cgi"] = true,
  ["/runc"] = true
}
local l_0_4 = string.match(string.lower(l_0_0.image_path), "(/[^/]+)$")
if l_0_4 ~= nil and (l_0_3[l_0_4] or string.find(l_0_4, "/php-fpm", 1, true)) then
  l_0_1 = true
  l_0_2 = l_0_0.ppid
else
  local l_0_5 = mp.GetParentProcInfo(l_0_0.ppid)
  if not isnull(l_0_5) and not isnull(l_0_5.image_path) and not isnull(l_0_5.ppid) then
    local l_0_6 = string.match(string.lower(l_0_5.image_path), "(/[^/]+)$")
    if l_0_6 ~= nil and (l_0_3[l_0_6] or string.find(l_0_6, "/php-fpm", 1, true)) then
      l_0_1 = true
      l_0_2 = l_0_5.ppid
    end
  end
end
if l_0_1 and l_0_2 then
  if IsTacticObservedForPid(l_0_2, "AIAttackToolkit") then
    return mp.CLEAN
  end
  local l_0_7 = 3600
  local l_0_8 = mp.GetScannedPPID()
  local l_0_9 = mp.GetProcessCommandLine(l_0_8)
  if not l_0_9 then
    return mp.CLEAN
  end
  l_0_9 = string.lower(l_0_9)
  local l_0_10 = {
    "echo [\"']?%-%-%s?[%a_ ]+[\"']?;",
    "echo [\"']?%-%-%s?[%a_ ]+%s?%-%-[\"']?;",
    "echo [\"']?%-%-%-%s?[%a_ ]+[\"']?;",
    "echo [\"']?%-%-%-%s?[%a_ ]+%s?%-%-%-[\"']?;",
    "echo [\"']?==%s?[%a_ ]+[\"']?;",
    "echo [\"']?==%s?[%a_ ]+%s?==[\"']?;",
    "echo [\"']?===%s?[%a_ ]+[\"']?;",
    "echo [\"']?===%s?[%a_ ]+%s?===[\"']?;"
  }
  local l_0_11 = 0
  for l_0_12, l_0_13 in ipairs(l_0_10) do
    for l_0_14 in l_0_9:gmatch(l_0_13) do
      l_0_11 = l_0_11 + 1
    end
  end
  if 2 <= l_0_11 then
    TrackPidAndTechnique(l_0_8, "AIAttackToolkit", "echomark", l_0_7)
    return mp.INFECTED
  end
end
return mp.CLEAN
