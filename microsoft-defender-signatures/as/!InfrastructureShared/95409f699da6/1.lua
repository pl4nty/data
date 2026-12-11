-- Threat: !InfrastructureShared
-- Name: 95409f699da6
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
