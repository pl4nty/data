-- Threat: !InfrastructureShared
-- Name: 9c78271f2838
-- Type: 21

if peattributes.isexe == true or peattributes.msil == true then
  return mp.INFECTED
end
return mp.CLEAN
