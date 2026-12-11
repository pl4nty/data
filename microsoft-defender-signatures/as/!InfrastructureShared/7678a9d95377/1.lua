-- Threat: !InfrastructureShared
-- Name: 7678a9d95377
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
