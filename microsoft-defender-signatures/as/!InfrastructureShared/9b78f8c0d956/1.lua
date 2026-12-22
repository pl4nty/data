-- Threat: !InfrastructureShared
-- Name: 9b78f8c0d956
-- Type: 21

if peattributes.x86_image == true and peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
