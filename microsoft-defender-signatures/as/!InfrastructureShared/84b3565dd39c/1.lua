-- Threat: !InfrastructureShared
-- Name: 84b3565dd39c
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
