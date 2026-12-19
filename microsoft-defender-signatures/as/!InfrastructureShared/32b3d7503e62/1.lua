-- Threat: !InfrastructureShared
-- Name: 32b3d7503e62
-- Type: 21
-- Includes: LuaFuncHelper

local l_0_0
if this_sigattrlog[1].matched then
  l_0_0 = this_sigattrlog[1].utf8p2
end
if l_0_0 ~= nil then
  l_0_0 = string.match(l_0_0, "(.*)\\[^\\]+$")
  if l_0_0 then
    l_0_0 = string.lower(l_0_0)
    local l_0_1 = GetRollingQueueKeyValue("ContainWebshellPath", l_0_0)
    if l_0_1 then
      return mp.INFECTED
    end
    local l_0_2 = "ContainWebshellPath"
    local l_0_3 = 3600
    AppendToRollingQueue(l_0_2, l_0_0, "1", l_0_3)
    return mp.INFECTED
  end
end
return mp.CLEAN
