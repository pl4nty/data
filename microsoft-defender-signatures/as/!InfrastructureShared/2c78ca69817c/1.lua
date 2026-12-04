-- Threat: !InfrastructureShared
-- Name: 2c78ca69817c
-- Type: 21

if peattributes.no_security == true then
  return mp.INFECTED
end
return mp.CLEAN
