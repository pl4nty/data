-- Threat: !InfrastructureShared
-- Name: 84b3a04c9969
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
