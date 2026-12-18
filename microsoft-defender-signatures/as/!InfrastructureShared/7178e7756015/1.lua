-- Threat: !InfrastructureShared
-- Name: 7178e7756015
-- Type: 21

if peattributes.isexe == true and peattributes.amd64_image == true then
  return mp.INFECTED
end
return mp.CLEAN
