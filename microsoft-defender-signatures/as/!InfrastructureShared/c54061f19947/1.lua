-- Threat: !InfrastructureShared
-- Name: c54061f19947
-- Type: 21

if peattributes.ismsil == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
