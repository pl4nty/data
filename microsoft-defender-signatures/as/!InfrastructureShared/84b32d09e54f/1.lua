-- Threat: !InfrastructureShared
-- Name: 84b32d09e54f
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
