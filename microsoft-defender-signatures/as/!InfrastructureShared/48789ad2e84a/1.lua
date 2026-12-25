-- Threat: !InfrastructureShared
-- Name: 48789ad2e84a
-- Type: 21

if peattributes.ismsil == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
