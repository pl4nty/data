-- Threat: !InfrastructureShared
-- Name: 84b3c266b600
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
