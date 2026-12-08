-- Threat: !InfrastructureShared
-- Name: 1f54047e4ce9a
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
