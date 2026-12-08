-- Threat: !InfrastructureShared
-- Name: 56781042a644
-- Type: 21

if peattributes.no_security == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
