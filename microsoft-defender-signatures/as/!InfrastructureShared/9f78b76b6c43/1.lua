-- Threat: !InfrastructureShared
-- Name: 9f78b76b6c43
-- Type: 21

if peattributes.x86_image == true and peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
