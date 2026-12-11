-- Threat: !InfrastructureShared
-- Name: 84b39c5a97bc
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
