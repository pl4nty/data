-- Threat: !InfrastructureShared
-- Name: 7678512705ec
-- Type: 21

if peattributes.isexe == true or peattributes.msil == true then
  return mp.INFECTED
end
return mp.CLEAN
