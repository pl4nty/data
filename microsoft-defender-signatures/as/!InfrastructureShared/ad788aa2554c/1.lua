-- Threat: !InfrastructureShared
-- Name: ad788aa2554c
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
