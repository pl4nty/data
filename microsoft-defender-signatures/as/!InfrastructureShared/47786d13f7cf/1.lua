-- Threat: !InfrastructureShared
-- Name: 47786d13f7cf
-- Type: 21

if peattributes.amd64_image == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
