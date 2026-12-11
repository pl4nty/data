-- Threat: !InfrastructureShared
-- Name: 84b36f2248fa
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
