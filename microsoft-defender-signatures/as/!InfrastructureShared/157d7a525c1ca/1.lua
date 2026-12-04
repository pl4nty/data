-- Threat: !InfrastructureShared
-- Name: 157d7a525c1ca
-- Type: 21
-- Includes: LuaFuncHelper

local l_0_0 = mp.GetParentProcInfo()
if l_0_0 == nil or l_0_0.image_path == nil or l_0_0.ppid == nil then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0.image_path)
local l_0_2 = l_0_1:match("([^\\]+)$")
if l_0_2 == nil then
  return mp.CLEAN
end
local l_0_3 = {
  ["wsusservice.exe"] = true,
  ["w3wp.exe"] = true
}
if l_0_3[l_0_2] then
  local l_0_4 = string.lower(l_0_0.ppid)
  if not IsKeyInRollingQueue("SuspiciousWebServerEnum", l_0_4, true) then
    AppendToRollingQueue("SuspiciousWebServerEnum", l_0_4)
  end
  return mp.INFECTED
end
return mp.CLEAN
