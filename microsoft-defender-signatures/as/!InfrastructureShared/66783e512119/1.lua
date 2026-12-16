-- Threat: !InfrastructureShared
-- Name: 66783e512119
-- Type: 21

if peattributes.isexe == true or peattributes.msil == true then
  return mp.INFECTED
end
return mp.CLEAN
