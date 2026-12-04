-- Threat: !InfrastructureShared
-- Name: 8b7880388e0f
-- Type: 21

if peattributes.no_security == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
