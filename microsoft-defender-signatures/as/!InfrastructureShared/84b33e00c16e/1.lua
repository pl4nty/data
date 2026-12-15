-- Threat: !InfrastructureShared
-- Name: 84b33e00c16e
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
