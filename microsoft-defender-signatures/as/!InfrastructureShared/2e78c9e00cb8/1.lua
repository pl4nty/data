-- Threat: !InfrastructureShared
-- Name: 2e78c9e00cb8
-- Type: 21

if peattributes.no_security == true then
  return mp.INFECTED
end
return mp.CLEAN
