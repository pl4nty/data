-- Threat: !InfrastructureShared
-- Name: 84b3f85aa2f0
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
