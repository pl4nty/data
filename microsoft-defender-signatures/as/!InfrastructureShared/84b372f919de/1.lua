-- Threat: !InfrastructureShared
-- Name: 84b372f919de
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
