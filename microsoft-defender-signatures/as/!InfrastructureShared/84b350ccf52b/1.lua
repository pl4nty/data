-- Threat: !InfrastructureShared
-- Name: 84b350ccf52b
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
