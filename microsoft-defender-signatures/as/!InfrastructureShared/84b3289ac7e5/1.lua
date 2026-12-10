-- Threat: !InfrastructureShared
-- Name: 84b3289ac7e5
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
