-- Threat: !InfrastructureShared
-- Name: c3782be6f8d4
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
