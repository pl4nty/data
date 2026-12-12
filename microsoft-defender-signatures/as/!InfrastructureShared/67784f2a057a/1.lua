-- Threat: !InfrastructureShared
-- Name: 67784f2a057a
-- Type: 21

if peattributes.isexe == true or peattributes.msil == true then
  return mp.INFECTED
end
return mp.CLEAN
