-- Threat: !InfrastructureShared
-- Name: 6178d7067f3d
-- Type: 21

if peattributes.isexe == true and mp.get_mpattribute("NID:Trojan:Win64/StormStealer.HBDC64!MTB") then
  return mp.INFECTED
end
return mp.CLEAN
