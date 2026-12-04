-- Threat: !InfrastructureShared
-- Name: 84b331ed0b58
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
