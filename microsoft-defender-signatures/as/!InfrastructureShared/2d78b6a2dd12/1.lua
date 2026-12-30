-- Threat: !InfrastructureShared
-- Name: 2d78b6a2dd12
-- Type: 21

if peattributes.no_security == true and peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
