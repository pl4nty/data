-- Threat: !InfrastructureShared
-- Name: f178e9b2c15c
-- Type: 21

if mp.get_mpattribute("HSTR:GolangBinary") and mp.get_mpattribute("BM_UnsignedDll") then
  return mp.INFECTED
end
return mp.CLEAN
