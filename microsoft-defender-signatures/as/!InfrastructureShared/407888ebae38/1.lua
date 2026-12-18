-- Threat: !InfrastructureShared
-- Name: 407888ebae38
-- Type: 21

if peattributes.amd64_image == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
