-- Threat: !InfrastructureShared
-- Name: 817834ab7363
-- Type: 21

if peattributes.isexe == true or peattributes.msil == true then
  return mp.INFECTED
end
return mp.CLEAN
