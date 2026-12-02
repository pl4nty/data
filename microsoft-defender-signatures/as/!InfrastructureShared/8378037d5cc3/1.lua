-- Threat: !InfrastructureShared
-- Name: 8378037d5cc3
-- Type: 21

if peattributes.isexe == true or peattributes.msil == true then
  return mp.INFECTED
end
return mp.CLEAN
