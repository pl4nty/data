-- Threat: !InfrastructureShared
-- Name: 84b3588f62a1
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
