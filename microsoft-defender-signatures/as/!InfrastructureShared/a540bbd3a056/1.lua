-- Threat: !InfrastructureShared
-- Name: a540bbd3a056
-- Type: 21

if peattributes.ismsil == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
