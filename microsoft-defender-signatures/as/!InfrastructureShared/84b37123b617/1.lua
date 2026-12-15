-- Threat: !InfrastructureShared
-- Name: 84b37123b617
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
