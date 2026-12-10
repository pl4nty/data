-- Threat: !InfrastructureShared
-- Name: 84b39e2112c0
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
