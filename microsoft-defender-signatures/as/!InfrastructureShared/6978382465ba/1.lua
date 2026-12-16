-- Threat: !InfrastructureShared
-- Name: 6978382465ba
-- Type: 21

if peattributes.isexe == true or peattributes.msil == true then
  return mp.INFECTED
end
return mp.CLEAN
