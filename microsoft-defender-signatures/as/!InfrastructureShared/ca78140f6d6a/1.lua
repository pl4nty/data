-- Threat: !InfrastructureShared
-- Name: ca78140f6d6a
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
