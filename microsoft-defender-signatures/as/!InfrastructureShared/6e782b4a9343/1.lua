-- Threat: !InfrastructureShared
-- Name: 6e782b4a9343
-- Type: 21

if peattributes.isexe == true or peattributes.msil == true then
  return mp.INFECTED
end
return mp.CLEAN
