-- Threat: !InfrastructureShared
-- Name: 84b39f8be6b6
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
