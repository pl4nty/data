-- Threat: !InfrastructureShared
-- Name: 84b32d2c88f1
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
