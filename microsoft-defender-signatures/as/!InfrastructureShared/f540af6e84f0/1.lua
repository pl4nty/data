-- Threat: !InfrastructureShared
-- Name: f540af6e84f0
-- Type: 21

if peattributes.isdll == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
