-- Threat: !InfrastructureShared
-- Name: 6f78a356cd68
-- Type: 21

if peattributes.isexe == true or peattributes.msil == true then
  return mp.INFECTED
end
return mp.CLEAN
