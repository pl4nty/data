-- Threat: !InfrastructureShared
-- Name: 4a782c4fd6a6
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
