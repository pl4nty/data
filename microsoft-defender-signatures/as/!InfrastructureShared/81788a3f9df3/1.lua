-- Threat: !InfrastructureShared
-- Name: 81788a3f9df3
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
