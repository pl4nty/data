-- Threat: !InfrastructureShared
-- Name: 84b3e517a8cd
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
