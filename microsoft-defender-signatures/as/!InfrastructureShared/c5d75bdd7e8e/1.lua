-- Threat: !InfrastructureShared
-- Name: c5d75bdd7e8e
-- Type: 21
-- Includes: LuaFuncHelper

local l_0_0 = mp.GetParentProcInfo()
if l_0_0 == nil or l_0_0.ppid == nil then
  return mp.CLEAN
end
local l_0_1 = l_0_0.ppid
local l_0_2
for l_0_3 = 1, 3 do
  local l_0_4, l_0_5 = IsKeyInRollingQueue("IsProcessChainViaRUNMRU", l_0_1, true)
  if l_0_4 and l_0_5 then
    l_0_2 = mp.GetProcessCommandLine(l_0_1)
    if l_0_2 == nil then
      l_0_2 = l_0_5
    end
    if (string.find(l_0_2, "delims=", 1, true) or string.find(l_0_2, "tokens=", 1, true)) and string.find(l_0_2, "for ", 1, true) and string.find(l_0_2, ") do ", 1, true) then
      return mp.INFECTED
    end
  end
  local l_0_6 = mp.GetParentProcInfo(l_0_1)
  if l_0_6 == nil or l_0_6.ppid == nil then
    return mp.CLEAN
  end
  l_0_1 = l_0_6.ppid
end
return mp.CLEAN
