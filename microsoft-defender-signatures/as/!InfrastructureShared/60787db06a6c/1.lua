-- Threat: !InfrastructureShared
-- Name: 60787db06a6c
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
