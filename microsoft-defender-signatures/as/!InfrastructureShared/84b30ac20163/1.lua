-- Threat: !InfrastructureShared
-- Name: 84b30ac20163
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
