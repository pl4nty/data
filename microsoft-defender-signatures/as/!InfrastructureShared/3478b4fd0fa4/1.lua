-- Threat: !InfrastructureShared
-- Name: 3478b4fd0fa4
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
