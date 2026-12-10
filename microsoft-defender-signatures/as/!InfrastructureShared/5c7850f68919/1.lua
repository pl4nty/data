-- Threat: !InfrastructureShared
-- Name: 5c7850f68919
-- Type: 21

if peattributes.isexe == true or peattributes.msil == true then
  return mp.INFECTED
end
return mp.CLEAN
