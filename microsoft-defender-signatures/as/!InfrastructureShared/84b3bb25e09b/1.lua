-- Threat: !InfrastructureShared
-- Name: 84b3bb25e09b
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
