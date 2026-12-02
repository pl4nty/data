-- Threat: !InfrastructureShared
-- Name: 54786a265539
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
