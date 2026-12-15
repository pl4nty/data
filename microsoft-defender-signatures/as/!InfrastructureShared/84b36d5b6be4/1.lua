-- Threat: !InfrastructureShared
-- Name: 84b36d5b6be4
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
