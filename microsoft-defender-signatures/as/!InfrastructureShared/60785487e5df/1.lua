-- Threat: !InfrastructureShared
-- Name: 60785487e5df
-- Type: 21

if peattributes.isexe == true and mp.get_mpattribute("HSTR:Trojan:Win64/AcrStealer.XM!MTB") then
  return mp.INFECTED
end
return mp.CLEAN
