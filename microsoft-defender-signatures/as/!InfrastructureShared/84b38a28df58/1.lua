-- Threat: !InfrastructureShared
-- Name: 84b38a28df58
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
