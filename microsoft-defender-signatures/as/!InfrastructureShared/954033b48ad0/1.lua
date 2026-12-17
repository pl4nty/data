-- Threat: !InfrastructureShared
-- Name: 954033b48ad0
-- Type: 21

if peattributes.isexe == true and peattributes.no_security == true then
  return mp.INFECTED
end
return mp.CLEAN
