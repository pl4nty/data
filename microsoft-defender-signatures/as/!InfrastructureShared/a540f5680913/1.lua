-- Threat: !InfrastructureShared
-- Name: a540f5680913
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
