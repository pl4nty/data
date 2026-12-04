-- Threat: !InfrastructureShared
-- Name: 84b32cd73d76
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
