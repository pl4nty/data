-- Threat: !InfrastructureShared
-- Name: 5bd701076096
-- Type: 21
-- Includes: BMLuaLib, LuaFuncHelper

local l_0_0 = mp.GetParentProcInfo()
if isnull(l_0_0) or isnull(l_0_0.image_path) then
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
if l_0_2 ~= nil and (l_0_1[l_0_2] or string.find(l_0_2, "/php-fpm", 1, true)) then
  local l_0_3 = false
  local l_0_4 = GetRollingQueueKeys("AIAttackToolkitXplat")
  if l_0_4 ~= nil and type(l_0_4) == "table" then
    for l_0_5, l_0_6 in ipairs(l_0_4) do
      if l_0_6 == l_0_2 then
        l_0_3 = true
        break
      end
    end
  end
  if l_0_3 then
    return mp.INFECTED
  end
end
return mp.CLEAN
