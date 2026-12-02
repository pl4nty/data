-- Threat: !InfrastructureShared
-- Name: a4789edaa422
-- Type: 21

if peattributes.isexe == true and peattributes.ismsil == true then
  return mp.INFECTED
end
return mp.CLEAN
