-- Threat: !InfrastructureShared
-- Name: 1547882eaf8e8
-- Type: 21

if peattributes.ismsil == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
