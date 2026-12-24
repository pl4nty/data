-- Threat: !InfrastructureShared
-- Name: 84b333e1eff2
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
