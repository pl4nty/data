-- Threat: !InfrastructureShared
-- Name: 84b3576e88ad
-- Type: 21
-- Includes: BMLuaLib

if not IsNoisyWebProc() then
  return mp.INFECTED
end
return mp.CLEAN
