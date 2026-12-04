-- Threat: !InfrastructureShared
-- Name: 84b355ec427a
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
