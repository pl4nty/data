-- Threat: !InfrastructureShared
-- Name: 11540c48de4f1
-- Type: 21

if peattributes.ismsil == true and peattributes.no_security == true then
  return mp.INFECTED
end
return mp.CLEAN
