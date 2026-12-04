-- Threat: !InfrastructureShared
-- Name: 84b329c513a4
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
