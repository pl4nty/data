-- Threat: !InfrastructureShared
-- Name: 9878de3b64c1
-- Type: 21

if peattributes.amd64_image == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
