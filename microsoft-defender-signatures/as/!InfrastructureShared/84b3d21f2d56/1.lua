-- Threat: !InfrastructureShared
-- Name: 84b3d21f2d56
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
