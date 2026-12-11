-- Threat: !InfrastructureShared
-- Name: 84b3409d9be6
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
