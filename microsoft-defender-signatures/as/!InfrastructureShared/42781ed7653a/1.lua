-- Threat: !InfrastructureShared
-- Name: 42781ed7653a
-- Type: 21

if peattributes.no_security then
  return mp.INFECTED
end
return mp.CLEAN
