-- Threat: !InfrastructureShared
-- Name: 19d7d6236b79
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
  ["/node"] = true,
  ["/tomcat"] = true,
  ["/redis-server"] = true
}
local l_0_2 = string.match(string.lower(l_0_0.image_path), "(/[^/]+)$")
if l_0_2 ~= nil and (l_0_1[l_0_2] or string.find(l_0_2, "/php-fpm", 1, true)) and IsTacticObservedForPid(l_0_0.ppid, "AIAttackToolkit") then
  return mp.INFECTED
end
return mp.CLEAN
