-- Threat: !InfrastructureShared
-- Name: 84b3828b0239
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
