-- Threat: !InfrastructureShared
-- Name: 1f1b3276d4a47
-- Type: 21
-- Includes: LuaFuncHelper

if GetRollingQueue("VulnShieldingIIS") ~= nil then
  pcall(MpCommon.RollingQueueErase, "VulnShieldingIIS")
end
return mp.CLEAN
