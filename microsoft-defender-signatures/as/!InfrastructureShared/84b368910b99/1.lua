-- Threat: !InfrastructureShared
-- Name: 84b368910b99
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
