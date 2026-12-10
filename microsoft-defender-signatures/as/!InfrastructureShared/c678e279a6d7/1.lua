-- Threat: !InfrastructureShared
-- Name: c678e279a6d7
-- Type: 21

if peattributes.isdll == true and peattributes.no_security == true then
  return mp.INFECTED
end
return mp.CLEAN
