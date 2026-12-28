-- Threat: !InfrastructureShared
-- Name: f6784d541f67
-- Type: 21

if peattributes.ismsil == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
