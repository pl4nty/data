-- Threat: !InfrastructureShared
-- Name: 84b308b92d8b
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
