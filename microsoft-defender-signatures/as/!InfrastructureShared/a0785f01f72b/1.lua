-- Threat: !InfrastructureShared
-- Name: a0785f01f72b
-- Type: 21

if peattributes.isexe == true or peattributes.msil == true then
  return mp.INFECTED
end
return mp.CLEAN
