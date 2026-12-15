-- Threat: !InfrastructureShared
-- Name: 84b35f0fc53c
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
