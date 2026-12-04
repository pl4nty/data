-- Threat: !InfrastructureShared
-- Name: 84b37c869650
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
