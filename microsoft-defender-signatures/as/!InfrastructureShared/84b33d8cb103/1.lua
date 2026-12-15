-- Threat: !InfrastructureShared
-- Name: 84b33d8cb103
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
