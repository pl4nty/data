-- Threat: !InfrastructureShared
-- Name: 68783eb2b086
-- Type: 21

if peattributes.isexe == true or peattributes.msil == true then
  return mp.INFECTED
end
return mp.CLEAN
