-- Threat: !InfrastructureShared
-- Name: 8540a25a2fd2
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
