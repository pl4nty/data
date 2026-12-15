-- Threat: !InfrastructureShared
-- Name: 84b32f94c3c8
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
