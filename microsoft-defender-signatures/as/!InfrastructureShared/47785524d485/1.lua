-- Threat: !InfrastructureShared
-- Name: 47785524d485
-- Type: 21

if peattributes.no_security == true then
  return mp.INFECTED
end
return mp.CLEAN
