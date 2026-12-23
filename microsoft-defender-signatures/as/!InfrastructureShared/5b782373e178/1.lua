-- Threat: !InfrastructureShared
-- Name: 5b782373e178
-- Type: 21

if peattributes.isexe == true and peattributes.amd64_image == true then
  return mp.INFECTED
end
return mp.CLEAN
