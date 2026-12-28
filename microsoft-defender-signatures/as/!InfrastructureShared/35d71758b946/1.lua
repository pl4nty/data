-- Threat: !InfrastructureShared
-- Name: 35d71758b946
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0 = mp.GetParentProcInfo()
if isnull(l_0_0) or isnull(l_0_0.image_path) or isnull(l_0_0.ppid) then
  return mp.CLEAN
end
local l_0_1 = {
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
local l_0_2 = string.match(string.lower(l_0_0.image_path), "(/[^/]+)$")
if l_0_2 ~= nil and (l_0_1[l_0_2] or string.find(l_0_2, "/php-fpm", 1, true)) and IsTechniqueObservedForPid(l_0_0.ppid, "AIAttackToolkit") then
  return mp.INFECTED
end
return mp.CLEAN
