-- Threat: !InfrastructureShared
-- Name: af78d141dd44
-- Type: 21

if mp.get_mpattribute("BM_UnsignedDll") then
  return mp.INFECTED
end
return mp.CLEAN
