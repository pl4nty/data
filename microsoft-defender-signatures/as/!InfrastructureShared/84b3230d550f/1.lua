-- Threat: !InfrastructureShared
-- Name: 84b3230d550f
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
