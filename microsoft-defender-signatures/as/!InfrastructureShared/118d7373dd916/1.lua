-- Threat: !InfrastructureShared
-- Name: 118d7373dd916
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or 512 <= #l_0_1 then
  return mp.CLEAN
end
return mp.INFECTED
