-- Threat: !InfrastructureShared
-- Name: ea78fb44b9bd
-- Type: 21

if peattributes.x86_image == true and peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
