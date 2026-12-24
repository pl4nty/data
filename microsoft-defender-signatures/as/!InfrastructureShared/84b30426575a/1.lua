-- Threat: !InfrastructureShared
-- Name: 84b30426575a
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
