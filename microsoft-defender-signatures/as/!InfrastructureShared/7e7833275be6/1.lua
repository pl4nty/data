-- Threat: !InfrastructureShared
-- Name: 7e7833275be6
-- Type: 21

if peattributes.amd64_image == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
