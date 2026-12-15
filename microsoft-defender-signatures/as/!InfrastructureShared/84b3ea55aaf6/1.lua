-- Threat: !InfrastructureShared
-- Name: 84b3ea55aaf6
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
