-- Threat: !InfrastructureShared
-- Name: 84b382b4d7f4
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
