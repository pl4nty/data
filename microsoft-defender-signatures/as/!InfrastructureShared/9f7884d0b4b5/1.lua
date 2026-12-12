-- Threat: !InfrastructureShared
-- Name: 9f7884d0b4b5
-- Type: 21

if peattributes.x86_image == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
