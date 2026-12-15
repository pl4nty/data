-- Threat: !InfrastructureShared
-- Name: 84b3cd8997a1
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
