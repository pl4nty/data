-- Threat: !InfrastructureShared
-- Name: 84b32da5062a
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
