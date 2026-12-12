-- Threat: !InfrastructureShared
-- Name: 31d7b14dd772
-- Type: 21
-- Includes: LuaFuncHelper

local l_0_0 = mp.GetParentProcInfo()
if l_0_0 ~= nil and l_0_0.image_path ~= nil and string.find(string.lower(l_0_0.image_path), "w3wp.exe", -8, true) then
  if GetRollingQueue("VulnShieldingIIS") == nil then
    local l_0_1 = sysio.RegOpenKey("HKLM\\SOFTWARE\\Microsoft\\Windows Advanced Threat Protection\\ConfigurationModules")
    if l_0_1 == nil then
      return mp.CLEAN
    end
    local l_0_2 = sysio.GetRegValueAsBinary(l_0_1, "FirewallConfiguratorSubPolicy_NemesiisCPRestriction")
    if l_0_2 ~= nil then
      local l_0_3 = "VulnShieldingIIS"
      local l_0_4 = 3600
      AppendToRollingQueue(l_0_3, "IsIISShieldingEnabled", 1, l_0_4)
      return mp.INFECTED
    end
  else
    return mp.INFECTED
  end
end
return mp.CLEAN
