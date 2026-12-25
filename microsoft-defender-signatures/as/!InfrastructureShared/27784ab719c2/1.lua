-- Threat: !InfrastructureShared
-- Name: 27784ab719c2
-- Type: 21

if peattributes.amd64_image == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
