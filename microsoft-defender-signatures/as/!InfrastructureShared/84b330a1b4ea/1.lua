-- Threat: !InfrastructureShared
-- Name: 84b330a1b4ea
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
