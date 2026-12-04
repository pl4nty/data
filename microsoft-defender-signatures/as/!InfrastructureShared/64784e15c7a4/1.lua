-- Threat: !InfrastructureShared
-- Name: 64784e15c7a4
-- Type: 21

if peattributes.isexe == true or peattributes.msil == true then
  return mp.INFECTED
end
return mp.CLEAN
