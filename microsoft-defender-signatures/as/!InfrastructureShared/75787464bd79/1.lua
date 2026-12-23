-- Threat: !InfrastructureShared
-- Name: 75787464bd79
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
