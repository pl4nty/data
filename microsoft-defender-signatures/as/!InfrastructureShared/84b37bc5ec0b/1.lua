-- Threat: !InfrastructureShared
-- Name: 84b37bc5ec0b
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
