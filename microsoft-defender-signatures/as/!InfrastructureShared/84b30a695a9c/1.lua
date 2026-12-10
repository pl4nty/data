-- Threat: !InfrastructureShared
-- Name: 84b30a695a9c
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
