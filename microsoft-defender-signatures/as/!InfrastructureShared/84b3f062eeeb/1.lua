-- Threat: !InfrastructureShared
-- Name: 84b3f062eeeb
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
