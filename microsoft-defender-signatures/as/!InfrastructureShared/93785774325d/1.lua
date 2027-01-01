-- Threat: !InfrastructureShared
-- Name: 93785774325d
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
