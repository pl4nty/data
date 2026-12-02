-- Threat: !InfrastructureShared
-- Name: 8c785a29020d
-- Type: 21

if peattributes.isexe == true or peattributes.msil == true then
  return mp.INFECTED
end
return mp.CLEAN
