-- Threat: !InfrastructureShared
-- Name: 84b364e1bf1a
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
