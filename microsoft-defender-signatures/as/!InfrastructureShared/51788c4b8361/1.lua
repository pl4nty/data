-- Threat: !InfrastructureShared
-- Name: 51788c4b8361
-- Type: 21

if peattributes.amd64_image == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
