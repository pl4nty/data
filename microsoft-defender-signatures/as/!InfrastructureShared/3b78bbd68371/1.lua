-- Threat: !InfrastructureShared
-- Name: 3b78bbd68371
-- Type: 21

if peattributes.no_security == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
