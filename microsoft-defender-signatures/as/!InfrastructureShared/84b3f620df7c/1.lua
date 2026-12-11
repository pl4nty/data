-- Threat: !InfrastructureShared
-- Name: 84b3f620df7c
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
