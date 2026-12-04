-- Threat: !InfrastructureShared
-- Name: 84b33207d294
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
