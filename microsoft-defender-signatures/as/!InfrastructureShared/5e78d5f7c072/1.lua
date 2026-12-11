-- Threat: !InfrastructureShared
-- Name: 5e78d5f7c072
-- Type: 21

if peattributes.isexe == true or peattributes.msil == true then
  return mp.INFECTED
end
return mp.CLEAN
