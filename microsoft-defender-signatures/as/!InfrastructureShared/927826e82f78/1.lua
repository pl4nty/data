-- Threat: !InfrastructureShared
-- Name: 927826e82f78
-- Type: 21

if peattributes.isexe == true or peattributes.msil == true then
  return mp.INFECTED
end
return mp.CLEAN
