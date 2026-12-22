-- Threat: !InfrastructureShared
-- Name: b540e30ea766
-- Type: 21

if peattributes.ismsil == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
