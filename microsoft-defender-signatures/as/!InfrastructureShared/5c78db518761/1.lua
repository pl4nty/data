-- Threat: !InfrastructureShared
-- Name: 5c78db518761
-- Type: 21

if peattributes.isexe == true and peattributes.no_security == true then
  return mp.INFECTED
end
return mp.CLEAN
