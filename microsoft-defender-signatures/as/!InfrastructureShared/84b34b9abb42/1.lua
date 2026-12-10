-- Threat: !InfrastructureShared
-- Name: 84b34b9abb42
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
