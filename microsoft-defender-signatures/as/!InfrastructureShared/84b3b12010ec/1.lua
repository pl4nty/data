-- Threat: !InfrastructureShared
-- Name: 84b3b12010ec
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
