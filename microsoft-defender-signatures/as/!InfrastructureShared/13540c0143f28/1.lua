-- Threat: !InfrastructureShared
-- Name: 13540c0143f28
-- Type: 21

if peattributes.ismsil == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
