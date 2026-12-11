-- Threat: !InfrastructureShared
-- Name: 84b39075e72f
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
