-- Threat: !InfrastructureShared
-- Name: 807842b554d4
-- Type: 21

if peattributes.isexe == true or peattributes.msil == true then
  return mp.INFECTED
end
return mp.CLEAN
