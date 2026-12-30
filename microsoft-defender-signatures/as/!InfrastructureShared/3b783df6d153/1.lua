-- Threat: !InfrastructureShared
-- Name: 3b783df6d153
-- Type: 21

if peattributes.no_security == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
