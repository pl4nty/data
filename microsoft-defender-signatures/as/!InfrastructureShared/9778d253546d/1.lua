-- Threat: !InfrastructureShared
-- Name: 9778d253546d
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
