-- Threat: !InfrastructureShared
-- Name: 84b3fab8ab1b
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
