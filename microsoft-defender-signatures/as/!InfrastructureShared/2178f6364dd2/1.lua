-- Threat: !InfrastructureShared
-- Name: 2178f6364dd2
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true and peattributes.no_security == true then
  return mp.INFECTED
end
return mp.CLEAN
