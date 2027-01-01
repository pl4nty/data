-- Threat: !InfrastructureShared
-- Name: b5780a275342
-- Type: 21

if peattributes.ismsil == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
