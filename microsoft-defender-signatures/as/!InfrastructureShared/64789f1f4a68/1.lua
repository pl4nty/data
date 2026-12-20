-- Threat: !InfrastructureShared
-- Name: 64789f1f4a68
-- Type: 21

if peattributes.no_security == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
