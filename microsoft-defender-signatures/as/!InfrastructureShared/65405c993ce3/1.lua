-- Threat: !InfrastructureShared
-- Name: 65405c993ce3
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
