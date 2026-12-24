-- Threat: !InfrastructureShared
-- Name: 84b320aa949d
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
