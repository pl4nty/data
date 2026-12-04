-- Threat: !InfrastructureShared
-- Name: 84b366d45ba1
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
