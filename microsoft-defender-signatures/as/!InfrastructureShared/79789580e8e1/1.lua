-- Threat: !InfrastructureShared
-- Name: 79789580e8e1
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
