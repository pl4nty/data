-- Threat: !InfrastructureShared
-- Name: 84b3ad7a628b
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
