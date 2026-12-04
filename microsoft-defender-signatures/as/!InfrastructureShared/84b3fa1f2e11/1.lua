-- Threat: !InfrastructureShared
-- Name: 84b3fa1f2e11
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
