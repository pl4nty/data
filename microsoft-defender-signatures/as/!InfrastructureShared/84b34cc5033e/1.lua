-- Threat: !InfrastructureShared
-- Name: 84b34cc5033e
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
