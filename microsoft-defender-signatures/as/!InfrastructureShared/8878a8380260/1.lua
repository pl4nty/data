-- Threat: !InfrastructureShared
-- Name: 8878a8380260
-- Type: 21

if peattributes.isexe == true or peattributes.isdll == true then
  return mp.INFECTED
end
return mp.CLEAN
