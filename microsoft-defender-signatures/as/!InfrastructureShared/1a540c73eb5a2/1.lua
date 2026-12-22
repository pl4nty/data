-- Threat: !InfrastructureShared
-- Name: 1a540c73eb5a2
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
