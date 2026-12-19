-- Threat: !InfrastructureShared
-- Name: 8978b1270926
-- Type: 21

if peattributes.ismsil == true and peattributes.isexe == true then
  return mp.INFECTED
end
return mp.CLEAN
