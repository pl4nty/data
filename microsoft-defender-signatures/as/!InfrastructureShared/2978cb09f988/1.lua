-- Threat: !InfrastructureShared
-- Name: 2978cb09f988
-- Type: 21

if peattributes.isexe == true and mp.get_mpattribute("NID:Trojan:Win64/Tedy.XV4D8D32!MTB") then
  return mp.INFECTED
end
return mp.CLEAN
