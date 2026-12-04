-- Threat: !InfrastructureShared
-- Name: 75408e88981a
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
