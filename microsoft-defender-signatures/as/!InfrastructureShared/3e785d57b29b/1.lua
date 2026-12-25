-- Threat: !InfrastructureShared
-- Name: 3e785d57b29b
-- Type: 21

if peattributes.no_security == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
