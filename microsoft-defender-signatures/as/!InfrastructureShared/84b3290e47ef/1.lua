-- Threat: !InfrastructureShared
-- Name: 84b3290e47ef
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
