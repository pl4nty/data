-- Threat: !InfrastructureShared
-- Name: 59784c2a3c7d
-- Type: 21

if peattributes.isexe == true or peattributes.msil == true then
  return mp.INFECTED
end
return mp.CLEAN
